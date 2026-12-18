using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Drawing;
using System.Security.Cryptography;
using System.Security.Cryptography.X509Certificates;
using SaltHashPW;
using switchll;
using System.Text;
using System.Net.Mail;
using System.Net;
using System.IO;
using System.Text.RegularExpressions;
using System.Globalization;
using System.Threading;
using System.Web.Script.Services;

public partial class SignUp_New : System.Web.UI.Page
{
    string constr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string Notify = "";
    string iMonitor = "";
    string Fraud = "";
    int accounttype;
    int subscriptionCategory;
    int packageID;
    int getLastRowID;
    String mailLink = ConfigurationManager.ConnectionStrings["mailLink"].ConnectionString;
    String smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.Form["app_fcb"] != null && Request.Form["app_fcb"].ToString() == "1")
        {
            string feedback = Signup(
                Request.Form["email"].ToString(),
                Request.Form["bvn"].ToString(),
                Request.Form["phone"].ToString(),
                Request.Form["password"].ToString(),
                Request.Form["first_name"].ToString(),
                Request.Form["last_name"].ToString(),
                Request.Form["middle_name"].ToString(),
                Request.Form["dob"].ToString(),
                Request.Form["business_name"].ToString(),
                Request.Form["rc_number"].ToString(),
                Request.Form["doi"].ToString(),
                Request.Form["account_type"].ToString(),
                Request.Form["plan"].ToString(),
                Request.Form["package_id"].ToString()
            );

            Response.Clear();
            Response.ContentType = "application/json; charset=utf-8";
            Response.Write(feedback);
            Response.End();
        }

        getPrice();
        BindDataList();
    }

    private void getPrice()
    {
        SqlConnection con = new SqlConnection(constr);
        SqlCommand Comm1 = new SqlCommand("select price from oneOffBillingSubscription", con);
        con.Open();
        SqlDataReader DR1 = Comm1.ExecuteReader();
        if (DR1.Read())
        {
            lblPrice.Text = DR1.GetValue(0).ToString();
        }
        con.Close();
    }

    private void BindDataList()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand("select * from subscriptionPackage ORDER BY packageID ASC", con);
            con.Open();
            cmd.ExecuteNonQuery();
            dlSubscribersPlan.DataSource = cmd.ExecuteReader();
            dlSubscribersPlan.DataBind();
            con.Close();
        }
    }

    string getPackageID;
    int getPackagePrice;
    string strquery;

    protected string CheckExistingBVN(string bvn)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(constr);
        SqlDataAdapter adp = new SqlDataAdapter("SELECT top 1 BVN FROM ReportSubscription WHERE BVN = @bvn", con);
        con.Open();
        adp.SelectCommand.Parameters.AddWithValue("@bvn", bvn);
        adp.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            return "BVNexist";
        }
        return "BVN is new";
    }

    protected string CheckExistingEmail(string email)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(constr);
        SqlDataAdapter adp = new SqlDataAdapter("SELECT top 1 Email FROM ReportSubscription WHERE Email = @email", con);
        con.Open();
        adp.SelectCommand.Parameters.AddWithValue("@email", email);
        adp.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            return "Emailexist";
        }
        return "Email is new";
    }

    protected string CheckExistingPhone(string phone)
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(constr);
        SqlDataAdapter adp = new SqlDataAdapter("SELECT top 1 Contact FROM ReportSubscription WHERE Contact = @phoneno", con);
        con.Open();
        adp.SelectCommand.Parameters.AddWithValue("@phoneno", phone);
        adp.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            return "Phoneexist";
        }
        return "phone number is new";
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        SubmitForm();
    }

    // ============================================================================
    // FIX 1 + FIX 2: Personalised body builder + specific subject — reduces spam score
    // ============================================================================
    private static string BuildActivationEmailBody(string firstName, string activationLink)
    {
        string greeting = string.IsNullOrEmpty(firstName) ? "Hello" : "Hello " + firstName;

        return greeting + ",\r\n\r\n" +
               "Thank you for creating your NicoScore account.\r\n\r\n" +
               "Please confirm your email address by clicking the link below:\r\n\r\n" +
               activationLink + "\r\n\r\n" +
               "This link will expire in 24 hours.\r\n\r\n" +
               "If you did not create a NicoScore account, you can safely ignore this email.\r\n\r\n" +
               "Best regards,\r\n" +
               "The NicoScore Team\r\n" +
               "support@nicoscore.com\r\n";
    }

    private static bool SendActivationEmail(
        string toEmail,
        string firstName,
        string activationCode,
        string mailLink,
        string smtpCredentials,
        out string errorMessage)
    {
        errorMessage = "";
        try
        {
            string[] smtp = smtpCredentials.Split(',');

            string encodedEmail = Convert.ToBase64String(Encoding.UTF8.GetBytes(toEmail))
                                         .Replace("+", "-")
                                         .Replace("/", "_")
                                         .Replace("=", "");

            string activationLink = mailLink
                + "/Activation.aspx?ActivationCode=" + Uri.EscapeDataString(activationCode)
                + "&userID=" + encodedEmail;

            string subject = "Please verify your NicoScore email address";
            string body = BuildActivationEmailBody(firstName, activationLink);

            MailMessage mail = new MailMessage();
            mail.IsBodyHtml = false;
            mail.From = new MailAddress(smtp[1], "NicoScore Support");
            mail.To.Add(toEmail);
            mail.Subject = subject;
            mail.Body = body;
            mail.ReplyToList.Add(new MailAddress(smtp[1], "NicoScore Support"));
            mail.Headers.Add("X-Mailer", "NicoScore Mailer 1.0");
            mail.Priority = MailPriority.Normal;

            System.Net.ServicePointManager.SecurityProtocol =
                System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            SmtpClient mailclient = new SmtpClient(smtp[0], Convert.ToInt32(smtp[3]));
            mailclient.EnableSsl = true;
            mailclient.UseDefaultCredentials = false;
            mailclient.Credentials = new NetworkCredential(smtp[1], smtp[2]);
            mailclient.Timeout = 30000;
            mailclient.DeliveryMethod = SmtpDeliveryMethod.Network;

            mailclient.Send(mail);
            LogEmailSuccess(toEmail);
            return true;
        }
        catch (SmtpException smtpEx)
        {
            errorMessage = smtpEx.Message;
            LogEmailError("SMTP Error to " + toEmail, smtpEx);
            return false;
        }
        catch (Exception ex)
        {
            errorMessage = ex.Message;
            LogEmailError("Email Error to " + toEmail, ex);
            return false;
        }
    }

    [System.Web.Services.WebMethod]
    public static String Signup(
        string email = "", string bvn = "", string phone = "", string password = "",
        string first_name = "", string last_name = "", string middle_name = "",
        string dob = "", string business_name = "", string rc_number = "",
        string doi = "", string account_type = "", string plan = "", string package_id = "")
    {
        SignUp_New sign_up = new SignUp_New();
        String mailLink = ConfigurationManager.ConnectionStrings["mailLink"].ConnectionString;
        String smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;

        Regex regex = new Regex(@"^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$");
        Match match = regex.Match(email);
        if (!match.Success)
        {
            return @"{""error"":""1"", ""message"":""Invalid Email Address""}";
        }

        string bvn_exists = sign_up.CheckExistingBVN(bvn);
        if (bvn_exists == "BVNexist" && account_type != "corporate")
        {
            return @"{""error"":""1"", ""message"":""BVN has been registered already""}";
        }

        string phone_exists = sign_up.CheckExistingPhone(phone);
        if (phone_exists == "Phoneexist")
        {
            return @"{""error"":""1"", ""message"":""Phone already registered""}";
        }

        string email_exists = sign_up.CheckExistingEmail(email);
        if (email_exists == "Emailexist")
        {
            return @"{""error"":""1"", ""message"":""Email already registered""}";
        }

        switchll.switchll encryptpass = new switchll.switchll();
        string loginPassword = encryptpass.ComputeHash("iStb2C2020_");
        loginPassword = encryptpass.Encrypt(password + loginPassword);

        using (SqlConnection cnn = new SqlConnection(sign_up.constr))
        {
            var datee = DateTime.Now.ToString("MM/dd/yyyy");

            using (SqlCommand cmd = new SqlCommand("sp_InsertSubscription", cnn))
            {
                cmd.CommandTimeout = 950;
                cmd.CommandType = CommandType.StoredProcedure;

                if (account_type == "corporate")
                {
                    sign_up.accounttype = 2;
                    cmd.Parameters.AddWithValue("DOB", dob);
                    cmd.Parameters.AddWithValue("DOI", doi);
                }
                else if (account_type == "personal")
                {
                    sign_up.accounttype = 1;
                    cmd.Parameters.AddWithValue("DOB", dob);
                    cmd.Parameters.AddWithValue("DOI", doi);
                }

                cmd.Parameters.AddWithValue("Bname", business_name);
                cmd.Parameters.AddWithValue("AcctInfo", rc_number);
                cmd.Parameters.AddWithValue("Fname", first_name);
                cmd.Parameters.AddWithValue("Mname", middle_name);
                cmd.Parameters.AddWithValue("Lname", last_name);
                cmd.Parameters.AddWithValue("BVN", bvn);

                if (plan == "one_off")
                    sign_up.subscriptionCategory = 1;
                else if (plan == "subs_plan")
                    sign_up.subscriptionCategory = 2;

                cmd.Parameters.AddWithValue("subscriptionCategory", sign_up.subscriptionCategory);
                cmd.Parameters.AddWithValue("accounttype", sign_up.accounttype);

                if (plan == "one_off")
                    cmd.Parameters.AddWithValue("packageID", 1);
                if (plan == "subs_plan")
                    cmd.Parameters.AddWithValue("packageID", package_id);

                cmd.Parameters.AddWithValue("Email", email);
                cmd.Parameters.AddWithValue("Phone", phone);
                cmd.Parameters.AddWithValue("Date", datee);
                cmd.Parameters.AddWithValue("Notify", sign_up.Notify);
                cmd.Parameters.AddWithValue("iMonitor", sign_up.iMonitor);
                cmd.Parameters.AddWithValue("Fraud", sign_up.Fraud);
                cmd.Parameters.AddWithValue("IsPaid", "0");
                cmd.Parameters.AddWithValue("status", "4");
                cmd.Parameters.AddWithValue("password", loginPassword);
                cmd.Parameters.AddWithValue("verificationStatus", 0);
                cmd.Parameters.AddWithValue("attemptcount", 0);

                cnn.Open();
                sign_up.getLastRowID = Convert.ToInt32(cmd.ExecuteScalar());

                if (sign_up.getLastRowID != 0)
                {
                    string activationCode = Guid.NewGuid().ToString();

                    using (SqlConnection con = new SqlConnection(sign_up.constr))
                    {
                        using (SqlCommand cmdd = new SqlCommand(
                            "insert into UserActivation VALUES(@UserId,@ActivationCode,@verificationStatus)", con))
                        {
                            cmdd.CommandType = CommandType.Text;
                            cmdd.Parameters.AddWithValue("@UserId", sign_up.getLastRowID);
                            cmdd.Parameters.AddWithValue("@ActivationCode", activationCode);
                            cmdd.Parameters.AddWithValue("@verificationStatus", 0);
                            con.Open();
                            cmdd.ExecuteNonQuery();
                            con.Close();
                        }
                    }

                    string emailErr;
                    SendActivationEmail(email, first_name, activationCode,
                                        mailLink, smtpCredentials, out emailErr);
                }

                cnn.Close();
            }
        }

        return @"{""error"":""0"", ""message"":""successful""}";
    }

    public void SubmitForm()
    {
        try
        {
            string email = txtEmail.Text;
            Regex regex = new Regex(@"^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$");
            Match match = regex.Match(email);
            if (!match.Success)
            {
                lblErrorMessage.Text = email + " is Invalid Email Address";
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "Invalid Email Address";
                throw new Exception("is Invalid Email Address");
            }

            string ExistingPhoneno = CheckExistingPhone(txtPhone.Text);
            if (ExistingPhoneno == "Phoneexist")
            {
                lblErrorMessage.Text = "Phone already registered";
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "Phone already registered";
                throw new Exception("Phone already registered");
            }

            string ExistingEmail = CheckExistingEmail(txtEmail.Text);
            if (ExistingEmail == "Emailexist")
            {
                lblErrorMessage.Text = "Email already registered";
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "Email already registered";
                throw new Exception("Email already registered");
            }

            if (txtPassword.Text.ToLower() != txtConfirmPassword.Text.ToLower())
            {
                lblErrorMessage.Text = "Password does not match";
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "Password does not match";
                throw new Exception("Password does not match");
            }

            switchll.switchll encryptpass = new switchll.switchll();
            string loginPassword = encryptpass.ComputeHash("iStb2C2020_");
            loginPassword = encryptpass.Encrypt(txtPassword.Text + loginPassword);

            using (SqlConnection cnn = new SqlConnection(constr))
            {
                var datee = DateTime.Now.ToString("MM/dd/yyyy");

                using (SqlCommand cmd = new SqlCommand("sp_InsertSubscription", cnn))
                {
                    cmd.CommandTimeout = 950;
                    cmd.CommandType = CommandType.StoredProcedure;

                    if (txtServerValue.Value == "2")
                    {
                        txtFirstName.Text = "";
                        txtMiddleName.Text = "";
                        txtLastName.Text = "";
                        txtDateofBirth.Text = "";
                        txtBVN.Text = "";
                        accounttype = 2;
                        txtDateofBirth.Text = null;
                        cmd.Parameters.AddWithValue("DOB", DBNull.Value);
                        cmd.Parameters.AddWithValue("DOI", txtDOI.Text);
                    }
                    else if (txtServerValue.Value == "1")
                    {
                        txtBusinessName.Text = "";
                        txtRCnumber.Text = "";
                        txtDOI.Text = "";
                        accounttype = 1;
                        txtDOI.Text = null;
                        cmd.Parameters.AddWithValue("DOB", txtDateofBirth.Text);
                        cmd.Parameters.AddWithValue("DOI", DBNull.Value);
                    }

                    cmd.Parameters.AddWithValue("Bname", txtBusinessName.Text);
                    cmd.Parameters.AddWithValue("AcctInfo", txtRCnumber.Text);
                    cmd.Parameters.AddWithValue("Fname", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("Mname", txtMiddleName.Text.Trim());
                    cmd.Parameters.AddWithValue("Lname", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("BVN", txtBVN.Text.Trim());

                    if (rbnOneOff.Checked == true)
                        subscriptionCategory = 1;
                    else if (rbnMonthly.Checked == true)
                        subscriptionCategory = 2;

                    cmd.Parameters.AddWithValue("subscriptionCategory", subscriptionCategory);
                    cmd.Parameters.AddWithValue("accounttype", accounttype);

                    Session["getPackage"] = txtGetID.Text;
                    if (rbnOneOff.Checked == true)
                        cmd.Parameters.AddWithValue("packageID", 1);
                    if (rbnMonthly.Checked == true)
                        cmd.Parameters.AddWithValue("packageID", Session["getPackage"].ToString());

                    cmd.Parameters.AddWithValue("Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("Phone", txtPhone.Text.Trim());
                    Application["phoneNumber"] = txtPhone.Text.Trim();
                    cmd.Parameters.AddWithValue("Date", datee);
                    cmd.Parameters.AddWithValue("Notify", Notify);
                    cmd.Parameters.AddWithValue("iMonitor", iMonitor);
                    cmd.Parameters.AddWithValue("Fraud", Fraud);
                    cmd.Parameters.AddWithValue("IsPaid", "0");
                    cmd.Parameters.AddWithValue("status", "4");
                    cmd.Parameters.AddWithValue("password", loginPassword);
                    cmd.Parameters.AddWithValue("verificationStatus", 0);
                    cmd.Parameters.AddWithValue("attemptcount", 0);

                    cnn.Open();
                    getLastRowID = Convert.ToInt32(cmd.ExecuteScalar());
                    Session["LastRowID"] = getLastRowID.ToString();

                    if (getLastRowID != 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "myModal", "var regSuccess = 1;", true);

                        string activationCode = Guid.NewGuid().ToString();
                        string emaill = txtEmail.Text.Trim();

                        using (SqlConnection con = new SqlConnection(constr))
                        {
                            using (SqlCommand cmdd = new SqlCommand(
                                "insert into UserActivation VALUES(@UserId,@ActivationCode,@verificationStatus)", con))
                            {
                                cmdd.CommandType = CommandType.Text;
                                cmdd.Connection = con;
                                cmdd.Parameters.AddWithValue("@UserId", getLastRowID);
                                cmdd.Parameters.AddWithValue("@ActivationCode", activationCode);
                                cmdd.Parameters.AddWithValue("@verificationStatus", 0);
                                con.Open();
                                cmdd.ExecuteNonQuery();
                                con.Close();
                            }
                        }

                        string emailErr;
                        bool sent = SendActivationEmail(emaill, txtFirstName.Text.Trim(),
                                                        activationCode, mailLink,
                                                        smtpCredentials, out emailErr);
                        if (!sent)
                        {
                            Response.Write("<!-- Email warning: " + Server.HtmlEncode(emailErr) + " -->");
                        }
                    }

                    cnn.Close();
                    ClearControl();
                }
            }
        }
        catch (Exception ex)
        {
            ex.Message.ToString();
        }
    }

    public void ClearControl()
    {
        txtFirstName.Text = "";
        txtMiddleName.Text = "";
        txtLastName.Text = "";
        txtPhone.Text = "";
        txtBVN.Text = "";
        txtBusinessName.Text = "";
        txtRCnumber.Text = "";
    }

    private static void LogEmailSuccess(string email)
    {
        try
        {
            string logPath = HttpContext.Current.Server.MapPath("~/Logs/EmailSuccess.log");
            string dir = Path.GetDirectoryName(logPath);
            if (!Directory.Exists(dir))
                Directory.CreateDirectory(dir);

            string logMessage = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss")
                                + " - Email sent successfully to " + email + "\n";
            File.AppendAllText(logPath, logMessage);
        }
        catch { }
    }

    private static void LogEmailError(string message, Exception ex)
    {
        try
        {
            string logPath = HttpContext.Current.Server.MapPath("~/Logs/EmailErrors.log");
            string dir = Path.GetDirectoryName(logPath);
            if (!Directory.Exists(dir))
                Directory.CreateDirectory(dir);

            string logMessage = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss")
                               + " - " + message + "\n"
                               + "Exception: " + ex.Message + "\n"
                               + "Stack Trace: " + ex.StackTrace + "\n---\n";
            File.AppendAllText(logPath, logMessage);
        }
        catch { }
    }

    public static string ComputeHash(string plainText, string hashAlgorithm, byte[] saltBytes)
    {
        if (saltBytes == null)
        {
            int minSaltSize = 4;
            int maxSaltSize = 8;
            Random random = new Random();
            int saltSize = random.Next(minSaltSize, maxSaltSize);
            saltBytes = new byte[saltSize];
            RNGCryptoServiceProvider rng = new RNGCryptoServiceProvider();
            rng.GetNonZeroBytes(saltBytes);
        }

        byte[] plainTextBytes = Encoding.UTF8.GetBytes(plainText);
        byte[] plainTextWithSaltBytes = new byte[plainTextBytes.Length + saltBytes.Length];

        for (int i = 0; i < plainTextBytes.Length; i++)
            plainTextWithSaltBytes[i] = plainTextBytes[i];
        for (int i = 0; i < saltBytes.Length; i++)
            plainTextWithSaltBytes[plainTextBytes.Length + i] = saltBytes[i];

        HashAlgorithm hash;
        if (hashAlgorithm == null) hashAlgorithm = "";

        switch (hashAlgorithm.ToUpper())
        {
            case "SHA384": hash = new SHA384Managed(); break;
            case "SHA512": hash = new SHA512Managed(); break;
            default:       hash = new MD5CryptoServiceProvider(); break;
        }

        byte[] hashBytes = hash.ComputeHash(plainTextWithSaltBytes);
        byte[] hashWithSaltBytes = new byte[hashBytes.Length + saltBytes.Length];

        for (int i = 0; i < hashBytes.Length; i++)
            hashWithSaltBytes[i] = hashBytes[i];
        for (int i = 0; i < saltBytes.Length; i++)
            hashWithSaltBytes[hashBytes.Length + i] = saltBytes[i];

        return Convert.ToBase64String(hashWithSaltBytes);
    }

    public static bool VerifyHash(string plainText, string hashAlgorithm, string hashValue)
    {
        byte[] hashWithSaltBytes = Convert.FromBase64String(hashValue);
        int hashSizeInBits, hashSizeInBytes;

        if (hashAlgorithm == null) hashAlgorithm = "";

        switch (hashAlgorithm.ToUpper())
        {
            case "SHA384": hashSizeInBits = 384; break;
            case "SHA512": hashSizeInBits = 512; break;
            default:       hashSizeInBits = 128; break;
        }

        hashSizeInBytes = hashSizeInBits / 8;
        if (hashWithSaltBytes.Length < hashSizeInBytes) return false;

        byte[] saltBytes = new byte[hashWithSaltBytes.Length - hashSizeInBytes];
        for (int i = 0; i < saltBytes.Length; i++)
            saltBytes[i] = hashWithSaltBytes[hashSizeInBytes + i];

        string expectedHashString = ComputeHash(plainText, hashAlgorithm, saltBytes);
        return (hashValue == expectedHashString);
    }
}