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
using System.Globalization;
using System.Threading;

public partial class profile : System.Web.UI.Page
{
    String conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string sess_customerID = "";
    string sess_BusinessName = "";
    string sess_FirstName = "";
    string sess_MiddleName = "";
    string sess_LastName = "";
    string sess_Email = "";
    string sess_BVN = "";
    string sess_AcctInfo = "";
    string sess_SubscriptionCategory = "";
    string sess_AccountType = "";
    string sess_subStatus = "";
    string sess_DOB = "";
    string sess_RCNumber = "";
    string sess_DOI = "";
    string sess_phone = "";
    string sess_DateCreated = "";
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("/B2CLandingPage.aspx?Please+sign+in");
            return;
        }
        
        sess_customerID = Session["sess_customerID"].ToString();
        //sess_BusinessName = Session["sess_BusinessName1"].ToString();
        //sess_FirstName = Session["sess_FirstName1"].ToString();
        //sess_MiddleName = Session["sess_MiddleName1"].ToString();
        //sess_LastName = Session["sess_LastName1"].ToString();
        sess_Email = Session["sess_Email"].ToString();
        //sess_BVN = Session["sess_BVN1"].ToString();
        //sess_AcctInfo = Session["sess_AcctInfo1"].ToString();
        //sess_SubscriptionCategory = Session["sess_SubscriptionCategory1"].ToString();
        sess_AccountType = Session["sess_AccountType"].ToString();
        //sess_subStatus = Session["sess_subscriptionStatus1"].ToString();
        //sess_DOB = Session["sess_DoB1"].ToString();
        //sess_DOI = Session["sess_DoB1"].ToString();
        //sess_RCNumber = Session["sess_AcctInfo1"].ToString();
        //sess_phone = Session["sess_Telephone1"].ToString();
        //sess_DateCreated = Session["sess_DateCreated1"].ToString();
        //Response.Write(sess_AccountType);
        using (SqlConnection con = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT BusinessName,FirstName,MiddleName,LastName,DOI,DOB,Email,Contact,BVN,AcctInfo,DateCreated FROM ReportSubscription WHERE email=@email"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@email", sess_Email);
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    sess_BusinessName = sdr["BusinessName"].ToString();
                    sess_FirstName = sdr["FirstName"].ToString();
                    sess_MiddleName = sdr["MiddleName"].ToString();
                    sess_LastName = sdr["LastName"].ToString();
                    sess_DOI = sdr["DOI"].ToString();
                    sess_DOB = sdr["DOB"].ToString();
                    sess_Email = sdr["Email"].ToString();
                    sess_phone = sdr["Contact"].ToString();
                    sess_BVN = sdr["BVN"].ToString();
                    sess_RCNumber = sdr["AcctInfo"].ToString();
                    sess_DateCreated = sdr["DateCreated"].ToString();
                }
                con.Close();
            }
        }
        if(IsPostBack)
        {
            if (sess_AccountType == "consumer")
            {
                
            }
            if (sess_AccountType == "commercial")
            {
                lblName.InnerText = txtBusinessName.Text;
            }
        }


        if (!IsPostBack)
        {
          
            if (sess_AccountType == "consumer") //Personal Account
            {
                personalContent.Visible = true;
                lblName.InnerText = sess_FirstName + " " + sess_MiddleName + " " + sess_LastName;
                lblEmail.InnerText = sess_Email;
                txtFirstName.Text = sess_FirstName;
                txtMiddleName.Text = sess_MiddleName;
                txtLastName.Text = sess_LastName;
                //Response.Write();
                if (sess_DOB.ToString() != null && sess_DOB.ToString() != "")
                {
                    txtDateofBirth.Text = Convert.ToDateTime(sess_DOB.ToString()).ToString("yyyy-MM-dd");
                }
              

                txtBVN.Text = sess_BVN;
            }
            else if (sess_AccountType == "commercial") //Corporate Account
            {
                corporateContent.Visible = true;
                lblName.InnerText = sess_BusinessName;
                lblEmail.InnerText = sess_Email;
                txtBusinessName.Text = sess_BusinessName;
                txtRCNumber.Text = sess_RCNumber;
                txtDateofIncorporation.Text = Convert.ToDateTime(sess_DOI.ToString()).ToString("yyyy-MM-dd");
            }

            txtEmail.Text = sess_Email;
            txtPhoneNumber.Text = sess_phone;
        }
    }

    protected void btnSaveChanges_Click(object sender, EventArgs e)
    {
        if (sess_AccountType == "consumer") //Personal Account
        {
            PersonalUpdateRecord();
        }
        else if(sess_AccountType == "commercial")
        {
            CorporateUpdateRecord();
        }
    }
    
    public void CorporateUpdateRecord()
    {
        var datee = DateTime.Now.ToString("MM/dd/yyyy");
        using (SqlConnection conn = new SqlConnection(conStr))
        {
            try
            {   //Update Corporate Record
                cmd = new SqlCommand("update ReportSubscription set BusinessName=@bName,DOI=@doi,AcctInfo=@aInfo,contact=@pNumber where Email=@email", conn);
                cmd.Parameters.AddWithValue("@email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@bName", txtBusinessName.Text);
                //cmd.Parameters.AddWithValue("@doi", txtDateofIncorporation.Text);
                cmd.Parameters.AddWithValue("@aInfo",txtRCNumber.Text);
                cmd.Parameters.AddWithValue("@pNumber", txtPhoneNumber.Text);

                if (conn.State == ConnectionState.Closed)
                {
                    conn.Open();
                }
                cmd.ExecuteNonQuery();
                //Response.Write("Your record has been updated successfully.");

                Response.Write("<script>let countdownTimer = 1;</script>");
                divAlert.Visible = true;
                //tO B CONTINUE
                Response.Redirect("profile.aspx");
            }
            catch (Exception ex)
            {
                Response.Write("Error Occured : " + ex.Message.ToString());
            }
            finally
            {
                cmd.Dispose();
                conn.Close();
            }
        }
    }
    public void PersonalUpdateRecord()
    {
        var datee = DateTime.Now.ToString("MM/dd/yyyy");
        using (SqlConnection conn = new SqlConnection(conStr))
        {
            try
            {   // Update Personal Record
                cmd = new SqlCommand("update ReportSubscription set Firstname=@fName,MiddleName=@mName,LastName=@lName,BVN=@bvn,contact=@pNumber where Email=@email", conn);
               
                cmd.Parameters.AddWithValue("@fName", txtFirstName.Text);
                cmd.Parameters.AddWithValue("@mName", txtMiddleName.Text);
                cmd.Parameters.AddWithValue("@lName", txtLastName.Text);
                //cmd.Parameters.AddWithValue("@dob", txtDateofBirth.Text);
                cmd.Parameters.AddWithValue("@bvn", txtBVN.Text);
                cmd.Parameters.AddWithValue("@pNumber", txtPhoneNumber.Text);
                cmd.Parameters.AddWithValue("@email", txtEmail.Text);

                if (conn.State == ConnectionState.Closed)
                {
                    conn.Open();
                }
                cmd.ExecuteNonQuery();
                //Response.Write("Your record has been updated successfully.");
                Response.Write("<script>let countdownTimer = 1;</script>");
                divAlert.Visible = true;
                lblName.InnerText = txtFirstName.Text+ " " + txtMiddleName.Text + " " + txtLastName.Text;
                Response.Redirect("profile.aspx");

            }
            catch (Exception ex)
            {
                Response.Write("Error Occured : " + ex.Message.ToString());
            }
            finally
            {
                cmd.Dispose();
                conn.Close();
            }
        }
    }
}