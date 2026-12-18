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
using System.Security.Cryptography;
using System.Security.Cryptography.X509Certificates;
using SaltHashPW;
using switchll;

public partial class NewResetPassword : System.Web.UI.Page
{
    
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            SqlDataReader dr;
            try
            {
                
                cmd = new SqlCommand("select ID, uniqueCode from ReportSubscription where Email=@userid and uniqueCode=@uniqueCode", con);
                cmd.Parameters.AddWithValue("@uniqueCode", Convert.ToString(Request.QueryString["uCode"]));
                cmd.Parameters.AddWithValue("@userid", Convert.ToString(Request.QueryString["userId"]));

                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                dr = cmd.ExecuteReader();

                if (dr.HasRows)
                {
                    signup.Visible = true;
                }
                else
                {
                    signup.Visible = false;
                    //signin.Visible = true;
                    divExpired.Visible = true;
                    return;
                }
                dr.Close();
                dr.Dispose();
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Error Occured: " + ex.Message.ToString();
            }
            finally
            {
                cmd.Dispose();
                con.Close();
            }
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        switchll.switchll encryptpass = new switchll.switchll();
        string loginPassword = encryptpass.ComputeHash("iStb2C2020_");
        loginPassword = encryptpass.Encrypt(txtPassword.Text.Trim() + loginPassword);
        if (txtPassword.Text == "" || txtConfirmPassword.Text == "")
        {
            success.Visible = false;
            danger.Visible = true;
            danger.InnerText = "Enter password";
            return;
        }
        else if(txtPassword.Text != txtConfirmPassword.Text)
        {
            success.Visible = false;
            danger.Visible = true;
            danger.InnerText = "Password does not match";
            return;
        }
        else
        {
            try
            {   // Here we will update the new password and also set the unique code to null so that it can be used only for once.
                cmd = new SqlCommand("update ReportSubscription set uniqueCode='',Password=@pwd where UniqueCode=@uniqueCode and Email=@userID", con);
                cmd.Parameters.AddWithValue("@uniqueCode", Convert.ToString(Request.QueryString["uCode"]));
                cmd.Parameters.AddWithValue("@userID", Convert.ToString(Request.QueryString["userId"]));
                cmd.Parameters.AddWithValue("@pwd", loginPassword);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                cmd.ExecuteNonQuery();
                //lblStatus.Text = "Your password has been updated successfully.";
                ClientScript.RegisterStartupScript(this.GetType(), "myModal", "var regSuccess = 1;", true);
                txtPassword.Text = string.Empty;
                txtPassword.Text = string.Empty;

            }
            catch (Exception ex)
            {
                success.Visible = false;
                danger.Visible = true;
                danger.InnerText = "Error Occured : " + ex.Message.ToString();
            }
            finally
            {
                cmd.Dispose();
                con.Close();
            }
        }
    }

}