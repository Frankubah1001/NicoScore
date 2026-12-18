using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class MasterPage : System.Web.UI.MasterPage
{
    #region Connection String    
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    #endregion
    string sess_customerID = "";
    string sess_customerName = "";
    string sess_BusinessName = "";
    string sess_FirstName = "";
    string sess_MiddleName = "";
    string sess_LastName = "";
    string sess_Role = "";

    string Firstname = "";
    string MiddleName = "";
    string LastName = "";
    string BusinessName = "";
    string AccountType = "";
    string SubscriptionCategory = "";
    string packageID = "";
    string iTracker = "";
    string FraudAlert = "";
    string repHistory = "";
    string userRole = "";
    string reportGenerate = "";
   


    public string dis_enquiryURL;
    public string Ais_enquiryURL { get { return dis_enquiryURL; } }
    string enquiryPath = ConfigurationManager.ConnectionStrings["enquiryPortalURL"].ConnectionString;
    
    public string UserNamePropertyOnMasterPage
    {
        get
        {
            // Get value of control on master page  
            return lblsubName.Text; 
        }
        set
        {
            // Set new value for control on master page  
            lblsubName.Text = value;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        dis_enquiryURL = enquiryPath; 
        //DateTime now = DateTime.Now;
        //now = now.AddMonths(1);
        //System.Globalization.CultureInfo culture = new System.Globalization.CultureInfo("en-NG");
        DateTime FormatDate = DateTime.Now;
        //lblDateTime.Text = FormatDate.ToString("D");

        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?message=Please+sign+in");
            return;
        }
        else
        {
            sess_customerID = Session["sess_customerID"].ToString();
            sess_BusinessName = Session["sess_BusinessName"].ToString();
            sess_FirstName = Session["sess_FirstName"].ToString();
            sess_MiddleName = Session["sess_MiddleName"].ToString();
            sess_LastName = Session["sess_LastName"].ToString();
            sess_Role = Session["sess_Role"].ToString();
        }

        getData();

        lblsubName.Text = sess_customerName;
    }

    protected void getData()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_getData", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Id", sess_customerID);
                    cmd.Parameters.AddWithValue("@source", "1");
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds != null)
                    {
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            Firstname = ds.Tables[0].Rows[0]["Firstname"].ToString();
                            MiddleName = ds.Tables[0].Rows[0]["MiddleName"].ToString();
                            LastName = ds.Tables[0].Rows[0]["LastName"].ToString();
                            BusinessName = ds.Tables[0].Rows[0]["BusinessName"].ToString();
                            AccountType = ds.Tables[0].Rows[0]["AccountType"].ToString();
                            SubscriptionCategory = ds.Tables[0].Rows[0]["SubscriptionCategory"].ToString();
                            packageID = ds.Tables[0].Rows[0]["packageID"].ToString();
                           // iTracker = ds.Tables[0].Rows[0]["iTracker"].ToString();
                            //FraudAlert = ds.Tables[0].Rows[0]["fraudAlerting"].ToString();
                            repHistory = ds.Tables[0].Rows[0]["reportHistory"].ToString();
                            userRole = ds.Tables[0].Rows[0]["Role"].ToString();
                            // reportGenerate = ds.Tables[0].Rows[0]["ReportGeneration"].ToString();
                        }
                    }
                    if (BusinessName == null || BusinessName == "")
                    {
                        sess_customerName = Firstname + " " + MiddleName + " " + LastName;
                    }
                    else
                    {
                        sess_customerName = BusinessName;
                    }

                    if (userRole == "2")
                    {
                        adminUsers.Visible = true;
                        settings.Visible = true;
                        subManagement.Visible = true;
                        //report.Visible = true;
                        //fraudAlert.Visible = true;
                    }
                    else
                    {
                        reportHistory.Visible = true;
                    }
                    //if (FraudAlert == "1")
                    //{
                    //    fraudAlert.Visible = true;
                    //}

                    if(AccountType == "Admin")
                    {
                        adminUsers.Visible = true;
                        settings.Visible = true;
                        subManagement.Visible = true;
                    }
                }
            }
        }
        catch(Exception msg)
        {
            ErrorLogging.SendErrToText(msg);
            Response.Redirect("Home.aspx?msg=Something+went+wrong&err=1");
            //string message = "An error occured. Please try again in a few minutes.";
            //string script = "window.onload = function(){ alert('";
            //script += message;
            //script += "')};";
            //ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
        }

    }
}
