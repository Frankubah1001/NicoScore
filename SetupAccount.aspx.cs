using Google.Authenticator;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Web.Script.Serialization;
using QRCoder;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;

public partial class SetupAccount : System.Web.UI.Page
{
    #region Connection String 
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    #endregion

    #region Variables
    int Authenticate;
    int Auth;
    string Cmail = "";
    string Cphone = "";
    static string sess_customerID = "";
    #endregion

    #region 2F Authentication
    String AuthenticationCode
    {
        get
        {

            if (ViewState["AuthenticationCode"] != null)
                return ViewState["AuthenticationCode"].ToString().Trim();
            return String.Empty;
        }
        set
        {

            ViewState["AuthenticationCode"] = value.Trim();
            Session["appState"] = value.Trim();
            //Response.Write(ViewState["AuthenticationCode"]);
        }
    }
    String AuthenticationTitle
    {
        get
        {
            return "B2C";
        }
    }
    String AuthenticationBarCodeImage
    {
        get;
        set;
    }
    String AuthenticationManualCode
    {
        get;
        set;
    }

    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?Please+sign+in");
            return;
        }
        else
        {
            sess_customerID = Session["sess_customerID"].ToString();
        }

        getData();

        if (!Page.IsPostBack)
        {
            if (Request.QueryString["message"] != null && Request.QueryString["2factor"] == "1")
            {
                Response.Write("<script>let countdownTimer = 1;</script>");
                divAlert.Visible = true;
                //string message = Request.QueryString["message"];
                //string script = "window.onload = function(){ alert('";
                //script += message;
                //script += "')};";
                //ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
            }

            checkAuth();
            txtPin.Attributes.Add("autocomplete", "off");
            if (Request.Form["submit"] == null)
            {
                GenerateTwoFactorAuthentication();
                //imgQrCode.ImageUrl = AuthenticationBarCodeImage;
                lblManualSetupCode.Text = AuthenticationManualCode;
                //lblResult.Text = String.Empty;
            }
            else
            {

            }
        }

        AuthSuccess.Visible = false;
        AuthFail.Visible = false;
        // DisableAuth.Visible = false;
    }

    [System.Web.Services.WebMethod]
    public static String submit(String submit)
    {
        String pin = submit;
        //string dAuth = Request.Form["userAuth"].ToString();
        //string dAuth = "";
        Boolean status = ValidateTwoFactorPIN(pin);
        //HttpContext.Current.Response.Write("pin " + pin + " status "+ status);

        //return "";
        if (status)
        {
            using (SqlConnection connect = new SqlConnection(conStr))
            {
                // Response.Write("spectranet");
                using (SqlCommand cmmd = new SqlCommand("sp_InsertAuthCode", connect))
                {
                    connect.Open();
                    cmmd.CommandType = CommandType.StoredProcedure;
                    //Response.Write("vodacom" + Session["appState"]);HttpContext.Current.Session["sess_systemId"].ToString()
                    cmmd.Parameters.AddWithValue("@authenCode", HttpContext.Current.Session["appState"].ToString());
                    cmmd.Parameters.AddWithValue("@userID", sess_customerID);
                    //Response.Write("smile");
                    cmmd.ExecuteNonQuery();
                    JavaScriptSerializer js = new JavaScriptSerializer();
                }
                connect.Close();
            }
        }
        else
        {
            //Response.Write("why na");
        }
        return @"{""success"":""1"", ""error"":""0"", ""data"":""" + status + @"""}";
    }

    public Boolean GenerateTwoFactorAuthentication()
    {
        Guid guid = Guid.NewGuid();
        String uniqueUserKey = Convert.ToString(guid).Replace("-", "").Substring(0, 10);
        AuthenticationCode = uniqueUserKey;

        Dictionary<String, String> result = new Dictionary<String, String>();
        TwoFactorAuthenticator tfa = new TwoFactorAuthenticator();

        //Set organisation name, QR purpose, Code hidden in QR, Width of QR, Height of QR
        var setupInfo = tfa.GenerateSetupCode("FirstCentral Credit Bureau", AuthenticationTitle, AuthenticationCode, 300, 300);
        if (setupInfo != null)
        {
            //AuthenticationBarCodeImage = setupInfo.QrCodeSetupImageUrl;
            AuthenticationManualCode = setupInfo.ManualEntryKey;
            return true;
        }
        return false;
    }

    private static Boolean ValidateTwoFactorPIN(String pin)
    {
        TwoFactorAuthenticator tfa = new TwoFactorAuthenticator();
        string dAppAuth = HttpContext.Current.Session["appState"].ToString();
        return tfa.ValidateTwoFactorPIN(dAppAuth, pin);
    }

    #region Get phone number and/or email address (if any) from db
    public void getData()
    {
        using (SqlConnection conn = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_getData", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Id", sess_customerID);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                conn.Open();
                DataSet ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    DataRow dr = ds.Tables[0].Rows[0];
                    Cmail = dr["Email"].ToString();
                    Cphone = dr["Contact"].ToString();
                }
                else
                {

                }
                //Response.Write(Cmail);
                conn.Close();
            }
        }
    }

    #endregion

    #region Code to check whether the user already has a chosen 2FA method
    public void checkAuth()
    {
        using (SqlConnection conn = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_selectAuthMethod", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@userID", sess_customerID);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                conn.Open();
                DataSet ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    DataRow dr = ds.Tables[0].Rows[0];
                    if (dr["Contact"] == DBNull.Value || dr["Contact"].ToString() == "")
                    {
                        //Checkphone.Visible = true;
                        rbnSMS.Enabled = false;
                        smsAlert.Visible = true;
                    }
                    else { }
                    if (dr["Email"] == DBNull.Value || dr["Email"].ToString() == "")
                    {
                        //Checkmail.Visible = true;
                        rbnEmail.Enabled = false;
                        emailAlert.Visible = true;
                    }
                    else { }

                    if (dr["VerifyAcct"] == DBNull.Value)
                    {
                        Auth = 0;
                    }
                    else
                    {
                        Auth = Convert.ToInt32(dr["VerifyAcct"]);
                    }
                }
                //Response.Write(ds.Tables[0].Rows.Count);
                if (ds.Tables[0].Rows.Count != 0)
                {
                    btnSubmit.Text = "Update";
                    //DisableAuth.Visible = false;
                    //rbnDisable.Checked = false;
                    // QrCode.Visible = false;

                    //if (Auth != 0)
                    //{
                    //    Response.Write("Hello");
                    //    DisableAuth.Visible = true;
                    //}

                    if (Auth == 1)
                    {
                        rbnEmail.Checked = true;
                        //DisableAuth.Visible = true;
                    }
                    else if (Auth == 2)
                    {
                        rbnSMS.Checked = true;
                        //DisableAuth.Visible = true;
                    }
                    else if (Auth == 3)
                    {
                        rbnGoogle.Checked = true;
                        // DisableAuth.Visible = true;
                        //QrCode.Visible = false;
                    }
                    else
                    {
                        //  rbnDisable.Checked = false;
                        btnSubmit.Text = "Enable";
                        // DisableAuth.Visible = false;
                    }
                }
                else
                {
                    //Response.Write("Save");
                    // rbnDisable.Checked = false;
                    btnSubmit.Text = "Enable";
                    // DisableAuth.Visible = false;
                }
            }
            conn.Close();
        }
    }
    #endregion

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (rbnEmail.Checked.ToString() == "True")
        {
            //Response.Write("Email :" + rbnEmail.Checked.ToString());
            Authenticate = 1;
        }
        else if (rbnSMS.Checked.ToString() == "True")
        {
            //Response.Write("SMS :" + rbnSMS.Checked.ToString());
            Authenticate = 2;
        }
        else if (rbnGoogle.Checked.ToString() == "True")
        {
            //Response.Write("Google :" + rbnGoogle.Checked.ToString());
            Authenticate = 3;
        }
        //else if (rbnDisable.Checked.ToString() == "True")
        //{
        //    //Response.Write("disable :" + rbnDisable.Checked.ToString());
        //    Authenticate = 0;
        //}
        /*
        if (Authenticate  !=  0)
            {
                DisableAuth.Visible = true;
            }
        else
            {
                DisableAuth.Visible = false;
            }
        */
        using (SqlConnection con = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_Authenticate", con))
            {
                //  Response.Write(Authenticate);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@authenticate", Authenticate);
                cmd.Parameters.AddWithValue("@userID", sess_customerID); //sess_systemUserId
                con.Open();
                int k = cmd.ExecuteNonQuery();
                if (k != 0)
                {
                    AuthSuccess.Visible = true;
                    AuthSuccess.InnerHtml = "<span style='text-align: center;'>Your option has been saved successfully.</span>";
                    //string message = "Your option has been saved successfully.";
                    //string script = "window.onload = function(){ alert('";
                    //script += message;
                    //script += "')};";
                    //ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                    if (Request.QueryString["2factor"] != null && Request.QueryString["2factor"] == "1")
                    {
                        Response.Redirect("SubscriptionPage.aspx?message=Your+2-Factor+Authentication+method+has+been+saved+successfully,+you+can+now+proceed+with+your+subscription");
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

        checkAuth();
    }
}