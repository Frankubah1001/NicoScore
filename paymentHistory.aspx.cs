using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using ClosedXML.Excel;
using iTextSharp.text;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using iTextSharp.tool.xml;
using System.IO;
using System.Web.Services;
using Newtonsoft.Json;


public partial class paymentHistory : System.Web.UI.Page
{
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string adminID = ConfigurationManager.ConnectionStrings["adminID"].ConnectionString;
    int globalRetainI = 1;
    public string dis_Hide = "0";
    ExportTable exportTable = new ExportTable();
    public string filter;
    public string Ais_Hide { get { return dis_Hide; } }

    #region Variables
    string sess_customerID;
    string sess_isPaid = "";
    private int pageSize = 10;
    //public string filter;
    string sess_Role = "";
    string sess_AcctType = "";
    int source = 0;
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?message=Please+sign+in");
            return;
        }
        else
        {
            sess_Role = Session["sess_Role"].ToString();
            sess_AcctType = Session["sess_AccountType"].ToString();
            //Response.Write(sess_Role);
            if (!IsPostBack)
            {
                if (sess_Role == "2")
                {
                    userTable.Attributes.Add("style", "display:none");
                    //chkCountry.Checked = false;
                    //source = 1;
                    //OnCheckedChanged(CheckBox, e);
                    dis_Hide = "0";
                }
                else
                {
                    dis_Hide = "1";
                }

                Application["globalRetainI"] = "1";
                ViewHistory("1");
            }

        }
        getData();
    }

    protected void rptB2CHistory_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            //Code to change dropdown from int(DB value)  to string(user readable value)
            string Status = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "subscriptiontype"));
            Label btn1 = (Label)e.Item.FindControl("lblsubType");
            if (Status == "1")
            {
                btn1.Text = "One Off";
            }
            else if (Status == "2")
            {
                btn1.Text = "Monthly Plan";
            }
        }
    }
    DataTable dt = new DataTable();
    private string ViewHistory(string nullPageIndex, int source = 0)
    {
        
        int nR;
        var isNumeric = int.TryParse(nullPageIndex, out nR);
        if (isNumeric == false)
        {
            Response.Write("Agent");
            //  return;
            string[] pagingInfo = nullPageIndex.Split('@');
            int lastValue = Convert.ToInt32(pagingInfo[0]) + 1;
            int dPageCount = Convert.ToInt32(pagingInfo[1]);
            int dMaxPaging = Convert.ToInt32(pagingInfo[2]);
            List<System.Web.UI.WebControls.ListItem> pages = new List<System.Web.UI.WebControls.ListItem>();
            int nullMaxPaging = 1;
            //Take user to first page in pagination
            pages.Add(new System.Web.UI.WebControls.ListItem("<<", "1", 1 != Convert.ToInt32(lastValue)));

            pages.Add(new System.Web.UI.WebControls.ListItem("Prev", lastValue.ToString(), true));

            if (lastValue < dMaxPaging)
            {

            }
            else
            {
                pages.Add(new System.Web.UI.WebControls.ListItem("...", (lastValue - dMaxPaging) + "@" + dPageCount + "@" + dMaxPaging, true));
            }

            int retainNi = 0;
            for (int i = lastValue; nullMaxPaging < dMaxPaging && i <= dPageCount; i++)
            {

                retainNi = i;
                if (nullMaxPaging == 1)
                {

                    Application["globalRetainI"] = i;
                }

                nullMaxPaging++;
                pages.Add(new System.Web.UI.WebControls.ListItem(i.ToString(), i.ToString(), true));

            }

            if (dPageCount >= dMaxPaging)
            {


            }
            if (retainNi >= dPageCount)
            {

            }
            else
            {
                pages.Add(new System.Web.UI.WebControls.ListItem("...", retainNi + "@" + dPageCount + "@" + dMaxPaging, true));
                pages.Add(new System.Web.UI.WebControls.ListItem("Next", lastValue.ToString(), true));

                //Take user to last page in pagination
                pages.Add(new System.Web.UI.WebControls.ListItem(">>", dPageCount.ToString(), dPageCount != lastValue));
            }

            rptPager.DataSource = pages;
            rptPager.DataBind();
            return "";
        }
        int pageIndex = Convert.ToInt32(nullPageIndex);
        try
        {
            string Search = null; string dateTo = null; string dateFrom = null; string Type = null;
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_PaymentInfo", con))
                {
                    string filterType = hiddenFilter.Value;
                    Type = filterType;

                    if (filterType == "1")
                    {
                        dateTo = txtDateTo.Text;
                        dateFrom = txtDateFrom.Text;
                    }
                    else if (filterType == "2")
                    {
                        //Search = txtSearch.Text;
                    }
                    if (Type == "")
                    {
                        Type = null;
                    }
                    int export = 0;
                    if (source != 0)
                    {
                        export = 1;
                    }
                    // Response.Write(sess_AcctType);

                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userId", Session["sess_customerID"].ToString());

                    // cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@dateTo", dateTo);
                    cmd.Parameters.AddWithValue("@dateFrom", dateFrom);
                    cmd.Parameters.AddWithValue("@export", export);
                    cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@type", Type);
                    cmd.Parameters.AddWithValue("@Role", sess_Role);
                    // Response.Write(ddlPageSize.SelectedValue);
                    cmd.Parameters.AddWithValue("@PageIndex", pageIndex);
                    cmd.Parameters.AddWithValue("@PageSize", int.Parse(ddlPageSize.SelectedValue));
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;
                    con.Open();
                    using (SqlDataAdapter sda = new SqlDataAdapter())
                    {
                        cmd.Connection = con;
                        sda.SelectCommand = cmd;
                        using (dt)
                        {
                            sda.Fill(dt);
                            if (source == 0)
                            {
                                
                                int counter = 0;
                                string paymentHisoryHolder = "";
                                foreach (DataRow row in dt.Rows)
                                {
                                    counter++;
                                    int serialNumber = Convert.ToInt32(row["RowNumber"].ToString());
                                    //Response.Write("Ok "+ serialNumber);
                                    string paymentNo = row["payment_id"].ToString();
                                    string initiator_user_id = row["initiator_user_id"].ToString();//for admin table
                                    string initiator_user_Name = row["CustomerName"].ToString();//for admin table
                                    string amount = row["amount"].ToString();
                                    string status = row["paymentStatus"].ToString();
                                    string subscriptionType = row["subscriptiontype"].ToString();
                                    string paymentDate = row["date"].ToString();
                                    string paymentAuthorization = row["authorization"].ToString();
                                    string subscriptionProcessCompleted = row["subscriptionProcessCompleted"].ToString();
                                     
                                    if (status == "pending" || status == "failed")
                                    {
                                        paymentAuthorization = "N/A";
                                    }
                                    if (subscriptionProcessCompleted == "0" && status == "success" && sess_Role == "1")
                                    {
                                        paymentAuthorization = "<a class='btn btn-primary' href='confirmpayment.aspx?ref=" + paymentNo + "&conclude=1'>Complete</a>";
                                    }
                                    if (subscriptionType == "1")
                                    {
                                        subscriptionType = "One Off";
                                    }
                                    else if (subscriptionType == "2")
                                    {
                                        subscriptionType = "Monthly Plan";
                                    }
                                    if (sess_Role == "1")
                                    {
                                        paymentHisoryHolder += @"<tr>
                                        <td class='text-center'>" + serialNumber + @"</td>

                                        <td class='text-center'>" + amount + @"</td>
                                        <td class='text-center'>" + status + @"</td>
                                        <td class='text-center'>" + subscriptionType + @"</td>
                                        <td class='text-center'>" + paymentDate + @"</td>
                                        <td class='text-center'>" + paymentAuthorization + @"</td>
                                        </tr>";
                                        }
                                        if (sess_Role == "2")
                                        {
                                            paymentHisoryHolder += @"<tr>
                                        <td class='text-center'>" + serialNumber + @"</td>
                                        <td class='text-center'>" + initiator_user_id + @"</td>
                                        <td class='text-center'>" + initiator_user_Name + @"</td>

                                        <td class='text-center'>" + amount + @"</td>
                                        <td class='text-center'>" + status + @"</td>
                                        <td class='text-center'>" + subscriptionType + @"</td>
                                        <td class='text-center'>" + paymentDate + @"</td>
                                        <td class='text-center'>" + paymentAuthorization + @"</td>
                                        </tr>";
                                       }

                                  }
                               
                                paymentHistoryTable.InnerHtml = paymentHisoryHolder;

                                if (dt.Rows.Count > 0)
                                {
                                    dvNoRecords.Visible = false;
                                }
                                else
                                {
                                    dvNoRecords.Visible = true;
                                }
                            }
                            else if (source == 1)
                            {
                                string JSONString = string.Empty;
                                if (dt.Rows.Count == 0)
                                {
                                    dt = emptyDataTable();
                                }
                                JSONString = JsonConvert.SerializeObject(dt);
                                return JSONString;
                            }


                        }
                        
                        }
                    int recordCount;
                    recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    this.PopulatePager(recordCount, pageIndex);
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
        
        return "";
    }

    public static string exportData(string filterValue, string source, string dateTo = "", string dateFrom = "")
    {
        string tableData = "";
        paymentHistory reporting = new paymentHistory();

        if (filterValue != "0")
        {
            if (filterValue == "" || filterValue == null)
            {
                filterValue = "0";
            }
            // HttpContext.Current.Response.Write("What's up" + Convert.ToInt32(filterValue));
            tableData = reporting.filters(dateTo, dateFrom, "1", Convert.ToInt32(filterValue));
        }
        else
        {
            tableData = reporting.ViewHistory("1", 1);
        }
        //tableData = "Fighting";
        // HttpContext.Current.Response.Write("filterValue : " + filterValue + " : source : " + source + " : dateTo : " + dateTo + " : dateFrom : " + dateFrom);

        if (HttpContext.Current.Session["sess_customerID"] == null)
        {
            return @"{""error"":""1"", ""message"":""Session Timeout""}";
        }

        string exportTime = DateTime.Now.ToString("yyyyMMddHHmmss");
        string fileName = "paymentHistory_" + exportTime;
        return @"{""error"":""0"", ""tableData"":" + tableData + @", ""exportSource"":""" + source + @""", ""fileName"":""" + fileName + @"""}";
    }
    protected void ExportExcel(object sender, EventArgs e)
    {
        //string connect = ConfigurationManager.ConnectionStrings["connect"].ConnectionString;
        DataTable dt = new DataTable();
        ViewHistory("1", 1);

    }
    public DataTable emptyDataTable()
    {
        DataTable emptyDT = new DataTable();
        emptyDT.Columns.AddRange(new DataColumn[6] { new DataColumn("S/N"), new DataColumn("Amount"), new DataColumn("Payment Status"), new DataColumn("Subscription Type"), new DataColumn("Date"), new DataColumn("Authorization") });
        emptyDT.Rows.Add(1, "No Records Found");
        return emptyDT;
    }
    public void getData()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_getData", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Id", Session["sess_customerID"].ToString());
                    cmd.Parameters.AddWithValue("@source", 2);
                    con.Open();
                    cmd.ExecuteNonQuery();

                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {

                        if (sdr.Read())
                        {
                            //sdr.Read();
                            //Response.Write("Shield "+ sdr["ID"].ToString());
                            lblCustID.Text = sdr["ID"].ToString();
                            lblCustName.Text = sdr["CustomerName"].ToString();
                            //if (sdr["LastNotified"] == null || sdr["LastNotified"].ToString() == "")
                            //{
                            //    lblnotifiedDate.Text = "N/A";
                            //}
                            //else
                            //{
                            //    lblnotifiedDate.Text = sdr["LastNotified"].ToString();
                            //}

                            // Response.Write("Customer No." + sdr["UserID"].ToString());
                        }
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

    protected bool IsChecked = true;
    protected void OnCheckedChanged(object sender, EventArgs e)
    {
        if (source == 1)
        {
            //chkCountry.Checked = true;
        }
        else
        {
            this.IsChecked = (sender as CheckBox).Checked;
        }
    }

    private void PopulatePager(int recordCount, int currentPage)
    {
        // Response.Write("l: "+ currentPage);
        int maxPaging = 6;
        string prevPage = (currentPage - 1).ToString();
        string nextPage = (currentPage + 1).ToString();
        // Response.Write("OK "+ prevPage);
        double dblPageCount = (double)((decimal)recordCount / decimal.Parse(ddlPageSize.SelectedValue));
        int pageCount = (int)Math.Ceiling(dblPageCount);
        List<System.Web.UI.WebControls.ListItem> pages = new List<System.Web.UI.WebControls.ListItem>();
        if (pageCount > 0)
        {
            //     Response.Write(" Yes ke");
            //Take user to first page in pagination
            pages.Add(new System.Web.UI.WebControls.ListItem("<<", "1", 1 != currentPage));

            pages.Add(new System.Web.UI.WebControls.ListItem("Prev", prevPage, true));

            //Allows user to swith to next page on click
            int retainI = 0;
            int startCount = 1;

            if (currentPage != 1)
            {

                globalRetainI = Convert.ToInt32(Application["globalRetainI"].ToString());
                // startCount = globalRetainI;

                //  Response.Write(Math.Round(dblPageCount));
                //   Response.Write(currentPage);
                if (currentPage == globalRetainI)
                {
                    startCount = currentPage;
                    // Response.Write("Start "+startCount);
                }
                else
                {
                    startCount = globalRetainI;
                }
                if (currentPage == Math.Round(dblPageCount) && currentPage > maxPaging)
                {

                    startCount = currentPage - maxPaging + 2;

                }
            }
            int nullCount = 1;
            //Response.Write("Start count "+ startCount+" Page count " + pageCount+" record count "+ recordCount);
            for (int i = startCount; i <= pageCount && nullCount < maxPaging; i++)
            {   // nullCount++;
                pages.Add(new System.Web.UI.WebControls.ListItem(i.ToString(), i.ToString(), i != currentPage));
                //Add elipsis to the pagination

                retainI = i;

                if (nullCount == 1)
                {
                    //  Response.Write("Good");
                    globalRetainI = i;
                    Application["globalRetainI"] = globalRetainI;
                }
                nullCount++;

            }

            // Response.Write("Final " + globalRetainI);

            if (retainI >= pageCount)
            {
                // Response.Write("ok h");
                //  pages.Remove(new System.Web.UI.WebControls.ListItem("Next"));
                //  pages.Remove(new System.Web.UI.WebControls.ListItem(">>"));


                //Take user to last page in pagination

            }
            else
            {
                if (pageCount > maxPaging)
                {
                    pages.Add(new System.Web.UI.WebControls.ListItem("...", retainI + "@" + pageCount + "@" + maxPaging, true));
                }
                pages.Add(new System.Web.UI.WebControls.ListItem("Next", nextPage, true));

                //Take user to last page in pagination
                pages.Add(new System.Web.UI.WebControls.ListItem(">>", pageCount.ToString(), pageCount != currentPage));
            }
        }
        rptPager.DataSource = pages;
        rptPager.DataBind();
    }

    protected void PageSize_Changed(object sender, EventArgs e)
    {
        this.ViewHistory("1");
    }
    protected void Page_Changed(object sender, EventArgs e)
    {
        //int pageIndex = int.Parse((sender as LinkButton).CommandArgument);
        //int pageIndex = int.Parse((sender as LinkButton).CommandArgument);
        string pageIndex = (sender as LinkButton).CommandArgument;
        this.ViewHistory(pageIndex);
    }

    protected void btnDate_Click(object sender, EventArgs e)
    {
        hiddenFilter.Value = "1";
        string dateTo = txtDateTo.Text;
        string dateFrom = txtDateFrom.Text;
        filters(dateTo, dateFrom, "", 1);
    }

    //protected void btnSearch_Click1(object sender, EventArgs e)
    //{
    //    hiddenFilter.Value = "2";
    //    string Search = txtSearch.Text;
    //    filters("", "", Search, 2);
    //}
    
    protected string filters(string dateTo, string dateFrom, string Search, int Type)
    {
        //   Response.Write("Filter started");

        int pageIndex = 1;
        try
        {

            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_PaymentInfo", con))
                {

                    cmd.CommandType = CommandType.StoredProcedure;
                    //cmd.Parameters.AddWithValue("@action", actionText);
                    // Response.Write("CustomerID" + Session["sess_customerID"].ToString() + " : Search" + Search + " : type "+ Type + " : role" + sess_Role);return;
                    // Response.Write("Filter works!");
                    //cmd.Parameters.AddWithValue("@subscriber", subscribers);
                    cmd.Parameters.AddWithValue("@userId", Session["sess_customerID"].ToString());
                    cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@dateTo", dateTo);
                    cmd.Parameters.AddWithValue("@dateFrom", dateFrom);
                    cmd.Parameters.AddWithValue("@PageIndex", pageIndex);
                    cmd.Parameters.AddWithValue("@type", Type);
                    cmd.Parameters.AddWithValue("@role", sess_Role);
                    // cmd.Parameters.AddWithValue("@PageSize", int.Parse(ddlPageSize.SelectedValue));
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;
                    con.Open();
                    SqlDataAdapter da;
                    da = new SqlDataAdapter(cmd);

                    // con.Open();
                    cmd.ExecuteNonQuery();

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    con.Close();

                    // Response.Write("Hello " + dt.Rows.Count);
                    /*foreach(DataColumn column in dt.Columns)
                    {
                        string thisColumn = column.ToString();
                        Response.Write("Hi "+ thisColumn+"<br />\n");
                    }
                    */

                    // rptB2CHistory.DataSource = dt;
                    // rptB2CHistory.DataBind();
                    Response.Write("Result " + dt.Rows.Count);
                    if (dt.Rows.Count > 0)
                    {
                        int counter = 0;
                        string paymentHisoryHolder = "";
                        foreach (DataRow row in dt.Rows)
                        {
                            counter++;
                            int serialNumber = Convert.ToInt32(row["RowNumber"].ToString());

                            string paymentNo = row["payment_id"].ToString();
                            string initiator_user_id = row["initiator_user_id"].ToString();//for admin table
                            string initiator_user_Name = row["CustomerName"].ToString();//for admin table
                            string amount = row["amount"].ToString();
                            string status = row["paymentStatus"].ToString();
                            string subscriptionType = row["subscriptiontype"].ToString();
                            string paymentDate = row["date"].ToString();
                            string paymentAuthorization = row["authorization"].ToString();
                            string subscriptionProcessCompleted = row["subscriptionProcessCompleted"].ToString();

                            if (status == "pending" || status == "failed")
                            {
                                paymentAuthorization = "N/A";
                            }
                            if (subscriptionProcessCompleted == "0" && status == "success" && sess_Role == "1")
                            {
                                paymentAuthorization = "<a class='btn btn-primary' href='confirmpayment.aspx?ref=" + paymentNo + "&conclude=1'>Complete</a>";
                            }
                            if (subscriptionType == "1")
                            {
                                subscriptionType = "One Off";
                            }
                            else if (subscriptionType == "2")
                            {
                                subscriptionType = "Monthly Plan";
                            }
                            if (sess_Role == "1")
                            {
                                paymentHisoryHolder += @"<tr>
                                <td class='text-center'>" + serialNumber + @"</td>

                                <td class='text-center'>" + amount + @"</td>
                                <td class='text-center'>" + status + @"</td>
                                <td class='text-center'>" + subscriptionType + @"</td>
                                <td class='text-center'>" + paymentDate + @"</td>
                                <td class='text-center'>" + paymentAuthorization + @"</td>
                                </tr>";
                                                            }
                                                            if (sess_Role == "2")
                                                            {
                                                                paymentHisoryHolder += @"<tr>
                                <td class='text-center'>" + serialNumber + @"</td>
                                <td class='text-center'>" + initiator_user_id + @"</td>
                                <td class='text-center'>" + initiator_user_Name + @"</td>

                                <td class='text-center'>" + amount + @"</td>
                                <td class='text-center'>" + status + @"</td>
                                <td class='text-center'>" + subscriptionType + @"</td>
                                <td class='text-center'>" + paymentDate + @"</td>
                                <td class='text-center'>" + paymentAuthorization + @"</td>
                                </tr>";
                                                            }

                        }

                        paymentHistoryTable.InnerHtml = paymentHisoryHolder;
                        //Response.Write("Hello12");
                        dvNoRecords.Visible = false;

                        int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                        Response.Write("This is total records" + recordCount);
                        this.PopulatePager(recordCount, pageIndex);

                    }
                    else
                    {
                        // Response.Write("Hello");
                        dvNoRecords.Visible = true;
                        rptPager.Visible = false;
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
        return "";
    }


}