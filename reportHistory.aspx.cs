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

public partial class reportHistory : System.Web.UI.Page
{
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string adminID = ConfigurationManager.ConnectionStrings["adminID"].ConnectionString;
    int globalRetainI = 1;
    ExportTable exportTable = new ExportTable();
    #region Variables
    string sess_customerID;
    string sess_isPaid = "";
    private int pageSize = 10;
    public string filter;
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

            if (Session["sess_Role"].ToString() == "2" && Request.QueryString["Id"] != null)
            {
                string value = Request.QueryString["Id"];
                sess_customerID = value;
            }
            else
            {
                sess_customerID = Session["sess_customerID"].ToString();

            }
            if (!IsPostBack)
            {
                Application["globalRetainI"] = "1";
                ViewHistory("1");
            }
        }
        getData();
    }

    protected string ViewHistory(string nullPageIndex, int source = 0)
    {
        
        //Response.Write("Yes " + source);/nullPageIndex
        int nR;
        var isNumeric = int.TryParse(nullPageIndex, out nR);
        if (isNumeric == false)
        {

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
            
            string dateTo = null; string dateFrom = null; string Type = null;
            
            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_CustomerInfo", con))
                {
                    try
                    {
                        string filterType = hiddenFilter.Value;
                        Type = filterType;

                        if (filterType == "1")
                        {
                            dateTo = txtDateTo.Text;
                            dateFrom = txtDateFrom.Text;
                        }
                    }
                    catch (Exception ex)
                    {

                    }
                    //else if (filterType == "2")
                    //{
                    //    Search = txtSearch.Text;
                    //}

                    if (Type == "")
                    {
                        Type = null;
                    }
                    int export = 0;
                    if (source != 0)
                    {
                        export = 1;
                        sess_customerID = HttpContext.Current.Session["sess_customerID"].ToString();
                    }
                    else
                    {
                        pageSize = int.Parse(ddlPageSize.SelectedValue);
                    }
    
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@userId", sess_customerID);
                    // cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@dateTo", dateTo);
                    cmd.Parameters.AddWithValue("@dateFrom", dateFrom);
                    cmd.Parameters.AddWithValue("@export", export);
                    cmd.Parameters.AddWithValue("@type", Type);

                    cmd.Parameters.AddWithValue("@PageIndex", pageIndex);
                    cmd.Parameters.AddWithValue("@PageSize", pageSize);
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;
                    con.Open();

                   
                    using (SqlDataAdapter sda = new SqlDataAdapter())
                    {
                        cmd.Connection = con;
                        sda.SelectCommand = cmd;
                        DataTable dt = new DataTable();
                        
                        sda.Fill(dt);
                        //return "fillr" + source;
                        if (source == 0)
                        {
                            
                            rptB2CHistory.DataSource = dt;
                            rptB2CHistory.DataBind();
                            if (dt.Rows.Count == 0)
                            {                            
                                Control FooterTemplate = rptB2CHistory.Controls[rptB2CHistory.Controls.Count - 1].Controls[0];
                                FooterTemplate.FindControl("trEmpty").Visible = true;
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
                    //Response.Write("Hello");
                    //return;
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

    public DataTable emptyDataTable()
    {
        DataTable emptyDT = new DataTable();
        emptyDT.Columns.AddRange(new DataColumn[5] { new DataColumn("S/N"), new DataColumn("Enquiry Type"), new DataColumn("Enquiry Product"), new DataColumn("Enquiry Date"), new DataColumn("Report") });
        emptyDT.Rows.Add(1, "No Records Found");
        return emptyDT;
    }
    public void getData()
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            // Response.Write(sess_customerID);
            using (SqlCommand cmd = new SqlCommand("sp_getData", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Id", sess_customerID);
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
                        if (sdr["LastNotified"] == null || sdr["LastNotified"].ToString() == "")
                        {
                            lblnotifiedDate.Text = "N/A";
                        }
                        else
                        {
                            lblnotifiedDate.Text = sdr["LastNotified"].ToString();
                        }

                        // Response.Write("Customer No." + sdr["UserID"].ToString());
                    }
                }
                con.Close();
            }
        }
    }

    //protected void ExportCSV(object sender, EventArgs e)
    //{
    //    if (hiddenFilter.Value != "0")
    //    {
    //        if (hiddenFilter.Value == "" || hiddenFilter.Value == null)
    //        {
    //            hiddenFilter.Value = "0";
    //        }
    //        filters(txtDateTo.Text, txtDateFrom.Text, "", Convert.ToInt32(hiddenFilter.Value));
    //    }
    //    else
    //    {
    //        ViewHistory("1", 3);
    //    }
    //    ViewHistory("1", 3);
    //}

    [WebMethod] 
    public static string exportData(string filterValue, string source, string dateTo = "", string dateFrom = "")
    {
        string tableData = "";
        reportHistory reporting = new reportHistory();
 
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
        string fileName = "ReportHistory_" + exportTime;
        return @"{""error"":""0"", ""tableData"":" + tableData + @", ""exportSource"":""" + source + @""", ""fileName"":""" + fileName + @"""}";
    }

    private void PopulatePager(int recordCount, int currentPage)
    {
        //Response.Write("l: "+ currentPage);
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
                //Response.Write("Start " + startCount);
                if (currentPage == Math.Round(dblPageCount) && currentPage > maxPaging)
                {
                    startCount = currentPage - maxPaging + 2;

                }
            }
            int nullCount = 1;
            //Response.Write("Start count "+ startCount+" Page count " + pageCount);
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
        string pageIndex = (sender as LinkButton).CommandArgument;
        this.ViewHistory(pageIndex.ToString());
    }
    protected void btnDate_Click(object sender, EventArgs e)
    {
        hiddenFilter.Value = "1";
        string dateTo = txtDateTo.Text;
        string dateFrom = txtDateFrom.Text;
        filters(dateTo, dateFrom, "", 1);
    }

    protected string filters(string dateTo, string dateFrom, string export, int Type)
    {
        int pageIndex = 1;
        try
        {
            if(export == "1")
            {
                sess_customerID = HttpContext.Current.Session["sess_customerID"].ToString();
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_CustomerInfo", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    //cmd.Parameters.AddWithValue("@action", actionText);
                    //Response.Write(drpSubscribers.SelectedValue);return;
                    //cmd.Parameters.AddWithValue("@subscriber", subscribers);
                    cmd.Parameters.AddWithValue("@userId", sess_customerID);
                    // cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@export", export);
                    cmd.Parameters.AddWithValue("@dateTo", dateTo);
                    cmd.Parameters.AddWithValue("@dateFrom", dateFrom);
                    cmd.Parameters.AddWithValue("@PageIndex", pageIndex);
                    cmd.Parameters.AddWithValue("@type", Type);
                    // cmd.Parameters.AddWithValue("@PageSize", int.Parse(ddlPageSize.SelectedValue));
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;
                    con.Open();
                    SqlDataAdapter da;
                    da = new SqlDataAdapter(cmd);
                    cmd.Connection = con;
                    da.SelectCommand = cmd;
                    // con.Open();
                    // cmd.ExecuteNonQuery();
                    
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    con.Close();
                    
                    /*
                    Response.Write("Hello "+ dt.Rows.Count);
                    foreach(DataColumn column in dt.Columns)
                    {
                        string thisColumn = column.ToString();
                        Response.Write("Hi "+ thisColumn+"<br />\n");
                    }
                    */

                    if (export == "1")
                    {
                        string JSONString = string.Empty;
                        if (dt.Rows.Count == 0)
                        {
                            dt = emptyDataTable();
                        }
                        JSONString = JsonConvert.SerializeObject(dt);
                        if (Type == 1)
                        {
                            return JSONString;
                        }
                    }
                    else
                    {
                        if (dt.Rows.Count == 0)
                        {
                            Control FooterTemplate = rptB2CHistory.Controls[rptB2CHistory.Controls.Count - 1].Controls[0];
                            FooterTemplate.FindControl("trEmpty").Visible = true;
                        }
                        else
                        {
                            rptB2CHistory.DataSource = dt;
                            rptB2CHistory.DataBind();
                        }
                    }

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);                
                    this.PopulatePager(recordCount, pageIndex);
                        
                   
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