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

public partial class paymentHistory_old : System.Web.UI.Page
{
    static string conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string adminID = ConfigurationManager.ConnectionStrings["adminID"].ConnectionString;
    int globalRetainI = 1;
    public string dis_Hide = "0";
    public string Ais_Hide { get { return dis_Hide; } }

    #region Variables
    string sess_customerID;
    string sess_isPaid = "";
    private int pageSize = 10;
    public string filter;
    string sess_Role = "";
    string sess_AcctType = "";
    int source = 0;
    #endregion
    protected void Page_Load(object CheckBox, EventArgs e)
    {
        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("B2CLandingPage.aspx?message=Please+sign+in");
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
    private void ViewHistory(string nullPageIndex, int source = 0)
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
            return;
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
                        Search = txtSearch.Text;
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
                        using (DataTable dt = new DataTable())
                        {
                            sda.Fill(dt);
                            if (source == 0)
                            {
                                // rptB2CHistory.DataSource = dt;
                                // rptB2CHistory.DataBind();
                                // for(int i = 0; i < dt.Rows.Count; i++)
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
                                   
                                    if (status   ==  "pending" || status == "failed")
                                    {
                                        paymentAuthorization = "N/A";
                                    }
                                    if (subscriptionProcessCompleted == "0" && status == "success"  && sess_Role    == "1")
                                    {
                                        paymentAuthorization = "<a class='btn btn-primary' href='confirmpayment.aspx?ref=" + paymentNo + "&conclude=1'>Complete</a>";
                                    }
                                    if (subscriptionType ==  "1")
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
<td>" + serialNumber + @"</td>

<td>" + amount + @"</td>
<td>" + status + @"</td>
<td>" + subscriptionType + @"</td>
<td>" + paymentDate + @"</td>
<td>" + paymentAuthorization + @"</td>
</tr>";
                                    }
                                    if (sess_Role == "2")
                                    {
                                        paymentHisoryHolder += @"<tr>
<td>" + serialNumber + @"</td>
<td>" + initiator_user_id + @"</td>
<td>" + initiator_user_Name + @"</td>

<td>" + amount + @"</td>
<td>" + status + @"</td>
<td>" + subscriptionType + @"</td>
<td>" + paymentDate + @"</td>
<td>" + paymentAuthorization + @"</td>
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
                                //toExcel(dt);
                            }
                            else if (source == 2)
                            {
                                //toPDF(dt);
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
    }

    protected void ExportExcel(object sender, EventArgs e)
    {
        //string connect = ConfigurationManager.ConnectionStrings["connect"].ConnectionString;
        DataTable dt = new DataTable();
        ViewHistory("1", 1);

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

    //protected void toExcel(DataTable dt)
    //{
    //    using (XLWorkbook wb = new XLWorkbook())
    //    {
    //        wb.Worksheets.Add(dt, "Customers");

    //        Response.Clear();
    //        Response.Buffer = true;
    //        Response.Charset = "";
    //        Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
    //        Response.AddHeader("content-disposition", "attachment;filename=SqlExport_" + DateTime.Now.ToString() + ".xlsx");
    //        using (MemoryStream MyMemoryStream = new MemoryStream())
    //        {
    //            wb.SaveAs(MyMemoryStream);
    //            MyMemoryStream.WriteTo(Response.OutputStream);
    //            Response.Flush();
    //            Response.End();
    //        }
    //    }
    //}

    //protected void toPDF(DataTable dt)
    //{
    //    //Recieve the data from the datatable

    //    Rectangle rec = new Rectangle(PageSize.A4);
    //    rec.BackgroundColor = new BaseColor(System.Drawing.Color.Olive);
    //    Document doc = new Document(rec);
    //    doc.SetPageSize(PageSize.A4);
    //    PdfWriter writer = PdfWriter.GetInstance(doc, Response.OutputStream);
    //    doc.Open();
    //    //Creating paragraph for header
    //    BaseFont bfntHead = BaseFont.CreateFont(BaseFont.TIMES_ROMAN, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
    //    Font fntHead = new Font(bfntHead, 16, 1, BaseColor.ORANGE);
    //    Paragraph prgHeading = new Paragraph();
    //    prgHeading.Alignment = Element.ALIGN_LEFT;
    //    prgHeading.Add(new Chunk("Employee Details".ToUpper(), fntHead));
    //    doc.Add(prgHeading);
    //    //Adding paragraph for report generated by
    //    Paragraph prgGeneratedBY = new Paragraph();
    //    BaseFont btnAuthor = BaseFont.CreateFont(BaseFont.TIMES_ROMAN, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
    //    Font fntAuthor = new Font(btnAuthor, 8, 2, BaseColor.BLUE);
    //    prgGeneratedBY.Alignment = Element.ALIGN_RIGHT;
    //    prgGeneratedBY.Add(new Chunk("Report Generated by : ", fntAuthor));
    //    prgGeneratedBY.Add(new Chunk("\nGenerated Date : " + DateTime.Now.ToShortDateString(), fntAuthor));
    //    doc.Add(prgGeneratedBY);
    //    //Adding a line
    //    Paragraph p = new Paragraph(new Chunk(new iTextSharp.text.pdf.draw.LineSeparator(0.0F, 100.0F, BaseColor.BLACK, Element.ALIGN_LEFT, 1)));
    //    doc.Add(p);
    //    //Adding line break
    //    doc.Add(new Chunk("\n", fntHead));
    //    //Adding  PdfPTable
    //    PdfPTable table = new PdfPTable(dt.Columns.Count);
    //    for (int i = 0; i < dt.Columns.Count; i++)
    //    {
    //        string cellText = Server.HtmlDecode(dt.Columns[i].ColumnName);
    //        PdfPCell cell = new PdfPCell();
    //        cell.Phrase = new Phrase(cellText, new Font(Font.FontFamily.TIMES_ROMAN, 8, 1, new BaseColor(System.Drawing.ColorTranslator.FromHtml("#ffffff"))));
    //        cell.BackgroundColor = new BaseColor(System.Drawing.ColorTranslator.FromHtml("#990000"));
    //        //cell.Phrase = new Phrase(cellText, new Font(Font.FontFamily.TIMES_ROMAN, 10, 1, new BaseColor(grdStudent.HeaderStyle.ForeColor)));
    //        //cell.BackgroundColor = new BaseColor(grdStudent.HeaderStyle.BackColor);
    //        cell.HorizontalAlignment = Element.ALIGN_CENTER;
    //        cell.PaddingBottom = 5;
    //        table.AddCell(cell);
    //    }
    //    //writing table Data
    //    for (int i = 0; i < dt.Rows.Count; i++)
    //    {
    //        for (int j = 0; j < dt.Columns.Count; j++)
    //        {
    //            table.AddCell(dt.Rows[i][j].ToString());
    //        }
    //    }
    //    doc.Add(table);
    //    doc.Close();
    //    writer.Close();
    //    Response.ContentType = "application/pdf";
    //    Response.AddHeader("content-disposition", "attachment;" + "filename=EmployeeDetails.pdf");
    //    Response.Cache.SetCacheability(HttpCacheability.NoCache);
    //    Response.Write(doc);
    //    Response.End();
    //}

    //protected void ExportPDF(object sender, EventArgs e)
    //{
    //    DataTable dt = new DataTable();
    //    ViewHistory("1", 2);
    //}

    //public override void VerifyRenderingInServerForm(Control control)
    //{
    //    /* Verifies that the control is rendered */
    //}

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

    protected void btnSearch_Click1(object sender, EventArgs e)
    {
        hiddenFilter.Value = "2";
        string Search = txtSearch.Text;
        filters("", "", Search, 2);
    }

    protected void filters(string dateTo, string dateFrom, string Search, int Type)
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
                    Response.Write("Result "+ dt.Rows.Count);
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
<td>" + serialNumber + @"</td>

<td>" + amount + @"</td>
<td>" + status + @"</td>
<td>" + subscriptionType + @"</td>
<td>" + paymentDate + @"</td>
<td>" + paymentAuthorization + @"</td>
</tr>";
                            }
                            if (sess_Role == "2")
                            {
                                paymentHisoryHolder += @"<tr>
<td>" + serialNumber + @"</td>
<td>" + initiator_user_id + @"</td>
<td>" + initiator_user_Name + @"</td>

<td>" + amount + @"</td>
<td>" + status + @"</td>
<td>" + subscriptionType + @"</td>
<td>" + paymentDate + @"</td>
<td>" + paymentAuthorization + @"</td>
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
    }
}