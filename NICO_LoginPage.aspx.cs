using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Web.Script.Services;
using System.Configuration;
using SaltHashPW;
using switchll;
using Google.Authenticator;
using System.Text;
using System.Net.Mail;
using System.Net;
using System.IO;
using System.Text.RegularExpressions;
using System.Globalization;
using RestSharp;


public partial class NICO_LoginPage : System.Web.UI.Page
{
    String conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;
    string siteUrl = ConfigurationManager.ConnectionStrings["siteUrl"].ConnectionString;
    String mailLink = ConfigurationManager.ConnectionStrings["mailLink"].ConnectionString;
    sendCredentials send_Credentials = new sendCredentials();

    string randomNumber;
    int Authenticate;
    string sess_customerName;
    string sess_email = "";
    string sess_customerID = "";
    int suspensionDuration;
    string suspensionTimeStamp;
    string sendCred_feedback;

    #region 2F Authentication
    String AuthenticationCode
    {
        get
        {
            using (SqlConnection conn = new SqlConnection(conStr))
            {
                using (SqlCommand com = new SqlCommand("sp_RetrieveAuth", conn))
                {
                    com.CommandType = CommandType.StoredProcedure;
                    com.Parameters.AddWithValue("@userID", Convert.ToInt32(Session["sess_customerID1"]));
                    SqlDataAdapter da = new SqlDataAdapter(com);
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds != null)
                    {
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            ViewState["authentication"] = ds.Tables[0].Rows[0]["AuthenCode"];
                            if (ViewState["authentication"] != null)
                            {
                                return ViewState["authentication"].ToString().Trim();
                            }

                        }
                    }
                }
            }
            return String.Empty;
        }
        set
        {
            ViewState["authentication"] = value.Trim();
        }
    }
    #endregion
  
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Request.Form["app_fcb"] != null && Request.Form["app_fcb"].ToString() == "1")
        {
            string feedback = LoginVerification(Request.Form["UserEmail"].ToString(), Request.Form["Password"].ToString(), Request.Form["VerifyOTP"].ToString(),  Request.Form["customer_id"].ToString(), Request.Form["verify_account"].ToString(), Request.Form["auth"].ToString() , Request.Form["app_fcb"].ToString());
            string json = "Hello";
            Response.Clear();
            Response.ContentType = "application/json; charset=utf-8";
            Response.Write(feedback);
            Response.End();
        }


        txtEmail.Attributes["AUTOCOMPLETE"] = "off";
        txtPassword.Attributes["AUTOCOMPLETE"] = "off";

        //Check the suspension duration set by admin in DB
        Session["suspensionDuration"] = checkSuspendDuration();
        if (!IsPostBack)
        {
            if (Request.QueryString["signout"] != null && Request.QueryString["signout"].ToString() == "1")
            {
                //Session.RemoveAll();
                HttpContext.Current.Session.Clear();
                HttpContext.Current.Session.Abandon();
                HttpContext.Current.Response.Cookies.Add(new System.Web.HttpCookie("ASP.NET_SessionId", ""));
            }
            //txtOTP.Attributes.Add("autocomplete", "off");

            if (Request.QueryString["err"] != null && Request.QueryString["err"].ToString() == "1")
            {
                string message = "An error occured, please sign in again. If the problem persist, contact us via our website.";
                string script = "window.onload = function(){ alert('";
                script += message;
                script += "');window.location.href='NICO_LoginPage.aspx';};";
                ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                //   Response.Redirect("Home.aspx?Please+sign+in");
            }
        }
    }

    [System.Web.Services.WebMethod]
    public static String LoginVerification(string UserEmail = "", string Password = "", string VerifyOTP = "", string flyUserId="", string verify_account="", string auth="", string app_fcb="")
    {
        var GetDataHandler = new NICO_LoginPage();
        string feedback;
        if (VerifyOTP == "" || VerifyOTP == null)
        {
            feedback = GetDataHandler.UpdateRecord(UserEmail, Password);
        }
        else
        {
            
            feedback = GetDataHandler.ValidateOTP(VerifyOTP, flyUserId, verify_account, auth, app_fcb);
        }

        return feedback;
    }



    int attempts;

    public string nullData(string date)
    {
        date = date.Replace("/", "");
        date = date.ToString().Replace(" ", "");
        date = date.ToString().Replace(":", "");
        date = date.ToString().Replace("PM", "");
        date = date.ToString().Replace("AM", "");
        return date;
    }

    public string InsertOTPin()
    {
        using (SqlConnection conn = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_verifyOTP", conn))
            {
                conn.Open();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@username", sess_customerName);

                DateTime currentTime = DateTime.Now;
                DateTime validTill = currentTime.AddMinutes(5);
                //Response.Write(currentTime.ToString());
                string dateTimePlus5 = nullData(validTill.ToString());
                //Feedback Username Remi Valid till 9252020104100 otp 407922 userID 2142

                // var timeStamp = validTill.ToFileTime();
                //Response.Write("Plus 5 " + dateTimePlus5);
                cmd.Parameters.AddWithValue("@timestamp", dateTimePlus5);
                cmd.Parameters.AddWithValue("@OTP", randomNumber);
                cmd.Parameters.AddWithValue("@status", 0);
                cmd.Parameters.AddWithValue("@userid", Convert.ToInt32(Session["sess_customerID1"]));
                //maybe
                // return "Username "+ sess_customerName+" Valid till " + dateTimePlus5 + " otp " + randomNumber + " userID " + Convert.ToInt32(Session["sess_customerID1"]);
                //
                cmd.ExecuteNonQuery();//can you confirm the sp sp_verifyOTP is in conStrl OKay

                conn.Close();
                return "";
            }
        }
    }

    public int checkSuspendDuration()
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            SqlCommand cmd = new SqlCommand();
            DataSet ds = new DataSet();
            cmd = new SqlCommand("select suspendDuration from Settings WHERE rowID=1", con);
            con.Open();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);
            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    Session["suspensionDuration"] = Convert.ToInt32(ds.Tables[0].Rows[0]["suspendDuration"].ToString());
                    suspensionDuration = Convert.ToInt32(Session["suspensionDuration"]);
                }
            }
        }
        return suspensionDuration;
    }

    public string UpdateRecord(string UserEmail, string Password)
    {
      
        switchll.switchll encryptpass = new switchll.switchll();
        string loginPassword = encryptpass.ComputeHash("iStb2C2020_");
        loginPassword = encryptpass.Encrypt(Password + loginPassword);

        // Response.Write(loginPassword);
        if (UserEmail == "" || Password == "")
        {
            return @"{""error"":""1"", ""message"":""Enter Username and Password""}";
        }
        SqlDataAdapter adp = new SqlDataAdapter();

        DataSet ds = new DataSet();
        DataSet ds1 = new DataSet();
        attempts = (Convert.ToInt32(ViewState["attempts"]));
        SqlCommand cmd = new SqlCommand();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string dateTimeDuration = ""; string strquery = string.Empty;
            cmd = new SqlCommand("select * from ReportSubscription WHERE Email=@EmailID", con);
            cmd.Parameters.AddWithValue("@EmailID", UserEmail);
            con.Open();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);
            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    int nullAttempts = Convert.ToInt32(ds.Tables[0].Rows[0]["attemptCount"].ToString());
                    long attemptDuration;

                    if (String.IsNullOrEmpty(ds.Tables[0].Rows[0]["attemptTimeStamp"].ToString()))
                    {
                        attemptDuration = 0;
                    }
                    else
                    {
                        attemptDuration = Convert.ToInt64(ds.Tables[0].Rows[0]["attemptTimeStamp"]);
                    }

                    int malicious = Convert.ToInt32(ds.Tables[0].Rows[0]["malicious"].ToString());
                    int verificationStatus = Convert.ToInt32(ds.Tables[0].Rows[0]["verificationStatus"].ToString());
                    attempts = Convert.ToInt32(nullAttempts);

                    //Check if user has tried malicious methods and is suspended.
                    if (malicious == 3 && verificationStatus == 1)
                    {
                        return @"{""error"":""1"", ""message"":""Your Account has been suspended. Please contact FirstCentral Credit Bureau to resolve this.""}";
                    }

                    DateTime currentTime = DateTime.Now;
                    string validTill = nullData(currentTime.ToString());

                    //Check if user suspension time is less than the time now
                    if (Convert.ToInt64(attemptDuration) != default(int))
                    {
                        if (Convert.ToInt64(validTill) < Convert.ToInt64(attemptDuration) && verificationStatus == 1)
                        {
                            return @"{""error"":""1"", ""message"":""Exceeded number of attempts, Your Account Has Already Been Locked. Try Again Later.""}";
                        }
                    }

                    if (attempts == 3 && verificationStatus == 0)
                    {
                        return @"{""error"":""1"", ""message"":""Your verification attempt has exceeded the 3 attempts daily limit""}";
                    }

                    if (verificationStatus == 0)
                    {
                        return @"{""error"":""4"", ""message"":""Account not verified. Login to your email to verify""}";

                        //return @"{""error"":""1"", ""message"":""prompt user to click on verification link""}"; I need to work on here
                        //a button need to be visible to allow user to Reset verification link
                    }
                    else
                    {
                        cmd = new SqlCommand("select * from ReportSubscription a LEFT JOIN ExtendedUser b ON a.ID = b.UserID where email=@email and password=@password", con);
                        cmd.Parameters.AddWithValue("@email", UserEmail); ;
                        cmd.Parameters.AddWithValue("@password", loginPassword);

                        da = new SqlDataAdapter(cmd);
                        da.Fill(ds1);
                        if (ds1 != null)
                        {
                            if (ds1.Tables[0].Rows.Count > 0)
                            {
                                ViewState["attempts"] = ds1.Tables[0].Rows[0]["attemptcount"];
                                ViewState["suspensionTimeStamp"] = ds1.Tables[0].Rows[0]["attemptTimeStamp"];

                                cmd = new SqlCommand("update ReportSubscription set attemptcount=0, attemptTimeStamp=0 where email=@email and password=@password", con);
                                cmd.Parameters.AddWithValue("@email", UserEmail);
                                cmd.Parameters.AddWithValue("@password", loginPassword);
                                cmd.ExecuteNonQuery();

                                if (Convert.ToInt32(ViewState["attempts"]) != 5)
                                {
                                    //lblMsg.Text = "Logged in Successfully.";//success
                                    //lblMsg.ForeColor = Color.Green;
                                    //Session starts

                                    Session["sess_customerID1"] = ds1.Tables[0].Rows[0]["ID"];
                                    int customer_id = Convert.ToInt32(ds1.Tables[0].Rows[0]["ID"]); 
                                    // String auth = ds1.Tables[0].Rows[0]["AuthenCode"].ToString(); 
                                    // Session["auth"] = ds1.Tables[0].Rows[0]["AuthenCode"];
                                    Session["sess_BusinessName1"] = ds1.Tables[0].Rows[0]["BusinessName"];
                                    Session["sess_FirstName1"] = ds1.Tables[0].Rows[0]["FirstName"];
                                    Session["sess_MiddleName1"] = ds1.Tables[0].Rows[0]["MiddleName"];
                                    Session["sess_LastName1"] = ds1.Tables[0].Rows[0]["LastName"];
                                    Session["sess_Email1"] = ds1.Tables[0].Rows[0]["Email"];
                                    Session["sess_Telephone1"] = ds1.Tables[0].Rows[0]["Contact"];
                                    Session["sess_BVN1"] = ds1.Tables[0].Rows[0]["BVN"];
                                    Session["sess_AcctInfo1"] = ds1.Tables[0].Rows[0]["AcctInfo"];
                                    Session["sess_SubscriptionCategory1"] = ds1.Tables[0].Rows[0]["SubscriptionCategory"];
                                    int sub_category = Convert.ToInt32(ds1.Tables[0].Rows[0]["SubscriptionCategory"]); 
                                    Session["sess_AccountType1"] = ds1.Tables[0].Rows[0]["AccountType"];
                                    Session["sess_verifyAccount1"] = ds1.Tables[0].Rows[0]["VerifyAcct"];
                                    int verify_account = 0;
                                    if(ds1.Tables[0].Rows[0]["VerifyAcct"] != DBNull.Value){
                                    verify_account = Convert.ToInt32(ds1.Tables[0].Rows[0]["VerifyAcct"]);
                                    } 
                                    Session["sess_subscriptionStatus1"] = ds1.Tables[0].Rows[0]["subscriptionStatus"];
                                    string FlyAccountType = ds1.Tables[0].Rows[0]["AccountType"].ToString();
                                    if (FlyAccountType == "1")
                                    {
                                        //personal
                                        Session["sess_DoB1"] = ds1.Tables[0].Rows[0]["DOB"];
                                    }
                                    else if (FlyAccountType == "2")
                                    {
                                        //personal
                                        Session["sess_DoB1"] = ds1.Tables[0].Rows[0]["DOI"];
                                    }

                                    Session["sess_reportCount1"] = ds1.Tables[0].Rows[0]["reportCount"];
                                    Session["sess_DoI1"] = ds1.Tables[0].Rows[0]["DOI"];
                                    Session["sess_isPaid1"] = ds1.Tables[0].Rows[0]["IsPaid"];
                                    Session["sess_DateCreated1"] = ds1.Tables[0].Rows[0]["DateCreated"];
                                    Session["sess_totalReports1"] = ds1.Tables[0].Rows[0]["TotalGeneratedReports"];
                                    Session["sess_subscriptionPackage1"] = ds1.Tables[0].Rows[0]["packageID"];
                                    Session["sess_verificationStatus1"] = ds1.Tables[0].Rows[0]["verificationStatus"];
                                    Session["sess_Status1"] = ds1.Tables[0].Rows[0]["Status"];
                                    Session["sess_Role1"] = ds1.Tables[0].Rows[0]["Role"];

                                    if (Session["sess_AccountType1"].ToString() == "1")
                                    {
                                        //check if its a personal account
                                        sess_customerName = Session["sess_FirstName1"].ToString();
                                    }
                                    else if (Session["sess_AccountType1"].ToString() == "2")
                                    {
                                        //check if its a business account
                                        sess_customerName = Session["sess_BusinessName1"].ToString();
                                    }
                                    sess_email = Session["sess_Email1"].ToString();
                                    sess_customerID = Session["sess_customerID1"].ToString();

                                    try
                                    {
                                        if (Session["sess_verifyAccount1"] == DBNull.Value)
                                        {
                                            Authenticate = 0;
                                        }
                                        else
                                        {
                                            Authenticate = Convert.ToInt32(Session["sess_verifyAccount1"]);
                                        }

                                        if (Authenticate == 0)
                                        {
                                            initSession();
                                            return @"{""error"":""0"", ""success"":""1"", ""message"":""Sign in successful"", ""redirect"":""1"", ""OTP"": ""0"", ""account_id"": "+customer_id+@", ""subscription_category"" : "+sub_category+"}";
                                            //return @"{""error"":""0"", ""success"":""1"", ""message"":""Sign in successful"", ""redirect"":""1""}";
                                        }

                                        if (Authenticate == 1 || Authenticate == 2)
                                        {
                                            string[] useSMTPcredentials = smtpCredentials.Split(',');
                                            string mailingAddress = useSMTPcredentials[0];
                                            string mailUsername = useSMTPcredentials[1];
                                            string mailingPassword = useSMTPcredentials[2];
                                            string mailPort = useSMTPcredentials[3];


                                            Random rnd = new Random();
                                            randomNumber = (rnd.Next(100000, 999999)).ToString();
                                            SqlConnection conn = new SqlConnection(conStr);
                                            conn.Open();
                                            // Response.Write("Hello");
                                            SqlCommand cmmd = new SqlCommand();
                                            cmmd.Connection = conn;
                                            cmmd.CommandText = "sp_sendOTP";
                                            cmmd.CommandType = CommandType.StoredProcedure;
                                            cmmd.Parameters.AddWithValue("@uname", sess_customerName);
                                            cmmd.Parameters.AddWithValue("@email", Session["sess_Email1"].ToString());
                                            cmmd.Parameters.AddWithValue("@userId", Session["sess_customerID1"].ToString());
                                            cmmd.Parameters.AddWithValue("@phone", Session["sess_Telephone1"].ToString());
                                            cmmd.Parameters.AddWithValue("@mailingAddress", mailingAddress);
                                            cmmd.Parameters.AddWithValue("@mailUsername", mailUsername);
                                            cmmd.Parameters.AddWithValue("@mailPassword", mailingPassword);
                                            cmmd.Parameters.AddWithValue("@mailPortNumber", mailPort);
                                            cmmd.Parameters.AddWithValue("@pageLink", siteUrl);
                                            cmmd.Parameters.AddWithValue("@linkText", "Go to Dashboard");
                                            cmmd.Parameters.AddWithValue("@code", randomNumber);
                                            cmmd.ExecuteNonQuery();

                                            cmmd.Dispose();
                                            //enter all this guys  in exe sp Feedback Valid till 9252020103708 otp 928062 userID 2142/no Rwmi here
                                            //Okay
                                            globalAccessCodes globalCodes = new globalAccessCodes();

                                            string verificationType = globalCodes.GetVerificationMethod(Session["sess_customerID1"].ToString());
                                            if(verificationType  == "email" || verificationType == "1")
                                            {
                                                try
    {
        string mailSubject = "NICO Score Portal";
        string mailBody = randomNumber;
        string emailTemplate = "~/EmailTemplate/EmailAuthentication.html";
        sendCred_feedback = Send_Mails("2-Factor Authentication", mailSubject, Session["sess_Email1"].ToString(), mailBody, siteUrl, emailTemplate);
    }
    catch (Exception ex) 
    {
        string errorMsg = ex.Message;
        if (ex.InnerException != null)
        {
            errorMsg += " | Inner: " + ex.InnerException.Message;
        }
        return @"{""error"":""1"", ""success"":""0"", ""message"":""Email send failed: " + errorMsg.Replace("\"", "\\\"") + @"""}";
    }
                                            }
                                            else if(verificationType == "sms" || verificationType == "2")
                                            {
                                                string smsBody = randomNumber;
                                                send_SMS(Session["sess_Telephone1"].ToString(), sess_customerName, smsBody);

                                                
                                            }
                                            // Response.Write(sendCred_feedback);
                                        //    return sendCred_feedback;

                                            //return sendCred_feedback;
                                            string otpS = InsertOTPin();

                                            // return "Feedback "+ otpS;
                                            conn.Close();

                                            if (Authenticate == 1)
                                            {
                                                //lblComment.Visible = true;
                                                //lblComment.Text = "An OTP has been sent to your registered email address, please enter the code in the textbox below to access your account.";
                                                //initSession();
                                                if(sendCred_feedback == "Success")
                                                {
                                                    return @"{""error"":""0"", ""email"":""1"", ""success"":""1"", ""message"":""An OTP has been sent to your registered email address, please enter the code in the textbox below to access your account."", ""account_id"": " + customer_id + @", ""verify_account"" : " + verify_account + @", ""subscription_category"" : " + sub_category + "}";
                                                }
                                                else
                                                {
                                                    return "error " + sendCred_feedback;


                                                                                                // Response.Write(sendCred_feedback);
                                                    // return "error " + sendCred_feedback;
                                                    return @"{""error"":""1"", ""message"":""Unable to send Email at this time. Please try again later.""}";
                                                }

                                            }
                                            else if (Authenticate == 2)
                                            {
                                                //return @"{""error"":""0"", ""email"":""1"", ""success"":""1"", ""message"":""An OTP has been sent to your registered email address, please enter the code in the textbox below to access your account."", ""account_id"": " + customer_id + @", ""verify_account"" : " + verify_account + @", ""subscription_category"" : " + sub_category + "}";
                                                if (sendCred_feedback != "Success")
                                                {
                                                    return @"{""error"":""0"", ""email"":""2"", ""success"":""1"", ""message"":""An One Time Password(OTP) has been sent to your registered phone number, please enter the code in the textbox below to access your account."", ""account_id"": " + customer_id + @", ""verify_account"" : " + verify_account + @", ""subscription_category"" : " + sub_category + "}";
                                                }
                                                else
                                                {
                                                    return @"{""error"":""1"", ""message"":""Unable to send SMS at this time. Please try again later.""}";
                                                }
                                                //lblComment.Visible = true;
                                                //lblComment.Text = "An One Time Password(OTP) has been sent to your registered phone number, please enter the code in the textbox below to access your account.";
                                            }

                                            //string UserID = myCookie.Values["UserID"].ToString();
                                            //Response.Write(UserID);
                                        }
                                        else if (Authenticate == 3)
                                        {
                                            // Response.Write("It worked till this point");
                                            //lblComment.Visible = true;
                                            // lblComment.Text = "Please check your Google Authenticator app on your phone and input the 6-digit pin to login.";
                                            return @"{""error"":""0"", ""email"":""3"", ""success"":""1"", ""message"":""Please check your Google Authenticator app on your phone and input the 6-digit pin to login."", ""account_id"": "+customer_id+@", ""verify_account"" : "+verify_account+@", ""subscription_category"" : "+sub_category+"}";
                                        }
                                    }
                                    catch (Exception ex)
                                    {
                                        //Response.Write(ex.Message);

                                        return "error " + ex.Message;
                                    }

                                    //  return @"{""error"":""0"", ""success"":""1"", ""message"":""Sign in successful"", ""redirect"":""1""}"; 
                                }
                                else
                                {
                                    //lblMsg.Text = "Your Account Already Locked...Contact Administrator";//failure
                                    //lblMsg.ForeColor = Color.Red;
                                    //suspensionTimeStamp = setSuspensionTimeStamp();
                                    //strquery = "update ReportSubscription set attemptTimeStamp=@dateTimeDuration, attemptCount=0 where email=@email";

                                    //cmd = new SqlCommand(strquery, con);
                                    //cmd.Parameters.AddWithValue("@email", UserEmail);
                                    ////cmd.Parameters.AddWithValue("@attempts", attempts);
                                    //cmd.Parameters.AddWithValue("@dateTimeDuration", suspensionTimeStamp);
                                    //cmd.ExecuteNonQuery();

                                    // suspensionDuration = Convert.ToInt32(Session["suspensionDuration"]);
                                    int DsuspensionDuration = checkSuspendDuration();
                                    return @"{""error"":""1"", ""message"":""You Reached Maximum Attempts.You have been suspended from logging in for the next " + DsuspensionDuration + @" minutes ""}";
                                }
                            }
                            else
                            {
                                //SqlConnection conn = new SqlConnection(conStr);
                                //conn.Open();

                                //if (attempts > 6)
                                //{
                                //    strquery = "update ReportSubscription set attemptcount=@attempts where email=@email";
                                //    //lblMsg.Text = "You Reached Maximum Attempts. Your account has been locked";//failure
                                //    //return @"{""error"":""1"", ""message"":""You Reached Maximum Attempts.Your account has been suspended login for next 8 hours ""}";
                                //}
                                //else
                                //{
                                // return " hgh " + suspensionDuration;
                                if (attempts < 7)
                                {
                                    attempts = attempts + 1;
                                    ViewState["attempts"] = attempts;
                                    strquery = "update ReportSubscription set attemptcount='" + attempts + "' where email=@email";

                                    if (attempts == 6)
                                    {
                                        //if user has tried to login five times, 
                                        //suspend the account and send the suspension duration
                                        //to the database.
                                        suspensionTimeStamp = setSuspensionTimeStamp();

                                        strquery = "update ReportSubscription set attemptTimeStamp= @dateTimeDuration where email=@email";
                                        //return suspensionTimeStamp;
                                        int DsuspensionDuration = checkSuspendDuration();
                                        //return " : time : " + DsuspensionDuration;
                                        cmd = new SqlCommand(strquery, con);
                                        cmd.Parameters.AddWithValue("@email", UserEmail);
                                        cmd.Parameters.AddWithValue("@attempts", attempts);
                                        cmd.Parameters.AddWithValue("@dateTimeDuration", suspensionTimeStamp);
                                        cmd.ExecuteNonQuery();

                                        return @"{""error"":""1"", ""message"":""Your account has been suspended, you can't login for next " + DsuspensionDuration + @" minutes ""}";

                                    }
                                    else if (attempts < 5)
                                    {

                                        //lblMsg.Text = "Your Password Wrong you have only " + (3 - attempts) + " attempts";//failure
                                        //return @"{""error"":""1"", ""message"":""Your Password Wrong you have only  attempts ""}";
                                    }
                                    //}
                                    cmd = new SqlCommand(strquery, con);
                                    cmd.Parameters.AddWithValue("@email", UserEmail);
                                    cmd.Parameters.AddWithValue("@attempts", attempts);
                                    // cmd.Parameters.AddWithValue("@dateTimeDuration", suspensionTimeStamp);
                                    cmd.ExecuteNonQuery();
                                    int numberOfattemptsLeft = 7 - attempts;
                                    if (numberOfattemptsLeft < 0)
                                    {
                                        numberOfattemptsLeft = 0;
                                    }
                                    return @"{""error"":""1"", ""message"":""Your password is incorrect you have only " + numberOfattemptsLeft + @" attempts ""}";
                                }
                            }
                        }
                    }
                }
            }
            else
            {
                //lblMsg.Text = "UserName Not Exists"; Failure
                //lblMsg.ForeColor = Color.Red;
                return @"{""error"":""1"", ""message"":""Email is Invalid""}";
            }
            con.Close();
            return @"{""error"":""1"", ""message"":""Incorrect Email or Password""}";
        }
    }
    [System.Web.Services.WebMethod]

    public string setSuspensionTimeStamp()
    {
        suspensionDuration = Convert.ToInt32(Session["suspensionDuration"]);
        //Response.Write(suspensionDuration);
        // suspensionDuration = checkSuspendDuration();
        DateTime currentTime1 = DateTime.Now;
        DateTime validTill = currentTime1.AddMinutes(suspensionDuration);
        //Response.Write(currentTime.ToString());
        string Suspension_DurationTimeStamp = nullData(validTill.ToString());
        return Suspension_DurationTimeStamp;
    }

    [System.Web.Services.WebMethod]
    public static String ResendVerification(string UserEmail = "")
    {
        var GetDataHandler = new NICO_LoginPage();
        string feedback;


        feedback = GetDataHandler.AccountVerification(UserEmail);



        //HttpContext.Current.Response.Write(firstname);
        //HttpContext.Current.Response.Write(lastname);
        //HttpContext.Current.Response.Write("Hello");
        //return @"{""FirstName"":""" + firstname + @""", ""LastName"":" + lastname + @" }";
        return feedback;
    }
    int getlastRowID;
    public string AccountVerification(string UserEmail)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            SqlCommand cmd = new SqlCommand("select ID from ReportSubscription WHERE Email=@EmailID", con);
            cmd.Parameters.AddWithValue("@EmailID", UserEmail);
            con.Open();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);

            if (ds != null)
            {
                if (ds.Tables[0].Rows.Count > 0)
                {
                    getlastRowID = Convert.ToInt32(ds.Tables[0].Rows[0]["ID"].ToString());

                }
            }
        }

        string activationCode = Guid.NewGuid().ToString();
        string emaill = UserEmail.Trim();
        string[] useSmtpCredentials = smtpCredentials.Split(',');

        string FilePath = Server.MapPath("~/EmailTemplate/SignUpConfirmation.html");
        StreamReader str = new StreamReader(FilePath);
        string MailText = str.ReadToEnd();
        str.Close();

        string myLink = mailLink + "/Activation.aspx?ActivationCode=" + activationCode + "&userID=" + emaill + "";
        //Repalce [newusername] = signup user name 
        MailText = MailText.Replace("[email]", UserEmail);

        MailText = MailText.Replace("[ResetLink]", myLink);

        MailText = MailText.Replace("[myNewReseLink]", myLink);
        string subject = "Account Confirmation";

        //Base class for sending email
        MailMessage _mailmsg = new MailMessage();

        //Make TRUE because our body text is html
        _mailmsg.IsBodyHtml = true;

        //Set From Email ID
        _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

        //Set To Email ID
        _mailmsg.To.Add(emaill);

        //Set Subject
        _mailmsg.Subject = subject;

        //Set Body Text of Email 
        _mailmsg.Body = MailText;
        //_mailmsg.Body = "Message sending";



        System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], emaill, "B2C Registration", MailText);
        //pasing the Gmail credentials to send the email

        System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

        System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
        mailclient.EnableSsl = true;
        mailclient.UseDefaultCredentials = false;
        mailclient.Credentials = mailAuthenticaion;
        mail.IsBodyHtml = true;
        mailclient.Send(_mailmsg);
        // dr.Close();
        // dr.Dispose();
        //Response.Write(getLastRowID);
        //Response.Write(activationCode);
        using (SqlConnection con = new SqlConnection(conStr))
        {
            using (SqlCommand cmdd = new SqlCommand("insert into UserActivation VALUES(@UserId,@ActivationCode,@verificationStatus)"))
            {
                using (SqlDataAdapter sda = new SqlDataAdapter())
                {
                    cmdd.CommandType = CommandType.Text;
                    cmdd.Connection = con;
                    cmdd.Parameters.AddWithValue("@UserId", getlastRowID);
                    cmdd.Parameters.AddWithValue("@ActivationCode", activationCode); //@verificationStatus
                    cmdd.Parameters.AddWithValue("@verificationStatus", 0);

                    con.Open();
                    cmdd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }

        return @"{""error"":""0"", ""success"":""1"", ""message"":""Verification link sent to your registered email successfully.""}";
    }
    // public Boolean ValidateTwoFactorPIN(String pin, String auth)

    public Boolean ValidateTwoFactorPIN(String auth, String pin, String app_fcb)
    {
        TwoFactorAuthenticator tfa = new TwoFactorAuthenticator();
        
        if(app_fcb == "1"){
            return tfa.ValidateTwoFactorPIN(auth, pin);
        }else{
            return tfa.ValidateTwoFactorPIN(AuthenticationCode, pin);
        }
        

    }

    public string ValidateOTP(string verifyOTP, string flyUserId, string verify_account, string auth, string app_fcb)
    {
        
        // return @"{""error"":""1"", ""message"": " + auth + @"}";
        try{
            if( Session["sess_customerID1"] != null  && Session["sess_customerID1"].ToString() != "" && Session["sess_customerID1"].ToString() != null){
            flyUserId = Session["sess_customerID1"].ToString();
            }
        
        if(Session["sess_verifyAccount1"]   != null &&  Session["sess_verifyAccount1"].ToString() != "" && Session["sess_verifyAccount1"].ToString() != null){
            verify_account = Session["sess_verifyAccount1"].ToString();
        }
        }catch(Exception e){
            return "errorr " + e.Message;
        }
        if (verify_account == "3")
        {
            // Boolean status;
            String pin = verifyOTP.Trim();
            //  return AuthenticationCode;
            if(app_fcb == "1"){
                Boolean status = ValidateTwoFactorPIN(auth,pin,app_fcb);
                if (status)
                {
                    //textDiv.Visible = true;
                    //textDiv.InnerHtml = "<span style='color:blue'>Account successfully verified.</span>";
                    //lblMessage.Visible = true;
                    //lblMessage.Text = "Account successfully verified.";\
                    try{
                        if(Session["sess_customerID1"] != null && Session["sess_customerID1"].ToString() != "" && Session["sess_customerID1"].ToString() != null){
                        initSession();
                    }

                    }catch(Exception e){
                        return "error " + e.Message;
                    }
                    
                    return @"{""error"":""0"", ""success"":""1"", ""message"":""Sign in successful"", ""redirect"":""1""}";
                }
                else{
                    return @"{""error"":""1"", ""message"":""You  " + pin + @" minutes ""}";
                    //return @"{""error"":""1"", ""message"":""Invalid app google authenticator pin, please try again""}";
                    //textDiv.Visible = true;
                    //textDiv.InnerHtml = "<span style='color:red'>Invalid pin, please try again</span>";
                }
            }else{
                Boolean status = ValidateTwoFactorPIN(AuthenticationCode, pin, app_fcb);
                if (status)
                {
                    //textDiv.Visible = true;
                    //textDiv.InnerHtml = "<span style='color:blue'>Account successfully verified.</span>";
                    //lblMessage.Visible = true;
                    //lblMessage.Text = "Account successfully verified.";\
                    try{
                        if(Session["sess_customerID1"].ToString() != "" && Session["sess_customerID1"].ToString() != null){
                        initSession();
                    }

                    }catch(Exception e){
                        return "error " + e.Message;
                    }
                    
                    return @"{""error"":""0"", ""success"":""1"", ""message"":""Sign in successful"", ""redirect"":""1""}";
                }
                else
                {
                    return @"{""error"":""1"", ""message"":""Invalid google authenticator pin, please try again""}";
                    //textDiv.Visible = true;
                    //textDiv.InnerHtml = "<span style='color:red'>Invalid pin, please try again</span>";
                }
            }
            //Response.Write("This is the pin " + AuthenticationCode+" : " + ValidateTwoFactorPIN(pin) + "   ");
            //return;
            // Response.Write("This is the status"+status);
            
           
        }

        else
        {
             
            SqlConnection conn = new SqlConnection(conStr);
            conn.Open();
            SqlCommand cmmd = new SqlCommand();
            cmmd.Connection = conn;
            /*
            var timeStamp = DateTime.Now.ToFileTime();
            string cDateTime = nullData(timeStamp.ToString());
            */

            DateTime currentTime = DateTime.Now;
            //DateTime validTill = currentTime.AddMinutes(5);
            //Response.Write(currentTime.ToString());
            string validTill = nullData(currentTime.ToString());


            // string flyUserId = Session["sess_customerID1"].ToString();
            // Response.Write("<br />C "+ validTill);return;
            string query;
            query = "SELECT Id FROM OTPhistory WHERE userId = '" + flyUserId + "' AND OTP = '" + verifyOTP + "' AND status = 0 AND timestamp > '" + validTill + "'";
            //Response.Write(" this is the query : " + query);
            //return query;


            SqlDataAdapter adp = new SqlDataAdapter(query, conn);

            DataTable dt = new DataTable();
            adp.Fill(dt);

            //Response.Write(dt.Rows.Count);
            if (dt.Rows.Count > 0)
            {
                
                cmmd = new SqlCommand("UPDATE OTPhistory SET status= 1 WHERE OTP = '" + verifyOTP + "'", conn);
                cmmd.ExecuteNonQuery();
                verifyOTP = String.Empty;
                try{
                    if(Session["sess_customerID1"] != null && Session["sess_customerID1"].ToString() != "" && Session["sess_customerID1"].ToString() != null){
                    initSession();
                }

                }catch(Exception e){
                    return "error " + e.Message;
                }
                // initSession();
                return @"{""error"":""0"", ""success"":""1"", ""message"":""Sign in successful"", ""redirect"":""1""}";
            }
            else if (dt.Rows.Count == 0 || dt.Rows.Count < 0)
            {
               
                //lblMessages.Visible = true;
                verifyOTP = String.Empty;
                return @"{""error"":""1"", ""message"":""Sorry, invalid OTP. Please try again."", ""response"": " + query + @"}";
                //textDivWarning.Visible = false;
                //textDiv.Visible = true;
                //textDiv.InnerHtml = "<span style='color:red'>Sorry, your OTP is invalid. Please try again.</span>";
                //lblMessage.Text = "Sorry, your OTP is invalid. Please try again.";
            }
        }
        return @"{""error"":""1"", ""message"":""Critical error""}";

    }
    
 public string initSession()
{
    Session.Remove("dashboardRedirected"); 
    Session.Remove("getUserID");
    Session.Remove("paymentRefID");
    Session.Remove("newpaymentRefID");
    Session.Remove("newRef");
    Session.Remove("interruptAlert");
    Session.Remove("iniPaymentId");
    Session.Remove("trialActivation");
    Session.Remove("processedPaymentRefs");
    // ── End payment session cleanup ────────────────────────────────────────

    Session["sess_customerID"]            = Session["sess_customerID1"];
    Session["sess_BusinessName"]          = Session["sess_BusinessName1"];
    Session["sess_FirstName"]             = Session["sess_FirstName1"];
    Session["sess_MiddleName"]            = Session["sess_MiddleName1"];
    Session["sess_LastName"]              = Session["sess_LastName1"];
    Session["sess_Email"]                 = Session["sess_Email1"];
    Session["sess_Telephone"]             = Session["sess_Telephone1"];
    Session["sess_BVN"]                   = Session["sess_BVN1"];
    Session["sess_AcctInfo"]              = Session["sess_AcctInfo1"];
    Session["sess_SubscriptionCategory"]  = Session["sess_SubscriptionCategory1"];

    if (Session["sess_AccountType1"].ToString() == "1")
    {
        Session["sess_AccountType"] = "consumer";
    }
    else if (Session["sess_AccountType1"].ToString() == "2")
    {
        Session["sess_AccountType"] = "commercial";
    }

    Session["sess_verifyAccount"]         = Session["sess_verifyAccount1"];
    Session["sess_DoB"]                   = Convert.ToDateTime(Session["sess_DoB1"].ToString()).ToString("yyyy-MM-dd");
    Session["sess_DoI"]                   = Session["sess_DoI1"];
    Session["sess_isPaid"]                = Session["sess_isPaid1"];
    Session["sess_reportCount"]           = Session["sess_reportCount1"];
    Session["sess_totalReports"]          = Session["sess_totalReports1"];
    Session["sess_subscriptionPackage"]   = Session["sess_subscriptionPackage1"];
    Session["sess_subscriptionStatus"]    = Session["sess_subscriptionStatus1"];
    Session["sess_verificationStatus"]    = Session["sess_verificationStatus1"];
    Session["sess_Status"]                = Session["sess_Status1"];
    Session["sess_Role"]                  = Session["sess_Role1"];

    return @"{""error"":""0"", ""success"":""1"", ""message"":""Sign in successful"", ""redirect"":""1""}";
}



    public static string send_SMS(string recipient_phone, string recipient_name, string body)
    {

        recipient_phone = recipient_phone.Substring(1);

        recipient_phone = "234" + recipient_phone;

        var client = new RestSharp.RestClient("https://v3.api.termii.com/api/sms/send");
        client.Timeout = -1;
        var request = new RestSharp.RestRequest(Method.POST);

        //var client = new RestClient("https://v3.api.termii.com/api/sms/send");
        //client.Timeout = -1;
        // var request = new RestRequest(Method.POST);
        request.AddHeader("Content-Type", "application/json");

        // Fix the JSON formatting and variable name (reipient_phone -> recipient_phone)
        string jsonBody = "{\r\n" +
            "\"to\":\"" + recipient_phone + "\",\r\n" +
            "\"from\":\"N-Alert\",\r\n" +
            "\"sms\":\"Thanks for using NICO Credit Score "+ recipient_name +". Your Two-Factor Authentication Pin is " + body +
            ". It expires in 30 minutes.\",\r\n" +
            "\"type\":\"plain\",\r\n" +
            "\"api_key\":\"TLNNilyUwWqSsacHlBTkJGnxNvDKeBbwyTRsXWvEFSbWPgQAmtsUfyjhGlVWAr\",\r\n" +
            "\"channel\":\"dnd\"\r\n" +
            "}";

        request.AddParameter("application/json", jsonBody, ParameterType.RequestBody);
        IRestResponse response = client.Execute(request);
        Console.WriteLine(response.Content);

        //sendCred_feedback = "Success";
        return response.Content;


    }



    public string Send_Mails(string header, string mailSubject, string email, string mailContent, string templateLink, string templatePath)
    {
        string[] useSmtpCredentials = smtpCredentials.Split(',');
        try
        {
            string FilePath = System.Web.HttpContext.Current.Server.MapPath(templatePath);
            StreamReader str = new StreamReader(FilePath);
            string MailText = str.ReadToEnd();
            str.Close();

            MailText = MailText.Replace("[ContentHeader]", header);
            MailText = MailText.Replace("[Content]", mailContent);
            // MailText = MailText.Replace("[LinkHref]", templateLink);
            // MailText = MailText.Replace("[LinkText]", "Go to Login");

            string subject = "" + mailSubject + "";

            //Base class for sending email
            MailMessage _mailmsg = new MailMessage();

            //Make TRUE because our body text is html
            _mailmsg.IsBodyHtml = true;

            //Set From Email ID
            _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

            //Set To Email ID
            _mailmsg.To.Add(email);
            // _mailmsg.To.Add("seun_amole@curaxpharmaceuticals.com");

            //Set Subject
            _mailmsg.Subject = subject;

            //Set Body Text of Email 
            _mailmsg.Body = MailText;


            System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], email, "NICOScore", MailText);
            //pasing the Gmail credentials to send the email

            System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

            System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
            mailclient.EnableSsl = true;
            mailclient.UseDefaultCredentials = false;
            mailclient.Credentials = mailAuthenticaion;
            mail.IsBodyHtml = true;
            mailclient.Send(_mailmsg);

            return "Success";
        }
        catch(Exception ex)
        {
            // return "Failed";
            return "error" + ex.ToString();
        }
    }
}