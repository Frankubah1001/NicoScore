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
        if(Page.IsPostBack)
        {
            BindSubscriberRepeater();
            //getOneOffRecord();
        }
    }

    public void BindSubscriberRepeater()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT packageID, packageName,reportDescription,reportVolume,duration,price,insertionDate,iTracker,fraudAlerting,reportHistory from subscriptionPackage", con))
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
        chkITracker.Checked = false;
        chkFraudlert.Checked = false;
        chkReportHistory.Checked = false;
        btnSave.Visible = true;
        btnUpdate.Visible = false;
        divDangerAlert.Visible = false;
    }

    protected void GetValue(object sender, EventArgs e)
    {

        //Reference the Repeater Item using Button.
        RepeaterItem item = (sender as Button).NamingContainer as RepeaterItem;
        ClientScript.RegisterStartupScript(this.GetType(), "ViewModal", "ViewModal()", true);
        //Reference the Label and TextBox.
        btnSave.Visible = false;
        btnUpdate.Visible = true;
        lblPackageID.Text = (item.FindControl("lblpackageID") as Label).Text;
        txtPackageName.Text = (item.FindControl("lblpackageName") as Label).Text;
        txtPrice.Text = (item.FindControl("lblprice") as Label).Text;
        txtReportVolume.Text = (item.FindControl("lblreportVolume") as Label).Text;
        if(txtReportVolume.Text== "Unlimited")
        {
            radUnlimited.Checked = true;
            txtReportVolume.Text = "";
        }
        else if(txtReportVolume.Text != "Unlimited")
        {
            radUnlimited.Checked=false;
            radLimited.Checked = true;
            
        }
        txtDuration.SelectedValue = (item.FindControl("lblduration") as Label).Text;
        txtReportDescription.Text = (item.FindControl("lblreportDescription") as Label).Text;
        lblModalHeader.InnerText = "Edit Existing Subscription Plan";
        lblMITracker.Text = ( (item.FindControl("lbliTracker") as Label).Text);
        lblMFraudlert.Text = ((item.FindControl("lblfraudAlert") as Label).Text);
        lblMReportHistory.Text = ( (item.FindControl("lblreportHistory") as Label).Text);
        if (lblMITracker.Text == "1")
        {
            chkITracker.Checked = true;
        }
        else if (lblMITracker.Text == "0")
        {
            chkITracker.Checked = false;
        }
        if (lblMFraudlert.Text == "1")
        {
            chkFraudlert.Checked = true;
        }
        else if (lblMFraudlert.Text == "0")
        {
            chkFraudlert.Checked = false;
        }
         if (lblMReportHistory.Text == "1")
        {
            chkReportHistory.Checked = true;
        }
        else if (lblMReportHistory.Text == "0")
        {
            chkReportHistory.Checked = false;
        }
        divDangerAlert.Visible = false;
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
                    string query = "Insert into subscriptionPackage values(@packageName,@reportDescription,@reportVolume,@duration,@price,@insertionDate,@systemUser,@iTracker,@fraudAlerting,@reportHistory)";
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
                        if (chkITracker.Checked == true)
                        {
                            cmd.Parameters.AddWithValue("@iTracker", 1);
                        }
                        else if (chkITracker.Checked == false)
                        {
                            cmd.Parameters.AddWithValue("@iTracker", 0);
                        }
                        if (chkFraudlert.Checked == true)
                        {
                            cmd.Parameters.AddWithValue("@fraudAlerting", 1);
                        }
                        else if (chkFraudlert.Checked == false)
                        {
                            cmd.Parameters.AddWithValue("@fraudAlerting", 0);
                        }
                        if (chkReportHistory.Checked == true)
                        {
                            cmd.Parameters.AddWithValue("@reportHistory", 1);
                        }
                        else if (chkReportHistory.Checked == false)
                        {
                            cmd.Parameters.AddWithValue("@reportHistory", 0);
                        }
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
                cmd = new SqlCommand("update subscriptionPackage set packageName=@packageName,reportDescription=@reportDesc,reportVolume=@reportVol,duration=@duration,price=@price,insertionDate=@insertionDate,systemUser=@systemUser,iTracker=@iTracker,fraudAlerting=@fraudAlert,reportHistory=@reportHistory where packageID=@packageID", conn);
                cmd.Parameters.AddWithValue("@packageID", lblPackageID.Text);
                cmd.Parameters.AddWithValue("@packageName",txtPackageName.Text );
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
                if (chkITracker.Checked == true)
                {
                    cmd.Parameters.AddWithValue("@iTracker", 1);
                }
                else if (chkITracker.Checked == false)
                {
                    cmd.Parameters.AddWithValue("@iTracker", 0);
                }
                if (chkFraudlert.Checked == true)
                {
                    cmd.Parameters.AddWithValue("@fraudAlert", 1);
                }
                else if (chkFraudlert.Checked == false)
                {
                    cmd.Parameters.AddWithValue("@fraudAlert", 0);
                }
                if (chkReportHistory.Checked == true)
                {
                    cmd.Parameters.AddWithValue("@reportHistory", 1);
                }
                else if (chkReportHistory.Checked == false)
                {
                    cmd.Parameters.AddWithValue("@reportHistory", 0);
                }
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
                    txtOneOffPrice.Text = sdr["price"].ToString();
                    txtOneOffReportDesc.Text = sdr["reportDescription"].ToString();
                    txtnumberofReport.Text = sdr["numberofReport"].ToString();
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
    public void enable(object sender, EventArgs e)
    {
        txtOneOffPrice.Enabled = true;
        txtOneOffReportDesc.Enabled = true;
        txtnumberofReport.Enabled = true;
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
                    cmd = new SqlCommand("update oneOffBillingSubscription set reportDescription=@reportDesc,price=@price,insertionDate=@insertDate,systemUser=@systemUser,numberofReport=@numberofReport where rowID=@rowID", conn);
                    cmd.Parameters.AddWithValue("@rowID", 1);
                    cmd.Parameters.AddWithValue("@reportDesc", txtOneOffReportDesc.Text);
                    cmd.Parameters.AddWithValue("@price", txtOneOffPrice.Text);
                    cmd.Parameters.AddWithValue("@insertDate", DateTime.Now.ToString());
                    cmd.Parameters.AddWithValue("@systemUser", DBNull.Value);
                    cmd.Parameters.AddWithValue("@numberofReport", txtnumberofReport.Text);
                    if (conn.State == ConnectionState.Closed)
                    {
                        conn.Open();
                    }
                    cmd.ExecuteNonQuery();
                    //txtOneOffPrice.Text ="";
                    //txtOneOffReport.Text = "";
                    //txtnumberofReport.Text = "";
                    BindSubscriberRepeater();
                    getOneOffRecord();
                    divDangerAlert.Visible = true;
                    divDangerAlert.InnerHtml = "Record Saved Successfully";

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