using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using iTextSharp.text;
using System.IO;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using System.Web.UI;
using iTextSharp.tool.xml;
using Syncfusion.HtmlConverter;
using System.Diagnostics;
using System.Xml;
using System.Drawing;
using System.Xml.Linq;
using System.Web.UI.WebControls;
using SelectPdf;
using Newtonsoft.Json.Linq;
using RestSharp;
using RestSharp.Authenticators;
using Newtonsoft.Json;

public partial class Reporting : System.Web.UI.Page
{
    #region Connection String    
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string enquiryInfo = ConfigurationManager.ConnectionStrings["enquiryInfo"].ConnectionString;
    string commercialReport = ConfigurationManager.ConnectionStrings["commercialReport"].ConnectionString;
    string enquiryPath = ConfigurationManager.ConnectionStrings["enquiryPortalURL"].ConnectionString;
    string reportWebServiceURL = ConfigurationManager.ConnectionStrings["reportWebServiceURL"].ConnectionString;
    string consumerReport = ConfigurationManager.ConnectionStrings["consumerReport"].ConnectionString;
    string smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;
    string siteUrl = ConfigurationManager.ConnectionStrings["siteUrl"].ConnectionString;
    #endregion

    #region Variables
    string sess_customerID = "";
    string sess_BusinessName = "";
    string sess_FirstName = "";
    string sess_MiddleName = "";
    string sess_LastName = "";
    string sess_BVN = "";
    string sess_AcctInfo = "";
    string sess_SubscriptionCategory = "";
    string sess_AccountType = "";
    string sess_verifyAccount = "";
    string sess_Email = "";
    string sess_DoB = "";
    string sess_DoI = "";
    string isPaid = "";
    string sess_customerName;
    string reportCount;
    string totalCount;
    string verifyStatus;
    string Status;
    string Product;
    string expired;
    string reportVolume;
    string SubCategory;

    string mailingAddress;
    string mailingUsername;
    string mailPassword;
    string mailPort;
    #endregion
    public string dis_enquiryURL;
    public string dis_reportWS;
    string value;
    public string Ais_enquiryURL { get { return dis_enquiryURL; } }
    public string Ais_reportWS { get { return dis_reportWS; } }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("B2CLandingPage.aspx?message=Please+sign+in");
            return;
        }
        else
        {
            sess_customerID = Session["sess_customerID"].ToString();
            sess_BusinessName = Session["sess_BusinessName"].ToString();
            sess_FirstName = Session["sess_FirstName"].ToString();
            sess_MiddleName = Session["sess_MiddleName"].ToString();
            sess_LastName = Session["sess_LastName"].ToString();
            sess_BVN = Session["sess_BVN"].ToString();
            sess_AcctInfo = Session["sess_AcctInfo"].ToString();
            sess_SubscriptionCategory = Session["sess_SubscriptionCategory"].ToString();
            sess_AccountType = Session["sess_AccountType"].ToString();
            sess_verifyAccount = Session["sess_verifyAccount"].ToString();
            sess_DoB = Session["sess_DoB"].ToString();
            sess_DoI = Session["sess_DoI"].ToString();
            sess_Email = Session["sess_Email"].ToString();

            // Response.Write(Session["sess_SubscriptionCategory"].ToString());
            //Response.Write(sess_customerID);
            if (sess_BusinessName == null || sess_BusinessName == "")
            {
                sess_customerName = sess_FirstName + " " + sess_MiddleName + " " + sess_LastName;
            }
            else
            {
                sess_customerName = sess_BusinessName;
            }
        }

        string[] useCredentials = smtpCredentials.Split(',');
        mailingAddress = useCredentials[0];
        mailingUsername = useCredentials[1];
        mailPassword = useCredentials[2];
        mailPort = useCredentials[3];

        if (Request.QueryString["Value"] == "history" && Request.QueryString["Id"] != "")
        {
            value = Request.QueryString["Id"];
           // Response.Write(value);
            generateCard.Style.Add("display", "none");
            viewReportHistory();
        }

        dis_enquiryURL = enquiryPath;
        dis_reportWS = reportWebServiceURL;
        
        //     ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "scr", "var enquiryPath = '" +  + ";", true);
    }

    private bool startConversion = false;
    public void viewReportHistory()
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_reportHistory", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@UserId", sess_customerID);
                cmd.Parameters.AddWithValue("@reportID", value);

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
                //Response.Write(source);

                // Response.Write(source);
                //Response.Write(returnValue);
                //Response.Write(enquiryResponse);
                //return;
                //XmlDocument xdoc = new XmlDocument();

                //xdoc.LoadXml(enquiryResponse);
                //XmlNodeList name = xdoc.GetElementsByTagName("creditConnectResult");
                string json = enquiryResponse;
                string escape = "\\\"";
                string with = "\\\\\\\"";

                string reportData = enquiryResponse;
                //string reportData = name[0].InnerText.Replace(escape, with);

                escape = "'";
                with = "&#39;";
                // Response.Write("Hi: "+ reportData);
                reportData = reportData.Replace(escape, with);
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "scr", "var b2cReportHandler = '" + reportData + "'", true);
                generateCard.Style.Add("display", "none");
                return;
                //XmlDocument xdoc = new XmlDocument();
  
                //if(returnValue == 1)
                //{
                //    string historyEnqResponse = "";

                //    // = (string)cmd.Parameters["@Response"].Value;
                //    try
                //    {
                //        if (cmd.Parameters["@Response"].Value != System.DBNull.Value)
                //        {
                //            historyEnqResponse = (string)cmd.Parameters["@Response"].Value;
                //        }

                //        if (source == "Enquiry Portal")
                //        {
                //            XmlDocument doc = new XmlDocument();
                            
                //            doc.LoadXml(cmd.Parameters["@Response"].Value.ToString());
                //            string jsn = JsonConvert.SerializeXmlNode(doc, Newtonsoft.Json.Formatting.None, true);
                //            var rss = JObject.Parse(jsn);
                //            var rssNull = JObject.Parse("{}");
                //            rss.Add("success", "1");
                //            rss.Add("error", "0");
                //            var modifiedJson = JsonConvert.SerializeObject(rss, Newtonsoft.Json.Formatting.Indented);
                //           //Response.Write(modifiedJson);

                //            rssNull["data"] = JObject.Parse(modifiedJson);

                //            //   modifiedJson = JsonConvert.SerializeObject(rssNull, Newtonsoft.Json.Formatting.Indented);
                //            //  Response.Write(rssNull.ToString());
                //            //JObject data = (JObject)rss["data"];
                //            //
                //            //rss.Add("error", "0");
                //            //dynamic original = JsonConvert.DeserializeObject(jsn, typeof(object));
                //            //original.success = "1";
                //            //original.error = "0";

                //            // return;

                //            //  XmlNodeList name1 = doc.GetElementsByTagName("string");
                //            string reportData1  = JsonConvert.SerializeObject(rssNull, Newtonsoft.Json.Formatting.None); 
                //            string escape1 = "\"\\\"";
                          
                //           string with1 = "\"";

                //             reportData1 = reportData1.Replace(escape1, with1);


                //             escape1 = "\\\"\"";

                          
                           
                //            reportData1 = reportData1.Replace(escape1, with1);
                //           // Response.Write("ok " + reportData1); return;

                //            escape1 = "\\\"";
                //            with1 = "&#8222;";
                //            reportData1 = reportData1.Replace(escape1, with1);

                //             with1 = "\"\"";

                //            reportData1 = reportData1.Replace("null", with1);
                //            reportData1 = reportData1.Replace("\r\n", " ");
                //            reportData1 = reportData1.Replace("\r\n\r\n", "&nbsp;&nbsp;");
                //            /*
                //             * 
                //             * /
                //            //  Response.Write(escape1);return;
                //            /*
                //             escape1 = "\\\"";


                //             Response.Write(with1);return;
                //             reportData1 = reportData1.Replace(escape1, with1);

                //             escape1 = "\\\"";
                //             with1 = "\\\\\\\"";

                //         reportData1 = reportData1.Replace(escape1, with1);
                //             */
                //            //  escape1 = "'";
                //            // with1 = "&#39;";

                //            //reportData1 = reportData1.Replace(escape1, with1);
                //            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "scr", "var b2cReportHandler = '" + reportData1 + "'", true);
                //            return;
                //        }

                //        xdoc.LoadXml(historyEnqResponse);
                //        XmlNodeList name = xdoc.GetElementsByTagName("string");
                       

                //        string escape = "\\\"";
                //        string with = "\\\\\\\"";

                //        string reportData = name[0].InnerText.Replace(escape, with);

                //        escape = "'";
                //        with = "&#39;";

                //        reportData = reportData.Replace(escape, with);
                //       // Response.Write(reportData);
                //        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "scr", "var b2cReportHandler = '" + reportData + "'", true);
                //    }
                //    catch(Exception msg)
                //    {
                //        ErrorLogging.SendErrToText(msg);
                //        string message = "An error occured. Please try again in a few minutes.4";
                //        string script = "window.onload = function(){ alert('";
                //        script += message;
                //        script += "')};";
                //        ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);

                //    }
                //}
                //else
                //{
                //    try
                //    {
                //        string message = "Your account has been SUSPENDED due to malicious activities. A mail has been sent to the mailing address attached to this user.";
                //        string script = "window.onload = function(){ alert('";
                //        script += message;
                //        script += "')};";
                //        ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                //        // Response.Write("Hello");
                       
                //        SqlCommand command = new SqlCommand("sp_Malicious", con);
                //        command.CommandType = CommandType.StoredProcedure;
                //        command.Parameters.AddWithValue("@UserId", sess_customerID);
                //        command.Parameters.AddWithValue("@name", sess_customerName);
                //        command.Parameters.AddWithValue("@mailingAddress", mailingAddress);
                //        command.Parameters.AddWithValue("@mailUsername", mailingUsername);
                //        command.Parameters.AddWithValue("@mailPassword", mailPassword);
                //        command.Parameters.AddWithValue("@mailPortNumber", mailPort);
                //        command.Parameters.AddWithValue("@linkText", "Click to go to FCB Website");
                //        command.Parameters.AddWithValue("@pageLink", "https://www.firstcentralcreditbureau.com/");
                //        // cmd.Parameters.AddWithValue("@name", sess_customerName);
                //        con.Open();
                //        command.ExecuteNonQuery();
                //        con.Close();
                //    }
                //    catch (Exception msg)
                //    {
                //        ErrorLogging.SendErrToText(msg);
                //        string message = "An error occured. Please try again in a few minutes.5";
                //        string script = "window.onload = function(){ alert('";
                //        script += message;
                //        script += "')};";
                //        ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                //    }
                //}
            }
        }
    }

    public string checkSubscription()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_getData", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Id", sess_customerID);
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
            ErrorLogging.SendErrToText(msg);
            string message = "An error occured. Please try again in a few minutes. ";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript. RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
        }

        if (isPaid == "0")
        {
            string message = "You have not made payment. Please go to the subscription page to make payment.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
            return "1";
        }


        DateTime now = DateTime.Now;
        DateTime oDate = Convert.ToDateTime(expired);
       // Response.Write("Today : " + now + " - "); Response.Write("Expired : " + oDate );
        if (now > oDate)
        {
            string message = "Your subscription has expired. Please resubscribe to check your report.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
            return "1";
        }

        if (reportCount != "0")
        {
            if (SubCategory == "1")
            {
                if (reportCount == "1")
                {
                    string message = "You have exhausted your report generation volume on your One-Off Plan. Please recharge your subscription.";
                    string script = "window.onload = function(){ alert('";
                    script += message;
                    script += "')};";
                    ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                    return "1";
                }
            }
            else if (reportCount == reportVolume)
            {
                string message = "You have exhausted your report generation volume. Please recharge your subscription.";
                string script = "window.onload = function(){ alert('";
                script += message;
                script += "')};";
                ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                return "1";
            }
        }

        if (verifyStatus == "0")
        {
            string message = "Your account has not been activated. Please contact FirstCentral Credit Bureau admin for more information.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
            return "1";
        }

        if (Status != "1")
        {
            string message = "Your account is not active. Please contact FirstCentral Credit Bureau admin for more information.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
            return "1";
        }
        return "0";
    }

    protected void btnGenerate_Click(object sender, EventArgs e)
    {
        string verify = checkSubscription() ;
        //Response.Write(verify);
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
        if (verify == "1")
        {
            return;
        }
        var body = "";
        if (sess_AccountType == "commercial")
        {
            string[] useCommercials = commercialReport.Split(',');
            Product = useCommercials[0];
            //string commercialDetailed = useCommercials[1];
            Identification = sess_AcctInfo;
             body = @"<?xml version=""1.0"" encoding=""utf-8""?>
<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">
  <soap:Body>
    <creditConnect xmlns=""https://online.firstcentralcreditbureau.com/FirstCentralNigeriaWebService"">
      <subscriberid>1</subscriberid>
      <dSubscriberName>XDS</dSubscriberName>
      <userid>6623</userid>
      <enquiryReason>test</enquiryReason>
      <subjectNames>"+ sess_customerName +@"</subjectNames>
      <dob></dob>
      <identificationNumber>"+Identification+@"</identificationNumber> 
      <accountNumber>"+ sess_AcctInfo + @"</accountNumber>
      <username> "+sess_customerName+@"</username>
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
        else
        {
            string[] useConsumer = consumerReport.Split(',');
            Product = useConsumer[0];

            Identification = sess_BVN;

             body = @"<?xml version=""1.0"" encoding =""utf-8"" ?>
<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"" >
  <soap:Body>
    <creditConnect xmlns=""https://online.firstcentralcreditbureau.com/FirstCentralNigeriaWebService"" >
      <subscriberid>1</subscriberid>
      <dSubscriberName>XDS</dSubscriberName>
      <userid>6623</userid>
      <enquiryReason>test</enquiryReason>
      <subjectNames>" + sess_customerName + @"</subjectNames>
      <dob>" + sess_DoB + @"</dob>
      <identificationNumber>" + Identification + @"</identificationNumber>
      <accountNumber>" + sess_AcctInfo + @"</accountNumber>
      <username>" + sess_customerName + @"</username>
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

        var client = new RestSharp.RestClient("http://192.168.11.41/EnquiryWS/FirstCentralNigeriaWebService.asmx");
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
            string message = "An error occured. Please try again in a few minutes.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
        }
        else
        {
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "scr", "var b2cReportHandler = '" + reportData + "'", true);
            generateCard.Style.Add("display", "none");
            saveReport(reportData, subscriberID, dEnquiryProduct, dAccountType, subscriberName, dAccountType, Reason, source, target, Consumer);
        }
        //reportData
        // XmlDocument doc = (XmlDocument)JsonConvert.DeserializeXmlNode(reportData);
        

        // return response.Content;


        /*
          try
          {
              using (SqlConnection con = new SqlConnection(conStr))
              {
                  using (SqlCommand cmd = new SqlCommand("sp_ConsumerReportURL", con))
                  {

                      cmd.CommandType = CommandType.StoredProcedure;
                      cmd.Parameters.AddWithValue("@userID", sess_customerID);
                      cmd.Parameters.AddWithValue("@SubscriberID", subscriberID);
                      cmd.Parameters.AddWithValue("@subscriberName", subscriberName);
                      cmd.Parameters.AddWithValue("@subjectName", sess_customerName);
                      //Account info is either bvn for personal
                      //acct or rcNumber for business account
                      cmd.Parameters.AddWithValue("@IDno", sess_BVN);
                      cmd.Parameters.AddWithValue("@userName", sess_customerName);
                      cmd.Parameters.AddWithValue("@AcctNumber", sess_AcctInfo);
                      cmd.Parameters.AddWithValue("@acctType", sess_AccountType);
                      cmd.Parameters.AddWithValue("@enquiryReason", Reason);
                      cmd.Parameters.AddWithValue("@enquiryProduct", Product);
                      cmd.Parameters.AddWithValue("@enquiryType", sess_AccountType);
                      cmd.Parameters.AddWithValue("@source", source);
                      cmd.Parameters.AddWithValue("@target", target);
                      cmd.Parameters.AddWithValue("@DoB", sess_DoB);
                      cmd.Parameters.AddWithValue("@DoI", sess_DoI);
                      cmd.Parameters.AddWithValue("@consumerName", Consumer);

                      //cmd.Parameters.AddWithValue("@mailingAddress", mailingAddress);
                      //cmd.Parameters.AddWithValue("@mailUsername", mailingUsername);
                      //cmd.Parameters.AddWithValue("@mailPassword", mailPassword);
                      //cmd.Parameters.AddWithValue("@mailPortNumber", mailPort);
                      //cmd.Parameters.AddWithValue("@linkText", "Click to go to Portal");
                      //cmd.Parameters.AddWithValue("@pageLink", siteUrl);

                      cmd.Parameters.Add("@Response", SqlDbType.Xml);
                      cmd.Parameters["@Response"].Direction = ParameterDirection.Output;
                      con.Open();
                      cmd.ExecuteNonQuery();
                      con.Close();

                      string enquiryResponse = "";

                      try
                      {
                          if (cmd.Parameters["@Response"].Value != System.DBNull.Value)
                          {
                              Response.Write("Hey");
                              enquiryResponse = (string)cmd.Parameters["@Response"].Value;
                          }
                      }
                      catch (Exception msg)
                      {
                          Response.Write(msg.Message);
                          ErrorLogging.SendErrToText(msg);
                          string message = "An error occured. Please try again in a few minutes1111.";
                          string script = "window.onload = function(){ alert('";
                          script += message;
                          script += "')};";
                          ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                      }
                      //var json = "";
                    //  Response.Write("enquiryResponse : " + enquiryResponse); return;
                      XmlDocument xdoc = new XmlDocument();
                      try
                      {
                          xdoc.LoadXml(enquiryResponse);
                          XmlNodeList name = xdoc.GetElementsByTagName("string");
                          //json = JsonConvert.SerializeXmlNode(name[0], Newtonsoft.Json.Formatting.None, true);
                          string escape = "\\\"";
                          string with = "\\\\\\\"";

                          string reportData = name[0].InnerText.Replace(escape, with);

                           escape = "'";
                           with = "&#39;";

                          reportData = reportData.Replace(escape, with);
                          ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "scr", "var b2cReportHandler = '" + reportData + "'", true);
                          generateCard.Style.Add("display", "none");
                      }
                      catch (Exception msg)
                      {
                          ErrorLogging.SendErrToText(msg);
                          string message = "An error occured. Please try again in a few minutes.2";
                          string script = "window.onload = function(){ alert('";
                          script += message;
                          script += "')};";
                          ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                      }
                  }
              }
          }
          catch(Exception msg)
          {
              ErrorLogging.SendErrToText(msg);
              Response.Write(msg.Message);
              string message = "An error occured. Please try again in a few minutes.3";
              string script = "window.onload = function(){ alert('";
              script += message;
              script += "')};";
              ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
          }
          */

    }

    protected void saveReport(string report, string subscriberID, string enquiryProduct, string acctType, string subscriberName, string enquiryType, string enquiryReason, string source, string target, string consumerName)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_insertReportHistory", con))
                {
                   //Response.Write("I got here");
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userID", sess_customerID);
                    cmd.Parameters.AddWithValue("@report", report);
                    //cmd.Parameters.AddWithValue("@SubscriberID", subscriberID);
                    cmd.Parameters.AddWithValue("@subscriberName", subscriberName);
                    cmd.Parameters.AddWithValue("@subjectName", sess_customerName);
                    //Account info is either bvn for personal
                    //acct or rcNumber for business account
                    cmd.Parameters.AddWithValue("@IDno", sess_BVN);
                    cmd.Parameters.AddWithValue("@userName", sess_customerName);
                    cmd.Parameters.AddWithValue("@AcctNumber", sess_AcctInfo);
                    cmd.Parameters.AddWithValue("@acctType", acctType);
                    cmd.Parameters.AddWithValue("@enquiryReason", enquiryReason);
                    cmd.Parameters.AddWithValue("@enquiryProduct", enquiryProduct);
                    cmd.Parameters.AddWithValue("@enquiryType", enquiryType);
                    cmd.Parameters.AddWithValue("@source", source);
                    cmd.Parameters.AddWithValue("@target", target);
                    cmd.Parameters.AddWithValue("@DoB", sess_DoB);
                    cmd.Parameters.AddWithValue("@DoI", sess_DoI);
                    cmd.Parameters.AddWithValue("@consumerName", consumerName);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
        catch (Exception msg)
        {
            ErrorLogging.SendErrToText(msg);
            //Response.Write(msg.Message);
        }
    }

    //protected void btnPDF_Click(object sender, EventArgs e)
    //{
    //    //Response.Write(Name);
    //    Response.ContentType = "application/pdf";
    //    Response.AddHeader("content-disposition", "attachment;filename=" + Name + ".pdf");
    //    Response.Cache.SetCacheability(HttpCacheability.NoCache);
    //    StringWriter sw = new StringWriter();
    //    HtmlTextWriter hw = new HtmlTextWriter(sw);
    //    pnl_Report.RenderControl(hw);
    //    StringReader sr = new StringReader(sw.ToString());
    //    Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 100f, 0f);
    //    PdfWriter writer = PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
    //    pdfDoc.Open();
    //    XMLWorkerHelper.GetInstance().ParseXHtml(writer, pdfDoc, sr);
    //    pdfDoc.Close();
    //    Response.Write(pdfDoc);
    //    Response.End();
    //}

    //public override void VerifyRenderingInServerForm(Control control)
    //{
    //    /* Verifies that the control is rendered */
    //}

    //protected void btnImage_Click(object sender, EventArgs e)
    //{
    //    //Initialize HTML converter with WebKit rendering engine
    //    HtmlToPdfConverter htmlConverter = new HtmlToPdfConverter(HtmlRenderingEngine.WebKit);
    //    WebKitConverterSettings webKitSettings = new WebKitConverterSettings();
    //    //Set WebKit path
    //    webKitSettings.WebKitPath = @"\\192.168.1.5\Pitason&SmartPro\Software Development Dept\B2C\Bin\QtBinaries\";
    //    //Assign WebKit settings to HTML converter
    //    htmlConverter.ConverterSettings = webKitSettings;
    //    //Convert URL to Image
    //    System.Drawing.Image[] image = htmlConverter.ConvertPartialHtmlToImage("Reporting.aspx", "pnl_Report");
    //    //Save the image
    //    image[0].Save("Sample.jpg");
    //    //This will open the image file so, the result will be seen in default image viewer
    //   Process.Start("Sample.jpg");
    //}

    public string DataTableToJSONWithJSONNet(DataTable table)
    {
        string JSONString = string.Empty;
        JSONString = JsonConvert.SerializeObject(table);
        return JSONString;
    }
}