using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.HtmlControls;
using System.Drawing;

public partial class B2CAdmin : System.Web.UI.Page
{
    string constr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {
        BindSubscriberRepeater();
        //getOneOffRecord();
        if (Page.IsPostBack)
        {
            BindSubscriberRepeater();
            //getOneOffRecord();
        }
    }

    public void BindSubscriberRepeater()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT * from subscriptionPackage", con))
            {
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    rptLoadSubscriber.DataSource = dt;
                    rptLoadSubscriber.DataBind();
                }
            }
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT * from oneOffBillingSubscription", con))
            {
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt);
                    rptLoadOneOff.DataSource = dt;
                    rptLoadOneOff.DataBind();
                }
            }
        }
    }

    protected void PopModal(object sender, EventArgs e)
    {

        //Reference the Repeater Item using Button.
        RepeaterItem item = (sender as Button).NamingContainer as RepeaterItem;
        ClientScript.RegisterStartupScript(this.GetType(), "ViewModal", "ViewModal()", true);
        //Reference the Label and TextBox.
        txtPackageName.Text = "";
        txtPrice.Text = "";
        txtReportVolume.Text = "";
        txtDuration.Text = "";
        txtReportDescription.Text = "";
        lblModalHeader.InnerText = "Add New Subscription Plan";

        verification_report.Checked = false;
        snap_check.Checked = false;
        consumer_detailed.Checked = false;
        x_score.Checked = false;

        comm_basic_report.Checked = false;
        comm_detailed_report.Checked = false;
        dir_basic_report.Checked = false;
        dir_detailed_report.Checked = false;
        sevenDays.Checked = false;

        // chkITracker.Checked = false;
        // chkFraudlert.Checked = false;
        // chkReportHistory.Checked = false;
        btnSave.Visible = true;
        btnUpdate.Visible = false;
        divDangerAlert.Visible = false;
    }

    protected void GetValue(object sender, EventArgs e)
    {

        //Reference the Repeater Item using Button.
        RepeaterItem item = (sender as Button).NamingContainer as RepeaterItem;
        Page.ClientScript.RegisterStartupScript(this.GetType(), "ViewModal", "ViewModal()", true);
        //Reference the Label and TextBox.
        btnSave.Visible = false;
        btnUpdate.Visible = true;
        lblPackageID.Text = (item.FindControl("lblpackageID") as Label).Text;
        txtPackageName.Text = (item.FindControl("lblpackageName") as Label).Text;
        txtPrice.Text = (item.FindControl("lblprice") as Label).Text;
        txtReportVolume.Text = (item.FindControl("lblreportVolume") as Label).Text;


        if (txtReportVolume.Text == "Unlimited")
        {
            radUnlimited.Checked = true;
            txtReportVolume.Text = "";
        }
        else if (txtReportVolume.Text != "Unlimited")
        {
            radUnlimited.Checked = false;
            radLimited.Checked = true;

        }
        txtDuration.SelectedValue = (item.FindControl("lblduration") as Label).Text;
        txtReportDescription.Text = (item.FindControl("lblreportDescription") as Label).Text;
        lblModalHeader.InnerText = "Edit Existing Subscription Plan";

        // lblMITracker.Text = ((item.FindControl("lbliTracker") as Label).Text);
        // lblMFraudlert.Text = ((item.FindControl("lblfraudAlert") as Label).Text);
        // lblMReportHistory.Text = ((item.FindControl("lblreportHistory") as Label).Text);

        
        commercialBasicReport_lbl.Text = ((item.FindControl("commercialBasicReport") as Label).Text);
        commercialDetailedReport_lbl.Text = ((item.FindControl("commercialDetailedReport") as Label).Text);
        directorshipBasicReport_lbl.Text = ((item.FindControl("directorshipBasicReport") as Label).Text);
        directorShipDetailedReport_lbl.Text = ((item.FindControl("directorShipDetailedReport") as Label).Text);

        verification_report_lbl.Text = ((item.FindControl("verificationReport") as Label).Text);
        snap_check_lbl.Text = ((item.FindControl("snapCheck") as Label).Text);
        consumer_detailed_lbl.Text = ((item.FindControl("consumerDetailedRepor") as Label).Text);
        x_score_lbl.Text = ((item.FindControl("xScoreDeailedReport") as Label).Text);

        sevenDays_lbl.Text = ((item.FindControl("sevenDays") as Label).Text);
        
        accountType_lbl.Text = ((item.FindControl("accountType_tbl") as Label).Text);
        

        if(accountType_lbl.Text == "1"){
            personal_check.Checked = true;
            personal_report.Attributes.Add("style", "display:block");
            corporate_report.Attributes.Add("style", "display:none");
        }else{
            corporate_check.Checked = true;
            personal_report.Attributes.Add("style", "display:none");
            corporate_report.Attributes.Add("style", "display:block");
        }

        if (sevenDays_lbl.Text == "1")
        {
            sevenDays.Checked = true;
        }
        else if (sevenDays_lbl.Text == "0")
        {
            sevenDays.Checked = false;
        }

        if (verification_report_lbl.Text == "1")
        {
            verification_report.Checked = true;
        }
        else if (verification_report_lbl.Text == "0")
        {
            verification_report.Checked = false;
        }

        if (snap_check_lbl.Text == "1")
        {
            snap_check.Checked = true;
        }
        else if (snap_check_lbl.Text == "0")
        {
            snap_check.Checked = false;
        }

        if (consumer_detailed_lbl.Text == "1")
        {
            consumer_detailed.Checked = true;
        }
        else if (consumer_detailed_lbl.Text == "0")
        {
            consumer_detailed.Checked = false;
        }

        if (x_score_lbl.Text == "1")
        {
            x_score.Checked = true;
        }
        else if (x_score_lbl.Text == "0")
        {
            x_score.Checked = false;
        }

        if (commercialBasicReport_lbl.Text == "1")
        {
            comm_basic_report.Checked = true;
        }
        else if (commercialBasicReport_lbl.Text == "0")
        {
            comm_basic_report.Checked = false;
        }

        if (commercialDetailedReport_lbl.Text == "1")
        {
            comm_detailed_report.Checked = true;
        }
        else if (commercialDetailedReport_lbl.Text == "0")
        {
            comm_detailed_report.Checked = false;
        }

        if (directorshipBasicReport_lbl.Text == "1")
        {
            dir_basic_report.Checked = true;
        }
        else if (directorshipBasicReport_lbl.Text == "0")
        {
            dir_basic_report.Checked = false;
        }

        if (directorShipDetailedReport_lbl.Text == "1")
        {
            dir_detailed_report.Checked = true;
        }
        else if (directorShipDetailedReport_lbl.Text == "0")
        {
            dir_detailed_report.Checked = false;
        }
        
        divDangerAlert.Visible = false;
    }

    protected void GetOneOffValue(object sender, EventArgs e)
    {
        RepeaterItem item = (sender as Button).NamingContainer as RepeaterItem;
        Page.ClientScript.RegisterStartupScript(this.GetType(), "ViewOneOffModal", "ViewOneOffModal()", true);

        oneOfftxtPrice.Text = (item.FindControl("oneOffprice") as Label).Text.Replace("," ,"");
        oneOfftxtReportVolume.Text = (item.FindControl("oneOffreportVolume") as Label).Text.Replace(",", "");
        oneOfftxtReportDescription.Text = (item.FindControl("oneOffreportDescription") as Label).Text;

        oneOfftxtAccountType.Text = ((item.FindControl("oneOffPackageName") as Label).Text);

        oneOffcommercialBasicReport_lbl.Text = ((item.FindControl("oneOffcommercialBasicReport") as Label).Text);
        oneOffcommercialDetailedReport_lbl.Text = ((item.FindControl("oneOffcommercialDetailedReport") as Label).Text);
        oneOffdirectorshipBasicReport_lbl.Text = ((item.FindControl("oneOffdirectorshipBasicReport") as Label).Text);
        oneOffdirectorShipDetailedReport_lbl.Text = ((item.FindControl("oneOffdirectorShipDetailedReport") as Label).Text);

        oneOffverification_report_lbl.Text = ((item.FindControl("oneOffverificationReport") as Label).Text);
        oneOffsnap_check_lbl.Text = ((item.FindControl("oneOffsnapCheck") as Label).Text);
        oneOffconsumer_detailed_lbl.Text = ((item.FindControl("consumerDetailedRepor") as Label).Text);
        oneOffx_score_lbl.Text = ((item.FindControl("oneOffxScoreDeailedReport") as Label).Text);

        oneOffsevenDays_lbl.Text = ((item.FindControl("oneOffsevenDays") as Label).Text);

        
        oneOfflblPackageID.Text = ((item.FindControl("oneOffID") as Label).Text);

        if(oneOfftxtAccountType.Text == "Personal"){
            oneOffpersonal_report.Attributes.Add("style", "display:block");
            oneOffcorporate_report.Attributes.Add("style", "display:none");
        }else{
            oneOffpersonal_report.Attributes.Add("style", "display:none");
            oneOffcorporate_report.Attributes.Add("style", "display:block");
        }

        if (oneOffsevenDays_lbl.Text == "1")
        {
            oneOffsevenDays.Checked = true;
        }
        else if (oneOffsevenDays_lbl.Text == "0")
        {
            oneOffsevenDays.Checked = false;
        }

        if (oneOffverification_report_lbl.Text == "1")
        {
            oneOffverification_report.Checked = true;
        }
        else if (oneOffverification_report_lbl.Text == "0")
        {
            oneOffverification_report.Checked = false;
        }

        if (oneOffsnap_check_lbl.Text == "1")
        {
            oneOffsnap_check.Checked = true;
        }
        else if (oneOffsnap_check_lbl.Text == "0")
        {
            oneOffsnap_check.Checked = false;
        }

        if (oneOffconsumer_detailed_lbl.Text == "1")
        {
            oneOffconsumer_detailed.Checked = true;
        }
        else if (oneOffconsumer_detailed_lbl.Text == "0")
        {
            oneOffconsumer_detailed.Checked = false;
        }

        if (oneOffx_score_lbl.Text == "1")
        {
            oneOffx_score.Checked = true;
        }
        else if (oneOffx_score_lbl.Text == "0")
        {
            oneOffx_score.Checked = false;
        }

        if (oneOffcommercialBasicReport_lbl.Text == "1")
        {
            oneOffcomm_basic_report.Checked = true;
        }
        else if (oneOffcommercialBasicReport_lbl.Text == "0")
        {
            oneOffcomm_basic_report.Checked = false;
        }

        if (oneOffcommercialDetailedReport_lbl.Text == "1")
        {
            oneOffcomm_detailed_report.Checked = true;
        }
        else if (oneOffcommercialDetailedReport_lbl.Text == "0")
        {
            oneOffcomm_detailed_report.Checked = false;
        }

        if (oneOffdirectorshipBasicReport_lbl.Text == "1")
        {
            oneOffdir_basic_report.Checked = true;
        }
        else if (oneOffdirectorshipBasicReport_lbl.Text == "0")
        {
            oneOffdir_basic_report.Checked = false;
        }

        if (oneOffdirectorShipDetailedReport_lbl.Text == "1")
        {
            oneOffdir_detailed_report.Checked = true;
        }
        else if (oneOffdirectorShipDetailedReport_lbl.Text == "0")
        {
            oneOffdir_detailed_report.Checked = false;
        }

        oneOffdivDangerAlert.Visible = false;
    }

    SqlCommand cmd;
    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (txtPackageName.Text == "" || txtPrice.Text == "")
        {
            divDangerAlert.Visible = true;
            divDangerAlert.InnerHtml = "Enter all parameters";
        }
        else
        {
            using (SqlConnection conn = new SqlConnection(constr))
            {
                try
                {
                    string query = "Insert into subscriptionPackage values(@packageName,@reportDescription,@reportVolume,@duration,@price,@insertionDate,@systemUser, @iTracker, @fraudAlerting, @reportHistory,  @commercialBasicReport, @commercialDetailedReport, @directorshipBasicReport, @directorShipDetailedReport ,@verificationReport ,@snapCheck , @consumerDetailedRepor ,@xScoreDeailedReport ,@accountType, @sevenDaysFree)";
                    using (cmd = new SqlCommand(query))
                    {
                        cmd.Connection = conn;
                        conn.Open();
                        cmd.Parameters.AddWithValue("@packageName", txtPackageName.Text);
                        cmd.Parameters.AddWithValue("@reportDescription", txtReportDescription.Text);
                        if (radLimited.Checked == true)
                        {
                            cmd.Parameters.AddWithValue("@reportVolume", txtReportVolume.Text);
                        }
                        else if (radUnlimited.Checked == true)
                        {
                            cmd.Parameters.AddWithValue("@reportVolume", -1);
                        }
                        cmd.Parameters.AddWithValue("@duration", txtDuration.SelectedItem.Value);
                        cmd.Parameters.AddWithValue("@price", txtPrice.Text);
                        cmd.Parameters.AddWithValue("@insertionDate", DateTime.Now.ToString());
                        cmd.Parameters.AddWithValue("@systemUser", DBNull.Value);

                        
                        cmd.Parameters.AddWithValue("@iTracker", 0);
                        cmd.Parameters.AddWithValue("@fraudAlerting", 0);
                        cmd.Parameters.AddWithValue("@reportHistory", 0);
                        

                        if(personal_check.Checked == true){
                            
                            cmd.Parameters.AddWithValue("@commercialBasicReport", 0);
                            cmd.Parameters.AddWithValue("@commercialDetailedReport", 0);
                            cmd.Parameters.AddWithValue("@directorshipBasicReport", 0);
                            cmd.Parameters.AddWithValue("@directorShipDetailedReport", 0);
                            
                            if(verification_report.Checked == true){
                                cmd.Parameters.AddWithValue("@verificationReport", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@verificationReport", 0);
                            }

                            if(snap_check.Checked == true){
                                cmd.Parameters.AddWithValue("@snapCheck", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@snapCheck", 0);
                            }

                            if(consumer_detailed.Checked == true){
                                cmd.Parameters.AddWithValue("@consumerDetailedRepor", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@consumerDetailedRepor", 0);
                            }

                            if(x_score.Checked == true){
                                cmd.Parameters.AddWithValue("@xScoreDeailedReport", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@xScoreDeailedReport", 0);
                            }

                        }else{
                            if(comm_basic_report.Checked == true){
                                cmd.Parameters.AddWithValue("@commercialBasicReport", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@commercialBasicReport", 0);
                            }

                            if(comm_detailed_report.Checked == true){
                                cmd.Parameters.AddWithValue("@commercialDetailedReport", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@commercialDetailedReport", 0);
                            }

                            if(dir_basic_report.Checked == true){
                                cmd.Parameters.AddWithValue("@directorshipBasicReport", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@directorshipBasicReport", 0);
                            }

                            if(dir_detailed_report.Checked == true){
                                cmd.Parameters.AddWithValue("@directorShipDetailedReport", 1);
                            }else{
                                cmd.Parameters.AddWithValue("@directorShipDetailedReport", 0);
                            }

                            cmd.Parameters.AddWithValue("@verificationReport", 0);
                            cmd.Parameters.AddWithValue("@snapCheck", 0);
                            cmd.Parameters.AddWithValue("@consumerDetailedRepor", 0);
                            cmd.Parameters.AddWithValue("@xScoreDeailedReport", 0);

                        }

                        if(personal_check.Checked == true){
                            cmd.Parameters.AddWithValue("@accountType", 1);
                        }else{
                            cmd.Parameters.AddWithValue("@accountType", 2);
                        }

                        if(sevenDays.Checked == true){
                            cmd.Parameters.AddWithValue("@sevenDaysFree", 1);
                        }else{
                            cmd.Parameters.AddWithValue("@sevenDaysFree", 2);
                        }

                        // if (chkITracker.Checked == true)
                        // {
                        //     cmd.Parameters.AddWithValue("@iTracker", 1);
                        // }
                        // else if (chkITracker.Checked == false)
                        // {
                        //     cmd.Parameters.AddWithValue("@iTracker", 0);
                        // }
                        // if (chkFraudlert.Checked == true)
                        // {
                        //     cmd.Parameters.AddWithValue("@fraudAlerting", 1);
                        // }
                        // else if (chkFraudlert.Checked == false)
                        // {
                        //     cmd.Parameters.AddWithValue("@fraudAlerting", 0);
                        // }
                        // if (chkReportHistory.Checked == true)
                        // {
                        //     cmd.Parameters.AddWithValue("@reportHistory", 1);
                        // }
                        // else if (chkReportHistory.Checked == false)
                        // {
                        //     cmd.Parameters.AddWithValue("@reportHistory", 0);
                        // }
                        cmd.ExecuteNonQuery();
                        BindSubscriberRepeater();
                        getOneOffRecord();
                        divDangerAlert.Visible = true;
                        divDangerAlert.InnerHtml = "Record Saved Successfully";
                    }
                }
                catch (Exception ex)
                {
                    Response.Write(ex.Message);
                }
                finally
                {
                    cmd.Dispose();
                    conn.Close();
                }
            }

        }
    }

    protected void UpdateRecord(object sender, EventArgs e)
    {

        using (SqlConnection conn = new SqlConnection(constr))
        {
            try
            {   // Here we will update the new password and also set the unique code to null so that it can be used only for once.
                cmd = new SqlCommand("update subscriptionPackage set packageName=@packageName,reportDescription=@reportDesc,reportVolume=@reportVol,duration=@duration,price=@price,insertionDate=@insertionDate,systemUser=@systemUser, commercialBasicReport = @commercialBasicReport, commercialDetailedReport = @commercialDetailedReport, directorshipBasicReport = @directorshipBasicReport, directorShipDetailedReport = @directorShipDetailedReport ,verificationReport = @verificationReport ,snapCheck = @snapCheck , consumerDetailedRepor = @consumerDetailedRepor ,xScoreDeailedReport = @xScoreDeailedReport ,accountType = @accountType, sevenDaysFree = @sevenDaysFree where packageID=@packageID", conn);
                cmd.Parameters.AddWithValue("@packageID", lblPackageID.Text);
                cmd.Parameters.AddWithValue("@packageName", txtPackageName.Text);
                cmd.Parameters.AddWithValue("@reportDesc", txtReportDescription.Text);
                //cmd.Parameters.AddWithValue("@reportVol", txtReportVolume.Text);

                if (radLimited.Checked == true)
                {
                    cmd.Parameters.AddWithValue("@reportVol", txtReportVolume.Text);
                }
                else if (radUnlimited.Checked == true)
                {
                    cmd.Parameters.AddWithValue("@reportVol", -1);
                }
                cmd.Parameters.AddWithValue("@duration", txtDuration.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@price", txtPrice.Text);
                cmd.Parameters.AddWithValue("@insertionDate", DateTime.Now.ToString());
                cmd.Parameters.AddWithValue("@systemUser", DBNull.Value);

                if(personal_check.Checked == true){
                    cmd.Parameters.AddWithValue("@accountType", 1);
                }else{
                    cmd.Parameters.AddWithValue("@accountType", 2);
                }

                if(sevenDays.Checked == true){
                    cmd.Parameters.AddWithValue("@sevenDaysFree", 1);
                }else{
                    cmd.Parameters.AddWithValue("@sevenDaysFree", 2);
                }

                if(personal_check.Checked == true){
                    if(verification_report.Checked == true){
                        cmd.Parameters.AddWithValue("@verificationReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@verificationReport", 0);
                    }

                    if(snap_check.Checked == true){
                        cmd.Parameters.AddWithValue("@snapCheck", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@snapCheck", 0);
                    }

                    if(consumer_detailed.Checked == true){
                        cmd.Parameters.AddWithValue("@consumerDetailedRepor", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@consumerDetailedRepor", 0);
                    }

                    if(x_score.Checked == true){
                        cmd.Parameters.AddWithValue("@xScoreDeailedReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@xScoreDeailedReport", 0);
                    }

                    cmd.Parameters.AddWithValue("@commercialDetailedReport", 0);
                    cmd.Parameters.AddWithValue("@directorshipBasicReport", 0);
                    cmd.Parameters.AddWithValue("@directorShipDetailedReport", 0);

                }else{
                    if(comm_basic_report.Checked == true){
                        cmd.Parameters.AddWithValue("@commercialBasicReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@commercialBasicReport", 0);
                    }

                    if(comm_detailed_report.Checked == true){
                        cmd.Parameters.AddWithValue("@commercialDetailedReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@commercialDetailedReport", 0);
                    }

                    if(dir_basic_report.Checked == true){
                        cmd.Parameters.AddWithValue("@directorshipBasicReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@directorshipBasicReport", 0);
                    }

                    if(dir_detailed_report.Checked == true){
                        cmd.Parameters.AddWithValue("@directorShipDetailedReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@directorShipDetailedReport", 0);
                    }

                    cmd.Parameters.AddWithValue("@verificationReport", 0);
                    cmd.Parameters.AddWithValue("@snapCheck", 0);
                    cmd.Parameters.AddWithValue("@consumerDetailedRepor", 0);
                    cmd.Parameters.AddWithValue("@xScoreDeailedReport", 0);

                }
                
                // if (chkITracker.Checked == true)
                // {
                //     cmd.Parameters.AddWithValue("@iTracker", 1);
                // }
                // else if (chkITracker.Checked == false)
                // {
                //     cmd.Parameters.AddWithValue("@iTracker", 0);
                // }
                // if (chkFraudlert.Checked == true)
                // {
                //     cmd.Parameters.AddWithValue("@fraudAlert", 1);
                // }
                // else if (chkFraudlert.Checked == false)
                // {
                //     cmd.Parameters.AddWithValue("@fraudAlert", 0);
                // }
                // if (chkReportHistory.Checked == true)
                // {
                //     cmd.Parameters.AddWithValue("@reportHistory", 1);
                // }
                // else if (chkReportHistory.Checked == false)
                // {
                //     cmd.Parameters.AddWithValue("@reportHistory", 0);
                // }

                if (conn.State == ConnectionState.Closed)
                {
                    conn.Open();
                }
                cmd.ExecuteNonQuery();
                BindSubscriberRepeater();
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "Record Updated Successfully";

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

    protected void UpdateOneOffRecord(object sender, EventArgs e)
    {

        using (SqlConnection conn = new SqlConnection(constr))
        {
            try
            {   // Here we will update the new password and also set the unique code to null so that it can be used only for once.
                cmd = new SqlCommand("update oneOffBillingSubscription set reportDescription=@reportDesc,price=@price,insertionDate=@insertDate,systemUser=@systemUser,numberofReport=@numberofReport,  commercialBasicReport = @commercialBasicReport, commercialDetailedReport = @commercialDetailedReport, directorshipBasicReport = @directorshipBasicReport, directorShipDetailedReport = @directorShipDetailedReport ,verificationReport = @verificationReport ,snapCheck = @snapCheck , consumerDetailedRepor = @consumerDetailedRepor ,xScoreDeailedReport = @xScoreDeailedReport, sevenDaysFree = @sevenDaysFree where rowID=@rowID", conn);

                cmd.Parameters.AddWithValue("@reportDesc", oneOfftxtReportDescription.Text);
                cmd.Parameters.AddWithValue("@price", oneOfftxtPrice.Text);
                cmd.Parameters.AddWithValue("@insertDate", DateTime.Now.ToString());
                cmd.Parameters.AddWithValue("@systemUser", DBNull.Value);
                    cmd.Parameters.AddWithValue("@numberofReport", oneOfftxtReportVolume.Text);
                    

                if(oneOfftxtAccountType.Text == "Personal"){
                    if(oneOffverification_report.Checked == true){
                        cmd.Parameters.AddWithValue("@verificationReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@verificationReport", 0);
                    }

                    if(oneOffsnap_check.Checked == true){
                        cmd.Parameters.AddWithValue("@snapCheck", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@snapCheck", 0);
                    }

                    if(oneOffconsumer_detailed.Checked == true){
                        cmd.Parameters.AddWithValue("@consumerDetailedRepor", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@consumerDetailedRepor", 0);
                    }

                    if(oneOffx_score.Checked == true){
                        cmd.Parameters.AddWithValue("@xScoreDeailedReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@xScoreDeailedReport", 0);
                    }

                    cmd.Parameters.AddWithValue("@commercialBasicReport", 0);
                    cmd.Parameters.AddWithValue("@commercialDetailedReport", 0);
                    cmd.Parameters.AddWithValue("@directorshipBasicReport", 0);
                    cmd.Parameters.AddWithValue("@directorShipDetailedReport", 0);

                }else{
                    if(oneOffcomm_basic_report.Checked == true){
                        cmd.Parameters.AddWithValue("@commercialBasicReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@commercialBasicReport", 0);
                    }

                    if(oneOffcomm_detailed_report.Checked == true){
                        cmd.Parameters.AddWithValue("@commercialDetailedReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@commercialDetailedReport", 0);
                    }

                    if(oneOffdir_basic_report.Checked == true){
                        cmd.Parameters.AddWithValue("@directorshipBasicReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@directorshipBasicReport", 0);
                    }

                    if(oneOffdir_detailed_report.Checked == true){
                        cmd.Parameters.AddWithValue("@directorShipDetailedReport", 1);
                    }else{
                        cmd.Parameters.AddWithValue("@directorShipDetailedReport", 0);
                    }

                    cmd.Parameters.AddWithValue("@verificationReport", 0);
                    cmd.Parameters.AddWithValue("@snapCheck", 0);
                    cmd.Parameters.AddWithValue("@consumerDetailedRepor", 0);
                    cmd.Parameters.AddWithValue("@xScoreDeailedReport", 0);

                }

                if(oneOffsevenDays.Checked == true){
                    cmd.Parameters.AddWithValue("@sevenDaysFree", 1);
                }else{
                    cmd.Parameters.AddWithValue("@sevenDaysFree", 2);
                }
                
                cmd.Parameters.AddWithValue("@rowID", oneOfflblPackageID.Text);

                if (conn.State == ConnectionState.Closed)
                {
                    conn.Open();
                }
                cmd.ExecuteNonQuery();
                BindSubscriberRepeater();
                oneOffdivDangerAlert.Visible = true;
                oneOffdivDangerAlert.InnerHtml = "Record Updated Successfully";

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

    protected void getOneOffRecord()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT price, reportDescription,numberofReport  FROM oneOffBillingSubscription WHERE rowID = 1"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    // txtOneOffPrice.Text = sdr["price"].ToString();
                    // txtOneOffReportDesc.Text = sdr["reportDescription"].ToString();
                    // txtnumberofReport.Text = sdr["numberofReport"].ToString();
                }
                con.Close();
            }
        }
    }
    protected void rptLoadSubscriber_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            //Code to change dropdown from int(DB value)  to string(user readable value)
            string Status = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "reportVolume"));
            Label btn1 = (Label)e.Item.FindControl("lblreportVolume");
            if (Status == "-1")
            {
                btn1.Text = "Unlimited";
            }

        }
    }

    protected void oneOffrptLoad_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            //Code to change dropdown from int(DB value)  to string(user readable value)
            string Status = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "accountType"));
            Label btn1 = (Label)e.Item.FindControl("oneOffPackageName");
            if (Status == "1")
            {
                btn1.Text = "Personal";
            }else{
                btn1.Text = "Corporate";
            }

            string numberofReport = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "numberofReport"));
            Label btn2 = (Label)e.Item.FindControl("oneOffreportVolume");
            btn2.Text = String.Format("{0:n0}", Convert.ToInt32(numberofReport));

            string price = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "price"));
            Label btn3 = (Label)e.Item.FindControl("oneOffprice");
            btn3.Text = String.Format("{0:n0}", Convert.ToInt32(price));

        }
    }
    public void enable(object sender, EventArgs e)
    {
        // txtOneOffPrice.Enabled = true;
        // txtOneOffReportDesc.Enabled = true;
        // txtnumberofReport.Enabled = true;
    }


    protected void btnRegister_Click(object sender, EventArgs e)
    {
        if (txtPackageName.Text == "" || txtPrice.Text == "")
        {
            divDangerAlert.Visible = true;
            divDangerAlert.InnerHtml = "Enter all parameters";
        }
        else
        {
            using (SqlConnection conn = new SqlConnection(constr))
            {
                try
                {
                    // cmd = new SqlCommand("update oneOffBillingSubscription set reportDescription=@reportDesc,price=@price,insertionDate=@insertDate,systemUser=@systemUser,numberofReport=@numberofReport where rowID=@rowID", conn);
                    // cmd.Parameters.AddWithValue("@rowID", 1);
                    // cmd.Parameters.AddWithValue("@reportDesc", txtOneOffReportDesc.Text);
                    // cmd.Parameters.AddWithValue("@price", txtOneOffPrice.Text);
                    // cmd.Parameters.AddWithValue("@insertDate", DateTime.Now.ToString());
                    // cmd.Parameters.AddWithValue("@systemUser", DBNull.Value);
                    // cmd.Parameters.AddWithValue("@numberofReport", txtnumberofReport.Text);
                    // if (conn.State == ConnectionState.Closed)
                    // {
                    //     conn.Open();
                    // }
                    // cmd.ExecuteNonQuery();
                    // //txtOneOffPrice.Text ="";
                    // //txtOneOffReport.Text = "";
                    // //txtnumberofReport.Text = "";
                    // BindSubscriberRepeater();
                    // getOneOffRecord();
                    // divDangerAlert.Visible = true;
                    // divDangerAlert.InnerHtml = "Record Saved Successfully";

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
}