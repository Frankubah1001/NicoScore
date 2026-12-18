using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Net.Mail;
using System.Net;
using System.IO;
using System.Text.RegularExpressions;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class Forgot : System.Web.UI.Page
{
    String mailLink = ConfigurationManager.ConnectionStrings["mailLink"].ConnectionString;
    String smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;
    string conString = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Request.Form["app_fcb"] != null && Request.Form["app_fcb"].ToString() == "1")
        {
            string feedback = ForgotPassword(Request.Form["email"].ToString());
            string json = "Hello";
            Response.Clear();
            Response.ContentType = "application/json; charset=utf-8";
            Response.Write(feedback);
            Response.End();
        }
    }


    [System.Web.Services.WebMethod]
    public static String ForgotPassword(string email = "")
    {
        Forgot fg = new Forgot();
        string[] useSmtpCredentials = fg.smtpCredentials.Split(',');
        string uniqueCode = string.Empty;
        SqlCommand cmd = new SqlCommand();
        SqlCommand cmdd = new SqlCommand();

        if(email == ""){
            return @"{""error"":""1"", ""message"":""Invalid Email Address""}";
        }else{
            SqlConnection con = new SqlConnection(fg.conString);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                // SqlDataAdapter da = new SqlDataAdapter(cmd);
                // get the records matching the supplied username or email id.     

                cmdd = new SqlCommand("select * from ReportSubscription where Email=@email", con);
                cmdd.Parameters.AddWithValue("@email", Convert.ToString(email.Trim()));

                SqlDataAdapter daa = new SqlDataAdapter(cmdd);

                DataSet dss = new DataSet();
                daa.Fill(dss);
                if (dss.Tables[0].Rows.Count > 0)
                {


                    cmd = new SqlCommand("select * from ReportSubscription where Email=@email and verificationStatus=1", con);
                    cmd.Parameters.AddWithValue("@email", Convert.ToString(email.Trim()));

                    SqlDataAdapter da = new SqlDataAdapter(cmd);

                    DataSet ds = new DataSet();
                    da.Fill(ds);

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        // ClientScript.RegisterStartupScript(this.GetType(), "myModal", "var regSuccess = 1;", true);
                        DataRow dr = ds.Tables[0].Rows[0];

                        String userID = dr["Email"].ToString();
                        //Application["userID"] = userID;
                        cmd.Dispose();
                        //  dr.Read();
                        //generate unique code
                        uniqueCode = Convert.ToString(System.Guid.NewGuid());
                        //Updating an unique random code in then UniquCode field of the database table
                        cmd = new SqlCommand("UPDATE ReportSubscription SET uniqueCode = '" + @uniqueCode + "' WHERE Email = '" + userID + "'", con);
                        //UPDATE ExtendedUser SET uniqueCode = '"+ @uniqueCode +"' WHERE SystemUserID = '"+ userID + "' IF @@ROWCOUNT = 0 INSERT INTO ExtendedUser(uniqueCode, SystemUserId) VALUES('"+ @uniqueCode +"', '" + userID + "')"
                        cmd.Parameters.AddWithValue("@uniqueCode", uniqueCode);
                        //cmd.Parameters.AddWithValue("@username", txtEmail.Text.Trim());
                        string FilePath = fg.Server.MapPath("~/EmailTemplate/NewEmailTemp.html");
                        StreamReader str = new StreamReader(FilePath);
                        string MailText = str.ReadToEnd();
                        str.Close();

                        string myLink = fg.mailLink + "/NewResetPassword.aspx?userId=" + userID + "&uCode=" + uniqueCode + "";
                        //Repalce [newusername] = signup user name 
                        MailText = MailText.Replace("[username]", email.Trim());
                        //MailText = MailText.Replace("[newusername]", txtEmail.Text.Trim());

                        MailText = MailText.Replace("[ResetLink]", myLink);

                        MailText = MailText.Replace("[myNewReseLink]", myLink);


                        string subject = "Reset your B2C password";

                        //Base class for sending email
                        MailMessage _mailmsg = new MailMessage();

                        //Make TRUE because our body text is html
                        _mailmsg.IsBodyHtml = true;

                        //Set From Email ID
                        _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                        //Set To Email ID
                        _mailmsg.To.Add(dr["Email"].ToString());

                        //Set Subject
                        _mailmsg.Subject = subject;

                        //Set Body Text of Email 
                        _mailmsg.Body = MailText;


                        System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], dr["Email"].ToString(), "B2C", MailText);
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
                        cmd.ExecuteReader();
                        cmd.Dispose();
                        con.Close();

                        return @"{""error"":""0"", ""message"":""successful""}";

                    }
                    else
                    {
                        con.Close();
                        return @"{""error"":""1"", ""message"":""Account not verified. Login to your account to verify""}";
                    }
                }
                else
                {
                    con.Close();
                    return @"{""error"":""1"", ""message"":""No account found with email""}";
                }
        }

    }

    protected void btnForgot_Click(object sender, EventArgs e)
    {
        string[] useSmtpCredentials = smtpCredentials.Split(',');
        string uniqueCode = string.Empty;
        SqlCommand cmd = new SqlCommand();
        SqlCommand cmdd = new SqlCommand();
        // SqlDataReader dr;
        try
        {
            if (txtEmail.Text == "")
            {
                success.Visible = false;
                danger.Visible = true;
                danger.InnerText = "Enter valid email address";
            }
            else
            {
                SqlConnection con = new SqlConnection(conString);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                // SqlDataAdapter da = new SqlDataAdapter(cmd);
                // get the records matching the supplied username or email id.     

                cmdd = new SqlCommand("select * from ReportSubscription where Email=@email", con);
                cmdd.Parameters.AddWithValue("@email", Convert.ToString(txtEmail.Text.Trim()));

                SqlDataAdapter daa = new SqlDataAdapter(cmdd);

                DataSet dss = new DataSet();
                daa.Fill(dss);

                if (dss.Tables[0].Rows.Count > 0)
                {


                    cmd = new SqlCommand("select * from ReportSubscription where Email=@email and verificationStatus=1", con);
                    cmd.Parameters.AddWithValue("@email", Convert.ToString(txtEmail.Text.Trim()));

                    SqlDataAdapter da = new SqlDataAdapter(cmd);

                    DataSet ds = new DataSet();
                    da.Fill(ds);

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "myModal", "var regSuccess = 1;", true);
                        DataRow dr = ds.Tables[0].Rows[0];

                        String userID = dr["Email"].ToString();
                        //Application["userID"] = userID;
                        cmd.Dispose();
                        //  dr.Read();
                        //generate unique code
                        uniqueCode = Convert.ToString(System.Guid.NewGuid());
                        //Updating an unique random code in then UniquCode field of the database table
                        cmd = new SqlCommand("UPDATE ReportSubscription SET uniqueCode = '" + @uniqueCode + "' WHERE Email = '" + userID + "'", con);
                        //UPDATE ExtendedUser SET uniqueCode = '"+ @uniqueCode +"' WHERE SystemUserID = '"+ userID + "' IF @@ROWCOUNT = 0 INSERT INTO ExtendedUser(uniqueCode, SystemUserId) VALUES('"+ @uniqueCode +"', '" + userID + "')"
                        cmd.Parameters.AddWithValue("@uniqueCode", uniqueCode);
                        //cmd.Parameters.AddWithValue("@username", txtEmail.Text.Trim());
                        string FilePath = Server.MapPath("~/EmailTemplate/NewEmailTemp.html");
                        StreamReader str = new StreamReader(FilePath);
                        string MailText = str.ReadToEnd();
                        str.Close();

                        string myLink = mailLink + "/NewResetPassword.aspx?userId=" + userID + "&uCode=" + uniqueCode + "";
                        //Repalce [newusername] = signup user name 
                        MailText = MailText.Replace("[username]", txtEmail.Text.Trim());
                        //MailText = MailText.Replace("[newusername]", txtEmail.Text.Trim());

                        MailText = MailText.Replace("[ResetLink]", myLink);

                        MailText = MailText.Replace("[myNewReseLink]", myLink);


                        string subject = "Reset your B2C password";

                        //Base class for sending email
                        MailMessage _mailmsg = new MailMessage();

                        //Make TRUE because our body text is html
                        _mailmsg.IsBodyHtml = true;

                        //Set From Email ID
                        _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

                        //Set To Email ID
                        _mailmsg.To.Add(dr["Email"].ToString());

                        //Set Subject
                        _mailmsg.Subject = subject;

                        //Set Body Text of Email 
                        _mailmsg.Body = MailText;


                        System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], dr["Email"].ToString(), "B2C", MailText);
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
                        cmd.ExecuteReader();
                        cmd.Dispose();
                        con.Close();
                        danger.Visible = false;
                        //success.Visible = true;
                        //success.InnerText = "Please check your mail for a link to reset your password.";
                        txtEmail.Text = string.Empty;
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "openReset();", true);
                    }
                    else
                    {
                        success.Visible = false;
                        danger.Visible = true;
                        danger.InnerText = "Account not verified. Login to your account to verify";
                        txtEmail.Text = string.Empty;
                        con.Close();

                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "openReset();", true);
                        return;
                    }
                }
                else
                {
                    success.Visible = false;
                    danger.Visible = true;
                    danger.InnerText = "Invalid E-mail";
                    txtEmail.Text = string.Empty;
                    con.Close();
                }
            }
        }
        catch (Exception ex)
        {
            success.Visible = false;
            danger.Visible = true;
            danger.InnerText = "Error Occured: " + ex.ToString();
        }
        finally
        {
            cmd.Dispose();
        }

    }
}