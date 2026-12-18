using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Services;
using Newtonsoft.Json.Linq;
using System.Text.RegularExpressions;
using System.Net.Mail;
using Newtonsoft.Json;
using System.Xml;
using System.Web.Script.Serialization;
using System.ServiceModel.Web;
using System.Net;
using ClosedXML.Excel;
using iTextSharp.text;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using System.Web.Script.Services;



public partial class _Payment : System.Web.UI.Page
{
    String mailLink        = ConfigurationManager.ConnectionStrings["mailLink"].ConnectionString;
    String smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;

    // Session management
    string paymentRef             = "";
    string sess_customerID        = "";
    string sess_BusinessName      = "";
    string sess_FirstName         = "";
    string sess_MiddleName        = "";
    string sess_LastName          = "";
    string sess_Email             = "";
    string sess_BVN               = "";
    string sess_AcctInfo          = "";
    string sess_SubscriptionCategory = "";
    string sess_AccountType       = "";
    string sess_subStatus         = "";
    string sess_DateofBirth       = "";
    string sess_DateofIncor       = "";

    // BVN verification
    SqlCommand cmd;
    string oMyStatus, ofName, olName, oPhone, odob, oBVN, getArray, oEmail;
    string firstName = "", lastName = "", myBVN = "";

    string getFname, getLname, getDOB;

    string subscriberID;
    string userId;
    int    PageSize = 10;
    int    error    = 0;
    string randomNumber;
    public string appendPaymentStatus;
    public string OTPMessage;

    string iniPaymentId;
    public string Ais_appendPaymentStatus { get { return appendPaymentStatus; } }

    String conStr    = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    String conString = ConfigurationManager.ConnectionStrings["XDSNigeriaCommercialInfo"].ConnectionString;

private void ClearPaymentSession(string paymentInitiatorId = "")
{
    if (!string.IsNullOrEmpty(paymentInitiatorId))
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(conStr))
            using (SqlCommand updateCmd = new SqlCommand(
                "UPDATE ReportSubscription SET subscriptionProcessCompleted = 1 WHERE ID = @id", conn))
            {
                updateCmd.Parameters.AddWithValue("@id", paymentInitiatorId);
                conn.Open();
                updateCmd.ExecuteNonQuery();
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("ClearPaymentSession ReportSubscription error: " + ex.Message);
        }

        // ── FIX: ALSO update the payments table so dashboard.aspx.cs sees
        // subscriptionProcessCompleted = 1 and never redirects back here.
        // Previously only ReportSubscription was updated, but dashboard.aspx
        // reads from the payments table — this was the root cause of the loop.
        try
        {
            using (SqlConnection conn = new SqlConnection(conStr))
            using (SqlCommand updatePaymentsCmd = new SqlCommand(
                "UPDATE payments SET subscriptionProcessCompleted = 1 " +
                "WHERE initiator_user_id = @id AND paymentStatus = 'success'", conn))
            {
                updatePaymentsCmd.Parameters.AddWithValue("@id", paymentInitiatorId);
                conn.Open();
                updatePaymentsCmd.ExecuteNonQuery();
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("ClearPaymentSession payments error: " + ex.Message);
        }
    }

    Session.Remove("newpaymentRefID");
    Session.Remove("newRef");
    Session.Remove("interruptAlert");
    Session.Remove("iniPaymentId");
    Session.Remove("trialActivation");
    Session.Remove("dashboardRedirected"); // ── FIX: clear so next genuine incomplete payment still works
}

protected void Page_Load(object sender, EventArgs e)
{
    if (Session["sess_customerID"] == null)
    {
        Response.Redirect("NICO_LoginPage.aspx?Please+sign+in");
        return;
    }

    sess_customerID           = Session["sess_customerID"].ToString();
    sess_BusinessName         = Session["sess_BusinessName"].ToString();
    sess_FirstName            = Session["sess_FirstName"].ToString();
    sess_MiddleName           = Session["sess_MiddleName"].ToString();
    sess_LastName             = Session["sess_LastName"].ToString();
    sess_Email                = Session["sess_Email"].ToString();
    sess_BVN                  = Session["sess_BVN"].ToString();
    sess_AcctInfo             = Session["sess_AcctInfo"].ToString();
    sess_SubscriptionCategory = Session["sess_SubscriptionCategory"].ToString();
    sess_AccountType          = Session["sess_AccountType"].ToString();
    sess_subStatus            = Session["sess_subscriptionStatus"].ToString();
    sess_DateofBirth          = Session["sess_DoB"].ToString();

    if (Session["interruptAlert"] != null)
    {
        lblInterruptMessage.Visible = true;
    }

    // ── FIX: No ?ref= in URL → not a real payment callback, go to dashboard ──
    if (Request.QueryString["ref"] == null)
    {
        Response.Redirect("dashboard.aspx");
        return;
    }

    paymentRef = Request.QueryString["ref"].ToString();

    if (string.IsNullOrEmpty(paymentRef))
    {
        Response.Redirect("dashboard.aspx");
        return;
    }

    // ── FIX: Core fix for re-login loop ──────────────────────────────────────
    // confirmTransactionRef only returns rows when paymentStatus = 'pending'.
    // After a successful payment, updatePayment sets status = 'success'.
    // So on any re-visit (re-login, browser back, history replay), the DB
    // query returns 0 rows and we redirect to dashboard — UNLESS conclude=1
    // is passed, in which case we allow retry lookup (retry=1).
    // The real loop cause: browser stores the confirmpayment URL in history,
    // and after re-login something (dashboard or login page) redirects back.
    // 
    // PERMANENT FIX: Track processed refs in Session with a Set.
    // On first processing, add the ref to Session["processedPaymentRefs"].
    // On any subsequent visit with the same ref, redirect to dashboard immediately
    // BEFORE hitting the DB — this blocks the loop even if DB somehow still
    // shows pending (race condition or retry scenario).
    // This session key survives within a login session but is wiped on
    // Session.Abandon() (logout), which is correct — a fresh login should
    // never replay an old payment confirmation.

    var processedRefs = Session["processedPaymentRefs"] as System.Collections.Generic.HashSet<string>;
    if (processedRefs == null)
    {
        processedRefs = new System.Collections.Generic.HashSet<string>();
        Session["processedPaymentRefs"] = processedRefs;
    }

    // If this ref was already handled in this login session, go to dashboard
    if (processedRefs.Contains(paymentRef))
    {
        Response.Redirect("dashboard.aspx");
        return;
    }

    globalAccessCodes paymentfunctions = new globalAccessCodes();

    int confirmType = 0;
    if (Request.QueryString["conclude"] != null && Request.QueryString["conclude"] == "1")
    {
        confirmType = 1;
        if (Session["interruptAlert"] != null)
        {
            Session["newpaymentRefID"] = Session["newRef"].ToString();
        }
    }

    DataTable paymentDataTable = paymentfunctions.confirmTransactionRef(paymentRef, confirmType);

    if (paymentDataTable.Rows.Count > 0)
    {
        foreach (DataRow userRow in paymentDataTable.Rows)
        {
            string paymentRowID = userRow["ID"].ToString();
            string paymentId    = userRow["payment_id"].ToString();
            iniPaymentId        = userRow["initiator_user_id"].ToString();
            Session["iniPaymentId"] = iniPaymentId;

            int    dbamount = Convert.ToInt32(userRow["amount"]);
            string type     = userRow["subscriptiontype"].ToString();

            globalAccessCodes paymentfunctions1 = new globalAccessCodes();
            DataTable paystackResult = paymentfunctions1.confirmFromPaystack(paymentId);

            if (paystackResult.Rows.Count > 0)
            {
                globalAccessCodes paymentfunctions2 = new globalAccessCodes();

                foreach (DataRow paymentRow in paystackResult.Rows)
                {
                    string transactionStatus = paymentRow["status"].ToString();

                    if (transactionStatus == "success")
                    {
                        string paymentAuthorization = paymentRow["authorization"].ToString();

                        long paymentAmount = 0;
                        long.TryParse(paymentRow["amount"].ToString(), out paymentAmount);

                        long expectedAmountKobo = (long)dbamount * 100;

                        if (paymentAmount < expectedAmountKobo)
                        {
                            paymentfunctions2.updatePayment(paymentRowID, "Amount disparity", paymentAuthorization, iniPaymentId);
                            appendPaymentStatus = "Could not complete. There is disparity between expected amount and amount paid.";
                            ClientScript.RegisterStartupScript(this.GetType(), "publicModal", "publicModal()", true);
                        }
                        else
                        {
                            paymentfunctions2.updatePayment(paymentRowID, "success", paymentAuthorization, iniPaymentId);

                            // ── Mark this ref as processed BEFORE triggering any
                            //    redirect or modal so re-entry is blocked ─────────
                            processedRefs.Add(paymentRef);
                            Session["processedPaymentRefs"] = processedRefs;

                            if (Request.QueryString["trial"] != null && Request.QueryString["trial"] == "1")
                            {
                                Session["trialActivation"] = "1";
                            }

                            if (Session["sess_AccountType"].ToString() == "consumer")
                            {
                                WebAPI();
                            }
                            else if (Session["sess_AccountType"].ToString() == "commercial")
                            {
                                RCNumberVerification();
                            }
                            else
                            {
                                ClearPaymentSession(iniPaymentId);
                                appendPaymentStatus     = "Payment successful";
                                Session["getUserID"]    = iniPaymentId;
                                Session["paymentRefID"] = paymentRef;
                                ClientScript.RegisterStartupScript(this.GetType(), "successRedirectReport", "successRedirectReport()", true);
                            }
                        }
                    }
                    else
                    {
                        paymentfunctions2.updatePayment(paymentRowID, "failed", "", iniPaymentId);
                        appendPaymentStatus = "Payment failed. Please try again.";
                        ClientScript.RegisterStartupScript(this.GetType(), "publicModal", "publicModal()", true);
                    }
                }
            }
            else
            {
                // Paystack returned no data — log and show support message
                try
                {
                    using (SqlConnection connLog = new SqlConnection(conStr))
                    using (SqlCommand cmdLog = new SqlCommand(
                        "UPDATE payments SET paystack_ref = @ref, status = 'unconfirmed' WHERE ID = @rowID", connLog))
                    {
                        cmdLog.Parameters.AddWithValue("@ref",   paymentRef);
                        cmdLog.Parameters.AddWithValue("@rowID", paymentRowID);
                        connLog.Open();
                        cmdLog.ExecuteNonQuery();
                    }
                }
                catch (Exception logEx)
                {
                    try
                    {
                        using (SqlConnection connLog2 = new SqlConnection(conStr))
                        using (SqlCommand cmdLog2 = new SqlCommand(
                            "INSERT INTO paymentConfirmationErrors (paymentRowID, paystackRef, customerID, errorDate) " +
                            "VALUES (@rowID, @ref, @custID, @now)", connLog2))
                        {
                            cmdLog2.Parameters.AddWithValue("@rowID",  paymentRowID);
                            cmdLog2.Parameters.AddWithValue("@ref",    paymentRef);
                            cmdLog2.Parameters.AddWithValue("@custID", sess_customerID);
                            cmdLog2.Parameters.AddWithValue("@now",    DateTime.Now);
                            connLog2.Open();
                            cmdLog2.ExecuteNonQuery();
                        }
                    }
                    catch (Exception logEx2)
                    {
                        System.Diagnostics.Debug.WriteLine("Failed to log unconfirmed ref: " + logEx2.Message);
                    }
                }

                appendPaymentStatus = "Unable to confirm your payment at this time. If you were charged, please contact support with your reference: " + paymentRef;
                OTPMessage          = "Reference: " + paymentRef;
                ClientScript.RegisterStartupScript(this.GetType(), "publicModal", "publicModal()", true);
            }
        }
    }
    else
    {
        // ── FIX: 0 rows = payment already processed (status != 'pending') ────
        // This is the normal path after a successful payment on any re-visit.
        // Clear ALL payment-related session keys and redirect to dashboard.
        // This fires on: browser back button, re-login, any stale URL replay.
        Session.Remove("getUserID");
        Session.Remove("paymentRefID");
        Session.Remove("newpaymentRefID");
        Session.Remove("newRef");
        Session.Remove("interruptAlert");
        Session.Remove("iniPaymentId");
        Session.Remove("trialActivation");
        Response.Redirect("dashboard.aspx");
        return;
    }
}
    public void goHome(object sender, EventArgs e)
    {
        Response.Redirect("dashboard.aspx");
    }

    public string nullData(string date)
    {
        date = date.Replace("/", "");
        date = date.ToString().Replace(" ", "");
        date = date.ToString().Replace(":", "");
        date = date.ToString().Replace("PM", "");
        date = date.ToString().Replace("AM", "");
        return date;
    }

    int code;

    public void RCNumberVerification()
    {
        // Get RC Number from DB
        string userRCNumber = "";
        using (SqlConnection con = new SqlConnection(conStr))
        using (SqlCommand cmddd = new SqlCommand(
            "SELECT AcctInfo FROM ReportSubscription WHERE ID=@userID", con))
        {
            cmddd.CommandType = CommandType.Text;
            cmddd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
            con.Open();
            using (SqlDataReader sdrr = cmddd.ExecuteReader())
            {
                if (sdrr.Read())
                    userRCNumber = sdrr["AcctInfo"].ToString();
            }
            con.Close();
        }
        Session["getUserRCNumber"] = userRCNumber;

        // FIX: Use a fresh local DataSet — never reuse class-level ds1 across calls
        DataSet dsRC = new DataSet();

        using (SqlConnection con = new SqlConnection(conString))
        {
            SqlCommand cmdd = new SqlCommand(@"SELECT TOP (1) 
  BusinessRegistrationNumber
  , aa.CommercialID
  , [BusinessName]
  , [DateOfIncorporation]
  , [PreviousRegistrationNumber]
  , [TaxIdentificationNumber]
  , [CustomerID]
  , b.CommercialTelephone
  , c.CommercialEmail
FROM [XDSNigeriaCommercial].[dbo].[Commercial] aa
INNER JOIN [XDSNigeriaCommercial].[dbo].[CommercialTelephone] b ON aa.CommercialID = b.CommercialID
INNER JOIN [XDSNigeriaCommercial].[dbo].[CommercialEMail] c    ON c.CommercialID  = aa.CommercialID
WHERE aa.BusinessRegistrationNumber = @RegNum", con);

            cmdd.Parameters.AddWithValue("@RegNum", userRCNumber);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(dsRC);
            con.Open();

            if (dsRC != null && dsRC.Tables.Count > 0 && dsRC.Tables[0].Rows.Count > 0)
            {
                string Phone = dsRC.Tables[0].Rows[0]["CommercialTelephone"].ToString();
                string Email = dsRC.Tables[0].Rows[0]["CommercialEMail"].ToString();
                Session["phone"] = Phone;
                Session["Email"] = Email;

                if (Phone == "" && Email == "")
                {
                    ClearPaymentSession(iniPaymentId);
                    ClientScript.RegisterStartupScript(this.GetType(), "RcnumberFeedbackInfoModal", "RcnumberFeedbackInfoModal()", true);
                }
                else
                {
                    ClearPaymentSession(iniPaymentId);
                    appendPaymentStatus = "Payment successful";
                    var data = new string[] { Phone };
                    foreach (var s in data)
                    {
                        OTPMessage = "A 6-digit OTP verification code was sent to "
                            + Regex.Replace(s, @"\d(?!\d{9,10}$)(?!\d{0,1}$)", "*")
                            + " via SMS:";
                    }
                    Response.Write("<script>let countdownTimer = 1;</script>");
                    Session["getUserID"]    = iniPaymentId;
                    Session["paymentRefID"] = paymentRef;
                    ClientScript.RegisterStartupScript(this.GetType(), "success", "success()", true);
                }
            }
            else
            {
                // RC Number not found — payment still successful, redirect to Generate Report
                ClearPaymentSession(iniPaymentId);
                appendPaymentStatus     = "Payment successful";
                Session["getUserID"]    = iniPaymentId;
                Session["paymentRefID"] = paymentRef;
                ClientScript.RegisterStartupScript(this.GetType(), "successRedirectReport", "successRedirectReport()", true);
            }
        }
    }


    public void WebAPI()
    {
        firstName = Session["sess_FirstName"].ToString();
        lastName  = Session["sess_LastName"].ToString();
        myBVN     = Session["sess_BVN"].ToString();

        // Get BVN from DB
        string userBVN = "";
        using (SqlConnection con = new SqlConnection(conStr))
        using (SqlCommand cmddd = new SqlCommand(
            "SELECT BVN FROM ReportSubscription WHERE ID=@userID", con))
        {
            cmddd.CommandType = CommandType.Text;
            cmddd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
            con.Open();
            using (SqlDataReader sdrr = cmddd.ExecuteReader())
            {
                if (sdrr.Read())
                    userBVN = sdrr["BVN"].ToString();
            }
            con.Close();
        }
        Session["getUserBVN"] = userBVN;

        try
        {
            // FIX: Use a fresh local DataSet — never reuse class-level ds1 across calls
            DataSet dsBVN = new DataSet();

            using (SqlConnection con = new SqlConnection(conString))
            {
                SqlCommand cmdd = new SqlCommand(@"SELECT TOP (1) 
  IdentificationNumber
  , aa.ConsumerId
  , TelephoneNumber
  , c.Email
  , d.Surname
  , d.FirstName
  , d.BirthDate
FROM [XDSNigeriaConsumer].[dbo].[ConsumerNumber] aa
INNER JOIN [XDSNigeriaConsumer].[dbo].[ConsumerTelephone] b ON aa.ConsumerId = b.ConsumerID
INNER JOIN [XDSNigeriaConsumer].[dbo].[ConsumerEMail]     c ON c.ConsumerID  = aa.ConsumerId
INNER JOIN [XDSNigeriaConsumer].[dbo].[ConsumerName]      d ON d.consumerID  = aa.consumerId
WHERE aa.IdentificationNumber = @RegNum", con);

                cmdd.Parameters.AddWithValue("@RegNum", userBVN);
                SqlDataAdapter daa = new SqlDataAdapter(cmdd);
                daa.Fill(dsBVN);
                con.Open();

                if (dsBVN != null && dsBVN.Tables.Count > 0 && dsBVN.Tables[0].Rows.Count > 0)
                {
                    string oPhone = dsBVN.Tables[0].Rows[0]["TelephoneNumber"].ToString();
                    string oEmail = dsBVN.Tables[0].Rows[0]["Email"].ToString();
                    string oBVN   = dsBVN.Tables[0].Rows[0]["IdentificationNumber"].ToString();
                    string ofName = dsBVN.Tables[0].Rows[0]["FirstName"].ToString();
                    string olName = dsBVN.Tables[0].Rows[0]["Surname"].ToString();
                    string odob   = dsBVN.Tables[0].Rows[0]["BirthDate"].ToString();
                    Session["phone"] = oPhone;

                    // Save BVN verification info
                    using (SqlConnection conn = new SqlConnection(conStr))
                    using (SqlCommand cmdIns = new SqlCommand(
                        "INSERT INTO bvnAPIVerificationInformation " +
                        "VALUES(@subscriberID, @bvnStatus, @first_name, @last_name, @dob, @phone, @bvn)", conn))
                    {
                        cmdIns.Parameters.AddWithValue("@subscriberID", iniPaymentId);
                        cmdIns.Parameters.AddWithValue("@bvnStatus",    "true");
                        cmdIns.Parameters.AddWithValue("@first_name",   ofName);
                        cmdIns.Parameters.AddWithValue("@last_name",    olName);
                        cmdIns.Parameters.AddWithValue("@dob",          odob);
                        cmdIns.Parameters.AddWithValue("@phone",        oPhone);
                        cmdIns.Parameters.AddWithValue("@bvn",          oBVN);
                        conn.Open();
                        cmdIns.ExecuteNonQuery();
                    }

                    // Check DOB match — safely handle empty or malformed date from DB
                    bool dobMatch = false;
                    DateTime parsedDob;
                    if (!string.IsNullOrWhiteSpace(odob) && DateTime.TryParse(odob, out parsedDob))
                    {
                        dobMatch = String.Equals(
                            parsedDob.ToString("yyyy-MM-dd"),
                            Session["sess_DoB"].ToString()
                        );
                    }

                    // Check name match
                    bool nameMatch = (
                        (String.Equals(ofName.ToLower(), firstName.ToLower()) || String.Equals(ofName.ToLower(), lastName.ToLower())) &&
                        (String.Equals(olName.ToLower(), firstName.ToLower()) || String.Equals(olName.ToLower(), lastName.ToLower()))
                    );

                    if (dobMatch && nameMatch)
                    {
                        // Full match — proceed with OTP
                        if (oPhone == "" && oEmail == "")
                        {
                            ClearPaymentSession(iniPaymentId);
                            ClientScript.RegisterStartupScript(this.GetType(), "RcnumberFeedbackInfoModal", "RcnumberFeedbackInfoModal()", true);
                        }
                        else
                        {
                            ClearPaymentSession(iniPaymentId);
                            appendPaymentStatus = "Payment successful";
                            var data = new string[] { oPhone };
                            foreach (var s in data)
                            {
                                OTPMessage = "A 6-digit OTP verification code was sent to "
                                    + Regex.Replace(s, @"\d(?!\d{9,10}$)(?!\d{0,1}$)", "*")
                                    + " via SMS:";
                            }
                            Response.Write("<script>let countdownTimer = 1;</script>");
                            Session["getUserID"]    = iniPaymentId;
                            Session["paymentRefID"] = paymentRef;
                            ClientScript.RegisterStartupScript(this.GetType(), "success", "success()", true);
                        }
                    }
                    else
                    {
                        // DOB or name mismatch — payment still successful, redirect to Generate Report
                        ClearPaymentSession(iniPaymentId);
                        appendPaymentStatus     = "Payment successful";
                        Session["getUserID"]    = iniPaymentId;
                        Session["paymentRefID"] = paymentRef;
                        ClientScript.RegisterStartupScript(this.GetType(), "successRedirectReport", "successRedirectReport()", true);
                    }
                }
                else
                {
                    // BVN not found — payment still successful, redirect to Generate Report
                    ClearPaymentSession(iniPaymentId);
                    appendPaymentStatus     = "Payment successful";
                    Session["getUserID"]    = iniPaymentId;
                    Session["paymentRefID"] = paymentRef;
                    ClientScript.RegisterStartupScript(this.GetType(), "successRedirectReport", "successRedirectReport()", true);
                }
            }
        }
        catch (WebException webEx)
        {
            HttpWebResponse res = webEx.Response as HttpWebResponse;
            if (res != null)
            {
                getCode = (int)res.StatusCode;
                if (getCode != 200)
                {
                    try
                    {
                        using (SqlConnection conn = new SqlConnection(conStr))
                        using (SqlCommand cmdErr = new SqlCommand(
                            "UPDATE ReportSubscription SET verificationStatus=@status WHERE ID=@id", conn))
                        {
                            cmdErr.Parameters.AddWithValue("@status", 2);
                            cmdErr.Parameters.AddWithValue("@id",     iniPaymentId);
                            conn.Open();
                            cmdErr.ExecuteNonQuery();
                        }
                    }
                    catch (Exception innerEx)
                    {
                        System.Diagnostics.Debug.WriteLine("WebAPI status update error: " + innerEx.Message);
                    }
                }
            }
            // On API error — payment still successful, redirect to Generate Report
            ClearPaymentSession(iniPaymentId);
            appendPaymentStatus     = "Payment successful";
            Session["getUserID"]    = iniPaymentId;
            Session["paymentRefID"] = paymentRef;
            ClientScript.RegisterStartupScript(this.GetType(), "successRedirectReport", "successRedirectReport()", true);
        }
        catch (Exception generalEx)
        {
            System.Diagnostics.Debug.WriteLine("WebAPI general error: " + generalEx.Message);
            // On any unexpected error — payment still successful, redirect to Generate Report
            ClearPaymentSession(iniPaymentId);
            appendPaymentStatus     = "Payment successful";
            Session["getUserID"]    = iniPaymentId;
            Session["paymentRefID"] = paymentRef;
            ClientScript.RegisterStartupScript(this.GetType(), "successRedirectReport", "successRedirectReport()", true);
        }
    }

    int getCode;

    [System.Web.Services.WebMethod]
    public static String UpdateJavaRecord(string firstname, string lastname)
    {
        var    GetDataHandler = new _Payment();
        string feedback       = GetDataHandler.UpdateRecord(firstname, lastname);
        return feedback;
    }

    int            attempts;
    SqlDataAdapter adp = new SqlDataAdapter();

    // FIX: Removed class-level DataSets ds, ds1, ds2 to prevent stale data
    // across method calls. All DataSets are now declared locally per method.
    string strquery;
    int    bvnCount, dobCount, nameCount, RcNumberCount;

    public string UpdateRecord(string firstname, string lastname)
    {
        if (Session["iniPaymentId"] == null)
            return @"{""error"":""1"", ""message"":""Your payment process has timed out. Kindly login to continue the payment process""}";

        string iniPaymentId = Session["iniPaymentId"].ToString();
        string myPhone      = Session["phone"] != null ? Session["phone"].ToString() : "";

        if (firstname == "" || lastname == "")
            return @"{""error"":""1"", ""message"":""First name and last name cannot be empty""}";

        using (SqlConnection con = new SqlConnection(conStr))
        {
            DataSet dsSettings = new DataSet();
            SqlCommand cmdd = new SqlCommand("SELECT nameCount FROM Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(dsSettings);
            if (dsSettings != null && dsSettings.Tables.Count > 0 && dsSettings.Tables[0].Rows.Count > 0)
                nameCount = Convert.ToInt32(dsSettings.Tables[0].Rows[0]["nameCount"].ToString());
        }

        attempts = (Convert.ToInt32(ViewState["attempts"]));

        using (SqlConnection con = new SqlConnection(conStr))
        {
            DataSet dsSub   = new DataSet();
            SqlCommand cmd  = new SqlCommand("SELECT * FROM ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", iniPaymentId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dsSub);

            if (dsSub != null && dsSub.Tables.Count > 0 && dsSub.Tables[0].Rows.Count > 0)
            {
                string nullAttempts = dsSub.Tables[0].Rows[0]["attemptcount"].ToString();
                if (nullAttempts == "") nullAttempts = "0";
                attempts = Convert.ToInt32(nullAttempts);

                if (attempts == nameCount)
                    return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";

                using (SqlCommand cmdd = new SqlCommand(
                    "SELECT first_name, last_name FROM bvnAPIVerificationInformation WHERE subscriberID = @id", con))
                {
                    cmdd.CommandType = CommandType.Text;
                    cmdd.Parameters.AddWithValue("@id", iniPaymentId);
                    con.Open();
                    using (SqlDataReader sdr = cmdd.ExecuteReader())
                    {
                        if (sdr.Read())
                        {
                            getFname = sdr["first_name"].ToString();
                            getLname = sdr["last_name"].ToString();
                        }
                    }
                    con.Close();
                }

                bool nameMatch = (
                    (String.Equals(getFname.ToLower(), firstname.ToLower()) || String.Equals(getFname.ToLower(), lastname.ToLower())) &&
                    (String.Equals(getLname.ToLower(), firstname.ToLower()) || String.Equals(getLname.ToLower(), lastname.ToLower()))
                );

                if (nameMatch)
                {
                    using (SqlConnection conn = new SqlConnection(conStr))
                    {
                        try
                        {
                            cmd = new SqlCommand(
                                "UPDATE ReportSubscription SET attemptCount=0, subscriptionProcessCompleted=1, " +
                                "Firstname=@fName, LastName=@lName WHERE ID=@userID", conn);
                            cmd.Parameters.AddWithValue("@fName",  getFname);
                            cmd.Parameters.AddWithValue("@lName",  getLname);
                            cmd.Parameters.AddWithValue("@userID", iniPaymentId);
                            conn.Open();
                            cmd.ExecuteNonQuery();

                            var data = new string[] { myPhone };
                            foreach (var s in data)
                            {
                                OTPMessage = "<br>A 6-digit OTP verification code was sent to "
                                    + Regex.Replace(s, @"\d(?!\d{9,10}$)(?!\d{0,1}$)", "*")
                                    + " via SMS:";
                            }
                            Session["getUserID"]    = iniPaymentId;
                            Session["paymentRefID"] = paymentRef;
                            ClearPaymentSession(iniPaymentId);
                            return @"{""error"":""0"", ""success"":""1"", ""message"":""Updated Successfully. " + OTPMessage + @""", ""redirect"":""otp""}";
                        }
                        catch (Exception ex)
                        {
                            System.Diagnostics.Debug.WriteLine("UpdateRecord error: " + ex.Message);
                        }
                        finally
                        {
                            cmd.Dispose();
                            conn.Close();
                        }
                    }
                }
                else
                {
                    attempts += 1;
                    ViewState["attempts"] = attempts;

                    using (SqlConnection cn = new SqlConnection(conStr))
                    using (SqlCommand cmd2 = new SqlCommand(
                        "UPDATE ReportSubscription SET attemptcount = @attempts WHERE ID = @id", cn))
                    {
                        cmd2.Parameters.AddWithValue("@attempts", attempts);
                        cmd2.Parameters.AddWithValue("@id",       iniPaymentId);
                        cn.Open();
                        cmd2.ExecuteNonQuery();
                    }

                    if (attempts == nameCount)
                    {
                        SendEmail("NameEmailTemp.html", "Customer Name Verification Process");
                        return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";
                    }
                    else
                    {
                        return @"{""error"":""1"", ""message"":""Supplied name does not match the BVN information. You have "
                            + attempts + @" failed update attempt(s). Your account will be locked after "
                            + nameCount + @" failed update attempts.""}";
                    }
                }
            }
        }

        return @"{""error"":""1"", ""message"":""Critical error""}";
    }


    [System.Web.Services.WebMethod]
    public static String UpdateDOBRecord(string Birthdate)
    {
        var    GetDataHandler = new _Payment();
        string feedback       = GetDataHandler.UpdateDateOfBirthRecord(Birthdate);
        return feedback;
    }

    public string UpdateDateOfBirthRecord(string Birthdate)
    {
        if (Session["iniPaymentId"] == null)
            return @"{""error"":""1"", ""message"":""Your payment process has timed out. Kindly login to continue the payment process""}";

        string iniPaymentId = Session["iniPaymentId"].ToString();
        string myPhone = Session["phone"] != null ? Session["phone"].ToString() : "";
        string mylastName, myfirstName, myofName = "", myolName = "", myNewPhone = "";

        if (Birthdate == "")
            return @"{""error"":""1"", ""message"":""Birthday must be supplied""}";

        using (SqlConnection con = new SqlConnection(conStr))
        {
            DataSet dsSettings = new DataSet();
            SqlCommand cmdd = new SqlCommand("SELECT dobCount FROM Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            new SqlDataAdapter(cmdd).Fill(dsSettings);
            if (dsSettings != null && dsSettings.Tables.Count > 0 && dsSettings.Tables[0].Rows.Count > 0)
                dobCount = Convert.ToInt32(dsSettings.Tables[0].Rows[0]["dobCount"].ToString());
        }

        attempts = Convert.ToInt32(ViewState["attempts"]);

        using (SqlConnection con = new SqlConnection(conStr))
        {
            DataSet dsSub = new DataSet();
            SqlCommand cmd = new SqlCommand("SELECT * FROM ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", iniPaymentId);
            new SqlDataAdapter(cmd).Fill(dsSub);

            if (dsSub != null && dsSub.Tables.Count > 0 && dsSub.Tables[0].Rows.Count > 0)
            {
                string nullAttempts = dsSub.Tables[0].Rows[0]["attemptcount"].ToString();
                if (nullAttempts == "") nullAttempts = "0";
                attempts = Convert.ToInt32(nullAttempts);

                if (attempts == dobCount)
                    return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";

                using (SqlCommand cmdd = new SqlCommand(
                    "SELECT dob, first_name, last_name, phone FROM bvnAPIVerificationInformation WHERE subscriberID = @id", con))
                {
                    cmdd.CommandType = CommandType.Text;
                    cmdd.Parameters.AddWithValue("@id", iniPaymentId);
                    con.Open();
                    using (SqlDataReader sdr = cmdd.ExecuteReader())
                    {
                        if (sdr.Read())
                        {
                            getDOB     = sdr["dob"].ToString();
                            myofName   = sdr["first_name"].ToString();
                            myolName   = sdr["last_name"].ToString();
                            myNewPhone = sdr["phone"].ToString();
                        }
                    }
                    con.Close();
                }

                bool dobMatches = false;
                try
                {
                    dobMatches = String.Equals(
                        Convert.ToDateTime(getDOB).ToString("yyyy-MM-dd"),
                        Convert.ToDateTime(Birthdate).ToString("yyyy-MM-dd")
                    );
                }
                catch { dobMatches = false; }

                if (dobMatches)
                {
                    using (SqlConnection conn = new SqlConnection(conStr))
                    {
                        cmd = new SqlCommand(
                            "UPDATE ReportSubscription SET attemptCount=0, subscriptionProcessCompleted=1, DOB=@BirthDate WHERE ID=@userID", conn);
                        cmd.Parameters.AddWithValue("@BirthDate", Convert.ToDateTime(getDOB).ToString("yyyy-MM-dd"));
                        cmd.Parameters.AddWithValue("@userID",    iniPaymentId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }

                    // Re-open connection for name check
                    using (SqlConnection con2 = new SqlConnection(conStr))
                    {
                        DataSet dsName = new DataSet();
                        SqlCommand cmdName = new SqlCommand(
                            "SELECT FirstName, LastName FROM ReportSubscription WHERE ID = @id", con2);
                        cmdName.Parameters.AddWithValue("@id", iniPaymentId);
                        new SqlDataAdapter(cmdName).Fill(dsName);

                        myfirstName = "";
                        mylastName  = "";
                        if (dsName.Tables.Count > 0 && dsName.Tables[0].Rows.Count > 0)
                        {
                            myfirstName = dsName.Tables[0].Rows[0]["FirstName"].ToString();
                            mylastName  = dsName.Tables[0].Rows[0]["LastName"].ToString();
                        }
                    }

                    bool nameMatch = (
                        (String.Equals(myofName.ToLower(), myfirstName.ToLower()) || String.Equals(myofName.ToLower(), mylastName.ToLower())) &&
                        (String.Equals(myolName.ToLower(), myfirstName.ToLower()) || String.Equals(myolName.ToLower(), mylastName.ToLower()))
                    );

                    if (nameMatch)
                    {
                        appendPaymentStatus = "Payment successful";
                        OTPMessage = "A 6-digit OTP verification code was sent to "
                            + Regex.Replace(myNewPhone, @"\d(?!\d{9,10}$)(?!\d{0,1}$)", "*")
                            + " via SMS:";
                        Session["getUserID"]    = iniPaymentId;
                        Session["paymentRefID"] = paymentRef;
                        ClearPaymentSession(iniPaymentId);
                        return @"{""error"":""0"", ""success"":""1"", ""message"":""Updated Successfully. " + OTPMessage + @""", ""redirect"":""otp""}";
                    }
                    else
                    {
                        // Name mismatch after DOB confirmed — redirect to Generate Report
                        ClearPaymentSession(iniPaymentId);
                        return @"{""error"":""0"", ""success"":""1"", ""message"":""Payment successful"", ""redirect"":""report""}";
                    }
                }
                else
                {
                    attempts += 1;
                    ViewState["attempts"] = attempts;

                    using (SqlConnection cn = new SqlConnection(conStr))
                    using (SqlCommand cmd2 = new SqlCommand(
                        "UPDATE ReportSubscription SET attemptcount = @attempts WHERE ID = @id", cn))
                    {
                        cmd2.Parameters.AddWithValue("@attempts", attempts);
                        cmd2.Parameters.AddWithValue("@id",       iniPaymentId);
                        cn.Open();
                        cmd2.ExecuteNonQuery();
                    }

                    if (attempts == dobCount)
                    {
                        SendEmail("DobEmailTemp.html", "DOB Verification Process");
                        return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";
                    }
                    else
                    {
                        return @"{""error"":""1"", ""message"":""Supplied Date of Birth does not match the BVN Date of Birth. You have "
                            + attempts + @" failed update attempt(s). Your account will be locked after "
                            + dobCount + @" failed update attempts.""}";
                    }
                }
            }
        }

        return @"{""error"":""1"", ""message"":""Critical error""}";
    }

    string myGetPhone, myGetEmail, myGetRCNumber;

    [System.Web.Services.WebMethod]
    public static String UpdateRCRecord(string myRCNumber)
    {
        var    GetDataHandler = new _Payment();
        string feedback       = GetDataHandler.UpdateRCNumberRecord(myRCNumber);
        return feedback;
    }

    public string UpdateRCNumberRecord(string myRCNumber)
    {
        if (Session["iniPaymentId"] == null)
            return @"{""error"":""1"", ""message"":""Your payment process has timed out. Kindly login to continue the payment process""}";

        string iniPaymentId = Session["iniPaymentId"].ToString();

        if (string.IsNullOrEmpty(myRCNumber))
            return @"{""error"":""1"", ""message"":""RCNumber must be supplied""}";

        using (SqlConnection con = new SqlConnection(conStr))
        {
            DataSet dsSettings = new DataSet();
            SqlCommand cmdd = new SqlCommand("SELECT RCNumberCount FROM Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            new SqlDataAdapter(cmdd).Fill(dsSettings);
            if (dsSettings != null && dsSettings.Tables.Count > 0 && dsSettings.Tables[0].Rows.Count > 0)
                RcNumberCount = Convert.ToInt32(dsSettings.Tables[0].Rows[0]["RCNumberCount"].ToString());
        }

        attempts = Convert.ToInt32(ViewState["attempts"]);

        using (SqlConnection con = new SqlConnection(conStr))
        {
            DataSet dsSub = new DataSet();
            SqlCommand cmd = new SqlCommand("SELECT * FROM ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", iniPaymentId);
            new SqlDataAdapter(cmd).Fill(dsSub);

            con.Open();

            if (dsSub != null && dsSub.Tables.Count > 0 && dsSub.Tables[0].Rows.Count > 0)
            {
                string nullAttempts = dsSub.Tables[0].Rows[0]["attemptcount"].ToString();
                if (nullAttempts == "") nullAttempts = "0";
                attempts = Convert.ToInt32(nullAttempts);

                if (attempts == RcNumberCount)
                    return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";

                DataSet dsRC2 = new DataSet();
                using (SqlConnection conn = new SqlConnection(conString))
                {
                    SqlCommand cmndd = new SqlCommand(@"SELECT TOP (1) 
  BusinessRegistrationNumber
  , aa.CommercialID
  , [BusinessName]
  , b.CommercialTelephone
  , c.CommercialEmail
FROM [XDSNigeriaCommercial].[dbo].[Commercial] aa
INNER JOIN [XDSNigeriaCommercial].[dbo].[CommercialTelephone] b ON aa.CommercialID = b.CommercialID
INNER JOIN [XDSNigeriaCommercial].[dbo].[CommercialEMail]     c ON c.CommercialID  = aa.CommercialID
WHERE aa.BusinessRegistrationNumber = @RegNum", conn);
                    cmndd.Parameters.AddWithValue("@RegNum", myRCNumber);
                    new SqlDataAdapter(cmndd).Fill(dsRC2);

                    conn.Open();
                    if (dsRC2 != null && dsRC2.Tables.Count > 0 && dsRC2.Tables[0].Rows.Count > 0)
                    {
                        myGetPhone    = dsRC2.Tables[0].Rows[0]["CommercialTelephone"].ToString();
                        myGetEmail    = dsRC2.Tables[0].Rows[0]["CommercialEMail"].ToString();
                        myGetRCNumber = dsRC2.Tables[0].Rows[0]["BusinessRegistrationNumber"].ToString();
                        Session["phone"] = myGetPhone;
                        Session["Email"] = myGetEmail;
                    }
                }

                if (myGetRCNumber == myRCNumber)
                {
                    using (SqlCommand cmdUpd = new SqlCommand(
                        "UPDATE ReportSubscription SET attemptCount=0, subscriptionProcessCompleted=1, AcctInfo=@Acct WHERE ID=@userID", con))
                    {
                        cmdUpd.Parameters.AddWithValue("@Acct",   myRCNumber);
                        cmdUpd.Parameters.AddWithValue("@userID", iniPaymentId);
                        cmdUpd.ExecuteNonQuery();
                    }

                    if (myGetPhone == "" && myGetEmail == "")
                    {
                        ClearPaymentSession(iniPaymentId);
                        return @"{""error"":""3"", ""message"":""No OTP Verification Parameter""}";
                    }
                    else
                    {
                        appendPaymentStatus = "Payment successful";
                        OTPMessage = "A 6-digit OTP verification code was sent to "
                            + Regex.Replace(myGetPhone, @"\d(?!\d{9,10}$)(?!\d{0,1}$)", "*")
                            + " via SMS:";
                        Session["getUserID"]    = iniPaymentId;
                        Session["paymentRefID"] = paymentRef;
                        ClearPaymentSession(iniPaymentId);
                        return @"{""error"":""0"", ""success"":""1"", ""message"":""Updated Successfully. " + OTPMessage + @""", ""redirect"":""otp""}";
                    }
                }
                else
                {
                    attempts += 1;
                    ViewState["attempts"] = attempts;

                    using (SqlCommand cmd2 = new SqlCommand(
                        "UPDATE ReportSubscription SET attemptcount = @attempts WHERE ID = @id", con))
                    {
                        cmd2.Parameters.AddWithValue("@attempts", attempts);
                        cmd2.Parameters.AddWithValue("@id",       iniPaymentId);
                        cmd2.ExecuteNonQuery();
                    }

                    if (attempts == RcNumberCount)
                        return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";
                    else
                        return @"{""error"":""1"", ""message"":""Supplied RCNumber is incorrect. You have "
                            + attempts + @" failed update attempt(s). Your account will be locked after "
                            + RcNumberCount + @" failed update attempts.""}";
                }
            }
        }

        return @"{""error"":""1"", ""message"":""Critical error""}";
    }


    [System.Web.Services.WebMethod]
    public static String UpdateBVNRecord(string BVN)
    {
        var    GetDataHandler = new _Payment();
        string feedback       = GetDataHandler.UpdateMyBVNRecord(BVN);
        return feedback;
    }

    public string UpdateMyBVNRecord(string BVN)
    {
        if (Session["iniPaymentId"] == null)
            return @"{""error"":""1"", ""message"":""Your payment process has timed out. Kindly login to continue the payment process""}";

        string iniPaymentId = Session["iniPaymentId"].ToString();

        if (string.IsNullOrEmpty(BVN))
            return @"{""error"":""1"", ""message"":""BVN must be supplied""}";

        myBVN = BVN;

        using (SqlConnection con = new SqlConnection(conStr))
        {
            DataSet dsSettings = new DataSet();
            SqlCommand cmdd = new SqlCommand("SELECT bvnCount FROM Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            new SqlDataAdapter(cmdd).Fill(dsSettings);
            if (dsSettings != null && dsSettings.Tables.Count > 0 && dsSettings.Tables[0].Rows.Count > 0)
                bvnCount = Convert.ToInt32(dsSettings.Tables[0].Rows[0]["bvnCount"].ToString());
        }

        attempts = Convert.ToInt32(ViewState["attempts"]);

        using (SqlConnection con1 = new SqlConnection(conStr))
        {
            DataSet dsSub = new DataSet();
            SqlCommand cmd1 = new SqlCommand("SELECT * FROM ReportSubscription WHERE ID=@userID", con1);
            cmd1.Parameters.AddWithValue("@userID", iniPaymentId);
            new SqlDataAdapter(cmd1).Fill(dsSub);

            if (dsSub.Tables.Count > 0 && dsSub.Tables[0].Rows.Count > 0)
            {
                string nullAttempts = dsSub.Tables[0].Rows[0]["attemptcount"].ToString();
                if (nullAttempts == "") nullAttempts = "0";
                attempts = Convert.ToInt32(nullAttempts);

                if (attempts == bvnCount)
                    return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";

                firstName = Session["sess_FirstName"].ToString();
                lastName  = Session["sess_LastName"].ToString();

                using (SqlConnection con2 = new SqlConnection(conString))
                {
                    // FIX: Parameterized query to prevent SQL injection on BVN field
                    using (SqlCommand cmdd = new SqlCommand(@"SELECT TOP (1) 
  IdentificationNumber
  , aa.ConsumerId
  , TelephoneNumber
  , c.Email
  , d.Surname
  , d.FirstName
  , d.BirthDate
FROM [XDSNigeriaConsumer].[dbo].[ConsumerNumber] aa
INNER JOIN [XDSNigeriaConsumer].[dbo].[ConsumerTelephone] b ON aa.ConsumerId = b.ConsumerID
INNER JOIN [XDSNigeriaConsumer].[dbo].[ConsumerEMail]     c ON c.ConsumerID  = aa.ConsumerId
INNER JOIN [XDSNigeriaConsumer].[dbo].[ConsumerName]      d ON d.consumerID  = aa.consumerId
WHERE aa.IdentificationNumber = @bvn", con2))
                    {
                        cmdd.Parameters.AddWithValue("@bvn", BVN);
                        con2.Open();
                        using (SqlDataReader sdrr = cmdd.ExecuteReader())
                        {
                            if (sdrr.Read())
                            {
                                oPhone = sdrr["TelephoneNumber"].ToString();
                                oEmail = sdrr["Email"].ToString();
                                oBVN   = sdrr["IdentificationNumber"].ToString();
                                ofName = sdrr["FirstName"].ToString();
                                olName = sdrr["Surname"].ToString();
                                odob   = sdrr["BirthDate"].ToString();
                                Session["phone"] = oPhone;

                                // Update BVN in ReportSubscription
                                using (SqlConnection conn = new SqlConnection(conStr))
                                using (SqlCommand cmdBvn = new SqlCommand(
                                    "UPDATE ReportSubscription SET attemptCount=0, subscriptionProcessCompleted=1, BVN=@myBVN WHERE ID=@id", conn))
                                {
                                    cmdBvn.Parameters.AddWithValue("@myBVN", myBVN);
                                    cmdBvn.Parameters.AddWithValue("@id",    iniPaymentId);
                                    conn.Open();
                                    cmdBvn.ExecuteNonQuery();
                                }

                                // Insert BVN verification record
                                using (SqlConnection conn = new SqlConnection(conStr))
                                using (SqlCommand cmdIns = new SqlCommand(
                                    "INSERT INTO bvnAPIVerificationInformation " +
                                    "VALUES(@subscriberID, @bvnStatus, @first_name, @last_name, @dob, @phone, @bvn)", conn))
                                {
                                    cmdIns.Parameters.AddWithValue("@subscriberID", iniPaymentId);
                                    cmdIns.Parameters.AddWithValue("@bvnStatus",    "true");
                                    cmdIns.Parameters.AddWithValue("@first_name",   ofName);
                                    cmdIns.Parameters.AddWithValue("@last_name",    olName);
                                    cmdIns.Parameters.AddWithValue("@dob",          odob);
                                    cmdIns.Parameters.AddWithValue("@phone",        oPhone);
                                    cmdIns.Parameters.AddWithValue("@bvn",          oBVN);
                                    conn.Open();
                                    cmdIns.ExecuteNonQuery();
                                }

                                bool dobMatch = false;
                                DateTime parsedDob;
                                if (!string.IsNullOrWhiteSpace(odob) && DateTime.TryParse(odob, out parsedDob))
                                {
                                    dobMatch = String.Equals(
                                        parsedDob.ToString("yyyy-MM-dd"),
                                        Session["sess_DoB"].ToString()
                                    );
                                }

                                bool nameMatch = (
                                    (String.Equals(ofName.ToLower(), firstName.ToLower()) || String.Equals(ofName.ToLower(), lastName.ToLower())) &&
                                    (String.Equals(olName.ToLower(), firstName.ToLower()) || String.Equals(olName.ToLower(), lastName.ToLower()))
                                );

                                if (!dobMatch)
                                {
                                    ClearPaymentSession(iniPaymentId);
                                    return @"{""error"":""0"", ""success"":""1"", ""message"":""Payment successful"", ""redirect"":""report""}";
                                }

                                if (nameMatch)
                                {
                                    appendPaymentStatus = "Payment successful";
                                    OTPMessage = "A 6-digit OTP verification code was sent to "
                                        + Regex.Replace(oPhone, @"\d(?!\d{9,10}$)(?!\d{0,1}$)", "*")
                                        + " via SMS:";
                                    Session["getUserID"] = iniPaymentId;
                                    ClearPaymentSession(iniPaymentId);
                                    return @"{""error"":""0"", ""success"":""1"", ""message"":""Updated Successfully. " + OTPMessage + @""", ""redirect"":""otp""}";
                                }
                                else
                                {
                                    ClearPaymentSession(iniPaymentId);
                                    return @"{""error"":""0"", ""success"":""1"", ""message"":""Payment successful"", ""redirect"":""report""}";
                                }
                            }
                            else
                            {
                                // BVN not found — increment attempts
                                attempts += 1;
                                ViewState["attempts"] = attempts;

                                using (SqlConnection cn = new SqlConnection(conStr))
                                using (SqlCommand cmd2 = new SqlCommand(
                                    "UPDATE ReportSubscription SET attemptcount = @attempts WHERE ID = @id", cn))
                                {
                                    cmd2.Parameters.AddWithValue("@attempts", attempts);
                                    cmd2.Parameters.AddWithValue("@id",       iniPaymentId);
                                    cn.Open();
                                    cmd2.ExecuteNonQuery();
                                }

                                if (attempts == bvnCount)
                                {
                                    SendEmail("BvnEmailTemp.html", "BVN Verification Process");
                                    return @"{""error"":""1"", ""message"":""Exceeded number of attempts. A refund has been activated after several unsuccessful attempts. Contact FCB.""}";
                                }
                                else
                                {
                                    return @"{""error"":""1"", ""message"":""Supplied BVN does not match the BVN information. You have "
                                        + attempts + @" failed update attempt(s). Your account will be locked after "
                                        + bvnCount + @" failed update attempts.""}";
                                }
                            }
                        }
                        con2.Close();
                    }
                }
            }
            else
            {
                return @"{""error"":""1"", ""message"":""Critical error: subscription record not found""}";
            }
        }

        return @"{""error"":""1"", ""message"":""Critical error""}";
    }

    // ── SendEmail helper — DRY refactor of repeated email-sending block ──────
    private void SendEmail(string templateFile, string subject)
    {
        try
        {
            string[] useSmtpCredentials = smtpCredentials.Split(',');
            string   filePath           = Server.MapPath("~/EmailTemplate/" + templateFile);
            string   mailText           = File.ReadAllText(filePath);

            MailMessage _mailmsg = new MailMessage();
            _mailmsg.IsBodyHtml = true;
            _mailmsg.From       = new MailAddress(useSmtpCredentials[4]);
            _mailmsg.To.Add(Session["sess_Email"].ToString());
            _mailmsg.Subject = subject;
            _mailmsg.Body    = mailText;

            System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;
            System.Net.NetworkCredential mailAuth = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);
            System.Net.Mail.SmtpClient   client  = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
            client.EnableSsl            = true;
            client.UseDefaultCredentials = false;
            client.Credentials          = mailAuth;
            client.Send(_mailmsg);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("SendEmail error: " + ex.Message);
        }
    }

    public void sendOTP()
    {
        Random   rnd          = new Random();
        randomNumber          = rnd.Next(100000, 999999).ToString();
        DateTime currentTime  = DateTime.Now;
        DateTime validTill    = currentTime.AddMinutes(5);
        string   dateTimePlus5 = nullData(validTill.ToString());

        using (SqlConnection conn = new SqlConnection(conStr))
        using (SqlCommand cmmd = new SqlCommand("sp_sendCustomerOTP", conn))
        {
            cmmd.CommandType = CommandType.StoredProcedure;
            cmmd.Parameters.AddWithValue("@phone",       Session["phone"].ToString());
            cmmd.Parameters.AddWithValue("@OTP",         randomNumber);
            cmmd.Parameters.AddWithValue("@initiatorID", Session["getUserID"].ToString());
            cmmd.Parameters.AddWithValue("@status",      0);
            cmmd.Parameters.AddWithValue("@timestamp",   dateTimePlus5);
            conn.Open();
            cmmd.ExecuteNonQuery();
        }
    }

    public class transactiondatafields
    {
        public string myStatus { get; set; }
        public string fName    { get; set; }
        public string lName    { get; set; }
        public string phone    { get; set; }
        public string dob      { get; set; }
        public string BVN      { get; set; }
    }
}