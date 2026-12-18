using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.IO;
using System.Net.Mail;
using Newtonsoft.Json.Linq;
using Newtonsoft.Json;


public class globalAccessCodes
{
    string randomaux = "";
    string XDSBureauEnquiry = ConfigurationManager.ConnectionStrings["XDSBureauEnquiry"].ConnectionString;
    string constr           = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

    public DataTable getFromDb(string searchValue = "", string dateTvalue = "", string dateFvalue = "", string sess_subscriberId = "", string drpdwnValue = "", int pageIndex = 1, int Page = 1, int Per_Page = 10, string isPageLoad = "", string type = null, string userTable = null, int export = 0)
    {
        int CurrentPage = 1;
        int PageSize    = Per_Page;
        SqlDataAdapter da;
        DataSet dsReturn = new DataSet();
        DataSet ds       = new DataSet();

        using (SqlConnection con = new SqlConnection(XDSBureauEnquiry))
        {
            using (SqlCommand cmd = new SqlCommand("sp_GetSearchHistory", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                if (pageIndex == 0) pageIndex = 1;

                cmd.Parameters.AddWithValue("@PageSize",    10);
                cmd.Parameters.AddWithValue("@pageIndex",   pageIndex);
                cmd.Parameters.AddWithValue("@isPageLoad",  isPageLoad);
                cmd.Parameters.AddWithValue("@searchvalue", searchValue);
                cmd.Parameters.AddWithValue("@dateTvalue",  dateTvalue);
                cmd.Parameters.AddWithValue("@dateFvalue",  dateFvalue);
                cmd.Parameters.AddWithValue("@type",        type);
                cmd.Parameters.AddWithValue("@export",      export);
                cmd.Parameters.AddWithValue("@userTable",   userTable);
                cmd.Parameters.AddWithValue("@drpdwnValue", drpdwnValue);
                cmd.Parameters.AddWithValue("@subscriberId",sess_subscriberId);

                DataTable dtReturn = new DataTable();
                try
                {
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 4);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;
                    da = new SqlDataAdapter(cmd);
                    con.Open();
                    cmd.ExecuteNonQuery();

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    object val       = cmd.Parameters["@RecordCount"].Value;
                    int recordCount1 = 0;
                    if (!Convert.IsDBNull(val)) recordCount1 = (int)val;

                    dtReturn.Clear();
                    dtReturn.Columns.Add("record");
                    dtReturn.Columns.Add("recordCount");
                    DataRow _ravi = dtReturn.NewRow();
                    _ravi["record"]      = DataTableToJSONWithJSONNet(dt);
                    _ravi["recordCount"] = recordCount1;
                    dtReturn.Rows.Add(_ravi);
                    con.Close();
                    return dtReturn;
                }
                catch (Exception ex) { }

                return dtReturn;
            }
        }
    }

    public string DataTableToJSONWithJSONNet(DataTable table)
    {
        return JsonConvert.SerializeObject(table);
    }

    string getCategory;

    // ── initiateNewPayment ──────────────────────────────────────────────────
    public int initiateNewPayment(string userId, string dis_paymentRef, string dis_amount, int subscriptionType)
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmdd = new SqlCommand("SELECT subscriptionCategory FROM ReportSubscription WHERE ID=@userID", con))
            {
                cmdd.CommandType = CommandType.Text;
                cmdd.Parameters.AddWithValue("@userID", userId);
                cmdd.Connection = con;
                con.Open();
                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                {
                    sdrr.Read();
                    getCategory = sdrr["subscriptionCategory"].ToString();
                }
                con.Close();
            }
        }
        try
        {
            using (SqlConnection cn = new SqlConnection(constr))
            {
                var    time   = DateTime.Now;
                string today  = time.ToString("yyyy-MM-dd HH:mm:ss");

                // FIX: Use parameterized query to prevent SQL injection
                string insertCommand =
                    "INSERT INTO payments ([initiator_user_id],[payment_id],[amount],[paymentStatus],[subscriptiontype],[date]) " +
                    "VALUES (@userId, @paymentRef, @amount, 'pending', @category, @date); " +
                    "SELECT SCOPE_IDENTITY()";

                cn.Open();
                using (SqlCommand cmd1 = new SqlCommand(insertCommand, cn))
                {
                    cmd1.Parameters.AddWithValue("@userId",     userId);
                    cmd1.Parameters.AddWithValue("@paymentRef", dis_paymentRef);
                    cmd1.Parameters.AddWithValue("@amount",     dis_amount);
                    cmd1.Parameters.AddWithValue("@category",   getCategory);
                    cmd1.Parameters.AddWithValue("@date",       today);

                    int newPaymentId = Convert.ToInt32(cmd1.ExecuteScalar());
                    cn.Close();
                    return newPaymentId;
                }
            }
        }
        catch (Exception error)
        {
            // Log error in production
            System.Diagnostics.Debug.WriteLine("initiateNewPayment error: " + error.Message);
            return -1;
        }
    }

    // ── confirmTransactionRef ───────────────────────────────────────────────
    // retry == 0: only look at pending payments (normal first-time confirmation)
    // retry == 1: look at any status (admin re-processing)
    public DataTable confirmTransactionRef(string dTransactionRef, int retry = 0)
    {
        // FIX: Use parameterized query; bindQuery correctly appended
        string sql =
            "SELECT TOP 1 ID, amount, subscriptiontype, payment_id, initiator_user_id " +
            "FROM payments WHERE payment_id = @ref" +
            (retry == 0 ? " AND paymentStatus = 'pending'" : "");

        DataTable getPayment = new DataTable();
        using (SqlConnection cn = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand(sql, cn))
            {
                cmd.Parameters.AddWithValue("@ref", dTransactionRef);
                try
                {
                    cn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        getPayment.Load(reader);
                    }
                    cn.Close();
                }
                catch (Exception error)
                {
                    System.Diagnostics.Debug.WriteLine("confirmTransactionRef error: " + error.Message);
                }
            }
        }
        return getPayment;
    }

    public string GetVerificationMethod(string userID)
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            con.Open();
            // FIX: parameterized query
            string query = "SELECT VerifyAcct FROM [ExtendedUser] WHERE UserID = @userID";
            using (SqlCommand command = new SqlCommand(query, con))
            {
                command.Parameters.AddWithValue("@userID", userID);
                using (SqlDataReader dataReader = command.ExecuteReader())
                {
                    dataReader.Read();
                    string verificationType = dataReader["VerifyAcct"].ToString();
                    if      (verificationType == "1") verificationType = "email";
                    else if (verificationType == "2") verificationType = "sms";
                    return verificationType;
                }
            }
        }
    }

    // ── confirmFromPaystack ─────────────────────────────────────────────────
    // BUG FIX (CRITICAL): Paystack returns "amount" as a JSON integer, not a
    // string. Casting (string)p["data"]["amount"] throws InvalidCastException
    // which was silently caught, returning an empty DataTable and producing the
    // "Unable to confirm your payment at this time" error.
    // FIX: Use p["data"]["amount"].ToString() or explicit (long) cast.
    //
    // Additional fixes:
    //  - Wrapped HttpWebRequest in using / proper disposal
    //  - Added explicit TLS 1.2 before every call (not a one-time set)
    //  - Null-checks on JSON fields before accessing nested properties
public DataTable confirmFromPaystack(string paymentReference)
{
    DataTable dt = new DataTable();
    dt.Columns.Add("status");
    dt.Columns.Add("amount");
    dt.Columns.Add("authorization");

    // Guard against null or empty reference before doing anything
    if (string.IsNullOrWhiteSpace(paymentReference))
    {
        System.Diagnostics.Debug.WriteLine("confirmFromPaystack: paymentReference is null or empty");
        return dt;
    }

    string url = "https://api.paystack.co/transaction/verify/" + Uri.EscapeDataString(paymentReference);

    // Always set before making the HTTPS call
    ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls;

    try
    {
     
        HttpWebRequest httpWebRequest = (HttpWebRequest)WebRequest.Create(url);
        httpWebRequest.ContentType = "application/json; charset=utf-8";
        httpWebRequest.Accept      = "*/*";
        httpWebRequest.Method      = "GET";
        httpWebRequest.Timeout     = 30000; // 30 second timeout
        httpWebRequest.Headers.Add("Authorization",
            "Bearer " + ConfigurationManager.ConnectionStrings["PaystackSecretKey"].ConnectionString);

        using (HttpWebResponse httpResponse = (HttpWebResponse)httpWebRequest.GetResponse())
        using (StreamReader streamReader = new StreamReader(httpResponse.GetResponseStream()))
        {
            string responseBody = streamReader.ReadToEnd();

            // Validate we have a response
            if (string.IsNullOrWhiteSpace(responseBody))
            {
                System.Diagnostics.Debug.WriteLine("confirmFromPaystack: empty response body");
                return dt;
            }

            JObject root = JObject.Parse(responseBody);

            // Check top-level status from Paystack API response envelope
            bool apiCallSuccess = root["status"] != null && root["status"].Value<bool>();
            if (!apiCallSuccess)
            {
                System.Diagnostics.Debug.WriteLine("confirmFromPaystack: Paystack API returned status=false. Message: " + root["message"]);
                return dt;
            }

            JToken data = root["data"];
            if (data == null)
            {
                System.Diagnostics.Debug.WriteLine("confirmFromPaystack: 'data' field missing from response");
                return dt;
            }

       
            string transactionStatus = data["status"] != null ? data["status"].ToString() : "";
            string apiAmount         = data["amount"] != null ? data["amount"].ToString() : "0";
            string authorization     = "";

        
            JToken authToken = data["authorization"];
            if (authToken != null && authToken["authorization_code"] != null)
            {
                authorization = authToken["authorization_code"].ToString();
            }

            DataRow row          = dt.NewRow();
            row["status"]        = transactionStatus;
            row["authorization"] = authorization;
            row["amount"]        = (transactionStatus == "success") ? apiAmount : "";
            dt.Rows.Add(row);

            return dt;
        }
    }
    catch (WebException webEx)
    {
        string errorBody = "";
        if (webEx.Response != null)
        {
            using (StreamReader errReader = new StreamReader(webEx.Response.GetResponseStream()))
            {
                errorBody = errReader.ReadToEnd();
            }
        }

        System.Diagnostics.Debug.WriteLine("confirmFromPaystack WebException: " + webEx.Message + " | Body: " + errorBody);
        return dt;
    }
    catch (Exception ex)
    {
  

        System.Diagnostics.Debug.WriteLine("confirmFromPaystack Exception: " + ex.Message);
        return dt;
    }
}

    public class transactiondatafields
    {
        public string status        { get; set; }
        public string authorization { get; set; }
        public string email         { get; set; }
        public string apiAmount     { get; set; }
        public string apiRawData    { get; set; }
    }

    // ── updatePayment ───────────────────────────────────────────────────────
    // BUG FIX 1: SubscriptionDate and ExpirationDate were hardcoded to 2020.
    //            Now uses DateTime.Now and calculates ExpirationDate from the
    //            package duration stored in subscriptionPackage table.
    // BUG FIX 2: For One-Off (category 1) subscriptions the expiry equals the
    //            subscription start date (same-day expiry is correct — the user
    //            gets 1 report and that is their entitlement).
    // BUG FIX 3: Sets subscriptionStatus = 1 immediately on payment success so
    //            users who bypass OTP (successRedirectReport path) still have
    //            an active subscription.
    public void updatePayment(string paymentRowID, string paymentstatus, string paymentAuthorization, string iniPaymentId)
    {
        using (SqlConnection cn = new SqlConnection(constr))
        {
            cn.Open();

            // Step 0: Update payment status
            using (SqlCommand cmdUpdate = new SqlCommand(
                "UPDATE payments SET paymentStatus = @status, [authorization] = @auth WHERE ID = @id", cn))
            {
                cmdUpdate.Parameters.AddWithValue("@status", paymentstatus);
                cmdUpdate.Parameters.AddWithValue("@auth",   paymentAuthorization);
                cmdUpdate.Parameters.AddWithValue("@id",     paymentRowID);
                cmdUpdate.ExecuteNonQuery();
            }

            if (paymentstatus == "success")
            {
                // ── Step 1: Get the user's subscription package and category ──────
                int packageID            = 1;
                int subscriptionCategory = 1;
                int durationMonths       = 0;

                using (SqlCommand cmdPkg = new SqlCommand(
                    "SELECT rs.packageID, rs.subscriptionCategory, " +
                    "ISNULL(sp.duration, 0) AS duration " +
                    "FROM ReportSubscription rs " +
                    "LEFT JOIN subscriptionPackage sp ON rs.packageID = sp.packageID " +
                    "WHERE rs.ID = @id", cn))
                {
                    cmdPkg.Parameters.AddWithValue("@id", iniPaymentId);
                    using (SqlDataReader rdr = cmdPkg.ExecuteReader())
                    {
                        if (rdr.Read())
                        {
                            packageID            = Convert.ToInt32(rdr["packageID"].ToString());
                            subscriptionCategory = Convert.ToInt32(rdr["subscriptionCategory"].ToString());
                            durationMonths       = Convert.ToInt32(rdr["duration"].ToString());
                        }
                    }
                }

                // ── Step 2: Calculate correct dates ──────────────────────────────
                DateTime now = DateTime.Now;
                DateTime expirationDate;

                if (subscriptionCategory == 1)
                {
                    // One-Off billing: expires same day (1 report, no time limit needed)
                    expirationDate = now;
                }
                else
                {
                    // Monthly plan: add duration months
                    expirationDate = (durationMonths > 0)
                        ? now.AddMonths(durationMonths)
                        : now.AddMonths(1); // fallback: 1 month
                }

                string subDate = now.ToString("yyyy-MM-dd HH:mm:ss");
                string expDate = expirationDate.ToString("yyyy-MM-dd HH:mm:ss");

                // ── Step 3: Update ReportSubscription with real dates ─────────────
                using (SqlCommand cmdSub = new SqlCommand(
                    "UPDATE ReportSubscription SET " +
                    "  reportCount        = 0, " +
                    "  SubscriptionDate   = @subDate, " +
                    "  ExpirationDate     = @expDate, " +
                    "  isPaid             = 1, " +
                    "  status             = 1, " +
                    "  subscriptionStatus = 1 " +
                    "WHERE ID = @id", cn))
                {
                    cmdSub.Parameters.AddWithValue("@subDate", subDate);
                    cmdSub.Parameters.AddWithValue("@expDate", expDate);
                    cmdSub.Parameters.AddWithValue("@id",      iniPaymentId);
                    cmdSub.ExecuteNonQuery();
                }

                // ── Step 4: Insert into Subscriptions history table ───────────────
                try
                {
                    using (SqlCommand cmdHist = new SqlCommand(
                        "IF NOT EXISTS (" +
                        "  SELECT 1 FROM Subscriptions WHERE CustomerID = @custId " +
                        "  AND Subscription_start_timestamp >= CAST(@subDate AS DATE)" +
                        ") " +
                        "INSERT INTO Subscriptions " +
                        "  (CustomerID, SubscriptionPackageID, Subscription_start_timestamp, Subscription_end_timestamp) " +
                        "VALUES (@custId, @pkgId, @subDate, @expDate)", cn))
                    {
                        cmdHist.Parameters.AddWithValue("@custId",  iniPaymentId);
                        cmdHist.Parameters.AddWithValue("@pkgId",   packageID);
                        cmdHist.Parameters.AddWithValue("@subDate", subDate);
                        cmdHist.Parameters.AddWithValue("@expDate", expDate);
                        cmdHist.ExecuteNonQuery();
                    }
                }
                catch (Exception histEx)
                {
                    // Non-critical — Subscriptions table may have different schema
                    System.Diagnostics.Debug.WriteLine("updatePayment history insert error: " + histEx.Message);
                }
            }

            cn.Close();
        }
    }
}