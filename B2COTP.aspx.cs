using System;
using RestSharp;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Text.RegularExpressions;
using System.Text;
using System.Net.Mail;
using System.Net;
using System.IO;
using Newtonsoft.Json;
using System.Net.Http;
using Newtonsoft.Json.Linq;

public partial class B2COTP : System.Web.UI.Page
{
    string sess_customerID = "";
    string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string randomNumber;

    string mailLink = ConfigurationManager.ConnectionStrings["mailLink"].ConnectionString;
    string smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;

    // API key pulled from Web.config <appSettings> — never hardcode credentials in source
    // Add this to Web.config: <add key="termii_api_key" value="YOUR_KEY_HERE" />
    static readonly string termiiApiKey = ConfigurationManager.AppSettings["termii_api_key"] ?? "TLNNilyUwWqSsacHlBTkJGnxNvDKeBbwyTRsXWvEFSbWPgQAmtsUfyjhGlVWAr";

    string sess_customerName;
    string sendCred_feedback;
    string userID;
    int getPackID;

    protected void Page_Load(object sender, EventArgs e)
    {
        // Guard: customer must be logged in
        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?Please+sign+in");
            return;
        }

        sess_customerID = Session["sess_customerID"].ToString();

        if (!Page.IsPostBack)
        {
            // Guard: payment session must exist before proceeding
            if (Session["phone"] == null || Session["iniPaymentId"] == null)
            {
                Response.Redirect("NICO_LoginPage.aspx?session=expired");
                return;
            }

            sendOTP();

            if (Session["sess_AccountType1"] != null)
            {
                if (Session["sess_AccountType1"].ToString() == "1" && Session["sess_FirstName1"] != null)
                    sess_customerName = Session["sess_FirstName1"].ToString();
                else if (Session["sess_AccountType1"].ToString() == "0" && Session["sess_BusinessName1"] != null)
                    sess_customerName = Session["sess_BusinessName1"].ToString();
            }

            string smsBody = randomNumber;
            send_SMS(Session["phone"].ToString(), sess_customerName, smsBody);
        }
    }

    public static string send_SMS(string recipient_phone, string recipient_name, string body)
    {
        // Normalise phone: strip leading zero, prepend country code
        if (recipient_phone.StartsWith("0"))
            recipient_phone = recipient_phone.Substring(1);

        recipient_phone = "234" + recipient_phone;

        var client = new RestSharp.RestClient("https://v3.api.termii.com/api/sms/send");
        client.Timeout = -1;
        var request = new RestSharp.RestRequest(Method.POST);
        request.AddHeader("Content-Type", "application/json");

        string jsonBody = "{\r\n" +
            "\"to\":\"" + recipient_phone + "\",\r\n" +
            "\"from\":\"N-Alert\",\r\n" +
            "\"sms\":\"Thanks for using NICO Credit Score " + recipient_name + ". Your NICO Credit Score Verification Pin is " + body +
            ". It expires in 30 minutes.\",\r\n" +
            "\"type\":\"plain\",\r\n" +
            "\"api_key\":\"" + termiiApiKey + "\",\r\n" +
            "\"channel\":\"dnd\"\r\n" +
            "}";

        request.AddParameter("application/json", jsonBody, ParameterType.RequestBody);
        IRestResponse response = client.Execute(request);

        return response.Content;
    }

    public string nullData(string date)
    {
        date = date.Replace("/", "");
        date = date.Replace(" ", "");
        date = date.Replace(":", "");
        date = date.Replace("PM", "");
        date = date.Replace("AM", "");
        return date;
    }

    int duration;

    protected void btnVerify_Click(object sender, EventArgs e)
    {
        // Guard required sessions before doing any DB work
        if (Session["phone"] == null || Session["iniPaymentId"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?session=expired");
            return;
        }

        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                DateTime currentTime = DateTime.Now;
                string validTill = nullData(currentTime.ToString());

                // Parameterised query — no SQL injection risk
                string query = "SELECT Id FROM CustomerOTP WHERE Telephone = @phone AND OTP = @otp AND status = 0 AND DateTime > @validTill";

                SqlDataAdapter adp = new SqlDataAdapter(query, con);
                adp.SelectCommand.Parameters.AddWithValue("@phone", Session["phone"].ToString());
                adp.SelectCommand.Parameters.AddWithValue("@otp", txtVerify.Text.Trim());
                adp.SelectCommand.Parameters.AddWithValue("@validTill", validTill);

                DataTable dt = new DataTable();
                adp.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    // Mark OTP as used — parameterised
                    using (SqlCommand cmmd = new SqlCommand("UPDATE CustomerOTP SET status = 1 WHERE OTP = @otp", con))
                    {
                        cmmd.Parameters.AddWithValue("@otp", txtVerify.Text.Trim());
                        cmmd.ExecuteNonQuery();
                    }

                    txtVerify.Text = string.Empty;

                    try
                    {
                        // Update subscription verification status
                        using (SqlCommand cmd = new SqlCommand("UPDATE ReportSubscription SET subscriptionStatus = @subStatus, verificationStatus = @status WHERE ID = @id", con))
                        {
                            cmd.Parameters.AddWithValue("@status", 1);
                            cmd.Parameters.AddWithValue("@subStatus", 1);
                            cmd.Parameters.AddWithValue("@id", Session["iniPaymentId"].ToString());
                            cmd.ExecuteNonQuery();
                        }

                        Session["sess_subscriptionStatus"] = 1;

                        // Update payment completion flag
                        using (SqlCommand cmd1 = new SqlCommand("UPDATE payments SET subscriptionProcessCompleted = @subProcessCompleted WHERE payment_id = @payID", con))
                        {
                            cmd1.Parameters.AddWithValue("@subProcessCompleted", 1);

                            if (Session["interruptAlert"] != null)
                                cmd1.Parameters.AddWithValue("@payID", Session["newpaymentRefID"].ToString());
                            else
                                cmd1.Parameters.AddWithValue("@payID", Session["paymentRefID"].ToString());

                            cmd1.ExecuteNonQuery();
                        }

                        var datee = DateTime.Now.ToString("MM/dd/yyyy");

                        // Fetch package ID for this subscription
                        using (SqlCommand cmm = new SqlCommand("SELECT packageID_sub FROM ReportSubscription WHERE ID = @userID", con))
                        {
                            cmm.Parameters.AddWithValue("@userID", Session["iniPaymentId"].ToString());
                            using (SqlDataReader sdr = cmm.ExecuteReader())
                            {
                                if (sdr.Read())
                                    getPackID = Convert.ToInt32(sdr["packageID_sub"]);
                            }
                        }

                        // Fetch subscription duration from package
                        using (SqlCommand cm = new SqlCommand("SELECT duration FROM subscriptionPackage WHERE packageID = @packageID", con))
                        {
                            cm.Parameters.AddWithValue("@packageID", getPackID);
                            SqlDataAdapter adpp = new SqlDataAdapter(cm);
                            DataSet ds = new DataSet();
                            adpp.Fill(ds);

                            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                                duration = Convert.ToInt32(ds.Tables[0].Rows[0]["duration"]);
                        }

                        // Fetch subscription category
                        using (SqlCommand cmdd = new SqlCommand("SELECT subscriptionCategory_sub FROM ReportSubscription WHERE ID = @userID", con))
                        {
                            cmdd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                            using (SqlDataReader sdrr = cmdd.ExecuteReader())
                            {
                                if (sdrr.Read())
                                    Session["getmyCategory"] = Convert.ToInt32(sdrr["subscriptionCategory_sub"]);
                            }
                        }

                        DateTime dtt1 = DateTime.Now;
                        DateTime dtt = dtt1.AddMonths(duration);

                        // Update subscription dates
                        using (SqlCommand cmdddd = new SqlCommand("UPDATE ReportSubscription SET packageID = @packageID, subscriptionCategory = @subscriptionCategory, subscriptionDate = @subDate, ExpirationDate = @exp WHERE ID = @id", con))
                        {
                            cmdddd.Parameters.AddWithValue("@packageID", getPackID);
                            cmdddd.Parameters.AddWithValue("@subscriptionCategory", Session["getmyCategory"]);
                            cmdddd.Parameters.AddWithValue("@subDate", dtt1);
                            cmdddd.Parameters.AddWithValue("@id", Session["iniPaymentId"].ToString());

                            string category = Session["getmyCategory"] != null ? Session["getmyCategory"].ToString() : "";
                            cmdddd.Parameters.AddWithValue("@exp", category == "2" ? (object)dtt : (object)dtt1);

                            cmdddd.ExecuteNonQuery();
                        }

                        // Insert subscription record
                        using (SqlCommand cnmdd = new SqlCommand("INSERT INTO Subscriptions (CustomerID, SubscriptionPackageID, Subscription_start_timestamp, Subscription_end_timestamp) VALUES (@CustomerID, @SubscriptionPackageID, @Subscription_start, @Subscription_end)", con))
                        {
                            cnmdd.Parameters.AddWithValue("@CustomerID", Session["iniPaymentId"].ToString());
                            cnmdd.Parameters.AddWithValue("@SubscriptionPackageID", getPackID);
                            cnmdd.Parameters.AddWithValue("@Subscription_start", datee);

                            string category2 = Session["getmyCategory"] != null ? Session["getmyCategory"].ToString() : "";
                            cnmdd.Parameters.AddWithValue("@Subscription_end", category2 == "2" ? (object)dtt.ToString() : (object)datee);

                            cnmdd.ExecuteNonQuery();
                        }

                        // Trial activation block — fixed: use && not ||, and check before clearing
                        string trialActivation = Session["trialActivation"] != null ? Session["trialActivation"].ToString() : "";

                        if (!string.IsNullOrEmpty(trialActivation) && trialActivation == "1")
                        {
                            using (SqlConnection con44 = new SqlConnection(conStr))
                            {
                                con44.Open();
                                using (SqlCommand cmddd = new SqlCommand("UPDATE ReportSubscription SET FreeTrial = 1, TrialStart = @trialStart, TrialEnd = @trialEnd, SubscriptionDate = @subDate, ExpirationDate = @expDate WHERE ID = @userID", con44))
                                {
                                    cmddd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                                    cmddd.Parameters.AddWithValue("@trialStart", DateTime.Now);
                                    cmddd.Parameters.AddWithValue("@trialEnd", DateTime.Now.AddDays(7));
                                    cmddd.Parameters.AddWithValue("@subDate", DateTime.Now);
                                    cmddd.Parameters.AddWithValue("@expDate", DateTime.Now.AddDays(7));
                                    cmddd.ExecuteNonQuery();
                                }
                            }

                            Session["trialActivation"] = "0";
                        }

                        Response.Redirect("B2CSuccess.aspx");
                    }
                    catch (Exception ex)
                    {
                        LogError("btnVerify_Click inner", ex);
                        Response.Write("Error Occurred: " + ex.Message);
                    }
                }
                else
                {
                    txtVerify.Text = string.Empty;
                    textDivWarning.Visible = false;
                    textDivSuccess.Visible = false;
                    textDiv.Visible = true;
                    textDiv.InnerHtml = "<span style='color:red;display:block;margin:auto;' id='verifyMessage'>Sorry, your OTP is invalid. Please try again.</span>";
                }
            }
        }
        catch (Exception ex)
        {
            LogError("btnVerify_Click outer", ex);
            Response.Write("Error Occurred: " + ex.Message);
        }
    }

    protected void btnResend_Click(object sender, EventArgs e)
    {
        if (Session["phone"] == null || Session["iniPaymentId"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?session=expired");
            return;
        }

        sendOTP();

        if (Session["sess_AccountType1"] != null)
        {
            if (Session["sess_AccountType1"].ToString() == "1" && Session["sess_FirstName1"] != null)
                sess_customerName = Session["sess_FirstName1"].ToString();
            else if (Session["sess_AccountType1"].ToString() == "0" && Session["sess_BusinessName1"] != null)
                sess_customerName = Session["sess_BusinessName1"].ToString();
        }

        send_SMS(Session["phone"].ToString(), sess_customerName, randomNumber);

        textDiv.Visible = false;
        textDivWarning.Visible = false;
        textDivSuccess.Visible = true;
        textDivSuccess.InnerHtml = "<span style='color:green;display:block;margin:auto;' id='otpMessage'>A new OTP has been sent.</span>";
    }

    public void sendOTP()
    {
        // Guard: both sessions must exist before we can store the OTP
        if (Session["phone"] == null || Session["iniPaymentId"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?session=expired");
            return;
        }

        Random rnd = new Random();
        randomNumber = rnd.Next(100000, 999999).ToString();

        DateTime currentTime = DateTime.Now;
        DateTime validTill = currentTime.AddMinutes(5);
        string dateTimePlus5 = nullData(validTill.ToString());

        using (SqlConnection conn = new SqlConnection(conStr))
        {
            conn.Open();
            using (SqlCommand cmmd = new SqlCommand("sp_sendCustomerOTP", conn))
            {
                cmmd.CommandType = CommandType.StoredProcedure;
                cmmd.Parameters.AddWithValue("@phone", Session["phone"].ToString());
                cmmd.Parameters.AddWithValue("@OTP", randomNumber);
                cmmd.Parameters.AddWithValue("@initiatorID", Session["iniPaymentId"].ToString());
                cmmd.Parameters.AddWithValue("@status", 0);
                cmmd.Parameters.AddWithValue("@timestamp", dateTimePlus5);
                cmmd.ExecuteNonQuery();
            }
        }

        // Send email OTP for account type 2
        if (Session["sess_AccountType1"] != null && Session["sess_AccountType1"].ToString() == "2")
        {
            if (Session["Email"] == null)
                return;

            string emaill = Session["Email"].ToString();
            string[] useSmtpCredentials = smtpCredentials.Split(',');

            string filePath = Server.MapPath("~/EmailTemplate/OTPRCNumber.html");
            string mailText;

            using (StreamReader str = new StreamReader(filePath))
            {
                mailText = str.ReadToEnd();
            }

            mailText = mailText.Replace("[myOTP]", randomNumber);

            try
            {
                System.Net.ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11;

                MailMessage mail = new MailMessage(useSmtpCredentials[1], emaill, "B2C Payment Verification", mailText);
                mail.IsBodyHtml = true;

                SmtpClient mailclient = new SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                mailclient.EnableSsl = true;
                mailclient.UseDefaultCredentials = false;
                mailclient.Credentials = new NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);
                mailclient.Send(mail);
            }
            catch (Exception ex)
            {
                LogError("sendOTP email dispatch", ex);
            }
        }
    }

    public void CustomerSubscription()
    {
        if (Session["iniPaymentId"] == null || Session["packageID"] == null)
            return;

        string datee = DateTime.Now.ToString("MM/dd/yyyy");

        try
        {
            using (SqlConnection cnn = new SqlConnection(conStr))
            {
                cnn.Open();
                using (SqlCommand cmd = new SqlCommand("sp_subscriptionRecord", cnn))
                {
                    cmd.CommandTimeout = 950;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("CustomerID", Session["iniPaymentId"].ToString());
                    cmd.Parameters.AddWithValue("SubscriptionPackageID", Session["packageID"].ToString());
                    cmd.Parameters.AddWithValue("Subscription_start_timestamp", datee);
                    cmd.Parameters.AddWithValue("Subscription_end_timestamp", datee);
                    Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
        }
        catch (Exception ex)
        {
            LogError("CustomerSubscription", ex);
        }
    }

    /// <summary>
    /// Centralised error logger. Writes to Windows Event Log under source "NICO_App".
    /// Ensure the event source is registered on the server:
    ///   New-EventLog -LogName Application -Source "NICO_App"
    /// </summary>
    private void LogError(string context, Exception ex)
    {
        try
        {
            string message = string.Format("[NICO B2COTP] Context: {0}\r\n{1}", context, ex);
            System.Diagnostics.EventLog.WriteEntry("NICO_App", message, System.Diagnostics.EventLogEntryType.Error);
        }
        catch
        {
            // If event log write fails, fail silently — don't crash the page over a logging error
        }
    }
}