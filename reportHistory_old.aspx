<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="reportHistory_old.aspx.cs" Inherits="reportHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
            <link href="assets/homeSource/style15.css" rel="stylesheet"/>

    <style>
         .filters{
            width: min-content!important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="dashboard" Runat="Server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ModuleTitle" Runat="Server">
    <div class="module-head">
        <h3>Report History</h3>
    </div>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <input type="hidden" value="" id="hiddenFilter" runat="server" />
    <table class="table">
        <thead class="thead">
            <tr>
                <th scope="row" style="width: 20%;">Customer ID:</th>
                <td>
                    <asp:Label ID="lblCustID" runat="server" Text=""></asp:Label>
                </td>
            </tr>
            <tr>
                <th scope="row" style="width: 20%;">Customer Name:</th>
                <td>
                    <asp:Label ID="lblCustName" runat="server" Text=""></asp:Label>
                </td>
            </tr>
            <tr>
                <th scope="row" style="width: 20%;">Last Notified Date:</th>
                <td>
                    <asp:Label ID="lblnotifiedDate" runat="server" Text=""></asp:Label>
                </td>
            </tr>
        </thead>
    </table>

    <br />
    <br />
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover">
            <thead`>
                <tr>
                    <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Page Size:</p>
                            <asp:DropDownList ToolTip="Change maximum page size" ID="ddlPageSize" runat="server" Style="padding: 0px; height: 25px!important; display: inline; width: 50px;" CausesValidation="false" OnSelectedIndexChanged="PageSize_Changed" AutoPostBack="true">

                                <asp:ListItem Selected="True" Text="10" Value="10" />
                                <asp:ListItem Text="20" Value="20" />
                                <asp:ListItem Text="50" Value="50" />
                                <asp:ListItem Text="100" Value="100" />
                            </asp:DropDownList>
                        </div>
                    </td>
                   <%-- <td colspan="2">
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Export:</p>
                            <%--<asp:Button ID="btnExcel" ToolTip="Export table to Excel" Text="Excel" Style="font-size: small;" CssClass="btn btn-success" OnClick="ExportExcel" runat="server" />--%
                            <asp:Button ID="btnPDF" ToolTip="Export table to PDF" OnClick="ExportPDF" Style="font-size: small;" CssClass="btn btn-danger" runat="server" Text="PDF" />
                        </div>
                    </td>--%>
                   <%-- <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Search: </p>
                            <asp:TextBox Style="height: 25px; font-size: 12px!important; width: 145px;" ID="txtSearch" runat="server"></asp:TextBox>
                            <asp:LinkButton ID="btnSearch" runat="server" Style="margin-top: 0px; width: 30px; float: right; height: 0px; padding: 6px 5px 26px 5px; margin-left: 10px;" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click1">
                                                <i class="menu-icon icon-search" aria-hidden="true"></i></asp:LinkButton>
                        </div>
                    </td>--%>
                    <td>
                        <div class="paging" style="display: inline; width: 100%;margin-left: 30px;">
                            <p style="font-size: small; display: inline;margin-right:18px;">Date : </p>
                            <asp:TextBox ID="txtDateFrom" Style="padding: 0px; width: 100px; height: 25px; font-size: 12px!important; line-height: 23px!important" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'From'"></asp:TextBox>
                            <p style="display: inline">- </p>
                            <asp:TextBox ID="txtDateTo" Style="padding: 0px; width: 100px; height: 25px; font-size: 12px!important; line-height: 23px!important" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'To'"></asp:TextBox>
                            <asp:LinkButton ID="btnDate" runat="server" ToolTip="Click to filter by date" Style="margin-top: 0px; padding: 4px 3px 22px 3px; width: 30px; height: 0px; margin-bottom: 9px;" CssClass="btn btn-primary form-control" OnClick="btnDate_Click">
                            <i class="menu-icon icon-calendar"></i></asp:LinkButton>
                        </div>
                    </td>
                    <%-- <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Subscribers:</p>
                            <asp:DropDownList ID="drpSubscribers" runat="server" Style="height: 25px!important; display: inline; width: 180px;" AutoPostBack="true" OnSelectedIndexChanged="drpSubscribers_SelectedIndexChanged">
                            </asp:DropDownList>
                        </div>
                    </td>--%>
                </tr>
            </thead`>
        </table>
        <asp:Repeater ID="rptB2CHistory" runat="server">
            <HeaderTemplate>
                 <table class="table">
			<thead class="thead">
				<tr class="tbody">
                            <th>
                                <asp:Label ID="lblRowNo" Text="S/N" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblenquiryType" Text="Enquiry Type" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblenquiryProduct" Text="Enquiry Product" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblenquiryDate" Text="Enquiry Date" runat="server" />
                            </th>
                            <th data-html2canvas-ignore="true">
                                <asp:Label ID="lblReport" Text="Report" runat="server" />
                            </th>
                        </tr>
                    </thead>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td>
                        <asp:Label ID="lblRowNo" Text='<%# Eval("RowNumber") %>' runat="server" />
                    </td>
                    <td>
                        <asp:Label ID="lbleType" Text='<%# Eval("enquiryType") %>' runat="server" />
                    </td>
                    <td>
                        <asp:Label ID="lbleProduct" Text='<%# Eval("enquiryProduct") %>' runat="server" />
                    </td>
                    <td>
                        <asp:Label ID="lbleDate" Text='<%#Eval("enquiryDate") %>' runat="server" />
                    </td>
                    <td data-html2canvas-ignore="true">
                        <a href="Reporting.aspx?id=<%#DataBinder.Eval(Container.DataItem, "ConsumerEnquiryResultID")%>&amp;Value=history" data-ref='<%#DataBinder.Eval(Container.DataItem, "ConsumerEnquiryResultID") %>' title="Click Icon To View This Recent Enquiry Report" style="background-color:#f76c19; color:#ffffff" name="HistoryID" id="viewHistory" class="btn viewRecord">View
                        </a>
                        <%--<asp:Label ID="lblviewReport" Text='<%#DataBinder.Eval(Container.DataItem, "Response") %>' runat="server" />--%>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>
        <br />
        <br style="clear: both" />
        <div id="dvNoRecords" runat="server" visible="false" style="padding: 20px 20px; text-align: center; color: Red;">
            No records available.
        </div>
        <asp:Repeater ID="rptPager" runat="server">
            <ItemTemplate>
                <asp:LinkButton ID="lnkPage" ToolTip="Pagination" runat="server" Text='<%#Eval("Text") %>' CommandArgument='<%# Eval("Value") %>'
                    CssClass='btn btn-primary btn-small' Enabled='<%# Eval("Enabled") %>' data-pageIndex='<%# Eval("Value") %>'
                    OnClick="Page_Changed" OnClientClick='<%# !Convert.ToBoolean(Eval("Enabled")) ? "return false;" : "" %>'></asp:LinkButton>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="Scripts" Runat="Server">
     <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.2.61/jspdf.min.js"></script>
     <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.1.1/jspdf.umd.min.js"></script>
        <script src="assets/scripts/html2canvas.js"></script>
    <script>
        $(document).ready(function(){
            $("#btnPDF").click(function(event){
                event.preventDefault();
           
    
      
                html2canvas(document.querySelector("#reportHistory")).then(function (canvas) {
           var base64image = canvas.toDataURL("image/png");

           var pdf = new jsPDF(), border = 10, width = 210 - border * 2;
           var useHeight	=	canvas.height * width;
           useHeight	=	useHeight	/	canvas.width;
           var options = {pagesplit: true, // render all pages
               //
               background :'#FFFFFF',
               width: 1000
           };
            
           //var pdf = new jsPDF('p', 'pt', 'a4');
           pdf.addImage(base64image, 'JPEG',
                         border, border, width, useHeight);
           pdf.save('Report_History.pdf');
       });
            });
        });
    </script>
</asp:Content>

