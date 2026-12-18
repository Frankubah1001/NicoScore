using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using ClosedXML.Excel;
using iTextSharp.text;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using iTextSharp.tool.xml;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class Users : System.Web.UI.Page
{
    #region
    String conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    #endregion
    string sess_customerID = "";
    string actionText = "allUsers";
    private int pageSize = 10;
    public string filter;
    string hiddenAction = "";
    int globalRetainI = 1;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!this.IsPostBack)
        {
            this.GetData("1");
            actionText = "allUsers";
            hiddenState.Value = "1";
        }

        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("B2CLandingPage.aspx?message=Please+sign+in");
            return;
        }
        else
        {
           // Response.Write(Session["sess_Role"].ToString());
            if (Session["sess_Role"].ToString() == "User")
            {
                
                Response.Redirect("Home.aspx?message=Please+sign+in");
                return;
            }
            sess_customerID = Session["sess_customerID"].ToString();
        }
    }

    private void GetData(string nullPageIndex, int source = 0)
    {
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

            //if (pageCount > maxPaging)
            //{
            //    pages.Add(new System.Web.UI.WebControls.ListItem("...", retainI + "@" + pageCount + "@" + maxPaging, true));
            //}
            //if (retainNi >= dPageCount)
            //{

            //    pages.Remove(new System.Web.UI.WebControls.ListItem("Next"));
            //    pages.Remove(new System.Web.UI.WebControls.ListItem(">>"));


            //    //Take user to last page in pagination

            //}
            //else
            //{
            //          string nextPage = (lastValue + 1).ToString();
            //    pages.Add(new System.Web.UI.WebControls.ListItem("Next", nextPage, true));


            //    //Take user to last page in pagination
            //    pages.Add(new System.Web.UI.WebControls.ListItem(">>", dPageCount.ToString(), dPageCount != lastValue));
            //}
            rptPager.DataSource = pages;
            rptPager.DataBind();
            return;
        }
        int pageIndex = Convert.ToInt32(nullPageIndex);
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                // string subscribers = null;
                string Search = null; string dateTo = null; string dateFrom = null; string Type = null;
                using (SqlCommand cmd = new SqlCommand("sp_B2CSubscribersCrud", con))
                {
                    string filterType = hiddenFilter.Value;
                    Type = filterType;
                    if (hiddenState.Value == "1")
                    {
                        actionText = "allUsers";
                        lblCurrentTable.Text = "All user's records";
                    }
                    else
                    {
                        actionText = "generatedUsers";
                        lblCurrentTable.Text = "User's that have generated reports";
                    }
                    //else
                    //{
                    //    actionText = "Decline";
                    //    lblCurrentTable.Text = "Declined Records";
                    //}
                    //filterType
                    //if (filterType == "0")
                    //{
                    //    subscribers = drpSubscribers.SelectedValue;
                    //}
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
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@action", actionText);
                    if (source != 0)
                    {
                        export = 1;
                    }
                    //Response.Write(" : This should change : " + pageIndex);
                    //Response.Write("Action: "+ actionText + " Search: "+Search+" DateTo: "+dateTo+" DateFrom: "+dateFrom+" Type: "+Type+" ActionText: "+actionText);return;
                    // cmd.Parameters.AddWithValue("@action", "select");
                    //cmd.Parameters.AddWithValue("@subscriber", subscribers);
                    cmd.Parameters.AddWithValue("@search", Search);
                    cmd.Parameters.AddWithValue("@dateTo", dateTo);
                    cmd.Parameters.AddWithValue("@dateFrom", dateFrom);
                    cmd.Parameters.AddWithValue("@export", export);
                    cmd.Parameters.AddWithValue("@type", Type);

                    cmd.Parameters.AddWithValue("@PageIndex", pageIndex);
                    cmd.Parameters.AddWithValue("@PageSize", int.Parse(ddlPageSize.SelectedValue));
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 11);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;
                    con.Open();
                    //  IDataReader idr = cmd.ExecuteReader();
                    using (SqlDataAdapter sda = new SqlDataAdapter())
                    {
                        //con.Open();
                        cmd.Connection = con;
                        sda.SelectCommand = cmd;

                        using (DataTable dt = new DataTable())
                        {
                            sda.Fill(dt);
                            if (source == 0)
                            {
                                //Response.Write("hry");
                                rptReports.DataSource = dt;
                                rptReports.DataBind();
                                // idr.Close();
                                // con.Close();
                            }

                            else if (source == 1)
                            {
                                // DataTable dt = new DataTable();

                                toExcel(dt);

                            }
                            //else if (source == 2)
                            //{
                            //    // DataTable dt = new DataTable();

                            //    toPDF(dt);
                            //}
                        }
                    }

                    int recordCount;

                    //if (!(cmd.Parameters["@RecordCount"].Value is DBNull)) 
                    recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    //Response.Write(recordCount);
                    this.PopulatePager(recordCount, pageIndex);
                    con.Close();
                    //sda.Fill(ds, "Customers");
                }
            }
        }
        catch(Exception msg)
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
        GetData("1", 1);

    }

    protected void toExcel(DataTable dt)
    {
        using (XLWorkbook wb = new XLWorkbook())
        {
            wb.Worksheets.Add(dt, "Customers");

            Response.Clear();
            Response.Buffer = true;
            Response.Charset = "";
            Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
            Response.AddHeader("content-disposition", "attachment;filename=SqlExport_" + DateTime.Now.ToString() + ".xlsx");
            using (MemoryStream MyMemoryStream = new MemoryStream())
            {
                wb.SaveAs(MyMemoryStream);
                MyMemoryStream.WriteTo(Response.OutputStream);
                Response.Flush();
                Response.End();
            }
        }
    }

    //protected void toPDF(DataTable dt)
    //{
    //    //Recieve the data from the datatable
    //   // dt = myDataTable;
    //    Document pdfDoc = new Document(PageSize.A4.Rotate(), 10, 10, 10, 10);
    //    pdfDoc.SetPageSize(iTextSharp.text.PageSize.A4.Rotate());
    //    Font font13 = FontFactory.GetFont("ARIAL", 11);
    //    Font font18 = FontFactory.GetFont("ARIAL", 12);
    //    try
    //    {
    //        PdfWriter writer = PdfWriter.GetInstance(pdfDoc, System.Web.HttpContext.Current.Response.OutputStream);
    //        pdfDoc.Open();

    //        if (dt.Rows.Count > 0)
    //        {
    //            PdfPTable PdfTable = new PdfPTable(1);
    //            PdfTable.TotalWidth = 200f;
    //            PdfTable.LockedWidth = true;

    //            PdfPCell PdfPCell = new PdfPCell(new Phrase(new Chunk("Subscriber's List", font18)));
    //            PdfPCell.Border = Rectangle.NO_BORDER;
    //            PdfTable.AddCell(PdfPCell);
    //            DrawLine(writer, 25f, pdfDoc.Top - 30f, pdfDoc.PageSize.Width - 25f, pdfDoc.Top - 30f, new BaseColor(System.Drawing.Color.Red));
    //            pdfDoc.Add(PdfTable);

    //            PdfTable = new PdfPTable(dt.Columns.Count);
    //            PdfTable.SpacingBefore = 20f;
    //            for (int columns = 0; columns <= dt.Columns.Count - 1; columns++)
    //            {
    //                PdfPCell = new PdfPCell(new Phrase(new Chunk(dt.Columns[columns].ColumnName, font18)));
    //                PdfTable.AddCell(PdfPCell);
    //            }

    //            for (int rows = 0; rows <= dt.Rows.Count - 1; rows++)
    //            {
    //                for (int column = 0; column <= dt.Columns.Count - 1; column++)
    //                {
    //                    PdfPCell = new PdfPCell(new Phrase(new Chunk(dt.Rows[rows][column].ToString(), font13)));
    //                    PdfTable.AddCell(PdfPCell);
    //                }
    //            }
    //            pdfDoc.Add(PdfTable);
    //        }
    //        pdfDoc.Close();
    //        Response.ContentType = "application/pdf";
    //        Response.AddHeader("content-disposition", "attachment; filename=dsejReport_" + DateTime.Now.Date.Day.ToString() + DateTime.Now.Date.Month.ToString() + DateTime.Now.Date.Year.ToString() + DateTime.Now.Date.Hour.ToString() + DateTime.Now.Date.Minute.ToString() + DateTime.Now.Date.Second.ToString() + DateTime.Now.Date.Millisecond.ToString() + ".pdf");
    //        System.Web.HttpContext.Current.Response.Write(pdfDoc);
    //        Response.Flush();
    //        Response.End();
    //    }
    //    catch (DocumentException de)
    //    {
    //    }
    //    // System.Web.HttpContext.Current.Response.Write(de.Message)
    //    catch (IOException ioEx)
    //    {
    //    }
    //    // System.Web.HttpContext.Current.Response.Write(ioEx.Message)
    //    catch (Exception ex)
    //    {
    //    }
    //}

    //private static void DrawLine(PdfWriter writer, float x1, float y1, float x2, float y2, BaseColor color)
    //{
    //    PdfContentByte contentByte = writer.DirectContent;
    //    contentByte.SetColorStroke(color);
    //    contentByte.MoveTo(x1, y1);
    //    contentByte.LineTo(x2, y2);
    //    contentByte.Stroke();
    //}

    //protected void ExportPDF(object sender, EventArgs e)
    //{
    //    DataTable dt = new DataTable();
    //    GetData(1, 2);
    //}

    public override void VerifyRenderingInServerForm(Control control)
    {
        /* Verifies that the control is rendered */
    }

    private void PopulatePager(int recordCount, int currentPage)
    {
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
        this.GetData("1");
    }
    protected void Page_Changed(object sender, EventArgs e)
    {
        //int pageIndex = int.Parse((sender as LinkButton).CommandArgument);
        string pageIndex = (sender as LinkButton).CommandArgument;
        this.GetData(pageIndex.ToString());
    }

    protected void PopulateStatusDDL()
    {
        using (SqlConnection sqlConn = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_Status", sqlConn))
            {
                using (SqlDataAdapter sqlApt = new SqlDataAdapter(cmd))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    DataSet ds = new DataSet();
                    sqlApt.Fill(ds);
                    ddlStatus.DataTextField = ds.Tables[0].Columns["StatusInd"].ToString();
                    ddlStatus.DataValueField = ds.Tables[0].Columns["Id"].ToString();
                    ddlStatus.DataSource = ds.Tables[0];
                    ddlStatus.DataBind();
                    //ddlStatus.Items.FindByValue(ds.Tables["Status"].ToString()).Selected = true;
                }
            }
        }
    }

    protected void PopulateDDL()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("Id");
        dt.Columns.Add("Value");

        dt.Rows.Add("1", "One-off Billing");
        dt.Rows.Add("2", "Subscription Billing");

        ddlSubCategory.DataSource = dt;
        ddlSubCategory.DataValueField = "Id";
        ddlSubCategory.DataTextField = "Value";
        ddlSubCategory.DataBind();
    }

    protected void userRoleDLL()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("Id");
        dt.Columns.Add("Value");

        dt.Rows.Add("1", "User");
        dt.Rows.Add("2", "Admin");

        ddlRole.DataSource = dt;
        ddlRole.DataValueField = "Id";
        ddlRole.DataTextField = "Value";
        ddlRole.DataBind();
    }


    protected void PopulatePaidDDL()
    {
        DataTable DataT = new DataTable();
        DataT.Columns.Add("Id");
        DataT.Columns.Add("Value");

        DataT.Rows.Add("0", "Pending");
        DataT.Rows.Add("1", "Paid");
        DataT.Rows.Add("2", "Expired");

        ddlPaid.DataSource = DataT;
        ddlPaid.DataValueField = "Id";
        ddlPaid.DataTextField = "Value";
        ddlPaid.DataBind();
    }

    protected void PopulateAcctDDL()
    {
        DataTable dtable = new DataTable();
        dtable.Columns.Add("Id");
        dtable.Columns.Add("Value");

        dtable.Rows.Add("1", "Personal");
        dtable.Rows.Add("2", "Business");

        ddlAcctT.DataSource = dtable;
        ddlAcctT.DataValueField = "Id";
        ddlAcctT.DataTextField = "Value";
        ddlAcctT.DataBind();
    }

    protected void rptReports_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            string Status = Convert.ToString(DataBinder.Eval(e.Item.DataItem, "Status"));
            Label btn6 = (Label)e.Item.FindControl("lblStatus");
            if (Status == "1")
            {
                btn6.Text = "Active";
            }
            else if (Status == "2")
            {
                btn6.Text = "Inactive";
            }
            else if (Status == "3")
            {
                btn6.Text = "Suspended";
            }
            else if (Status == "0")
            {
                btn6.Text = "Processing";
            }
            else if (Status == "5")
            {
                btn6.Text = "Deactivated";
            }
            else if (Status == "4")
            {
                btn6.Text = "Abandoned";
            }
            else
            {
                btn6.Text = " ";
            }
        }
    }

    protected void rptReports_ItemCommand(object sender, RepeaterCommandEventArgs e)
    {
        LinkButton lnkUpdate = (LinkButton)e.Item.FindControl("lnkUpdate");
        LinkButton lnkCancel = (LinkButton)e.Item.FindControl("lnkCancel");
        LinkButton lnkEdit = (LinkButton)e.Item.FindControl("lnkEdit");
        LinkButton lnkDelete = (LinkButton)e.Item.FindControl("lnkDelete");

        Label lblId = (Label)e.Item.FindControl("lblId");
        LinkButton lblrowNo = (LinkButton)e.Item.FindControl("lblrowNo");
        LinkButton lblName = (LinkButton)e.Item.FindControl("lblName");
        //Label lblMname = (Label)e.Item.FindControl("lblMname");
        //Label lblLname = (Label)e.Item.FindControl("lblLname");
        Label lblEmail = (Label)e.Item.FindControl("lblEmail");
        Label lblContact = (Label)e.Item.FindControl("lblContact");
        LinkButton lblrptID = (LinkButton)e.Item.FindControl("lblrowNo");
        Label lblDate = (Label)e.Item.FindControl("lblDate");
        Label lblAcctT = (Label)e.Item.FindControl("lblAcctT");
        Label lblSubID = (Label)e.Item.FindControl("lblSubID");
        Label lblSubCategory = (Label)e.Item.FindControl("lblSubCategory");
        Label lblSubDate = (Label)e.Item.FindControl("lblSubDate");
        Label lblExpDate = (Label)e.Item.FindControl("lblExpDate");
        Label lblPaid = (Label)e.Item.FindControl("lblPaid");
        Label lblStatus = (Label)e.Item.FindControl("lblStatus");
        Label lblRole = (Label)e.Item.FindControl("lblRole");

        CheckBox chkDelete = (CheckBox)e.Item.FindControl("chkDelete");

        using (SqlConnection con = new SqlConnection(conStr))
        {
            if (e.CommandName == "edit")
            {
                //Response.Write("Hello");
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "ShowPopup();", true);
             
                    PopulateStatusDDL();
                    PopulateDDL();
                    PopulatePaidDDL();
                    PopulateAcctDDL();
                    userRoleDLL();
           
                
                using (SqlCommand cmd = new SqlCommand("sp_B2CSubscribersCrud", con))
                {
                    //Response.Write(lblId.Text);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@action", "edit");
                    cmd.Parameters.AddWithValue("@id", lblId.Text);
                    cmd.Parameters.Add("@RecordCount", SqlDbType.Int, 4);
                    cmd.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    cmd.Connection = con;
                    con.Open();
                    using (SqlDataReader sdr = cmd.ExecuteReader())
                    {

                        sdr.Read();
                        //Response.Write("Shield "+ sdr["ID"].ToString());
                        nrdID.Text = sdr["ID"].ToString();
                        if (sdr["BusinessName"] == null || sdr["BusinessName"].ToString() == "" )
                        {
                            business.Visible = false;
                            personal.Visible = true;
                        }
                        else
                        {
                            personal.Visible = false;
                            business.Visible = true;
                        }
                        txtBName.Text = sdr["BusinessName"].ToString(); 
                        txtFName.Text = sdr["Firstname"].ToString();
                        txtMname.Text = sdr["MiddleName"].ToString();
                        txtLname.Text = sdr["LastName"].ToString();
                        txtMail.Text = sdr["Email"].ToString();
                        txtContact.Text = sdr["Contact"].ToString();
                        txtDate.Text = sdr["DateCreated"].ToString();
                        txtSubDate.Text = sdr["SubscriptionDate"].ToString();
                        txtSubID.Text = sdr["packageID"].ToString();
                        txtExpDate.Text = sdr["ExpirationDate"].ToString();
                       
                        if (sdr["AccountType"].ToString() == null || sdr["AccountType"].ToString() == "")
                        {
                            ddlAcctT.Items.Insert(0, new System.Web.UI.WebControls.ListItem("", "NULL"));
                            ddlAcctT.SelectedValue = "NULL";
                        }
                        else
                        {
                            ddlAcctT.SelectedValue = sdr["AccountType"].ToString();
                        }
                        if (sdr["SubscriptionCategory"].ToString() == null || sdr["SubscriptionCategory"].ToString() == "")
                        {
                            ddlSubCategory.Items.Insert(0, new System.Web.UI.WebControls.ListItem("", "NULL"));
                            ddlSubCategory.SelectedValue = "NULL";
                        }
                        else
                        {
                            ddlSubCategory.SelectedValue = sdr["SubscriptionCategory"].ToString();
                        }
                        if (sdr["IsPaid"].ToString() == null || sdr["IsPaid"].ToString() == "")
                        {
                            ddlPaid.Items.Insert(0, new System.Web.UI.WebControls.ListItem("", "NULL"));
                            ddlPaid.SelectedValue = "NULL";
                        }
                        else
                        {
                            ddlPaid.SelectedValue = sdr["IsPaid"].ToString();
                        }
                        if (sdr["Status"].ToString() == null || sdr["Status"].ToString() == "")
                        {
                            ddlStatus.Items.Insert(0, new System.Web.UI.WebControls.ListItem("", "NULL"));
                            ddlStatus.SelectedValue = "NULL";
                        }
                        if (sdr["Role"].ToString() == null || sdr["Role"].ToString() == "")
                        {
                            ddlRole.Items.Insert(0, new System.Web.UI.WebControls.ListItem("", "NULL"));
                            ddlRole.SelectedValue = "NULL";
                        }
                        
                        else
                        {
                            ddlStatus.SelectedValue = sdr["Status"].ToString();
                            ddlRole.SelectedValue = sdr["Role"].ToString();
                            ddlAcctT.SelectedValue = sdr["AccountType"].ToString();
                            ddlPaid.SelectedValue = sdr["IsPaid"].ToString();
                            ddlSubCategory.SelectedValue = sdr["SubscriptionCategory"].ToString();
                        }
                    }
                    con.Close();
                }
            }

            if (e.CommandName == "cancel")
            {
                GetData("1");
            }

            if (e.CommandName == "update")
            {
                RepeaterItem item = (sender as LinkButton).Parent as RepeaterItem;
                string name = (item.FindControl("txtName") as TextBox).Text.Trim();
                using (SqlCommand command = new SqlCommand("sp_B2CSubscribersCrud", con))
                {
                    //Response.Write("MiddleName :" + txtMname.Text + ": rowID :" + lblId.Text + "gsdg" + e.CommandName);
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@action", e.CommandName);
                    command.Parameters.AddWithValue("@id", lblId.Text);
                    command.Parameters.AddWithValue("@firstname", txtFName.Text);
                    command.Parameters.AddWithValue("@middlename", txtMname.Text);
                    command.Parameters.AddWithValue("@lastname", txtLname.Text);
                    command.Parameters.AddWithValue("@email", txtMail.Text);
                    command.Parameters.AddWithValue("@contact", txtContact.Text);
                    // command.Parameters.AddWithValue("@date", txtDate.Text);
                    command.Parameters.AddWithValue("@subDate", txtSubDate.Text);
                    command.Parameters.AddWithValue("@expiration", txtExpDate.Text);
                    command.Parameters.AddWithValue("@SubID", txtSubID.Text);
                    command.Parameters.AddWithValue("@AcctType", ddlAcctT.SelectedItem.Text);
                    command.Parameters.AddWithValue("@SubCategory", ddlSubCategory.SelectedItem.Text);
                    command.Parameters.AddWithValue("@paid", ddlPaid.SelectedItem.Text);
                    command.Parameters.AddWithValue("@status", ddlStatus.SelectedItem.Text);
                    command.Parameters.AddWithValue("@role", ddlRole.SelectedItem.Text);
                    command.Parameters.Add("@RecordCount", SqlDbType.Int, 4);
                    command.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(command.Parameters["@RecordCount"].Value);
                    try
                    {
                        con.Open();
                        command.ExecuteNonQuery();
                    }
                    catch (Exception ex)
                    {
                        ex.Message.ToString();
                    }
                    finally
                    {
                        if (con.State == ConnectionState.Open)
                            con.Close();
                    }
                    GetData("1");
                }
            }

            if (e.CommandName == "delete")
            {
                using (SqlCommand comm = new SqlCommand("sp_B2CSubscribersCrud", con))
                {
                    comm.CommandType = CommandType.StoredProcedure;
                    comm.Parameters.AddWithValue("@action", "delete");
                    comm.Parameters.AddWithValue("@id", lblId.Text);
                    comm.Parameters.Add("@RecordCount", SqlDbType.Int, 4);
                    comm.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                    int recordCount = Convert.ToInt32(comm.Parameters["@RecordCount"].Value);
                    try
                    {
                        con.Open();
                        comm.ExecuteNonQuery();
                    }
                    catch (Exception ex)
                    {
                        ex.Message.ToString();
                    }
                    finally
                    {
                        if (con.State == ConnectionState.Open)
                            con.Close();
                    }
                    GetData("1");
                }
            }
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            using (SqlCommand command = new SqlCommand("sp_B2CSubscribersCrud", con))
            {

                //Response.Write("MiddleName :" + txtMname.Text + ": rowID :" + lblId.Text + "gsdg" + e.CommandName);
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@action", "update");
                command.Parameters.AddWithValue("@id", nrdID.Text);
                command.Parameters.AddWithValue("@firstname", txtFName.Text);
                command.Parameters.AddWithValue("@middlename", txtMname.Text);
                command.Parameters.AddWithValue("@lastname", txtLname.Text);
                command.Parameters.AddWithValue("@email", txtMail.Text);
                command.Parameters.AddWithValue("@contact", txtContact.Text);
                command.Parameters.AddWithValue("@subDate", txtSubDate.Text);
                command.Parameters.AddWithValue("@expiration", txtExpDate.Text);
                command.Parameters.AddWithValue("@SubID", txtSubID.Text);
                // command.Parameters.AddWithValue("@date", txtDate.Text);
                command.Parameters.AddWithValue("@AcctType", ddlAcctT.SelectedItem.Value);
                command.Parameters.AddWithValue("@SubCategory", ddlSubCategory.SelectedItem.Value);
                command.Parameters.AddWithValue("@paid", ddlPaid.SelectedItem.Value);
                command.Parameters.AddWithValue("@status", ddlStatus.SelectedItem.Value);
                command.Parameters.AddWithValue("@role", ddlRole.SelectedItem.Value);
                command.Parameters.Add("@RecordCount", SqlDbType.Int, 4);
                command.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                int recordCount = Convert.ToInt32(command.Parameters["@RecordCount"].Value);
                //try
                //{
                con.Open();
                command.ExecuteNonQuery();
                //}
                //catch (Exception ex)
                //{
                //    ex.Message.ToString();
                //}
                //finally
                //{
                //    if (con.State == ConnectionState.Open)
                con.Close();
                // }
                GetData("1");
            }
        }
    }

    protected void btnDate_Click(object sender, EventArgs e)
    {
        hiddenFilter.Value = "1";
        string dateTo = txtDateTo.Text;
        string dateFrom = txtDateFrom.Text;
        filters("", dateTo, dateFrom, "", 1);
    }

    protected void btnSearch_Click1(object sender, EventArgs e)
    {
        hiddenFilter.Value = "2";
        string Search = txtSearch.Text;
        filters("", "", "", Search, 2);
    }

    protected void filters(string subscribers, string dateTo, string dateFrom, string Search, int Type)
    {
        int pageIndex = 1;
        if (hiddenState.Value == "1")
        {
            actionText = "allUsers";
        }
        else
        {
            actionText = "generatedUsers";
        }
        //else
        //{
        //    actionText = "Decline";
        //}
        using (SqlConnection con = new SqlConnection(conStr))
        {
            using (SqlCommand cmd = new SqlCommand("sp_B2CSubscribersCrud", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@action", actionText);
                //Response.Write(drpSubscribers.SelectedValue);return;
                //cmd.Parameters.AddWithValue("@subscriber", subscribers);
                cmd.Parameters.AddWithValue("@search", Search);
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

                // con.Open();
                cmd.ExecuteNonQuery();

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

                rptReports.DataSource = dt;
                rptReports.DataBind();

                if (dt.Rows.Count > 0)
                {
                    dvNoRecords.Visible = false;

                    int recordCount = Convert.ToInt32(cmd.Parameters["@RecordCount"].Value);
                    //Response.Write(recordCount);
                    this.PopulatePager(recordCount, pageIndex);

                }
                else
                {
                    dvNoRecords.Visible = true;
                    rptPager.Visible = false;
                }
            }
        }
    }

    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        foreach (RepeaterItem Item in rptReports.Items)
        {
            CheckBox chkDelete = (CheckBox)Item.FindControl("chkDelete");
            Label lblrptID = (Label)Item.FindControl("lblId");

            if (chkDelete.Checked)
            {
                using (SqlConnection connect = new SqlConnection(conStr))
                {
                    using (SqlCommand comm = new SqlCommand("sp_B2CSubscribersCrud", connect))
                    {

                        comm.CommandType = CommandType.StoredProcedure;
                        comm.Parameters.AddWithValue("@action", "delete");
                        comm.Parameters.AddWithValue("@id", lblrptID.Text);
                        comm.Parameters.Add("@RecordCount", SqlDbType.Int, 4);
                        comm.Parameters["@RecordCount"].Direction = ParameterDirection.Output;

                        int recordCount = Convert.ToInt32(comm.Parameters["@RecordCount"].Value);
                        comm.Connection = connect;
                        connect.Open();
                        comm.ExecuteNonQuery();
                        connect.Close();
                    }
                }
            }
        }
        GetData("1");
    }
}