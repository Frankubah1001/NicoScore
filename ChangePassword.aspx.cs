using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using switchll;

public partial class ChangePassword : System.Web.UI.Page
{
    #region Connection String    
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string siteUrl = ConfigurationManager.ConnectionStrings["siteUrl"].ConnectionString;
    string smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;
    #endregion

    #region
    string sess_customerID;
    string sess_BusinessName;
    string sess_FirstName;
    string sess_Email;
    string sess_AccountType;
    string sess_customerName;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Request.Form["app_fcb"] != null && Request.Form["app_fcb"].ToString() == "1")
        {
            string feedback = ChangeUserPassword(Request.Form["old_password"].ToString(), Request.Form["new_password"].ToString(),Request.Form["confirm_password"].ToString(),Request.Form["user_id"].ToString(),Request.Form["email"].ToString());
            //string json = "Hello";
            Response.Clear();
            Response.ContentType = "application/json; charset=utf-8";
            Response.Write(feedback);
            Response.End();
        }

        btnSubmit.Disabled = true;
        if (!IsPostBack)
        {
            AuthSuccess.Visible = false;
            AuthFail.Visible = false;
        }

        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("Home.aspx?Please+sign+in");
            return;
        }
        else
        {
            sess_customerID = Session["sess_customerID"].ToString();
            sess_AccountType = Session["sess_AccountType"].ToString();
            sess_Email = Session["sess_Email"].ToString();
        }

        if (sess_AccountType == "consumer")
        {
            sess_customerName = Session["sess_FirstName"].ToString();
        }
        else if (sess_AccountType == "commercial")
        {
            sess_customerName = Session["sess_BusinessName"].ToString();
        }
    }

    [System.Web.Services.WebMethod]
    public static string ChangeUserPassword(string old_password = "", string new_password = "", string confirm_password = "", string user_id = "", string email = "")
    {
        ChangePassword change = new ChangePassword();
        string[] useSMTPcredentials = change.smtpCredentials.Split(',');
        string mailingAddress = useSMTPcredentials[0];
        string mailUsername = useSMTPcredentials[1];
        string mailingPassword = useSMTPcredentials[2];
        string mailPort = useSMTPcredentials[3];

        //string[] keys = change.Request.Form.AllKeys;
        string oldPassword = old_password.Trim();
        string newPassword = new_password.Trim();
        string confirmPassword = confirm_password.Trim();
        string loggedinUserId = user_id;

        if (string.IsNullOrEmpty(oldPassword) || string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
        {
            return @"{""error"":""1"", ""message"":""All fields must be filled before submit.""}";
        }

        switchll.switchll encryptpass = new switchll.switchll();

        //encrypt the old password
        string newSaltpass1 = encryptpass.ComputeHash("iStb2C2020_");
        string oldSaltedPassword = encryptpass.Encrypt(oldPassword + newSaltpass1);
        string newSaltedPassword = "";

        if (newPassword == confirmPassword)
        {
            string rawPassword = newPassword;
            string newSaltpass2 = encryptpass.ComputeHash("iStb2C2020_");
            newSaltedPassword = encryptpass.Encrypt(newPassword + newSaltpass2);
        }
        else
        {
            return @"{""error"":""1"", ""message"":""Passwords don't match.""}";
        }

        using (SqlConnection con = new SqlConnection(ChangePassword.conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_ChangePassword", con))
            {
                //Response.Write(sess_systemUserId);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@userID", loggedinUserId);
                cmd.Parameters.AddWithValue("@oldPassword", oldSaltedPassword);
                cmd.Parameters.AddWithValue("@newPassword", newSaltedPassword);
                cmd.Parameters.AddWithValue("@name", "");
                cmd.Parameters.AddWithValue("@pageLink", change.siteUrl);
                cmd.Parameters.AddWithValue("@linkText", "Go to Dashboard");
                cmd.Parameters.AddWithValue("@userEmail", email);
                cmd.Parameters.AddWithValue("@mailingAddress", mailingAddress);
                cmd.Parameters.AddWithValue("@mailUsername", mailUsername);
                cmd.Parameters.AddWithValue("@mailPassword", mailingPassword);
                cmd.Parameters.AddWithValue("@mailPortNumber", mailPort);
                cmd.Parameters.Add("@value", SqlDbType.Int);
                cmd.Parameters["@value"].Direction = ParameterDirection.Output;
                con.Open();
                int k = cmd.ExecuteNonQuery();
                if (k != 0)
                {
                    int retVal = Convert.ToInt32(cmd.Parameters["@value"].Value);
                    // Response.Write(retVal);
                    if (retVal == 1)
                    {
                        return @"{""error"":""0"", ""message"":""Your password has been changed successfully.""}";
                    }
                    else if (retVal == 0)
                    {
                        return @"{""error"":""1"", ""message"":""Your old password is not correct, please try again.""}";
                }
                else
                {
                    return @"{""error"":""1"", ""message"":""Something went wrong. Please try again.""}";
                }
                con.Close();
            }
        }

    }
    return "";
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // Response.Write("Hello"); return;
        AuthSuccess.Visible = false;
        AuthFail.Visible = false;

        string[] useSMTPcredentials = smtpCredentials.Split(',');
        string mailingAddress = useSMTPcredentials[0];
        string mailUsername = useSMTPcredentials[1];
        string mailingPassword = useSMTPcredentials[2];
        string mailPort = useSMTPcredentials[3];

        string[] keys = Request.Form.AllKeys;
        string oldPassword = Request.Form["oldPass"].Trim();
        string newPassword = Request.Form["newPass"].Trim();
        string confirmPassword = Request.Form["conPass"].Trim();
        string loggedinUserId = Convert.ToString(Session["id"]);

        if (string.IsNullOrEmpty(oldPassword) || string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
        {
            // Response.Write("hello");
            AuthFail.Visible = true;
            AuthFail.InnerHtml = "<span>All fields must be filled before submit.</span>";
            return;
        }
        else
        {

        }

        switchll.switchll encryptpass = new switchll.switchll();

        //encrypt the old password
        string newSaltpass1 = encryptpass.ComputeHash("iStb2C2020_");
        string oldSaltedPassword = encryptpass.Encrypt(oldPassword + newSaltpass1);
        // string encryptedPassword = "";
        // string saltedPassword = "";
        string newSaltedPassword = "";
        // string confirmExistingPassword = "";
        //Response.Write("Old Pass : " + oldSaltedPassword + "Old Pass : ");

        if (newPassword == confirmPassword)
        {
            string rawPassword = newPassword;
            //encrypt the new password
            string newSaltpass2 = encryptpass.ComputeHash("iStb2C2020_");
            newSaltedPassword = encryptpass.Encrypt(newPassword + newSaltpass2);
            // Response.Write("New Pass : " + newSaltedPassword + "New Pass : ");

            //return;
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Message", "alert('The old password supplied is invalid');", true);
            return;
        }

        using (SqlConnection con = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_ChangePassword", con))
            {
                //Response.Write(sess_systemUserId);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@userID", sess_customerID);
                cmd.Parameters.AddWithValue("@oldPassword", oldSaltedPassword);
                cmd.Parameters.AddWithValue("@newPassword", newSaltedPassword);
                cmd.Parameters.AddWithValue("@name", sess_customerName);
                cmd.Parameters.AddWithValue("@pageLink", siteUrl);
                cmd.Parameters.AddWithValue("@linkText", "Go to Dashboard");
                cmd.Parameters.AddWithValue("@userEmail", sess_Email);
                cmd.Parameters.AddWithValue("@mailingAddress", mailingAddress);
                cmd.Parameters.AddWithValue("@mailUsername", mailUsername);
                cmd.Parameters.AddWithValue("@mailPassword", mailingPassword);
                cmd.Parameters.AddWithValue("@mailPortNumber", mailPort);
                cmd.Parameters.Add("@value", SqlDbType.Int);
                cmd.Parameters["@value"].Direction = ParameterDirection.Output;
                con.Open();
                int k = cmd.ExecuteNonQuery();
                if (k != 0)
                {
                    int retVal = Convert.ToInt32(cmd.Parameters["@value"].Value);
                    // Response.Write(retVal);
                    if (retVal == 1)
                    {
                        AuthSuccess.Visible = true;
                        AuthSuccess.InnerHtml = "<span style='color:white'>Your password has been changed successfully.</span>";
                    }
                    else if (retVal == 0)
                    {
                        AuthFail.Visible = true;
                        AuthFail.InnerHtml = "<span style='color:white'>Your old password is not correct, please try again.</span>";
                    }
                }
                else
                {
                    AuthFail.Visible = true;
                    AuthFail.InnerHtml = "<span style='color:red'>Something went wrong. Please try again.</span>";
                    //string message = "Something went wrong. Please try again.";
                    //string script = "window.onload = function(){ alert('";
                    //script += message;
                    //script += "')};";
                    //ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                }
                con.Close();
            }
        }
    }
}