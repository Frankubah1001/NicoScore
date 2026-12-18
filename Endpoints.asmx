.<%@ WebService Language="C#" Class="WebService1" %>

using System;
using System.Collections.Generic;
using Google.Authenticator;
using System.Collections;
using System.ComponentModel;
using System.Data;
using System.Diagnostics;
using System.Web;
using System.Web.Services;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.IO;
using System.Net.Mail;
using Newtonsoft.Json;
using System.Xml;
using System.Drawing;
using System.Xml.Linq;
using RestSharp;
using RestSharp.Authenticators;

[WebService(Namespace = "http://tempuri.org/")]
[WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
// To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
//[System.Web.Script.Services.ScriptService]

public class Price{
    public string value {get; set;}
}

public class GooAuth{
    public int error {get; set;}
    public string image_url {get; set;}
    public string text {get; set;}
    public string code {get; set;}
}

public class Payment{
    public string message {get; set;}
    public string payment_id {get; set;}
    public string iniPaymentId {get; set;}
}

public class User{
    public string businessName {get; set;}
    public string firstname {get; set;}
    public string lastname {get; set;}
    public string middlename {get; set;}
    public string doi {get; set;}
    public string dob {get; set;}
    public string email {get; set;}
    public string phone {get; set;}
    public string bvn {get; set;}
    public string rc_number {get; set;}
    public string date_created {get; set;}
    public string account_type {get; set;}
    public string subs_cat {get; set;}
}

public class SubscriptionPackage{
    public string packageName {get; set;}
    public string reportDescription {get; set;}
    public string reportVolume {get; set;}
    public string duration {get; set;}
    public string price {get; set;}
    public string packageID {get; set;}

    //Subscription features
    public string sevenDaysFree {get; set;}
    public string verificationReport {get; set;}
    public string snapCheck {get; set;}
    public string consumerDetailedRepor {get; set;}
    public string xScoreDeailedReport {get; set;}
    
    public string commercialDetailedReport {get; set;}
    public string directorshipBasicReport {get; set;}
    public string directorShipDetailedReport {get; set;}
}

public class TotalRecords
{
    public string reportCount { get; set; }
    public string totalCount { get; set; }
    public string Expires { get; set; }
    public string subscriptionDate { get; set; }
    public string lastNotified { get; set; }
    public string packageName { get; set; }
    public string reportVolume { get; set; }
    public string AcctType { get; set; }
    public string reportHistory { get; set; }
    public string SubCategory { get; set; }
    public string userRole { get; set; }


    public int error { get; set; }
    public string message { get; set; }
}

public class Error
{
    public int error { get; set; }
    public string message { get; set; }

}

public class History
{
    public string enquiryType { get; set; }
    public string enquiryProduct { get; set; }
    public string enquiryDate { get; set; }
    public string ConsumerEnquiryResultID { get; set; }
    public int recordCount { get; set; }

    public int error { get; set; }
    public string message { get; set; }
}

public class SubHistory
{
    public string package {get; set; }
    public string category {get; set; }
    public string start_date {get; set; }
    public string end_date {get; set; }

    public int error { get; set; }
    public string message { get; set; }

}

public class PayHistory
{
    public string amount {get; set; }
    public string status {get; set; }
    public string type {get; set; }
    public string date {get; set; }
    public string auth {get; set; }

    public int error { get; set; }
    public string message { get; set; }

}

public class RepHistory
{
    public string id {get; set; }
    public string enquiryType {get; set; }
    public string product {get; set; }
    public string date {get; set; }

    public int error { get; set; }
    public string message { get; set; }
}


public class WebService1 : System.Web.Services.WebService
{

    string constr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    String conString = ConfigurationManager.ConnectionStrings["XDSNigeriaCommercialInfo"].ConnectionString;

    String mailLink = ConfigurationManager.ConnectionStrings["mailLink"].ConnectionString;
    String smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;

    string enquiryInfo = ConfigurationManager.ConnectionStrings["enquiryInfo"].ConnectionString;
    string commercialReport = ConfigurationManager.ConnectionStrings["commercialReport"].ConnectionString;
    string enquiryPath = ConfigurationManager.ConnectionStrings["enquiryPortalURL"].ConnectionString;
    string reportWebServiceURL = ConfigurationManager.ConnectionStrings["reportWebServiceURL"].ConnectionString;
    string consumerReport = ConfigurationManager.ConnectionStrings["consumerReport"].ConnectionString;
    string siteUrl = ConfigurationManager.ConnectionStrings["siteUrl"].ConnectionString;
    sendCredentials send_Credentials = new sendCredentials(); 

    public WebService1()
    {
        //
        // TODO: Add any constructor code required
        //
    }

    // WEB SERVICE EXAMPLE
    // The HelloWorld() example service returns the string Hello World.

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GetPrice()
    {
        SqlConnection con = new SqlConnection(constr);
        SqlCommand Comm1 = new SqlCommand("select price from oneOffBillingSubscription", con);
        con.Open();
        SqlDataReader DR1 = Comm1.ExecuteReader();
        Price price = new Price();
        if (DR1.Read())
        {
            price.value = DR1.GetValue(0).ToString();
        }
        con.Close();
        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(price));
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GetUserDetails(string email)
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT BusinessName,FirstName,MiddleName,LastName,DOI,DOB,Email,Contact,BVN,AcctInfo,DateCreated,AccountType  FROM ReportSubscription WHERE email=@email"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Connection = con;
                con.Open();
                User user = new User();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    user.businessName = sdr["BusinessName"].ToString();
                    user.firstname = sdr["FirstName"].ToString();
                    user.lastname = sdr["MiddleName"].ToString();
                    user.middlename = sdr["LastName"].ToString();
                    user.doi = sdr["DOI"].ToString();
                    user.dob = sdr["DOB"].ToString();
                    //user.dob = Convert.ToDateTime(sdr["DOB"].ToString()).ToString("dd/MM/yyyy");
                    user.email = sdr["Email"].ToString();
                    user.phone = sdr["Contact"].ToString();
                    user.bvn = sdr["BVN"].ToString();
                    user.rc_number = sdr["AcctInfo"].ToString();
                    user.date_created = sdr["DateCreated"].ToString();
                    user.account_type = sdr["AccountType"].ToString();
                }
                con.Close();
                JavaScriptSerializer js = new JavaScriptSerializer();
                   Context.Response.Write(js.Serialize(user));
            }
        }
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GetSubscriptionPlan(string account_type)
    {
        string check = "";
        if(account_type == "corporate"){
             check = "commercial";
        }else{
             check = "nico";
        }
        SqlConnection con = new SqlConnection(constr);
        SqlCommand cmd = new SqlCommand("select * from subscriptionPackage WHERE reportDescription LIKE '%"+check+"%'", con);
        con.Open();
        SqlDataReader DR1 = cmd.ExecuteReader();

        List<SubscriptionPackage> package = new List<SubscriptionPackage>();

        while(DR1.Read())
        {
            package.Add(new SubscriptionPackage{
                packageName = DR1["packageName"].ToString(),
                reportDescription = DR1["reportDescription"].ToString(),
                reportVolume = DR1["reportVolume"].ToString(),
                duration = DR1["Duration"].ToString(),
                price = DR1["Price"].ToString(),
                packageID = DR1["packageID"].ToString(),

                            
                sevenDaysFree = DR1["sevenDaysFree"].ToString(),
                verificationReport = DR1["verificationReport"].ToString(),
                snapCheck = DR1["snapCheck"].ToString(), 
                consumerDetailedRepor = DR1["consumerDetailedRepor"].ToString(), 
                xScoreDeailedReport = DR1["xScoreDeailedReport"].ToString(), 
                
                commercialDetailedReport = DR1["commercialDetailedReport"].ToString(), 
                directorshipBasicReport = DR1["directorshipBasicReport"].ToString(),
                directorShipDetailedReport = DR1["directorShipDetailedReport"].ToString(),
            });

        }
        con.Close();
        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(package));
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void CheckSubscription(string user_id)
    {
        string isPaid = "";
        string sess_customerName;
        string reportCount = "";
        string totalCount = "";
        string verifyStatus = "";
        string Status = "";
        string Product = "";
        string expired ="";
        string reportVolume = "";
        string SubCategory = "";
        try
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_getData", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Id", user_id);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    con.Open();
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        DataRow dr = ds.Tables[0].Rows[0];
                        reportCount = dr["reportCount"].ToString();
                        totalCount = dr["TotalGeneratedReports"].ToString();
                        isPaid = dr["IsPaid"].ToString();
                        verifyStatus = dr["verificationStatus"].ToString();
                        Status = dr["Status"].ToString();
                        expired = dr["ExpirationDate"].ToString();
                        reportVolume = dr["reportVolume"].ToString();
                        SubCategory = ds.Tables[0].Rows[0]["SubscriptionCategory"].ToString();

                        //Response.Write("Status : " + Status + " : " + " : reportCount : " + reportCount + " : " + " : totalCount : " + totalCount + " : " + " : isPaid : " + isPaid + " : ");
                        //Response.Write(" : verifyStatus : " + verifyStatus + " : " + " : expired : " + expired + " : " + " : reportVolume : " + reportVolume + " : " + " : SubCategory : " + SubCategory + " : ");
                    }
                    else
                    {

                    }
                    //Response.Write(Cmail);
                    con.Close();
                }
            }
        }
        catch (Exception msg)
        {
            Error err = new Error();
            err.error = 1;
            err.message = "An error occured. Please try again in a few minutes. ";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }
        if (isPaid == "0")
        {

            Error err = new Error();
            err.error = 1;
            err.message = "You have not made payment.";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }
        DateTime now = DateTime.Now;
        now = Convert.ToDateTime(now.ToString("dd/MMM/yyyy hh:mm tt"));
        
        DateTime oDate = Convert.ToDateTime(expired);
        oDate = Convert.ToDateTime(oDate.ToString("dd/MMM/yyyy hh:mm tt"));

        if (now > oDate && SubCategory != "1")
        {
            Error err = new Error();
            err.error = 1;
            err.message = "Your subscription has expired";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }

        if (reportCount != "0")
        {
            if (SubCategory == "1")
            {
                if (reportCount == "1")
                {
                    Error err = new Error();
                    err.error = 1;
                    err.message = "You have exhausted your report generation volume on your One-Off Plan. Please recharge your subscription.";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }
            }
            else if (reportCount == reportVolume)
            {
                Error err = new Error();
                err.error = 1;
                err.message = "You have exhausted your report generation volume. Please recharge your subscription.";
                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(err));
                return;
            }
        }

        if (verifyStatus == "0")
        {
            Error err = new Error();
            err.error = 1;
            err.message = "Your account has not been activated. Please wait for a few moments for your account to be activated. If this is taking too long, you can contact FirstCentral Credit Bureau admin for more information.";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
            //lbl_moreMsg.Text = "Please click this link <a href='https://firstcentralcreditbureau.com/'>www.firstcentralcreditbureau.com</a> for any enquiries.";
            
        }

        if (Status != "1")
        {
            Error err = new Error();
            err.error = 1;
            err.message = "Your account is not active. Please contact FirstCentral Credit Bureau admin for more information.";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
            //lbl_moreMsg.Text = "This can happen for multiple reason. Please click this link <a href='https://firstcentralcreditbureau.com/'>www.firstcentralcreditbureau.com</a> for any enquiries.";
        }

        Error errr = new Error();
        errr.error = 0;
        errr.message = "successful";
        JavaScriptSerializer jsss = new JavaScriptSerializer();
        Context.Response.Write(jsss.Serialize(errr));
        return;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GenerateReport(string user_id, string email){

        string[] useEnquiryInfo = enquiryInfo.Split(',');
        string subscriberID = useEnquiryInfo[0];
        string subscriberName = useEnquiryInfo[1];
        string source = useEnquiryInfo[2];
        string target = useEnquiryInfo[3];
        string Reason = useEnquiryInfo[4];
        string Consumer = useEnquiryInfo[5];

        string dAccountType;
        string dEnquiryProduct;
        string Identification;
        string Product;

        string customerName = "";
        string bvn ="";
        string account_info="";
        string dob = "";
        string doi = "";

        string account_type ="";
        string new_account_type = "";

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT BusinessName,FirstName,MiddleName,LastName,DOI,DOB,Email,Contact,BVN,AcctInfo,DateCreated,AccountType  FROM ReportSubscription WHERE email=@email"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Connection = con;
                con.Open();
                User user = new User();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    
                    account_type = sdr["AccountType"].ToString();
                    new_account_type = sdr["AccountType"].ToString();
                    account_info = sdr["AcctInfo"].ToString();
                    dob = sdr["DOB"].ToString();
                    doi = sdr["DOI"].ToString();
                    if(account_type == "1"){
                        account_type = "personal";
                        customerName = sdr["FirstName"].ToString() + " " + sdr["MiddleName"].ToString() + " " + sdr["LastName"].ToString();
                    }else{
                        account_type="commercial";
                        customerName = sdr["AcctInfo"].ToString();
                    }
                }
            }
        }
        
            var body = "";
            
            if (account_type == "commercial"){
                
                string[] useCommercials = commercialReport.Split(',');
                Product = useCommercials[0];

                Identification = account_info;
                
                body = @"<?xml version=""1.0"" encoding=""utf-8""?>
                <soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">
                <soap:Body>
                    <creditConnect xmlns=""https://online.firstcentralcreditbureau.com/FirstCentralNigeriaWebService"">
                    <subscriberid>1</subscriberid>
                    <dSubscriberName>XDS</dSubscriberName>
                    <userid>6623</userid>
                    <enquiryReason>test</enquiryReason>
                    <subjectNames>" + customerName + @"</subjectNames>
                    <dob></dob>
                    <identificationNumber>" + Identification + @"</identificationNumber> 
                    <accountNumber>" + account_info + @"</accountNumber>
                    <username> " + customerName + @"</username>
                    <enquiryType>commercial</enquiryType>
                    <enquiryProduct>47</enquiryProduct>
                    <source></source>
                    <target></target>
                    <unifiedSearch></unifiedSearch>
                    </creditConnect>
                </soap:Body>
                </soap:Envelope>";

                dEnquiryProduct = "47";
                dAccountType = "commercial";
            }
            else{

                string[] useConsumer = consumerReport.Split(',');
                Product = useConsumer[0];

                Identification = bvn;

                body = @"<?xml version=""1.0"" encoding =""utf-8"" ?>
                <soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"" >
                <soap:Body>
                    <creditConnect xmlns=""https://online.firstcentralcreditbureau.com/FirstCentralNigeriaWebService"" >
                    <subscriberid>1</subscriberid>
                    <dSubscriberName>XDS</dSubscriberName>
                    <userid>6623</userid>
                    <enquiryReason>test</enquiryReason>
                    <subjectNames>" + customerName + @"</subjectNames>
                    <dob>" + dob + @"</dob>
                    <identificationNumber>" + Identification + @"</identificationNumber>
                    <accountNumber>" + account_info + @"</accountNumber>
                    <username>" + customerName + @"</username>
                    <enquiryType>consumer</enquiryType>
                    <enquiryProduct>45</enquiryProduct>
                    <source></source>
                    <target></target>
                    <unifiedSearch></unifiedSearch>
                    </creditConnect>
                </soap:Body>
                </soap:Envelope>";

                dEnquiryProduct = "45";
                dAccountType = "consumer";
            }
            
            var client = new RestSharp.RestClient("http://192.168.1.5/EnquiryWS/FirstCentralNigeriaWebService.asmx");
            client.Timeout = -1;
            var request = new RestRequest(Method.POST);
            request.AddHeader("Content-Type", "text/xml");

            request.AddParameter("text/xml", body, ParameterType.RequestBody);
            //  request.AlwaysMultipartFormData = true;
            IRestResponse response = client.Execute(request);
            // Response.Write("Cool: "+response.Content);return;
            string enquiryResponse = response.Content;
            //Response.Write(enquiryResponse);return;
            XmlDocument xdoc = new XmlDocument();

            xdoc.LoadXml(enquiryResponse);
            XmlNodeList name = xdoc.GetElementsByTagName("creditConnectResult");
            string json = JsonConvert.SerializeXmlNode(name[0], Newtonsoft.Json.Formatting.None, true);
            string escape = "\\\"";
            string with = "\\\\\\\"";

            string reportData = name[0].InnerText.Replace(escape, with);

            escape = "'";
            with = "&#39;";
            // Response.Write("Hi: "+ reportData);
            reportData = reportData.Replace(escape, with);

            

            if (string.IsNullOrEmpty(reportData))
            {
                Error err = new Error();
                err.error = 1;
                err.message = "An error occured. Please try again in a few minutes.";
                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(err));
                return;
            }
            else
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(constr))
                    {
                        using (SqlCommand cmd = new SqlCommand("sp_insertReportHistory", con))
                        {
                            //Response.Write("I got here");
                            cmd.CommandType = CommandType.StoredProcedure;
                            cmd.Parameters.AddWithValue("@userID", user_id);
                            cmd.Parameters.AddWithValue("@report", reportData);
                            //cmd.Parameters.AddWithValue("@SubscriberID", subscriberID);
                            cmd.Parameters.AddWithValue("@subscriberName", subscriberName);
                            cmd.Parameters.AddWithValue("@subjectName", customerName);
                            //Account info is either bvn for personal
                            //acct or rcNumber for business account
                            cmd.Parameters.AddWithValue("@IDno", bvn);
                            cmd.Parameters.AddWithValue("@userName", customerName);
                            cmd.Parameters.AddWithValue("@AcctNumber", account_info);
                            cmd.Parameters.AddWithValue("@acctType", new_account_type);
                            cmd.Parameters.AddWithValue("@enquiryReason", Reason);
                            cmd.Parameters.AddWithValue("@enquiryProduct", dEnquiryProduct);
                            cmd.Parameters.AddWithValue("@enquiryType", dAccountType);
                            cmd.Parameters.AddWithValue("@source", source);
                            cmd.Parameters.AddWithValue("@target", target);
                            cmd.Parameters.AddWithValue("@DoB", dob);
                            cmd.Parameters.AddWithValue("@DoI", doi);
                            cmd.Parameters.AddWithValue("@consumerName", Consumer);
                            con.Open();
                            cmd.ExecuteNonQuery();
                            con.Close();
                        }
                    }
                }
                catch (Exception msg)
                {
                    Error err = new Error();
                err.error = 1;
                err.message = "An error occured. Please try again in a few minutes.";
                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(err));
                return;
                }

                Error errr = new Error();
                errr.error = 0;
                errr.message = reportData;
                JavaScriptSerializer jsss = new JavaScriptSerializer();
                Context.Response.Write(jsss.Serialize(errr));
                return;
            }

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void ChangePlan(string plan, string package, string user_id){

        Error error = new Error();
        string strquery = "UPDATE ReportSubscription SET subscriptionCategory="+plan+", packageID = '" + package + "' where ID = '" + user_id + "'";
        SqlConnection cn = new SqlConnection(constr);
        cn.Open();
        int i;
        using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
        {
             i = Convert.ToInt32(cmd2.ExecuteScalar());
        }
        cn.Close();

        error.error = i;
        error.message = "successful";


        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(error));
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GetPlanDetails(string user_id){
        int getPackID;
        SubscriptionPackage subs = new SubscriptionPackage();
        using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT packageID FROM ReportSubscription WHERE ID=@userID"))
                {
                    cmd.CommandType = CommandType.Text;
                    cmd.Parameters.AddWithValue("@userID", user_id);
                    cmd.Connection = con;
                    con.Open();
                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {
                        sdr.Read();
                        getPackID = Convert.ToInt32(sdr["packageID"].ToString());
                        sdr.Close();
                        subs.packageID = getPackID.ToString();
                        if (getPackID == 1)
                        {
                            SqlCommand Comm1 = new SqlCommand("select price from oneOffBillingSubscription", con);
                            //con.Open();
                            SqlDataReader DR1 = Comm1.ExecuteReader();
                            Price price = new Price();
                            if (DR1.Read())
                            {
                                subs.price = DR1.GetValue(0).ToString();
                            }

                            //subs.price = "5000";
                            subs.packageName = "One Off Billing";
                            subs.duration = "One Off";
                            subs.reportVolume = "1";
                        }
                        else
                        {
                            using (SqlCommand cmdd = new SqlCommand("SELECT * FROM SubscriptionPackage WHERE packageID=@packageID"))
                            {
                                cmdd.CommandType = CommandType.Text;
                                cmdd.Parameters.AddWithValue("@packageID", getPackID);
                                cmdd.Connection = con;

                                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                                {
                                    sdrr.Read();
                                    subs.price = sdrr["price"].ToString();
                                    //Response.Write(Session["packPrice"].ToString());
                                    subs.packageName = sdrr["packageName"].ToString();
                                    string getVolume = sdrr["reportVolume"].ToString();
                                    if (getVolume == "-1")
                                    {
                                        subs.reportVolume = "Unlimited";
                                    }
                                    else
                                    {
                                        subs.reportVolume = getVolume;
                                    }
                                    subs.duration = sdrr["duration"].ToString() + " Months";

                                }
                            }
                        }
                    }
                    con.Close();

                }
            }
        
        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(subs));

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void ViewHisory(string customer_id, string user_role)
    {
        List<History> hist = new List<History>();
        try
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_CustomerInfo", con))
                {
                    con.Open();
                    //Response.Write(userRole);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userId", customer_id);
                    cmd.Parameters.AddWithValue("@role", user_role);
                    cmd.Parameters.AddWithValue("@dashboard", 1);
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 2);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    int counter = 0;

                    SqlDataReader DR1 = cmd.ExecuteReader();

                    while(DR1.Read())
                    {
                        counter += 1;
                        hist.Add(new History{
                            enquiryType = DR1["enquiryType"].ToString(),
                            enquiryProduct = DR1["enquiryProduct"].ToString(),
                            enquiryDate = DR1["enquiryDate"].ToString(),
                            ConsumerEnquiryResultID = DR1["ConsumerEnquiryResultID"].ToString(),
                            error = 0,
                        });

                    }

                    if(counter == 0){
                        Error err = new Error();
                        err.error = 0;
                        err.message = "No records found";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }else{

                    }


                    //SqlDataAdapter da;
                    //da = new SqlDataAdapter(cmd);

                    //// con.Open();
                    //cmd.ExecuteNonQuery();

                    //DataTable dt = new DataTable();
                    //da.Fill(dt);

                    //reportPreview.DataSource = dt;
                    //reportPreview.DataBind();

                    //if (dt.Rows.Count > 0)
                    //{
                    //    dvNoRecords.Visible = false;
                    //}
                    //else
                    //{
                    //    dvNoRecords.Visible = true;
                    //    viewMoreBtn.Visible = false;

                    //}
                    //con.Close();
                }
            }
        }
        catch (Exception msg)
        {
            Error err = new Error();
                        err.error = 1;
                        err.message = msg.ToString();
                            JavaScriptSerializer jss = new JavaScriptSerializer();
        Context.Response.Write(jss.Serialize(err));
                            return;
        }
        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(hist));
    }

    
    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void ReportHisory(string customer_id, string user_role, string date_from, string date_to, int page_index=1)
    {
        List<History> hist = new List<History>();
        try
        {
            int Type = 1;
            if(date_to == ""){
                date_to = DateTime.Now.AddDays(1).ToShortDateString();
            }else{
                
                date_to = Convert.ToDateTime(date_to).AddDays(1).ToShortDateString();
            }
            //date_from = Convert.ToDateTime(date_from).AddDays(-1).ToShortDateString();

            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_CustomerInfo", con))
                {
                    con.Open();
                    //Response.Write(userRole);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userId", customer_id);
                    cmd.Parameters.AddWithValue("@dateTo", date_to);
                    cmd.Parameters.AddWithValue("@dateFrom", date_from);
                    cmd.Parameters.AddWithValue("@export", 0);
                    cmd.Parameters.AddWithValue("@type", Type);
                    cmd.Parameters.AddWithValue("@Role", user_role);

                    cmd.Parameters.AddWithValue("@PageIndex", page_index);
                    cmd.Parameters.AddWithValue("@PageSize", 5);
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    int counter = 0;

                    SqlDataReader DR1 = cmd.ExecuteReader();
                    while(DR1.Read())
                    {
                        counter += 1;
                        hist.Add(new History{
                            enquiryType = DR1["enquiryType"].ToString(),
                            enquiryProduct = DR1["enquiryProduct"].ToString(),
                            enquiryDate = DR1["enquiryDate"].ToString(),
                            ConsumerEnquiryResultID = DR1["ConsumerEnquiryResultID"].ToString(),
                            error = 0,
                        });

                    }

                    if(counter == 0){
                        Error err = new Error();
                        err.error = 1;
                        err.message = "No records found";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }else{

                    }
                }
            }
        }
        catch (Exception msg)
        {
            Error err = new Error();
            err.error = 1;
            err.message = msg.ToString();
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }
        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(hist));
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void SubscriptionHistory(string customer_id, string user_role, string date_from, string date_to, int page_index=1)
    {
        List<SubHistory> hist = new List<SubHistory>();
        try
        {
            if(date_to == ""){
                date_to = DateTime.Now.AddDays(1).ToShortDateString();
            }else{
                
                date_to = Convert.ToDateTime(date_to).AddDays(1).ToShortDateString();
            }
            //date_from = Convert.ToDateTime(date_from).AddDays(-1).ToShortDateString();

            string Search = null; string dateTo = null; string dateFrom = null; int Type = 1;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_SubscriptionInfo", con))
                {
                    con.Open();
                    //Response.Write(userRole);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userId", customer_id);
                    cmd.Parameters.AddWithValue("@dateTo", date_to);
                    cmd.Parameters.AddWithValue("@dateFrom", date_from);
                    cmd.Parameters.AddWithValue("@export", 0);
                    cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@type", Type);
                    cmd.Parameters.AddWithValue("@Role", user_role);
                    cmd.Parameters.AddWithValue("@acctType", 1);

                    cmd.Parameters.AddWithValue("@PageIndex", page_index);
                    cmd.Parameters.AddWithValue("@PageSize", 5);
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    int counter = 0;

                    SqlDataReader DR1 = cmd.ExecuteReader();

                    while(DR1.Read())
                    {
                        counter += 1;
                        hist.Add(new SubHistory{
                            package = DR1["packageName"].ToString(),
                            category = DR1["SubscriptionCategory"].ToString(),
                            start_date = Convert.ToDateTime(DR1["Subscription_start_timestamp"].ToString()).ToShortDateString(),
                            end_date = Convert.ToDateTime(DR1["Subscription_end_timestamp"].ToString()).ToShortDateString(),
                            error = 0,
                        });

                    }

                    if(counter == 0){
                        Error err = new Error();
                        err.error = 1;
                        err.message = "No records found";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }else{

                    }

                }
            }
        }
        catch (Exception msg)
        {
            Error err = new Error();
            err.error = 1;
            err.message = msg.ToString();
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }
        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(hist));

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void PaymentHistory(string customer_id, string user_role, string date_from, string date_to, int page_index=1)
    {
        List<PayHistory> hist = new List<PayHistory>();
        try
        {
            if(date_to == ""){
                date_to = DateTime.Now.AddDays(1).ToShortDateString();
            }else{
                date_to = Convert.ToDateTime(date_to).AddDays(1).ToShortDateString();
            }
            //date_from = Convert.ToDateTime(date_from).AddDays(-1).ToShortDateString();

            string Search = null; string dateTo = null; string dateFrom = null; int Type = 1;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_PaymentInfo", con))
                {
                    con.Open();
                    //Response.Write(userRole);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userId", customer_id);
                    cmd.Parameters.AddWithValue("@dateTo", date_to);
                    cmd.Parameters.AddWithValue("@dateFrom", date_from);
                    cmd.Parameters.AddWithValue("@export", 0);
                    cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@type", Type);
                    cmd.Parameters.AddWithValue("@Role", user_role);

                    cmd.Parameters.AddWithValue("@PageIndex", page_index);
                    cmd.Parameters.AddWithValue("@PageSize", 5);
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    int counter = 0;

                    SqlDataReader DR1 = cmd.ExecuteReader();

                    while(DR1.Read())
                    {
                        int serialNumber = Convert.ToInt32(DR1["RowNumber"].ToString());
                        //Response.Write("Ok "+ serialNumber);
                        string paymentNo = DR1["payment_id"].ToString();
                        string initiator_user_id = DR1["initiator_user_id"].ToString();//for admin table
                        string initiator_user_Name = DR1["CustomerName"].ToString();//for admin table
                        string amount = DR1["amount"].ToString();
                        string status = DR1["paymentStatus"].ToString();
                        string subscriptionType = DR1["subscriptiontype"].ToString();
                        string paymentDate = Convert.ToDateTime(DR1["date"].ToString()).ToShortDateString();
                        string paymentAuthorization = DR1["authorization"].ToString();
                        string subscriptionProcessCompleted = DR1["subscriptionProcessCompleted"].ToString();

                        if (status == "pending" || status == "failed")
                        {
                            paymentAuthorization = "N/A";
                        }
                        if (subscriptionProcessCompleted == "0" && status == "success" && user_role == "1")
                        {
                            paymentAuthorization = paymentNo;
                        }
                        if (subscriptionType == "1")
                        {
                            subscriptionType = "One Off";
                        }
                        else if (subscriptionType == "2")
                        {
                            subscriptionType = "Monthly Plan";
                        }
                        counter += 1;
                        hist.Add(new PayHistory{
                            amount = amount,
                            status = status,
                            type = subscriptionType,
                            date = paymentDate,
                            auth = paymentAuthorization,
                            error = 0,
                        });

                    }

                    if(counter == 0){
                        Error err = new Error();
                        err.error = 1;
                        err.message = "No records found";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }else{

                    }

                }
            }
        }
        catch (Exception msg)
        {
            Error err = new Error();
            err.error = 1;
            err.message = msg.ToString();
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }
        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(hist));

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void TotalRecords(string customer_id)
    {

        TotalRecords records = new TotalRecords();
        try
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_getUserInfo", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userID", customer_id);
                    //cmd.Parameters.AddWithValue("@subscriptionType", sess_subscriptionPackage);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds != null)
                    {
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            string reportCount = ds.Tables[0].Rows[0]["reportCount"].ToString();
                            string totalCount = ds.Tables[0].Rows[0]["TotalGeneratedReports"].ToString();
                            string Expire = ds.Tables[0].Rows[0]["ExpirationDate"].ToString();
                            string subscriptionDates = ds.Tables[0].Rows[0]["SubscriptionDate"].ToString();
                            string lastNotifie = ds.Tables[0].Rows[0]["LastNotified"].ToString();
                            // string lastNotified = Convert.ToDateTime(ds.Tables[0].Rows[0]["LastNotified"].ToString()).ToString("MMM dd, yyyy");
                            string packageName = ds.Tables[0].Rows[0]["packageName"].ToString();
                            string reportVolume = ds.Tables[0].Rows[0]["reportVolume"].ToString();
                            string AcctType = ds.Tables[0].Rows[0]["AccountType"].ToString();
                            //string FraudCount = ds.Tables[0].Rows[0]["FraudAlert"].ToString();
                            //string iTracker = ds.Tables[0].Rows[0]["iTracker"].ToString();
                            // string fraudAlert = ds.Tables[0].Rows[0]["fraudAlerting"].ToString();
                            string reportHistory = ds.Tables[0].Rows[0]["reportHistory"].ToString();
                            //string iMonitor = ds.Tables[0].Rows[0]["iMonitor"].ToString();
                            string SubCategory = ds.Tables[0].Rows[0]["SubscriptionCategory"].ToString();
                            string userRole = ds.Tables[0].Rows[0]["Role"].ToString();
                            //Response.Write(fraudAlert);
                            //return;
                            //int packageID = Convert.ToInt32(ds.Tables[0].Rows[0]["packageID"]); 
                          
                          string subscriptionDate = "";
                            string Expires = "";
                            string lastNotified = "";

                            if(DBNull.Value.Equals(subscriptionDates) || subscriptionDates == ""){   
                            }else{
                                
                                subscriptionDate = Convert.ToDateTime(subscriptionDates).ToString("MMM dd, yyyy");
                            }

                            if(DBNull.Value.Equals(Expire) || Expire == ""){   
                            }else{
                                
                                Expires = Convert.ToDateTime(Expire).ToString("MMM dd, yyyy");
                            }

                            if(DBNull.Value.Equals(lastNotifie) || lastNotifie == ""){
                            }else{
                                
                                lastNotified = Convert.ToDateTime(lastNotifie).ToString("MMM dd, yyyy");
                            }






                            if (userRole == "Admin")
                            {

                            }

                            //if (fraudAlert == "1")
                            //{ 
                            //    fraudCounter.Visible = true;
                            //    if (FraudCount == null || FraudCount == "")
                            //    {
                            //        FraudCount = "0";
                            //    }
                            //}

                            //if (iTracker == "1")
                            //{
                            //    trackerCounter.Visible = true;

                            //    if (iMonitor == null || iMonitor == "")
                            //    {
                            //        iMonitor = "0";
                            //    }
                            //}

                            //if (reportHistory == "1")
                            //{

                            //}
                            if (reportCount == null || reportCount == "")
                            {
                                reportCount = "0";
                            }

                            if (AcctType == null || AcctType == null)
                            {
                                AcctType = "N/A";
                            }
                            else if (AcctType == "1")
                            {
                                AcctType = "Personal";
                            }
                            else
                            {
                                AcctType = "Corporate";
                            }

                            if (totalCount == null || totalCount == "")
                            {
                                totalCount = "0";
                            }

                            if (Expires == null || Expires == "")
                            {
                                Expires = "N/A";
                            }

                            if (subscriptionDate == null || subscriptionDate == "")
                            {
                                subscriptionDate = "N/A";
                            }

                            if (lastNotified == null || lastNotified == "")
                            {
                                lastNotified = "N/A";
                            }


                            if (packageName == null || packageName == "")
                            {
                                packageName = "N/A";
                            }

                            if (SubCategory == "1")
                            {
                                packageName = "One-Off";
                                reportVolume = "1";
                            }

                            int skipCalc = 0;
                            if (reportVolume == null || reportVolume == "")
                            {
                                reportVolume = "0";
                            }
                            else if (reportVolume == "-1")
                            {
                                //progBar.Visible = false;
                                reportVolume = "&#8734;";
                                skipCalc = 1;
                            }

                            //lblfraudAlert.Text = FraudCount;
                            records.error = 0;
                            records.totalCount = totalCount.ToString();
                            records.Expires = Expires;
                            records.subscriptionDate = subscriptionDate;
                            records.lastNotified = lastNotified;
                            records.packageName = packageName;
                            records.reportVolume = reportVolume;
                            records.reportCount = reportCount.ToString();
                            records.AcctType = AcctType;
                            records.userRole = userRole;
                            //lblTracker.Text = iMonitor;

                            //    if (skipCalc == 0)
                            //    {
                            //        decimal packageVolume = Convert.ToInt32(reportVolume);
                            //        decimal repCount = Convert.ToInt32(reportCount);

                            //        if (repCount != 0)
                            //        {
                            //            // Response.Write(" : repCount : " + repCount + " : packageVolume : " + packageVolume);
                            //            if (repCount <= packageVolume)
                            //            {
                            //                //float i = repCount / packageVolume;
                            //                decimal i = Math.Round(repCount / packageVolume, 2) * 100;
                            //                int useI = Convert.ToInt32(i);

                            //                progressBar.Style.Add("width", useI.ToString() + '%');
                            //                lblVolumePercentage.Text = useI.ToString() + '%';
                            //                //progressBar.Attributes.Add("class", "BackgroundImg");
                            //                //Response.Write("packageVolume : " + packageVolume);
                            //                //Response.Write("i : " + useI);
                            //            }
                            //        }
                            //        else
                            //        {
                            //            progressBar.Style.Add("width", "0%");
                            //            lblVolumePercentage.Text = "0";
                            //        }
                            //    }
                            //}
                            //else
                            //{

                            //}
                        }
                    }
                }
            }
        }
        catch (Exception msg)
        {
            records.error = 1;
            records.message = msg.ToString();
        }

        JavaScriptSerializer js = new JavaScriptSerializer();
        Context.Response.Write(js.Serialize(records));

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void Authenticate(string customer_id, string mode){

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_Authenticate", con))
            {
                //  Response.Write(Authenticate);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@authenticate", mode);
                cmd.Parameters.AddWithValue("@userID", customer_id); //sess_systemUserId
                con.Open();
                int k = cmd.ExecuteNonQuery();
                if (k != 0)
                {
                    Error err = new Error();
                    err.error = 0;
                    err.message = "Saved successfully";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }
                else{
                    Error err = new Error();
                    err.error = 1;
                    err.message = "Something went wrong!";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }
                con.Close();
            }
        }
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GAuth(){

        string AuthenticationCode; 
        string AuthenticationTitle = "B2C";
        string AuthenticationBarCodeImage; string AuthenticationManualCode;

            Guid guid = Guid.NewGuid();
            String uniqueUserKey = Convert.ToString(guid).Replace("-", "").Substring(0, 10);
            AuthenticationCode = uniqueUserKey;

            Dictionary<String, String> result = new Dictionary<String, String>();
            TwoFactorAuthenticator tfa = new TwoFactorAuthenticator();

            //Set organisation name, QR purpose, Code hidden in QR, Width of QR, Height of QR
            var setupInfo = tfa.GenerateSetupCode("FirstCentral Credit Bureau", AuthenticationTitle, AuthenticationCode, 300, 300);
            if (setupInfo != null)
            {
                AuthenticationBarCodeImage = setupInfo.QrCodeSetupImageUrl;
                AuthenticationManualCode = setupInfo.ManualEntryKey;

                GooAuth gg = new GooAuth();
                gg.error = 0;
                gg.image_url = AuthenticationBarCodeImage;
                gg.text = AuthenticationManualCode;
                gg.code = AuthenticationCode;

                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(gg));
                return;
            }
            Error errr = new Error();
            errr.error = 1;
            errr.message = "Error generating google authentication pin";
            JavaScriptSerializer jsss = new JavaScriptSerializer();
            Context.Response.Write(jsss.Serialize(errr));
            return;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GValidate(string pin, string user_id, string AuthenticationCode){

        TwoFactorAuthenticator tfa = new TwoFactorAuthenticator();
        Boolean a = tfa.ValidateTwoFactorPIN(AuthenticationCode, pin);

        //Boolean status = ValidateTwoFactorPIN(pin);
        if (a)
        {
            using (SqlConnection connect = new SqlConnection(constr))
            {
                using (SqlCommand cmmd = new SqlCommand("sp_InsertAuthCode", connect))
                {
                    connect.Open();
                    cmmd.CommandType = CommandType.StoredProcedure;
                    cmmd.Parameters.AddWithValue("@authenCode", AuthenticationCode);
                    cmmd.Parameters.AddWithValue("@userID", user_id);
                    cmmd.ExecuteNonQuery();
                    JavaScriptSerializer js = new JavaScriptSerializer();
                }
                connect.Close();
            }
        }
        else
        {
            Error err = new Error();
            err.error = 1;
            err.message = "Error, wrong pin entered";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }
        Error err1 = new Error();
        err1.error = 0;
        err1.message = "Your entered pin is correct";
        JavaScriptSerializer jss1 = new JavaScriptSerializer();
        Context.Response.Write(jss1.Serialize(err1));
        return;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void initiateNewPayment(string userId, string dis_paymentRef, string dis_amount,  int subscriptionType){
        string getCategory;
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
                    getCategory =sdrr["subscriptionCategory"].ToString();
                }
                con.Close();
            }
        }
        try
        { 
        SqlConnection cn = new SqlConnection(constr);
        SqlDataAdapter da = new SqlDataAdapter();
        SqlCommand cmd = new System.Data.SqlClient.SqlCommand();
        DataTable getPayments = new DataTable();

        var time = DateTime.Now;
        string today = time.ToString("yyyy-MM-dd hh:mm:ss");

        string insertCommand = "INSERT INTO payments ([initiator_user_id],[payment_id], [amount], [paymentStatus], [subscriptiontype], [date]) VALUES ('" + userId + "', '" + dis_paymentRef + "', '" + dis_amount + "', 'pending', '" + getCategory + "', '" + today + "'); SELECT SCOPE_IDENTITY()";
            try
            {
                cn.Open();
                using (SqlCommand cmd1 = new SqlCommand(insertCommand, cn))
                {
                    int newPaymentId = Convert.ToInt32(cmd1.ExecuteScalar());
                    cn.Close();
                    Error err = new Error();
                    err.error = 0;
                    err.message = newPaymentId.ToString();
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }

            }

            catch (Exception error)
            {
                    Error err = new Error();
                    err.error = 1;
                    err.message = "Error";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
            }
        }
       
        catch (Exception error)
        {
            Error err = new Error();
            err.error = 1;
            err.message = "Error";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void ConfirmPayment(string paymentRef){
        globalAccessCodes paymentfunctions = new globalAccessCodes();
        DataTable paymentDataTable = new DataTable();
        string iniPaymentId;
        int confirmType = 0;
        paymentDataTable = paymentfunctions.confirmTransactionRef(paymentRef, confirmType);
        if (paymentDataTable.Rows.Count > 0){
            foreach (DataRow userRow in paymentDataTable.Rows)
            {
                string paymentRowID = userRow["ID"].ToString();
                string paymentId = userRow["payment_id"].ToString();
                iniPaymentId = userRow["initiator_user_id"].ToString();
                int dbamount = Convert.ToInt32(userRow["amount"]);
                string type = userRow["subscriptiontype"].ToString();

                globalAccessCodes paymentfunctions1 = new globalAccessCodes();
                DataTable paymentDataTable1 = new DataTable();
                paymentDataTable1 = paymentfunctions1.confirmFromPaystack(paymentId);
                if (paymentDataTable1.Rows.Count > 0){
                    globalAccessCodes paymentfunctions2 = new globalAccessCodes();
                    foreach (DataRow paymentRow in paymentDataTable1.Rows){
                        string transactionStatus = paymentRow["status"].ToString();
                        if (transactionStatus == "success"){
                            string paymentAuthorization = paymentRow["authorization"].ToString();
                           long paymentAmount = Convert.ToInt64(paymentRow["amount"]);
                            if (paymentAmount < (long)dbamount * 100)
                            {
                                paymentfunctions2.updatePayment(paymentRowID, "Amount disparity", paymentAuthorization, iniPaymentId);
                                Error err = new Error();
                                err.error = 1;
                                err.message = "Could not complete. There is disparity between expected amount and amount paid";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                            }else{
                                paymentfunctions2.updatePayment(paymentRowID, "success", paymentAuthorization, iniPaymentId);
                                Payment pay = new Payment();
                                pay.message = "successful"; 
                                pay.iniPaymentId = iniPaymentId.ToString();
                                pay.payment_id = paymentId;
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(pay));
                                return;
                            }

                        }else{
                            paymentfunctions2.updatePayment(paymentRowID, "failed", "", iniPaymentId);
                            Error err = new Error();
                            err.error = 1;
                            err.message = "Payment failed.";
                            JavaScriptSerializer jss = new JavaScriptSerializer();
                            Context.Response.Write(jss.Serialize(err));
                            return;
                        }
                    }

                }else{
                    Error err = new Error();
                    err.error = 1;
                    err.message = "Unable to confirm your payment at this time";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }

            }

        }else{
            Error err = new Error();
            err.error = 1;
            err.message = "Invalid payment confirmation link. Kindly note that your payment might have already been confirmed. <br />You can sign into your dashboard to see status of your payment";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
            
        }

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void VerifyConsumer(string user_id, string email){
        string bvn;
        DataSet ds1 = new DataSet();
        string firstName; string lastName; string dob;

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT BusinessName,FirstName,MiddleName,LastName,DOI,DOB,Email,Contact,BVN,AcctInfo,DateCreated,AccountType  FROM ReportSubscription WHERE email=@email"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    firstName = sdr["FirstName"].ToString();
                    lastName = sdr["MiddleName"].ToString();
                    dob = sdr["DOB"].ToString();
                    //user.dob = Convert.ToDateTime(sdr["DOB"].ToString()).ToString("dd/MM/yyyy");
                }
            }
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmddd = new SqlCommand("SELECT BVN FROM ReportSubscription WHERE ID=@userID", con))
            {
                cmddd.CommandType = CommandType.Text;
                cmddd.Parameters.AddWithValue("@userID", user_id);
                cmddd.Connection = con;
                con.Open();
                using (SqlDataReader sdrr = cmddd.ExecuteReader())
                {
                    sdrr.Read();
                    bvn = (sdrr["BVN"].ToString());
                }
                con.Close();
            }
        }

        try
        {
            using (SqlConnection con = new SqlConnection(conString))
            {
                 SqlCommand cmdd = new SqlCommand(@"SELECT TOP (1) 
                  IdentificationNumber
                  , aa.ConsumerId
                      , TelephoneNumber
                      , c.Email
	                  ,d.Surname
	                  ,d.FirstName
	                  ,d.BirthDate
                  FROM [XDSNigeriaConsumer].[dbo].[ConsumerNumber]aa
                --   FROM[XDSNigeriaCommercial].[dbo].[Commercial] a
                  inner join[XDSNigeriaConsumer].[dbo].[ConsumerTelephone] b
                  on aa.ConsumerId = b.ConsumerID
                  inner join [XDSNigeriaConsumer].[dbo].[ConsumerEMail] c
                  on c.ConsumerID = aa.ConsumerId
                  inner join [XDSNigeriaConsumer].[dbo].[ConsumerName] d
                  on d.consumerID = aa.consumerId
                  where aa.IdentificationNumber = @RegNum", con);
                cmdd.Parameters.AddWithValue("@RegNum", bvn);
                SqlDataAdapter daa = new SqlDataAdapter(cmdd);
                daa.Fill(ds1);
                con.Open();
                
                if (ds1.Tables[0].Rows.Count > 0)
                {
                    string oPhone = (ds1.Tables[0].Rows[0]["TelephoneNumber"].ToString());
                    string oEmail = (ds1.Tables[0].Rows[0]["Email"].ToString());
                    string oBVN = (ds1.Tables[0].Rows[0]["IdentificationNumber"].ToString());
                    string ofName = (ds1.Tables[0].Rows[0]["FirstName"].ToString());
                    string olName = (ds1.Tables[0].Rows[0]["Surname"].ToString());
                    string odob = (ds1.Tables[0].Rows[0]["BirthDate"].ToString());

                    using (SqlConnection conn = new SqlConnection(constr))
                        {
                            string query = "Insert into bvnAPIVerificationInformation values(@subscriberID,@bvnStatus,@first_name,@last_name,@dob,@phone,@bvn)";
                            using (SqlCommand cmd = new SqlCommand(query))
                            {
                                cmd.Connection = conn;
                                conn.Open();
                                cmd.Parameters.AddWithValue("@subscriberID", user_id);
                                cmd.Parameters.AddWithValue("@bvnStatus", "true");
                                cmd.Parameters.AddWithValue("@first_name", ofName);
                                cmd.Parameters.AddWithValue("@last_name", olName);
                                cmd.Parameters.AddWithValue("@dob", odob);
                                cmd.Parameters.AddWithValue("@phone", oPhone);
                                cmd.Parameters.AddWithValue("@bvn", oBVN);
                                cmd.ExecuteNonQuery();
                                conn.Close();
                                //Response.Write("Successful Registration");

                            }
                        }
                    
                    if(!String.Equals(Convert.ToDateTime(odob.ToString()).ToString("yyyy-MM-dd"),Convert.ToDateTime(dob).ToString("yyyy-MM-dd"))){
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Incorrect DOB";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    else if ((String.Equals(ofName.ToLower(), firstName.ToLower()) || String.Equals(ofName.ToLower(), lastName.ToLower()))){
                        if (oPhone == "" && oEmail == "")
                        {
                            Error err = new Error();
                            err.error = 1;
                            err.message = "No Verification";
                            JavaScriptSerializer jss = new JavaScriptSerializer();
                            Context.Response.Write(jss.Serialize(err));
                            return;
                        }else
                        {
                            Error err = new Error();
                            err.error = 0;
                            err.message = "sucessful";
                            JavaScriptSerializer jss = new JavaScriptSerializer();
                            Context.Response.Write(jss.Serialize(err));
                            return;
                        }
                    }
                    else
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Incorrect Name";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    
                }else{
                    Error error = new Error();
                    error.error = 1;
                    error.message = "Incorrect BVN";
                    JavaScriptSerializer js = new JavaScriptSerializer();
                    Context.Response.Write(js.Serialize(error));
                    return;
                }
            }
        }catch(Exception e){
            using (SqlConnection conn = new SqlConnection(constr))
                {
                    try
                    {
                        SqlCommand cmd = new SqlCommand("update ReportSubscription set verificationStatus=@status where ID=@id", conn);
                        cmd.Parameters.AddWithValue("@status", 2); //2 REPRESENT that the BVN supplied doesn't exist or incorrect
                        cmd.Parameters.AddWithValue("@id", user_id);
                        if (conn.State == ConnectionState.Closed)
                        {
                            conn.Open();
                        }
                        cmd.ExecuteNonQuery();
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Incorrect BVN";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    catch (Exception ex)
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Incorrect BVN";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;

                    }
                }
        }

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void UpdateBVN(string user_id, string bvn, string email){
        int bvnCount = 0;
        int attempts;
        DataSet ds1 = new DataSet();
        DataSet ds = new DataSet();

        string oPhone; string oEmail; string oBVN; string ofName; string olName; string odob    ;

        string firstName; string lastName; string dob;

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT BusinessName,FirstName,MiddleName,LastName,DOI,DOB,Email,Contact,BVN,AcctInfo,DateCreated,AccountType  FROM ReportSubscription WHERE email=@email"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    firstName = sdr["FirstName"].ToString();
                    lastName = sdr["MiddleName"].ToString();
                    dob = sdr["DOB"].ToString();
                }
            }
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmdd = new SqlCommand(@"select bvnCount from Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(ds1);
            
            if (ds1 != null)
            {
                if (ds1.Tables[0].Rows.Count > 0)
                {
                    bvnCount = Convert.ToInt32(ds1.Tables[0].Rows[0]["bvnCount"].ToString());
                    
                }
            }
        }

        using (SqlConnection con1 = new SqlConnection(constr))
        {
            SqlCommand cmd1 = new SqlCommand(@"select * from ReportSubscription WHERE ID=@userID", con1);
            cmd1.Parameters.AddWithValue("@userID", user_id);
            SqlDataAdapter da = new SqlDataAdapter(cmd1);
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                string nullAttempts = ds.Tables[0].Rows[0]["attemptcount"].ToString();
                
                if (nullAttempts == "")
                {
                    nullAttempts = "0";
                }
                attempts = Convert.ToInt32(nullAttempts);

                if (attempts == bvnCount)
                {
                    Error err = new Error();
                    err.error = 1;
                    err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact FCB";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }else
                {
                    using (SqlConnection con2 = new SqlConnection(constr))
                    {
                        using (SqlCommand cmdd = new SqlCommand(@"SELECT TOP (1) 
                                  IdentificationNumber
                                  , aa.ConsumerId
                                      , TelephoneNumber
                                      , c.Email
	                                  ,d.Surname
	                                  ,d.FirstName
	                                  ,d.BirthDate
                                  FROM [XDSNigeriaConsumer].[dbo].[ConsumerNumber]aa
                                --   FROM[XDSNigeriaCommercial].[dbo].[Commercial] a
                                  inner join[XDSNigeriaConsumer].[dbo].[ConsumerTelephone] b
                                  on aa.ConsumerId = b.ConsumerID
                                  inner join [XDSNigeriaConsumer].[dbo].[ConsumerEMail] c
                                  on c.ConsumerID = aa.ConsumerId
                                  inner join [XDSNigeriaConsumer].[dbo].[ConsumerName] d
                                  on d.consumerID = aa.consumerId
                                  where aa.IdentificationNumber = '" + bvn + "'", con2))
                            {
                                cmdd.CommandType = CommandType.Text;
                                cmdd.Connection = con2;
                                con2.Open();
                                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                                {
                                    if (sdrr.Read())
                                    {
                                        oPhone = sdrr["TelephoneNumber"].ToString();
                                        oEmail = sdrr["Email"].ToString();
                                        oBVN = sdrr["IdentificationNumber"].ToString();
                                        ofName = sdrr["FirstName"].ToString();
                                        olName = sdrr["Surname"].ToString();
                                        odob = sdrr["BirthDate"].ToString();
                                        using (SqlConnection conn = new SqlConnection(constr)){
                                            try
                                            {   
                                                SqlCommand cmd = new SqlCommand("update ReportSubscription set attemptCount=0, BVN=@myBVN where ID=@id", conn);
                                                cmd.Parameters.AddWithValue("@myBVN", bvn);
                                                cmd.Parameters.AddWithValue("@id", user_id);
                                                if (conn.State == ConnectionState.Closed)
                                                {
                                                    conn.Open();
                                                }
                                                cmd.ExecuteNonQuery();
                                                
                                            }
                                            catch(Exception ex)
                                            {
                                                Error err = new Error();
                                                err.error = 1;
                                                err.message = ex.ToString();
                                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                                Context.Response.Write(jss.Serialize(err));
                                                return;
                                            }
                                        }

                                        using (SqlConnection conn = new SqlConnection(constr))
                                        {
                                            string query = "Insert into bvnAPIVerificationInformation values(@subscriberID,@bvnStatus,@first_name,@last_name,@dob,@phone,@bvn)";
                                            using (SqlCommand cmd = new SqlCommand(query))
                                            {
                                                cmd.Connection = conn;
                                                conn.Open();
                                                cmd.Parameters.AddWithValue("@subscriberID", user_id);
                                                cmd.Parameters.AddWithValue("@bvnStatus", "true");
                                                cmd.Parameters.AddWithValue("@first_name", ofName);
                                                cmd.Parameters.AddWithValue("@last_name", olName);
                                                cmd.Parameters.AddWithValue("@dob", odob);
                                                cmd.Parameters.AddWithValue("@phone", oPhone);
                                                cmd.Parameters.AddWithValue("@bvn", oBVN);
                                                cmd.ExecuteNonQuery();
                                                conn.Close();
                                                //Response.Write("Successful Registration");

                                            }
                                        }


                                        if ((String.Equals(ofName.ToLower(), firstName.ToLower()) || String.Equals(ofName.ToLower(), lastName.ToLower())) && (String.Equals(olName.ToLower(), firstName.ToLower()) || String.Equals(olName.ToLower(), lastName.ToLower())))
                                        {
                                            Error err = new Error();
                                            err.error = 0;
                                            err.message = "successful";
                                            JavaScriptSerializer jss = new JavaScriptSerializer();
                                            Context.Response.Write(jss.Serialize(err));
                                            return;
                                        }else{
                                            Error err = new Error();
                                            err.error = 2;
                                            err.message = "Name Incorrect, Contact  FCB ";
                                            JavaScriptSerializer jss = new JavaScriptSerializer();
                                            Context.Response.Write(jss.Serialize(err));
                                            return;
                                        }

                                        if (!String.Equals(Convert.ToDateTime(odob.ToString()).ToString("yyyy-MM-dd"), dob.ToString()))
                                        {
                                            Error err = new Error();
                                            err.error = 3;
                                            err.message = "Date Incorrect, Contact  FCB";
                                            JavaScriptSerializer jss = new JavaScriptSerializer();
                                            Context.Response.Write(jss.Serialize(err));
                                            return;
                                        }
                                    }else
                                    {
                                        attempts = attempts + 1;
                                        string strquery = "UPDATE ReportSubscription SET attemptcount = '" + attempts + "' where ID = '" + user_id + "'";
                                        SqlConnection cn = new SqlConnection(constr);
                                        cn.Open();
                                        using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
                                        {
                                            cmd2.ExecuteScalar();
                                        }
                                        cn.Close();

                                        if (attempts == bvnCount)
                                        {
                                            string[] useSmtpCredentials = smtpCredentials.Split(',');
                                            string FilePath = Server.MapPath("~/EmailTemplate/BvnEmailTemp.html");
                                            StreamReader str = new StreamReader(FilePath);
                                            string MailText = str.ReadToEnd();
                                            str.Close();

                                            string subject = "BVN Verification Process";

                                            //Base class for sending email
                                            MailMessage _mailmsg = new MailMessage();

                                            //Make TRUE because our body text is html
                                            _mailmsg.IsBodyHtml = true;

                                            //Set From Email ID
                                            _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                                            //Set To Email ID
                                            _mailmsg.To.Add(email);

                                            //Set Subject
                                            _mailmsg.Subject = subject;

                                            //Set Body Text of Email 
                                            _mailmsg.Body = MailText;


                                            System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], email, "Credit Connect", MailText);
                                            //pasing the Gmail credentials to send the email

                                            System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

                                            System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                                            mailclient.EnableSsl = true;
                                            mailclient.UseDefaultCredentials = false;
                                            mailclient.Credentials = mailAuthenticaion;
                                            mail.IsBodyHtml = true;
                                            mailclient.Send(_mailmsg);

                                            Error err = new Error();
                                            err.error = 1;
                                            err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact  FCB";
                                            JavaScriptSerializer jss = new JavaScriptSerializer();
                                            Context.Response.Write(jss.Serialize(err));
                                            return;

                                        }else{
                                            Error err = new Error();
                                            err.error = 1;
                                            err.message = "Supplied BVN does not match the BVN  information. You have " + (attempts) + " failed update attempt. Your account will be locked after " + (bvnCount) + " failed update attempt";
                                            JavaScriptSerializer jss = new JavaScriptSerializer();
                                            Context.Response.Write(jss.Serialize(err));
                                            return;
                                        }
                                    }
                                }
                            }
                    }
                }
            }else
            {
                Error err = new Error();
                err.error = 1;
                err.message = "error";
                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(err));
                return;
            }
        }

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void UpdateName(string user_id, string first_name, string last_name, string email){
        int attempts; int nameCount = 0;
        DataSet ds1 = new DataSet();
        DataSet ds = new DataSet();
        string getFname, getLname;

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmdd = new SqlCommand(@"select nameCount from Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(ds1);

            if (ds1 != null)
            {
                if(ds1.Tables[0].Rows.Count > 0)
                {
                  nameCount = Convert.ToInt32(ds1.Tables[0].Rows[0]["nameCount"].ToString());
                }
            }
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand(@"select * from ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", user_id);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);

            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string nullAttempts = ds.Tables[0].Rows[0]["attemptcount"].ToString();

                    if (nullAttempts == "")
                    {
                        nullAttempts = "0";
                    }
                    attempts = Convert.ToInt32(nullAttempts);

                    if (attempts == nameCount)
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact FCB";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    else
                    {
                        using (SqlCommand cmdd = new SqlCommand("SELECT first_name, last_name  FROM bvnAPIVerificationInformation WHERE subscriberID = '" + user_id + "'"))
                        {
                            cmdd.CommandType = CommandType.Text;
                            cmdd.Connection = con;
                            con.Open();
                            using (SqlDataReader sdr = cmdd.ExecuteReader())
                            {
                                sdr.Read();
                                getFname = sdr["first_name"].ToString();
                                getLname = sdr["last_name"].ToString();
                            }
                            con.Close();
                        }

                        if ((String.Equals(getFname.ToLower(), first_name.ToLower()) || String.Equals(getFname.ToLower(), last_name.ToLower())) && (String.Equals(getLname.ToLower(), last_name.ToLower()) || String.Equals(getLname.ToLower(), first_name.ToLower()) ))
                        {
                            using (SqlConnection conn = new SqlConnection(constr))
                            {
                                try
                                {
                                    cmd = new SqlCommand("update ReportSubscription set attemptCount =0,  Firstname=@fName, LastName=@lName where ID=@userID", conn);
                                    cmd.Parameters.AddWithValue("@fName", getFname);
                                    cmd.Parameters.AddWithValue("@lName", getLname);
                                    cmd.Parameters.AddWithValue("@userID", user_id);

                                    if (conn.State == ConnectionState.Closed)
                                    {
                                        conn.Open();
                                    }
                                    cmd.ExecuteNonQuery();

                                    Error err = new Error();
                                    err.error = 0;
                                    err.message = "successful";
                                    JavaScriptSerializer jss = new JavaScriptSerializer();
                                    Context.Response.Write(jss.Serialize(err));
                                    return;
                                    
                                }
                                catch (Exception ex)
                                {
                                    Error err = new Error();
                                    err.error = 1;
                                    err.message = ex.ToString();
                                    JavaScriptSerializer jss = new JavaScriptSerializer();
                                    Context.Response.Write(jss.Serialize(err));
                                    return;
                                }
                            }
                        }
                        else
                        {
                            attempts = attempts + 1;
                            string strquery = "UPDATE ReportSubscription SET attemptcount = '" + attempts + "' where ID = '" + user_id + "'";
                            SqlConnection cn = new SqlConnection(constr);
                            cn.Open();
                            using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
                            {
                                cmd2.ExecuteScalar();
                            }
                            cn.Close();

                            if (attempts == nameCount)
                            {
                                string[] useSmtpCredentials = smtpCredentials.Split(',');
                                string FilePath = Server.MapPath("~/EmailTemplate/NameEmailTemp.html");
                                StreamReader str = new StreamReader(FilePath);
                                string MailText = str.ReadToEnd();
                                str.Close();

                                string subject = "Customer Name Verification Process";

                                //Base class for sending email
                                MailMessage _mailmsg = new MailMessage();

                                //Make TRUE because our body text is html
                                _mailmsg.IsBodyHtml = true;

                                //Set From Email ID
                                _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                                //Set To Email ID
                                _mailmsg.To.Add(email);

                                //Set Subject
                                _mailmsg.Subject = subject;

                                //Set Body Text of Email 
                                _mailmsg.Body = MailText;

                                System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], email, "Credit Connect", MailText);
                                //pasing the Gmail credentials to send the email

                                System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

                                System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                                mailclient.EnableSsl = true;
                                mailclient.UseDefaultCredentials = false;
                                mailclient.Credentials = mailAuthenticaion;
                                mail.IsBodyHtml = true;
                                mailclient.Send(_mailmsg);

                                Error err = new Error();
                                err.error = 1;
                                err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts.Contact FCB";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;

                            }
                            else
                            {
                                Error err = new Error();
                                err.error = 1;
                                err.message = "Supplied name does not match the bvn information. You have " + (attempts) + " failed update attempt. Your account will be locked after " + (nameCount) + " failed update attempt";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                            }
                        }
                    }
                }
            }

        }
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void UpdateBusinessName(string user_id, string business_name, string email){
        int attempts; int nameCount = 0;
        DataSet ds1 = new DataSet();
        DataSet ds = new DataSet();
        DataSet ds2 = new DataSet();
        //string BusinessName = "";
        string getBusinessName = "";

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmdd = new SqlCommand(@"select nameCount from Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(ds1);

            if (ds1 != null)
            {
                if(ds1.Tables[0].Rows.Count > 0)
                {
                  nameCount = Convert.ToInt32(ds1.Tables[0].Rows[0]["nameCount"].ToString());
                }
            }
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand(@"select * from ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", user_id);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);

            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string BusinessName = ds.Tables[0].Rows[0]["BusinessName"].ToString();
                    string nullAttempts = ds.Tables[0].Rows[0]["attemptcount"].ToString();

                    if (nullAttempts == "")
                    {
                        nullAttempts = "0";
                    }
                    attempts = Convert.ToInt32(nullAttempts);

                    if (attempts == nameCount)
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact FCB";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    else
                    {
                        using (SqlConnection conn = new SqlConnection(conString))
                        {
                            SqlCommand cmndd = new SqlCommand(@"SELECT TOP (1) 
                              BusinessName
                              , aa.CommercialID

                                  ,[BusinessName]
                                  ,[DateOfIncorporation]
                                  ,[BusinessRegistrationNumber]
                                  ,[PreviousRegistrationNumber]
                                  ,[TaxIdentificationNumber]
                                  ,[CustomerID]
                                  , b.CommercialTelephone
                                  , c.CommercialEmail
                              FROM[XDSNigeriaCommercial].[dbo].[Commercial] aa
                            --   FROM[XDSNigeriaCommercial].[dbo].[Commercial] a
                              inner join[XDSNigeriaCommercial].[dbo].[CommercialTelephone] b
                              on aa.CommercialID = b.CommercialID
                              inner join[XDSNigeriaCommercial].[dbo].[CommercialEMail] c
                              on c.CommercialID = aa.CommercialID
                              where aa.BusinessName = @bname", conn);

                            cmndd.Parameters.AddWithValue("@bname", business_name);
                            cmndd.CommandType = CommandType.Text;
                            cmndd.Connection = conn;
                            SqlDataAdapter daa = new SqlDataAdapter(cmndd);
                            daa.Fill(ds2);

                            conn.Open();
                            if (ds2 != null)
                            {
                                if (ds2.Tables[0].Rows.Count > 0)
                                {

                                    getBusinessName = (ds2.Tables[0].Rows[0]["BusinessName"].ToString());
                                    
                                }
                            }
                            conn.Close();
                        }
                        if ((String.Equals(getBusinessName.ToLower(), business_name.ToLower()) ))
                        {
                            using (SqlConnection conn = new SqlConnection(constr))
                            {
                                try
                                {
                                    cmd = new SqlCommand("update ReportSubscription set attemptCount =0, BusinessName=@bName where ID=@userID", conn);
                                    cmd.Parameters.AddWithValue("@bName", business_name);
                                    //cmd.Parameters.AddWithValue("@lName", getLname);
                                    cmd.Parameters.AddWithValue("@userID", user_id);

                                    if (conn.State == ConnectionState.Closed)
                                    {
                                        conn.Open();
                                    }
                                    cmd.ExecuteNonQuery();

                                    Error err = new Error();
                                    err.error = 0;
                                    err.message = "successful";
                                    JavaScriptSerializer jss = new JavaScriptSerializer();
                                    Context.Response.Write(jss.Serialize(err));
                                    return;
                                    
                                }
                                catch (Exception ex)
                                {
                                    Error err = new Error();
                                    err.error = 1;
                                    err.message = ex.ToString();
                                    JavaScriptSerializer jss = new JavaScriptSerializer();
                                    Context.Response.Write(jss.Serialize(err));
                                    return;
                                }
                            }
                        }
                        else
                        {
                            attempts = attempts + 1;
                            string strquery = "UPDATE ReportSubscription SET attemptcount = '" + attempts + "' where ID = '" + user_id + "'";
                            SqlConnection cn = new SqlConnection(constr);
                            cn.Open();
                            using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
                            {
                                cmd2.ExecuteScalar();
                            }
                            cn.Close();

                            if (attempts == nameCount)
                            {
                                string[] useSmtpCredentials = smtpCredentials.Split(',');
                                string FilePath = Server.MapPath("~/EmailTemplate/NameEmailTemp.html");
                                StreamReader str = new StreamReader(FilePath);
                                string MailText = str.ReadToEnd();
                                str.Close();

                                string subject = "Customer Name Verification Process";

                                //Base class for sending email
                                MailMessage _mailmsg = new MailMessage();

                                //Make TRUE because our body text is html
                                _mailmsg.IsBodyHtml = true;

                                //Set From Email ID
                                _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                                //Set To Email ID
                                _mailmsg.To.Add(email);

                                //Set Subject
                                _mailmsg.Subject = subject;

                                //Set Body Text of Email 
                                _mailmsg.Body = MailText;

                                System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], email, "Credit Connect", MailText);
                                //pasing the Gmail credentials to send the email

                                System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

                                System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                                mailclient.EnableSsl = true;
                                mailclient.UseDefaultCredentials = false;
                                mailclient.Credentials = mailAuthenticaion;
                                mail.IsBodyHtml = true;
                                mailclient.Send(_mailmsg);

                                Error err = new Error();
                                err.error = 1;
                                err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts.Contact FCB";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;

                            }
                            else
                            {
                                Error err = new Error();
                                err.error = 1;
                                //err.message = "This is from DB " + (getBusinessName) + "This is from me" +(BusinessName)+" Yup ";
                                err.message = "Supplied name does not match the RC Number information. You have " + (attempts) + " failed update attempt. Your account will be locked after " + (nameCount) + " failed update attempt";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                            }
                        }
                    }
                }
            }

        }
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void UpdateDOB(string user_id, string dob, string email){
        
        int dobCount = 0;
        int attempts;
        DataSet ds1 = new DataSet();
        DataSet ds = new DataSet();

        string myNewPhone; string oEmail; string odob; string myofName; string myolName;

        string myfirstName; string mylastName; string getDOB; string firstName; string lastName;

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT BusinessName,FirstName,MiddleName,LastName,DOI,DOB,Email,Contact,BVN,AcctInfo,DateCreated,AccountType  FROM ReportSubscription WHERE email=@email"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    firstName = sdr["FirstName"].ToString();
                    lastName = sdr["MiddleName"].ToString();
                   // dob1 = sdr["DOB"].ToString();
                }
            }
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmdd = new SqlCommand(@"select dobCount from Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(ds1);

            if (ds1 != null)
            {
                if (ds1.Tables[0].Rows.Count > 0)
                {
                    dobCount = Convert.ToInt32(ds1.Tables[0].Rows[0]["dobCount"].ToString());
                }
            }
        }

        
        //attempts = (Convert.ToInt32(ViewState["attempts"]));
        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand(@"select * from ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", user_id);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);

            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string nullAttempts = ds.Tables[0].Rows[0]["attemptcount"].ToString();

                    if (nullAttempts == "")
                    {
                        nullAttempts = "0";
                    }
                    attempts = Convert.ToInt32(nullAttempts);

                    if (attempts == dobCount)
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact FCB";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    else
                    {
                        using (SqlCommand cmdd = new SqlCommand("SELECT dob,first_name,last_name,phone  FROM bvnAPIVerificationInformation WHERE subscriberID = '" + user_id + "'"))
                        {
                            cmdd.CommandType = CommandType.Text;
                            cmdd.Connection = con;
                            con.Open();
                            using (SqlDataReader sdr = cmdd.ExecuteReader())
                            {
                                sdr.Read();
                                 getDOB = sdr["dob"].ToString();
                                 myofName = sdr["first_name"].ToString();
                                 myolName = sdr["last_name"].ToString();
                                 myNewPhone = sdr["phone"].ToString();
                            }
                            con.Close();
                        }

                        if ((String.Equals(Convert.ToDateTime(getDOB.ToString()).ToString("yyyy-MM-dd"), Convert.ToDateTime(dob.ToString()).ToString("yyyy-MM-dd"))))
                        {
                            using (SqlConnection conn = new SqlConnection(constr))
                            {
                            
                                cmd = new SqlCommand("update ReportSubscription set attemptCount=0, DOB=@BirthDate where ID=@userID", conn);
                                cmd.Parameters.AddWithValue("@BirthDate", Convert.ToDateTime(getDOB.ToString()).ToString("yyyy-MM-dd"));
                                cmd.Parameters.AddWithValue("@userID", user_id);

                                if (conn.State == ConnectionState.Closed)
                                {
                                    conn.Open();
                                }
                                cmd.ExecuteNonQuery();

                                Error err = new Error();
                                err.error = 0;
                                err.message = "Your record has been updated successfully and your 6-digit OTP verification code was sent via email/sms.";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                                //on success: send OTP and navigate to OTP 
                                //call otp

                                using (SqlCommand cmdd = new SqlCommand("SELECT FirstName,LastName  FROM ReportSubscription WHERE ID = '" + user_id + "'"))
                                {
                                    cmdd.CommandType = CommandType.Text;
                                    cmdd.Connection = con;
                                    con.Open();
                                    using (SqlDataReader sdr = cmdd.ExecuteReader())
                                    {
                                        sdr.Read();
                                        myfirstName = sdr["FirstName"].ToString();
                                        mylastName = sdr["LastName"].ToString();
                                    }
                                    con.Close();

                                    if ((String.Equals(myofName.ToLower(), myfirstName.ToLower()) || String.Equals(myofName.ToLower(), mylastName.ToLower())) && (String.Equals(myolName.ToLower(), myfirstName.ToLower()) || String.Equals(myolName.ToLower(), mylastName.ToLower())))
                                    {
                                        //appendPaymentStatus = "Payment successful";
                                        var data = new string[] { myNewPhone };

                                        foreach (var s in data)
                                        {
                                            //OTPMessage = "A 6-digit OTP verification code was sent to " + (Regex.Replace(s, @"\d(?!\d{9,10}$)(?!\d{0,1}$)", "*")) + " via SMS:";
                                        }

                                        //Session["getUserID"] = iniPaymentId;
                                        //Session["paymentRefID"] = paymentRef;

                                        Error errr = new Error();
                                        errr.error = 0;
                                        errr.message = "Your record has been updated successfully and your 6-digit OTP verification code was sent via email/sms";
                                        JavaScriptSerializer jsss = new JavaScriptSerializer();
                                        Context.Response.Write(jsss.Serialize(err));
                                        return;
                                        //sendOTP();
                                    }

                                    else if (!((String.Equals(myofName.ToLower(), myfirstName.ToLower()) || String.Equals(myofName.ToLower(), mylastName.ToLower())) && (String.Equals(myolName.ToLower(), myfirstName.ToLower()) || String.Equals(myolName.ToLower(), mylastName.ToLower()))))
                                    {
                                        Error err1 = new Error();
                                        err1.error = 3;
                                        err1.message = "Name Incorrect, Contact  FCB . Contact  FCB ";
                                        JavaScriptSerializer jss1 = new JavaScriptSerializer();
                                        Context.Response.Write(jss1.Serialize(err));
                                        return;
                                    }

                                }

                                Error err2 = new Error();
                                err2.error = 0;
                                err2.message = "Your record has been updated successfully and your 6-digit OTP verification code was sent via email/sms";
                                JavaScriptSerializer jss2 = new JavaScriptSerializer();
                                Context.Response.Write(jss2.Serialize(err));
                                return;
                                //send otp
                            }
                        }
                        else{

                            attempts = attempts + 1;
                            string strquery = "UPDATE ReportSubscription SET attemptcount = '" + attempts + "' where ID = '" + user_id + "'";
                            SqlConnection cn = new SqlConnection(constr);
                            cn.Open();
                            using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
                            {
                                cmd2.ExecuteScalar();
                            }
                            cn.Close();

                            if (attempts == dobCount)
                            {
                                string[] useSmtpCredentials = smtpCredentials.Split(',');
                                string FilePath = Server.MapPath("~/EmailTemplate/DobEmailTemp.html");
                                StreamReader str = new StreamReader(FilePath);
                                string MailText = str.ReadToEnd();
                                str.Close();

                                string subject = "DOB Verification Process";

                                //Base class for sending email
                                MailMessage _mailmsg = new MailMessage();

                                //Make TRUE because our body text is html
                                _mailmsg.IsBodyHtml = true;

                                //Set From Email ID
                                _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                                //Set To Email ID
                                _mailmsg.To.Add(Session["sess_Email"].ToString());

                                //Set Subject
                                _mailmsg.Subject = subject;

                                //Set Body Text of Email 
                                _mailmsg.Body = MailText;


                                System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], Session["sess_Email"].ToString(), "Credit Connect", MailText);
                                //pasing the Gmail credentials to send the email

                                System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

                                System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                                mailclient.EnableSsl = true;
                                mailclient.UseDefaultCredentials = false;
                                mailclient.Credentials = mailAuthenticaion;
                                mail.IsBodyHtml = true;
                                mailclient.Send(_mailmsg);

                                Error err = new Error();
                                err.error = 1;
                                err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact  FCB";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                            }
                            else if (attempts < dobCount)
                            {                            
                                Error err = new Error();
                                err.error = 1;
                                //err.message = "This is from DB " + (getDOB.ToString()) + "This is from me" +(dob.ToString())+" Yup ";
                                err.message = "Supplied Date of Birth does not match the BVN Date of Birth information. You have " + (attempts) + " failed update attempt. Your account will be locked after " + (dobCount) + " failed update attempt ";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;                            
                            }
                        }
                    }

                }else{

                }
            }
        }
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void VerifyCommercial(string user_id, string email){
        string getUserRCNumber;
        DataSet ds1 = new DataSet();
        DataSet ds = new DataSet();

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmddd = new SqlCommand("SELECT AcctInfo FROM ReportSubscription WHERE ID=@userID", con))
            {
                cmddd.CommandType = CommandType.Text;
                cmddd.Parameters.AddWithValue("@userID", user_id);
                cmddd.Connection = con;
                con.Open();
                using (SqlDataReader sdrr = cmddd.ExecuteReader())
                {
                    sdrr.Read();
                    getUserRCNumber = (sdrr["AcctInfo"].ToString());
                }
                con.Close();
            }
        }

        using (SqlConnection con = new SqlConnection(conString))
        {
            SqlCommand cmdd = new SqlCommand(@"SELECT TOP (1) 
            BusinessRegistrationNumber
            , aa.CommercialID

                ,[BusinessName]
                ,[DateOfIncorporation]
                ,[BusinessRegistrationNumber]
                ,[PreviousRegistrationNumber]
                ,[TaxIdentificationNumber]
                ,[CustomerID]
                , b.CommercialTelephone
                , c.CommercialEmail
            FROM[XDSNigeriaCommercial].[dbo].[Commercial] aa
            --   FROM[XDSNigeriaCommercial].[dbo].[Commercial] a
            inner join[XDSNigeriaCommercial].[dbo].[CommercialTelephone] b
            on aa.CommercialID = b.CommercialID
            inner join[XDSNigeriaCommercial].[dbo].[CommercialEMail] c
            on c.CommercialID = aa.CommercialID
            where aa.BusinessRegistrationNumber = @RegNum", con);

            cmdd.Parameters.AddWithValue("@RegNum", getUserRCNumber);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(ds1);
            con.Open();

            if (ds1 != null)
            {
                if (ds1.Tables[0].Rows.Count > 0)
                {
                    string Phone = (ds1.Tables[0].Rows[0]["CommercialTelephone"].ToString());
                    string Email = (ds1.Tables[0].Rows[0]["CommercialEMail"].ToString());
                    if (Phone == "" && Email == "")
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "No Verification";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    else
                    {
                        Error err = new Error();
                        err.error = 0;
                        err.message = "sucessful";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                }
                else
                {
                    Error err = new Error();
                    err.error = 1;
                    err.message = "Incorrect RC Number";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }
            }
            else
            {
                Error err = new Error();
                err.error = 1;
                err.message = "Incorrect RC Number";
                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(err));
                return;
            }
        }
        
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void UpdateRC(string user_id, string email, string rc_number){
        DataSet ds1 = new DataSet();
        DataSet ds2 = new DataSet();
        DataSet ds = new DataSet();
        int RcNumberCount = 0;
        string myGetPhone = "";  string myGetEmail = ""; string myGetName = "";
        string myGetRCNumber = "";

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmdd = new SqlCommand(@"select RCNumberCount from Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            cmdd.CommandType = CommandType.Text;
            cmdd.Connection = con;
            daa.Fill(ds1);
            con.Open();
            if (ds1 != null)
            {
                if (ds1.Tables[0].Rows.Count > 0)
                {
                    RcNumberCount = Convert.ToInt32(ds1.Tables[0].Rows[0]["RCNumberCount"].ToString());
                }
            }
            con.Close();
        }

        int attempts = 0;
        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand(@"select * from ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", user_id);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);
            cmd.CommandType = CommandType.Text;
            cmd.Connection = con;
            con.Open();
            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string BusinessName = ds.Tables[0].Rows[0]["BusinessName"].ToString();

                    string nullAttempts = ds.Tables[0].Rows[0]["attemptcount"].ToString();

                    if (nullAttempts == "")
                    {
                        nullAttempts = "0";
                    }
                    attempts = Convert.ToInt32(nullAttempts);
                    if (attempts == RcNumberCount)
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts.Contact FCB";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                    else
                    {
                        using (SqlConnection conn = new SqlConnection(conString))
                        {
                            SqlCommand cmndd = new SqlCommand(@"SELECT TOP (1) 
                              BusinessRegistrationNumber
                              , aa.CommercialID

                                  ,[BusinessName]
                                  ,[DateOfIncorporation]
                                  ,[BusinessRegistrationNumber]
                                  ,[PreviousRegistrationNumber]
                                  ,[TaxIdentificationNumber]
                                  ,[CustomerID]
                                  , b.CommercialTelephone
                                  , c.CommercialEmail
                              FROM[XDSNigeriaCommercial].[dbo].[Commercial] aa
                            --   FROM[XDSNigeriaCommercial].[dbo].[Commercial] a
                              inner join[XDSNigeriaCommercial].[dbo].[CommercialTelephone] b
                              on aa.CommercialID = b.CommercialID
                              inner join[XDSNigeriaCommercial].[dbo].[CommercialEMail] c
                              on c.CommercialID = aa.CommercialID
                              where aa.BusinessRegistrationNumber = @RegNum", conn);

                            cmndd.Parameters.AddWithValue("@RegNum", rc_number);
                            cmndd.CommandType = CommandType.Text;
                            cmndd.Connection = conn;
                            SqlDataAdapter daa = new SqlDataAdapter(cmndd);
                            daa.Fill(ds2);

                            conn.Open();
                            if (ds2 != null)
                            {
                                if (ds2.Tables[0].Rows.Count > 0)
                                {
                                    myGetName = (ds2.Tables[0].Rows[0]["BusinessName"].ToString());
                                    myGetPhone = (ds2.Tables[0].Rows[0]["CommercialTelephone"].ToString());
                                    myGetEmail = (ds2.Tables[0].Rows[0]["CommercialEMail"].ToString());
                                    myGetRCNumber = (ds2.Tables[0].Rows[0]["BusinessRegistrationNumber"].ToString());
                                }
                            }
                            conn.Close();
                        }

                        if (myGetRCNumber == rc_number)
                        {
                            cmd = new SqlCommand("update ReportSubscription set attemptCount=0, AcctInfo=@Acct where ID=@userID", con);
                            cmd.CommandType = CommandType.Text;
                            cmd.Connection = con;
                            cmd.Parameters.AddWithValue("@Acct", rc_number);
                            cmd.Parameters.AddWithValue("@userID", user_id);
                            cmd.ExecuteNonQuery();
                            if (myGetPhone == "" && myGetEmail == "")
                            {
                                Error err = new Error();
                                err.error = 1;
                                err.message = "No Verification";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                            }
                            else
                            {
                                if ((String.Equals(myGetName.ToLower(), BusinessName.ToLower()) ))
                                {
                                    Error err = new Error();
                                    err.error = 0;
                                    err.message = "successful";
                                    JavaScriptSerializer jss = new JavaScriptSerializer();
                                    Context.Response.Write(jss.Serialize(err));
                                    return;
                                }else{
                                    Error err = new Error();
                                    err.error = 2;
                                    err.message = "Name Incorrect, Contact  FCB ";
                                    JavaScriptSerializer jss = new JavaScriptSerializer();
                                    Context.Response.Write(jss.Serialize(err));
                                    return;
                                }

                                //Error err = new Error();
                                //err.error = 0;
                                //err.message = "successful";
                                //JavaScriptSerializer jss = new JavaScriptSerializer();
                                //Context.Response.Write(jss.Serialize(err));
                                //return;
                            }
                        }
                        else
                        {
                            attempts = attempts + 1;
                            string strquery = "UPDATE ReportSubscription SET attemptcount = '" + attempts + "' where ID = '" + user_id + "'";
                            using (SqlCommand cmd2 = new SqlCommand(strquery, con))
                            {
                                cmd2.CommandType = CommandType.Text;
                                cmd2.Connection = con;
                                cmd2.ExecuteScalar();
                            }

                            if (attempts == RcNumberCount)
                            {
                                Error err = new Error();
                                err.error = 1;
                                err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact  FCB";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                            }
                            else if (attempts < RcNumberCount)
                            {
                                Error err = new Error();
                                err.error = 1;
                                err.message = "Supplied RCNumber is incorect. You have " + (attempts) + " failed update attempt. Your account will be locked after " + (RcNumberCount) + " failed update attempt";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return; 
                            }
                        }
                    }
                }
            }
        }
    }


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void UpdateDOI(string user_id, string doi, string email){
        
        int dobCount = 0;
        int attempts;
        DataSet ds1 = new DataSet();
        DataSet ds = new DataSet();
        DataSet ds2 = new DataSet();

        string myNewPhone; string oEmail; string odob; string myofName; string myolName;

        string myfirstName; string mylastName; string getDOI = ""; string BusinessName; string lastName;

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT BusinessName,FirstName,MiddleName,LastName,DOI,DOB,Email,Contact,BVN,AcctInfo,DateCreated,AccountType  FROM ReportSubscription WHERE email=@email"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    BusinessName = sdr["BusinessName"].ToString();
                    //lastName = sdr["MiddleName"].ToString();
                   // dob1 = sdr["DOB"].ToString();
                }
            }
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmdd = new SqlCommand(@"select dobCount from Settings WHERE rowID=@userID", con);
            cmdd.Parameters.AddWithValue("@userID", 1);
            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
            daa.Fill(ds1);

            if (ds1 != null)
            {
                if (ds1.Tables[0].Rows.Count > 0)
                {
                    dobCount = Convert.ToInt32(ds1.Tables[0].Rows[0]["dobCount"].ToString());
                }
            }
        }

        
        //attempts = (Convert.ToInt32(ViewState["attempts"]));
        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand(@"select * from ReportSubscription WHERE ID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", user_id);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);

            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string nullAttempts = ds.Tables[0].Rows[0]["attemptcount"].ToString();

                    if (nullAttempts == "")
                    {
                        nullAttempts = "0";
                    }
                    attempts = Convert.ToInt32(nullAttempts);

                    if (attempts == dobCount)
                    {
                        Error err = new Error();
                        err.error = 1;
                        err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact FCB";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return ;
                    }
                    else
                    {
                        try{

                        using (SqlConnection conn = new SqlConnection(conString))
                        {
                            SqlCommand cmndd = new SqlCommand(@"SELECT TOP (1) 
                              DateOfIncorporation
                              , aa.CommercialID

                                  ,[BusinessName]
                                  ,[DateOfIncorporation]
                                  ,[BusinessRegistrationNumber]
                                  ,[PreviousRegistrationNumber]
                                  ,[TaxIdentificationNumber]
                                  ,[CustomerID]
                                  , b.CommercialTelephone
                                  , c.CommercialEmail
                              FROM[XDSNigeriaCommercial].[dbo].[Commercial] aa
                            --   FROM[XDSNigeriaCommercial].[dbo].[Commercial] a
                              inner join[XDSNigeriaCommercial].[dbo].[CommercialTelephone] b
                              on aa.CommercialID = b.CommercialID
                              inner join[XDSNigeriaCommercial].[dbo].[CommercialEMail] c
                              on c.CommercialID = aa.CommercialID
                              where aa.DateOfIncorporation = @DOI", conn);

                            cmndd.Parameters.AddWithValue("@DOI", doi);
                            cmndd.CommandType = CommandType.Text;
                            cmndd.Connection = conn;
                            SqlDataAdapter daa = new SqlDataAdapter(cmndd);
                            daa.Fill(ds2);

                            conn.Open();
                            if (ds2 != null)
                            {
                                if (ds2.Tables[0].Rows.Count > 0)
                                {

                                    //string getDOB;
                                    //myGetPhone = (ds.Tables[0].Rows[0]["CommercialTelephone"].ToString());
                                    //myGetEmail = (ds.Tables[0].Rows[0]["CommercialEMail"].ToString());
                                    getDOI = (ds2.Tables[0].Rows[0]["DateOfIncorporation"].ToString());
                                    
                                }
                            }
                            conn.Close();
                        }

                        }catch(Exception ex){
                            return;
                        }


                        if ((String.Equals(Convert.ToDateTime(getDOI).ToString("yyyy-MM-dd"), Convert.ToDateTime(doi.ToString()).ToString("yyyy-MM-dd"))))
                        {
                            using (SqlConnection conn = new SqlConnection(constr))
                            {
                            
                                cmd = new SqlCommand("update ReportSubscription set attemptCount=0, DOI=@BirthDate where ID=@userID", conn);
                                cmd.Parameters.AddWithValue("@BirthDate", Convert.ToDateTime(getDOI.ToString()).ToString("yyyy-MM-dd"));
                                cmd.Parameters.AddWithValue("@userID", user_id);

                                if (conn.State == ConnectionState.Closed)
                                {
                                    conn.Open();
                                }
                                cmd.ExecuteNonQuery();

                                Error err = new Error();
                                err.error = 0;
                                err.message = "Your record has been updated successfully and your 6-digit OTP verification code was sent via email/sms.";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return ;
                                //on success: send OTP and navigate to OTP 
                                //call otp

                                
                            }
                        }
                        else{

                            attempts = attempts + 1;
                            string strquery = "UPDATE ReportSubscription SET attemptcount = '" + attempts + "' where ID = '" + user_id + "'";
                            SqlConnection cn = new SqlConnection(constr);
                            cn.Open();
                            using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
                            {
                                cmd2.ExecuteScalar();
                            }
                            cn.Close();

                            if (attempts == dobCount)
                            {
                                string[] useSmtpCredentials = smtpCredentials.Split(',');
                                string FilePath = Server.MapPath("~/EmailTemplate/DobEmailTemp.html");
                                StreamReader str = new StreamReader(FilePath);
                                string MailText = str.ReadToEnd();
                                str.Close();

                                string subject = "DOB Verification Process";

                                //Base class for sending email
                                MailMessage _mailmsg = new MailMessage();

                                //Make TRUE because our body text is html
                                _mailmsg.IsBodyHtml = true;

                                //Set From Email ID
                                _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                                //Set To Email ID
                                _mailmsg.To.Add(Session["sess_Email"].ToString());

                                //Set Subject
                                _mailmsg.Subject = subject;

                                //Set Body Text of Email 
                                _mailmsg.Body = MailText;


                                System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], Session["sess_Email"].ToString(), "Credit Connect", MailText);
                                //pasing the Gmail credentials to send the email

                                System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

                                System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                                mailclient.EnableSsl = true;
                                mailclient.UseDefaultCredentials = false;
                                mailclient.Credentials = mailAuthenticaion;
                                mail.IsBodyHtml = true;
                                mailclient.Send(_mailmsg);

                                Error err = new Error();
                                err.error = 1;
                                err.message = "Exceeded number of attempts, A refund has been activated after several unsuccesful attempts. Contact  FCB";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return ;
                            }
                            else if (attempts < dobCount)
                            {                            
                                Error err = new Error();
                                err.error = 1;
                                //err.message = "This is from DB " + (getDOI.ToString()) + "This is from me" +(dob.ToString())+" Yup ";
                                err.message = "Supplied Date of Birth does not match the BVN Date of Birth information. You have " + (attempts) + " failed update attempt. Your account will be locked after " + (dobCount) + " failed update attempt ";
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;                            
                            }
                        }
                    }

                }else{

                }
            }
        }

    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void GeneratePrevReport(string user_id, string report_id){
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_reportHistory", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@UserId", user_id);
                cmd.Parameters.AddWithValue("@reportID", report_id);

                cmd.Parameters.Add("@Response", SqlDbType.Xml);
                cmd.Parameters["@Response"].Direction = ParameterDirection.Output;

                cmd.Parameters.Add("@returnValue", SqlDbType.Int);
                cmd.Parameters["@returnValue"].Direction = ParameterDirection.Output;

                cmd.Parameters.Add("@source", SqlDbType.VarChar, 50);
                cmd.Parameters["@source"].Direction = ParameterDirection.Output;

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                int returnValue = Convert.ToInt32(cmd.Parameters["@returnValue"].Value);
                string source = (string)cmd.Parameters["@source"].Value;
                string enquiryResponse = (string)cmd.Parameters["@Response"].Value;

                string json = enquiryResponse;
                string escape = "\\\"";
                string with = "\\\\\\\"";

                string reportData = enquiryResponse;
                //string reportData = name[0].InnerText.Replace(escape, with);

                escape = "'";
                with = "&#39;";
                // Response.Write("Hi: "+ reportData);
                reportData = reportData.Replace(escape, with);


                Error err = new Error();
                err.error = 0;
                err.message = reportData;
                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(err));
                return;
            }
        }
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

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void sendOTP(string user_id, string name, string phone, int report_id, int paymentId, int account_type, string email){

        string sess_customerName = "";
        Random rnd = new Random();
        string randomNumber = (rnd.Next(100000, 999999)).ToString();

        DateTime currentTime = DateTime.Now;
        DateTime validTill = currentTime.AddMinutes(5);
        string dateTimePlus5 = nullData(validTill.ToString());

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_sendCustomerOTP", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@phone", phone.ToString());
                cmd.Parameters.AddWithValue("@OTP", randomNumber);
                cmd.Parameters.AddWithValue("@initiatorID", paymentId.ToString());
                cmd.Parameters.AddWithValue("@status", 0);
                cmd.Parameters.AddWithValue("@timestamp", dateTimePlus5);


                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                if(account_type.ToString() == "2" || account_type.ToString() == "1"){
                    string[] useSmtpCredentials = smtpCredentials.Split(',');

                    string FilePath = Server.MapPath("~/EmailTemplate/OTPRCNumber.html");
                    StreamReader str = new StreamReader(FilePath);
                    string MailText = str.ReadToEnd();
                    str.Close();

                    //Repalce [newusername] = signup user name 
                    MailText = MailText.Replace("[myOTP]", randomNumber);

                    string subject = "First Central Credit Bureau";

                    //Base class for sending email
                    MailMessage _mailmsg = new MailMessage();

                    //Make TRUE because our body text is html
                    _mailmsg.IsBodyHtml = true;

                    //Set From Email ID
                    _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                    //Set To Email ID
                    _mailmsg.To.Add(email);

                    //Set Subject
                    _mailmsg.Subject = subject;

                    //Set Body Text of Email 
                    _mailmsg.Body = MailText;


                    System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], email, "B2C Payment Verification", MailText);
                    //pasing the Gmail credentials to send the email

                    System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

                    System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                    mailclient.EnableSsl = true;
                    mailclient.UseDefaultCredentials = false;
                    mailclient.Credentials = mailAuthenticaion;
                    mail.IsBodyHtml = true;
                    mailclient.Send(_mailmsg);

                    
                }
                if (account_type.ToString() == "1")
                {
                    sess_customerName = name.ToString();
                }
                else if (account_type.ToString() == "0")
                {
                    sess_customerName = name.ToString();
                }

                string smsBody = randomNumber;
                sendCredentials.send_SMS(phone.ToString().ToString(), sess_customerName, smsBody);
                
                Error err = new Error();
                err.error = 0;
                err.message = "Sent successfully";
                JavaScriptSerializer jss = new JavaScriptSerializer();
                Context.Response.Write(jss.Serialize(err));
                return;


            }
        }
    }   

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void genAuth(string user_id){
        string AuthCode;
        using (SqlConnection conn = new SqlConnection(constr))
            {
                using (SqlCommand com = new SqlCommand("sp_RetrieveAuth", conn))
                {
                    com.CommandType = CommandType.StoredProcedure;
                    com.Parameters.AddWithValue("@userID", user_id);
                    SqlDataAdapter da = new SqlDataAdapter(com);
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds != null)
                    {
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            AuthCode = ds.Tables[0].Rows[0]["AuthenCode"].ToString();
                            if (AuthCode != null)
                            {
                                Error err = new Error();
                                err.error = 0;
                                err.message = AuthCode.ToString().Trim();
                                JavaScriptSerializer jss = new JavaScriptSerializer();
                                Context.Response.Write(jss.Serialize(err));
                                return;
                            }

                        }
                    }
                }
            }
    }   


    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public void verifyOTP(string phone, int otp, string paymentId, int packageId, string user_id, int subscriptionCategory){
    try{
            using (SqlConnection con = new SqlConnection(constr))
            {
                con.Open();
                DateTime currentTime = DateTime.Now;
                string validTill = currentTime.ToString();
                string query;
                query = "SELECT Id FROM CustomerOTP WHERE Telephone ='"+phone.ToString()+"' AND OTP = '" + otp + "' AND status =0 AND DateTime > '" + validTill + "'";

                SqlDataAdapter adp = new SqlDataAdapter(query, con);

                DataTable dt = new DataTable();
                adp.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    SqlCommand cmd = new SqlCommand("UPDATE CustomerOTP SET status= 1 WHERE OTP = '" + otp + "'", con);
                    cmd.CommandType = CommandType.Text;
                    cmd.Connection = con;
                    cmd.ExecuteNonQuery();
                    //txtVerify.Text = String.Empty;

                    try{

                        SqlCommand cmds;
                        cmds = new SqlCommand("update ReportSubscription set subscriptionStatus=@subStatus, verificationStatus=@status where ID=@id", con);
                        cmds.Parameters.AddWithValue("@status", 1); //represent that the BVN is valid
                        cmds.Parameters.AddWithValue("@subStatus", 1);
                        cmds.Parameters.AddWithValue("@id", user_id.ToString());
                        cmds.CommandType = CommandType.Text;
                        cmds.Connection = con;
                        cmds.ExecuteNonQuery();

                        SqlCommand cmd1;
                        cmd1 = new SqlCommand("update payments set subscriptionProcessCompleted=@subProcessCompleted where payment_id=@payID", con);
                        cmd1.Parameters.AddWithValue("@subProcessCompleted", 1);
                        cmd1.Parameters.AddWithValue("@payID", paymentId);
                        //check out line 135
                        cmd1.CommandType = CommandType.Text;
                        cmd1.Connection = con;
                        cmd1.ExecuteNonQuery(); 

                        var date = DateTime.Now.ToString("MM/dd/yyyy");

                        try{
                            int duration = 0;
                            //int subscriptionCategory = 0;

                            using (SqlCommand cmm = new SqlCommand("SELECT packageID FROM ReportSubscription WHERE ID=@userID"))
                            {
                                cmm.CommandType = CommandType.Text;
                                cmm.Connection = con;
                                cmm.Parameters.AddWithValue("@userID", user_id.ToString());
                            
                                using (SqlDataReader sdr = cmm.ExecuteReader())
                                {
                                    sdr.Read();
                                    packageId = Convert.ToInt32(sdr["packageID"].ToString());
                                    sdr.Close();
                                }
                                //conn.Close();
                            }

                            SqlDataAdapter adpp = new SqlDataAdapter();
                            DataSet ds = new DataSet();

                            SqlCommand cm = new SqlCommand("select duration from subscriptionPackage where packageID=@packageID", con);
                            cm.Parameters.AddWithValue("@packageID", packageId);
                            cm.CommandType = CommandType.Text;
                            cm.Connection = con;
                            adpp = new SqlDataAdapter(cm);
                            adpp.Fill(ds);
                            if (ds != null)
                            {
                                if (ds.Tables[0].Rows.Count > 0)
                                {
                                    duration = Convert.ToInt32(ds.Tables[0].Rows[0]["duration"]);
                                    //Response.Write(duration);
                                }
                            }

                            using (SqlCommand cmdd = new SqlCommand("SELECT subscriptionCategory FROM ReportSubscription WHERE ID=@userID", con))
                            {
                                cmdd.CommandType = CommandType.Text;
                                cmdd.Parameters.AddWithValue("@userID", user_id.ToString());
                                cmdd.Connection = con;
                                //connn.Open();
                                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                                {
                                    sdrr.Read();
                                    subscriptionCategory = Convert.ToInt32(sdrr["subscriptionCategory"].ToString());
                                }
                                //connn.Close();
                            }
                            DateTime dtt = DateTime.Now;
                            DateTime dtt1 = DateTime.Now;
                            //DateTime dtt1 = DateTime.Now.AddMonths(1);
                            dtt = dtt.AddMonths(duration);

                            SqlCommand cmdddd = new SqlCommand("update ReportSubscription set subscriptionDate=@subDate, ExpirationDate=@exp where ID=@id", con);

                            cmdddd.Parameters.AddWithValue("@subDate", dtt1);
                            cmdddd.Parameters.AddWithValue("@id", user_id.ToString());

                            if (subscriptionCategory.ToString() == "2")
                            {
                            cmdddd.Parameters.AddWithValue("@exp", dtt.ToString());
                            }
                            else if (subscriptionCategory.ToString() == "1")
                            {
                            cmdddd.Parameters.AddWithValue("@exp", dtt1);
                            }

                            cmdddd.ExecuteNonQuery();

                            using (SqlCommand cnmdd = new SqlCommand("insert into Subscriptions VALUES(@CustomerID,@SubscriptionPackageID,@Subscription_start,@Subscription_end)"))
                            {
                                using (SqlDataAdapter sda = new SqlDataAdapter())
                                {
                                    cnmdd.CommandType = CommandType.Text;
                                    cnmdd.Connection = con;
                                    cnmdd.Parameters.AddWithValue("@CustomerID", user_id.ToString());
                                    cnmdd.Parameters.AddWithValue("@SubscriptionPackageID", packageId);
                                    cnmdd.Parameters.AddWithValue("@Subscription_start", date);
                                    if(subscriptionCategory.ToString()=="2")
                                    {
                                        cnmdd.Parameters.AddWithValue("@Subscription_end", dtt.ToString());
                                    }
                                    else if(subscriptionCategory.ToString() == "1")
                                    {
                                        cnmdd.Parameters.AddWithValue("@Subscription_end", date);
                                    }
                                    
                                    cnmdd.ExecuteNonQuery();
                                }
                            }
                        }
                        catch (Exception msg){
                            Error err = new Error();
                            err.error = 2;
                            err.message = "An error occured. Please try again in a few minutes.";
                            JavaScriptSerializer jss = new JavaScriptSerializer();
                            Context.Response.Write(jss.Serialize(err));
                            return;
                        }
                        Error err1 = new Error();
                        err1.error = 0;
                        err1.message = "Your record has been updated successfully";
                        JavaScriptSerializer jss1 = new JavaScriptSerializer();
                        Context.Response.Write(jss1.Serialize(err1));
                        return;
                    }
                    catch (Exception msg){
                        Error err = new Error();
                        err.error = 2;
                        err.message = "An error occured. Please try again in a few minutes. ";
                        JavaScriptSerializer jss = new JavaScriptSerializer();
                        Context.Response.Write(jss.Serialize(err));
                        return;
                    }
                }
                else{
                    Error err = new Error();
                    err.error = 1;
                    err.message = "Sorry your OTP is invalid. Please try again ";
                    JavaScriptSerializer jss = new JavaScriptSerializer();
                    Context.Response.Write(jss.Serialize(err));
                    return;
                }
                con.Close();
            }
        }
        catch (Exception msg)
        {
            Error err = new Error();
            err.error = 2;
            err.message = "An error occured. Please try again in a few minutes. ";
            JavaScriptSerializer jss = new JavaScriptSerializer();
            Context.Response.Write(jss.Serialize(err));
            return;
        }

    }

}
