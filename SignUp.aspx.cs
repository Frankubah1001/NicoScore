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

public partial class SignUp : System.Web.UI.Page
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
            SqlCommand cmd = new SqlCommand("select * from subscriptionPackage", con);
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
    

    protected string CheckExistingBVN()
    {

        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(constr);
        SqlDataAdapter adp = new SqlDataAdapter("SELECT top 1 BVN FROM ReportSubscription WHERE BVN = @bvn", con);
        con.Open();
        adp.SelectCommand.Parameters.AddWithValue("@bvn", txtBVN.Text);
        adp.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            return "BVNexist";
        }
      
        return "BVN is new";
    }
    
    protected string CheckExistingEmail()
    {

        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(constr);
        SqlDataAdapter adp = new SqlDataAdapter("SELECT top 1 Email FROM ReportSubscription WHERE Email = @email", con);
        con.Open();
        adp.SelectCommand.Parameters.AddWithValue("@email", txtEmail.Text);
        adp.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            return "Emailexist";
        }

        return "Email is new";
    }
    
    protected string CheckExistingPhone()
    {
        DataTable dt = new DataTable();
        SqlConnection con = new SqlConnection(constr);
        SqlDataAdapter adp = new SqlDataAdapter("SELECT top 1 Contact FROM ReportSubscription WHERE Contact = @phoneno", con);
        con.Open();
        adp.SelectCommand.Parameters.AddWithValue("@phoneno", txtPhone.Text);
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
    
    public void SubmitForm()
    {
        try
        {
            //if (txtPhone.Text == "")
            //{
            //    lblErrorMessage.Text = "Enter Phone Number";
            //    throw new Exception("Phone number exists");
            //}
            //if (txtEmail.Text == "")
            //{
            //    lblErrorMessage.Text = "Enter Email Address";
            //    throw new Exception("Phone number exists");
            //}
            string email = txtEmail.Text;
            Regex regex = new Regex(@"^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$");
            Match match = regex.Match(email);
            if (!match.Success)
            {
                lblErrorMessage.Text = email + " is Invalid Email Address";
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "is Invalid Email Address";
               
                throw new Exception("is Invalid Email Address");
            }
            
            string ExistingBVN = CheckExistingBVN();
         
            if (ExistingBVN == "BVNexist")
            {
                lblErrorMessage.Text = "BVN already registered";
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "BVN already registered";
               
                throw new Exception("BVN already registered");
            }
            
            string ExistingPhoneno = CheckExistingPhone();
            if (ExistingPhoneno == "Phoneexist")
            {
                lblErrorMessage.Text = "Phone already registered";
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "Phone already registered";
               
                throw new Exception("Phone already registered");
            }

            string ExistingEmail = CheckExistingEmail();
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
                        accounttype = 2; //customer with  business account
                        txtDateofBirth.Text = null;
                        cmd.Parameters.AddWithValue("DOB", DBNull.Value);
                        //DateTime dt = DateTime.ParseExact(txtDOI.Text, "MM/dd/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                        //string getDate = dt.ToString("dd/M/yyyy", CultureInfo.InvariantCulture);
                        cmd.Parameters.AddWithValue("DOI", txtDOI.Text);

                    }
                    
                    else if (txtServerValue.Value == "1")
                    {
                        txtBusinessName.Text = "";
                        txtRCnumber.Text = "";
                        txtDOI.Text = "";
                        accounttype = 1;//customer with personal account
                        txtDOI.Text = null;
                        //DateTime dt = DateTime.ParseExact(txtDateofBirth.Text, "MM/dd/yyyy hh:mm:ss tt", CultureInfo.InvariantCulture);
                        //string getDatee = dt.ToString("dd/M/yyyy", CultureInfo.InvariantCulture);
                        
                        cmd.Parameters.AddWithValue("DOB", txtDateofBirth.Text);
                        cmd.Parameters.AddWithValue("DOI", DBNull.Value);
                    }
                    //cmd.Parameters.AddWithValue("DOB", txtDateofBirth.Text);
                    //cmd.Parameters.AddWithValue("DOI", txtDOI.Text);
                    cmd.Parameters.AddWithValue("Bname", txtBusinessName.Text);
                    cmd.Parameters.AddWithValue("AcctInfo", txtRCnumber.Text);


                    cmd.Parameters.AddWithValue("Fname", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("Mname", txtMiddleName.Text.Trim());
                    cmd.Parameters.AddWithValue("Lname", txtLastName.Text.Trim());
                    
                    cmd.Parameters.AddWithValue("BVN", txtBVN.Text.Trim());
                    if (rbnOneOff.Checked == true)
                    {
                        subscriptionCategory = 1; /*setting one oneOFF Billing Request Subscription Category to 1*/
                        //packageID = 0; 
                        /*setting one packageID to 0*/
                    }
                    else if (rbnMonthly.Checked == true)
                    {
                        subscriptionCategory = 2; /*setting subscription Plan Subscription Category to 2*/
                    }
                   
                    cmd.Parameters.AddWithValue("subscriptionCategory", subscriptionCategory);

                    cmd.Parameters.AddWithValue("accounttype", accounttype);
                   
                    Session["getPackage"] = txtGetID.Text;
                    if (rbnOneOff.Checked==true)
                    {
                        cmd.Parameters.AddWithValue("packageID", 1);
                    }
                    if (rbnMonthly.Checked==true)
                    {
                        cmd.Parameters.AddWithValue("packageID", Session["getPackage"].ToString());
                    }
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
                    //cmd.Parameters.AddWithValue
                    cnn.Open();
                    //Response.Write("Hello");
                    getLastRowID = Convert.ToInt32(cmd.ExecuteScalar());

                    //Response.Write(getLastRowID);
                    Session["LastRowID"] = getLastRowID.ToString();
                    string activationCode = Guid.NewGuid().ToString();

                    if (getLastRowID != 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "myModal", "var regSuccess = 1;", true);
                        //AuthSuccess.Visible = true;
                        //AuthSuccess.InnerHtml = "<span style='text-align: center;'>You have successfully registered. Thank you for using FirstCentral Credit Bureau.</span>";
                        //Response.Write("Hello");
                        //Response.Write("Success");
                        //Label1.Visible = true;
                        //string activationCode = Guid.NewGuid().ToString();
                        string emaill = txtEmail.Text.Trim();
                        string[] useSmtpCredentials = smtpCredentials.Split(',');

                        string FilePath = Server.MapPath("~/EmailTemplate/SignUpConfirmation.html");
                        StreamReader str = new StreamReader(FilePath);
                        string MailText = str.ReadToEnd();
                        str.Close();
                       
                        string myLink = mailLink + "/Activation.aspx?ActivationCode=" + activationCode + "&userID=" + emaill + "";
                        //Repalce [newusername] = signup user name 
                        MailText = MailText.Replace("[email]", txtEmail.Text);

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


                        System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], emaill, "B2C Registration", MailText);
                        //pasing the Gmail credentials to send the email

                        // CRITICAL FIX FOR EXTERNAL DOMAIN SUPPORT
                        System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

                        System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

                        System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
                        
                        // ESSENTIAL SETTINGS FOR EXTERNAL DOMAIN DELIVERY
                        mailclient.EnableSsl = true;                              // Enable TLS encryption
                        mailclient.UseDefaultCredentials = false;                 // Use explicit credentials
                        mailclient.Credentials = mailAuthenticaion;
                        mailclient.Timeout = 30000;                              // 30 seconds timeout
                        mailclient.DeliveryMethod = SmtpDeliveryMethod.Network;  // Use network delivery
                        
                        mail.IsBodyHtml = true;
                        
                        try
                        {
                            mailclient.Send(_mailmsg);
                            LogEmailSuccess(emaill);
                        }
                        catch (SmtpException smtpEx)
                        {
                            LogEmailError($"SMTP Error to {emaill}", smtpEx);
                            throw new Exception("Email delivery failed: " + smtpEx.Message);
                        }
                        catch (Exception emailEx)
                        {
                            LogEmailError($"Email Error to {emaill}", emailEx);
                            throw emailEx;
                        }
                        // dr.Close();
                        // dr.Dispose();
                        //Response.Write(getLastRowID);
                        //Response.Write(activationCode);
                        using (SqlConnection con = new SqlConnection(constr))
                        {
                            using (SqlCommand cmdd = new SqlCommand("insert into UserActivation VALUES(@UserId,@ActivationCode,@verificationStatus)"))
                            {
                                using (SqlDataAdapter sda = new SqlDataAdapter())
                                {
                                    cmdd.CommandType = CommandType.Text;
                                    cmdd.Connection = con;
                                    cmdd.Parameters.AddWithValue("@UserId", getLastRowID);
                                    cmdd.Parameters.AddWithValue("@ActivationCode", activationCode); //@verificationStatus
                                    cmdd.Parameters.AddWithValue("@verificationStatus", 0);

                                    con.Open();
                                    cmdd.ExecuteNonQuery();
                                    con.Close();
                                }
                            }
                        }
                    }
                    else
                    {
                        //AuthFail.Visible = true;
                        //AuthFail.InnerHtml = "<span style='color:red'>Something went wrong. Please try again.</span>";
                        //Response.Write("Not Successful");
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
        //txtMail.Text = "";
        txtPhone.Text = "";
        txtBVN.Text = "";
        txtBusinessName.Text = "";
        txtRCnumber.Text = "";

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

        if (hashAlgorithm == null)
            hashAlgorithm = "";

        switch (hashAlgorithm.ToUpper())
        {
            case "SHA384":
                hash = new SHA384Managed();
                break;

            case "SHA512":
                hash = new SHA512Managed();
                break;

            default:
                hash = new MD5CryptoServiceProvider();
                break;
        }

        byte[] hashBytes = hash.ComputeHash(plainTextWithSaltBytes);
        byte[] hashWithSaltBytes = new byte[hashBytes.Length + saltBytes.Length];

        for (int i = 0; i < hashBytes.Length; i++)
            hashWithSaltBytes[i] = hashBytes[i];

        for (int i = 0; i < saltBytes.Length; i++)
            hashWithSaltBytes[hashBytes.Length + i] = saltBytes[i];

        string hashValue = Convert.ToBase64String(hashWithSaltBytes);
        return hashValue;

    }

    public static bool VerifyHash(string plainText, string hashAlgorithm, string hashValue)
    {
        byte[] hashWithSaltBytes = Convert.FromBase64String(hashValue);

        int hashSizeInBits, hashSizeInBytes;

        if (hashAlgorithm == null)
            hashAlgorithm = "";

        switch (hashAlgorithm.ToUpper())
        {
            case "SHA384":
                hashSizeInBits = 384;
                break;

            case "SHA512":
                hashSizeInBits = 512;
                break;

            default:
                hashSizeInBits = 128;
                break;
        }
        hashSizeInBytes = hashSizeInBits / 8;

        if (hashWithSaltBytes.Length < hashSizeInBytes)
            return false;

        byte[] saltBytes = new byte[hashWithSaltBytes.Length - hashSizeInBytes];

        for (int i = 0; i < saltBytes.Length; i++)
            saltBytes[i] = hashWithSaltBytes[hashSizeInBytes + i];

        string expectedHashString = ComputeHash(plainText, hashAlgorithm, saltBytes);

        return (hashValue == expectedHashString);
    }

    // ========== EMAIL LOGGING METHODS ==========
    private void LogEmailSuccess(string email)
    {
        try
        {
            string logPath = Server.MapPath("~/Logs/EmailSuccess.log");
            string dir = Path.GetDirectoryName(logPath);
            if (!Directory.Exists(dir))
                Directory.CreateDirectory(dir);

            string logMessage = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss} - Email sent successfully to {email}\n";
            File.AppendAllText(logPath, logMessage);
        }
        catch { /* Silently fail logging */ }
    }

    private void LogEmailError(string message, Exception ex)
    {
        try
        {
            string logPath = Server.MapPath("~/Logs/EmailErrors.log");
            string dir = Path.GetDirectoryName(logPath);
            if (!Directory.Exists(dir))
                Directory.CreateDirectory(dir);

            string logMessage = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}\n" +
                               $"Exception: {ex.Message}\n" +
                               $"Stack Trace: {ex.StackTrace}\n---\n";

            File.AppendAllText(logPath, logMessage);
        }
        catch { /* Silently fail logging */ }
    }
    
}