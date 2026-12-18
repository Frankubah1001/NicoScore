using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.DataVisualization.Charting;

public partial class dashboard : System.Web.UI.Page
{
    #region Connection String    
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    #endregion

    string sess_customerID = "";
    string sess_SubscriptionCategory = "";
    string sess_subStatus = "";
    string userRole = "";
    int getPackageID;
    public string dis_Hide = "0";
    string sess_Role = "";

    string paymentNo;
    string status;
    string subscriptionProcessCompleted;
    string paymentAuthorization;


    public string Ais_Hide { get { return dis_Hide; } }
  
protected void Page_Load(object sender, EventArgs e)
{
    if (Session["sess_customerID"] == null)
    {
        Response.Redirect("NICO_LoginPage.aspx?Please+sign+in");
        return;
    }

    sess_customerID           = Session["sess_customerID"].ToString();
    sess_SubscriptionCategory = Session["sess_SubscriptionCategory"].ToString();
    sess_subStatus            = Session["sess_subscriptionStatus"].ToString();
    sess_Role                 = Session["sess_Role"].ToString();

    using (SqlConnection con = new SqlConnection(conStr))
    {
        SqlCommand cmd = new SqlCommand(
            "SELECT TOP 1 payment_id, paymentStatus, [authorization], subscriptionProcessCompleted " +
            "FROM payments WHERE initiator_user_id=@userID ORDER BY date DESC", con);
        cmd.Parameters.AddWithValue("@userID", sess_customerID);
        SqlDataAdapter ga = new SqlDataAdapter(cmd);
        DataSet gs = new DataSet();
        ga.Fill(gs);
        if (gs != null && gs.Tables[0].Rows.Count > 0)
        {
            paymentNo                    = gs.Tables[0].Rows[0]["payment_id"].ToString();
            status                       = gs.Tables[0].Rows[0]["paymentStatus"].ToString();
            paymentAuthorization         = gs.Tables[0].Rows[0]["authorization"].ToString();
            subscriptionProcessCompleted = gs.Tables[0].Rows[0]["subscriptionProcessCompleted"].ToString();
        }
    }

    // ── FIX: Only redirect to confirmpayment if ALL conditions are true AND
    // we have not already attempted this redirect in the current login session.
    // Session["dashboardRedirected"] prevents the infinite loop where:
    // dashboard → confirmpayment → Reporting/dashboard → confirmpayment → ...
    // -------------------------------------------------------------------------
    // ALSO: Only redirect if paymentStatus is genuinely "success" AND
    // subscriptionProcessCompleted is "0" AND sess_Role is "1".
    // If subscriptionProcessCompleted is already "1", the payment is done —
    // never redirect regardless of any other condition.
    // -------------------------------------------------------------------------
    bool alreadyRedirected = Session["dashboardRedirected"] != null;

    if (!alreadyRedirected &&
        subscriptionProcessCompleted == "0" &&
        status == "success" &&
        sess_Role == "1")
    {
        Session["dashboardRedirected"] = "1";
        Session["interruptAlert"]      = "1";
        Session["newRef"]              = paymentNo;
        Response.Redirect("confirmpayment.aspx?ref=" + paymentNo + "&conclude=1");
        return;
    }

    // Normal dashboard rendering
    if (sess_subStatus == "0")
    {
        string script1 = "successMe();";
        Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", script1, true);

        DataSet ds  = new DataSet();
        DataSet ds1 = new DataSet();

        if (Session["sess_SubscriptionCategory"].ToString() == "1")
        {
            spSubcriptionType.InnerHtml = "One Off Billing";
        }
        else if (Session["sess_SubscriptionCategory"].ToString() == "2")
        {
            spSubcriptionType.InnerHtml = "Two Off Billing";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT packageID FROM ReportSubscription WHERE ID=@userID", con);
                cmd.Parameters.AddWithValue("@userID", sess_customerID);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(ds);
                if (ds != null && ds.Tables[0].Rows.Count > 0)
                    getPackageID = Convert.ToInt32(ds.Tables[0].Rows[0]["packageID"].ToString());
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmdd = new SqlCommand(
                    "SELECT packageName FROM subscriptionPackage WHERE packageID=@ID", con);
                cmdd.Parameters.AddWithValue("@ID", getPackageID);
                SqlDataAdapter daa = new SqlDataAdapter(cmdd);
                daa.Fill(ds1);
                if (ds1 != null && ds1.Tables[0].Rows.Count > 0)
                    spSubcriptionType.InnerHtml = ds1.Tables[0].Rows[0]["packageName"].ToString();
            }
        }
    }

    totalRecords();

    if (userRole == "2")
    {
        adminDashboard.Visible = true;
        userDashboard.Visible  = false;
        adminInfo();
        dis_Hide = "0";
    }
    else
    {
        dis_Hide = "1";
    }

    ViewHistory();
}

    protected void adminInfo()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_adminInfo", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userID", sess_customerID);
                    //cmd.Parameters.AddWithValue("@subscriptionType", sess_subscriptionPackage);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds != null)
                    {
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            string totalReports = ds.Tables[0].Rows[0]["totalReports"].ToString();
                            string totalUsers = ds.Tables[0].Rows[0]["totalUsers"].ToString();
                            string totalPaid = ds.Tables[0].Rows[0]["totalPaid"].ToString();

                            if (totalReports == null || totalReports == "")
                            {
                                lblusersTotalReports.Text = "0";
                            }
                            if (totalUsers == null || totalUsers == "")
                            {
                                lblTotalUsers.Text = "0";
                            }
                            if (totalPaid == null || totalPaid == "")
                            {
                                lblTotalPaidSubscribers.Text = "0";
                            }

                            lblusersTotalReports.Text = totalReports;
                            lblTotalUsers.Text = totalUsers;
                            lblTotalPaidSubscribers.Text = totalPaid;
                        }
                    }
                    else
                    {

                    }
                }
            }
        }
        catch (Exception msg)
        {
            ErrorLogging.SendErrToText(msg);
            string message = "An error occured. Please try again in a few minutes.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
        }
    }

    protected void totalRecords()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_getUserInfo", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userID", sess_customerID);
                    //cmd.Parameters.AddWithValue("@subscriptionType", sess_subscriptionPackage);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds != null)
                    {
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            string reportCount = ds.Tables[0].Rows[0]["reportCount"].ToString();
                            string totalCount = ds.Tables[0].Rows[0]["TotalGeneratedReports"].ToString();
                            string Expires = ds.Tables[0].Rows[0]["ExpirationDate"].ToString();
                            string subscriptionDate = ds.Tables[0].Rows[0]["SubscriptionDate"].ToString();
                            string lastNotified = ds.Tables[0].Rows[0]["LastNotified"].ToString();
                            string packageName = ds.Tables[0].Rows[0]["packageName"].ToString();
                            string reportVolume = ds.Tables[0].Rows[0]["reportVolume"].ToString();
                            string AcctType = ds.Tables[0].Rows[0]["AccountType"].ToString();
                            //string FraudCount = ds.Tables[0].Rows[0]["FraudAlert"].ToString();
                            //string iTracker = ds.Tables[0].Rows[0]["iTracker"].ToString();
                            // string fraudAlert = ds.Tables[0].Rows[0]["fraudAlerting"].ToString();
                            string reportHistory = ds.Tables[0].Rows[0]["reportHistory"].ToString();
                            //string iMonitor = ds.Tables[0].Rows[0]["iMonitor"].ToString();
                            string SubCategory = ds.Tables[0].Rows[0]["SubscriptionCategory"].ToString();
                            userRole = ds.Tables[0].Rows[0]["Role"].ToString();
                            //Response.Write(fraudAlert);
                            //return;
                            //int packageID = Convert.ToInt32(ds.Tables[0].Rows[0]["packageID"]); 
                            if(!string.IsNullOrEmpty(Expires))
                            {
                                DateTime expireDate = Convert.ToDateTime(Expires);
                                Expires = expireDate.ToString("dd MMM yyyy hh:mm tt");
                            }
                            if(!string.IsNullOrEmpty(subscriptionDate))
                            {
                                DateTime subDate = Convert.ToDateTime(subscriptionDate);
                                subscriptionDate = subDate.ToString("dd MMM yyyy hh:mm tt");
                            }
                           
                            if (userRole == "Admin")
                            {

                            }

                            //if (fraudAlert == "1")
                            //{ 
                            //    fraudCounter.Visible = true;
                            //    if (FraudCount == null || FraudCount == "")
                            //    {
                            //        FraudCount = "0";
                            //    }
                            //}

                            //if (iTracker == "1")
                            //{
                            //    trackerCounter.Visible = true;

                            //    if (iMonitor == null || iMonitor == "")
                            //    {
                            //        iMonitor = "0";
                            //    }
                            //}

                            //if (reportHistory == "1")
                            //{

                            //}
                            if (reportCount == null || reportCount == "")
                            {
                                reportCount = "0";
                            }

                            if (AcctType == null || AcctType == null)
                            {
                                AcctType = "N/A";
                            }
                            else if (AcctType == "1")
                            {
                                AcctType = "Personal";
                            }
                            else
                            {
                                AcctType = "Corporate";
                            }

                            if (totalCount == null || totalCount == "")
                            {
                                totalCount = "0";
                            }

                            if (Expires == null || Expires == "")
                            {
                                Expires = "N/A";
                            }

                            if (subscriptionDate == null || subscriptionDate == "")
                            {
                                subscriptionDate = "N/A";
                            }

                            if (lastNotified == null || lastNotified == "")
                            {
                                lastNotified = "N/A";
                            }


                            if (packageName == null || packageName == "")
                            {
                                packageName = "N/A";
                            }

                            if (SubCategory == "1")
                            {
                                packageName = "One-Off";
                                reportVolume = "1";
                            }

                            int skipCalc = 0;
                            if (reportVolume == null || reportVolume == "")
                            {
                                reportVolume = "0";
                            }
                            else if (reportVolume == "-1")
                            {
                                progBar.Visible = false;
                                reportVolume = "&#8734;";
                                skipCalc = 1;
                            }
                            
                            //lblfraudAlert.Text = FraudCount;
                            lblTotalreports.Text = totalCount.ToString();
                            lblexpirationDate.Text = Expires;
                            lblsubscriptionDate.Text = subscriptionDate;
                            lbllastNotified.Text = lastNotified;
                            lblPackage.Text = packageName;
                            spSubcriptionType.InnerHtml = packageName;
                            lblSubscriptionVolume.Text = reportVolume;
                            lblrecordCount.Text = reportCount.ToString();
                            lblAcctType.Text = AcctType;
                            //lblTracker.Text = iMonitor;
                            
                            if (skipCalc == 0)
                            {
                                decimal packageVolume = Convert.ToInt32(reportVolume);
                                decimal repCount = Convert.ToInt32(reportCount);
                                
                                if (repCount != 0)
                                {
                                   // Response.Write(" : repCount : " + repCount + " : packageVolume : " + packageVolume);
                                    if (repCount <= packageVolume)
                                    {
                                        //float i = repCount / packageVolume;
                                        decimal i = Math.Round(repCount / packageVolume, 2) * 100;
                                        int useI = Convert.ToInt32(i);
                                        
                                        progressBar.Style.Add("width", useI.ToString() + '%');
                                        lblVolumePercentage.Text = useI.ToString() + '%';
                                        //progressBar.Attributes.Add("class", "BackgroundImg");
                                        //Response.Write("packageVolume : " + packageVolume);
                                        //Response.Write("i : " + useI);
                                    }
                                }
                                else
                                {
                                    progressBar.Style.Add("width", "0%");
                                    lblVolumePercentage.Text = "0";
                                }
                            }
                        }
                        else
                        {

                        }
                    }
                }
            }
        }
        catch (Exception msg)
        {
            ErrorLogging.SendErrToText(msg);
            string message = "An error occured. Please try again in a few minutes.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
        }
    }

    protected void ViewHistory()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_CustomerInfo", con))
                {
                    con.Open();
                    //Response.Write(userRole);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userId", sess_customerID);
                    cmd.Parameters.AddWithValue("@role", userRole);
                    cmd.Parameters.AddWithValue("@dashboard", 1);
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 4);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    SqlDataAdapter da;
                    da = new SqlDataAdapter(cmd);

                    // con.Open();
                    cmd.ExecuteNonQuery();

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    reportPreview.DataSource = dt;
                    reportPreview.DataBind();

                    if (dt.Rows.Count > 0)
                    {
                        dvNoRecords.Visible = false;
                    }
                    else
                    {
                        dvNoRecords.Visible = true;
                        viewMoreBtn.Visible = false;

                    }
                    con.Close();
                }
            }
        }
        catch (Exception msg)
        {
            ErrorLogging.SendErrToText(msg);
            string message = "An error occured. Please try again in a few minutes.";
            string script = "window.onload = function(){ alert('";
            script += message;
            script += "')};";
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
        }
    }
}