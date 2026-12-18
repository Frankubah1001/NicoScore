<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage_old.master" AutoEventWireup="true" CodeFile="subscriptionHistory_old.aspx.cs" Inherits="reportHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
                <link href="assets/homeSource/style15.css" rel="stylesheet"/>

    <style>
        .filters{
            padding-left: 0px;
            padding-right: 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="dashboard" Runat="Server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ModuleTitle" Runat="Server">
    <div class="module-head">
        <h3>Subscription History</h3>
    </div>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <input type="hidden" value="" id="hiddenFilter" runat="server" />
    <table class="table" id="userTable" runat="server">
        <tbody>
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
           <%-- <tr>
                <th scope="row" style="width: 20%;">Last Notified Date:</th>
                <td>
                    <asp:Label ID="lblnotifiedDate" runat="server" Text=""></asp:Label>
                </td>
            </tr>--%>
        </tbody>
    </table>

    <br />
    <br />

    <div class="table-responsive">
        <%--<table class="table table-striped table-bordered table-hover">
            <thead>
                <tr>
                    <td>
                        <div class="paging" style="display: inline-flex;">
                            <p style="font-size: small; display: inline-flex; margin:0px 0px 12px 8px;">PageSize:</p>
                            <asp:DropDownList ID="ddlPageSize" runat="server" Style="padding: 0px; height: 25px!important; display: inline-flex; width: 50px;" CausesValidation="false" OnSelectedIndexChanged="PageSize_Changed" AutoPostBack="true">

                                <asp:ListItem Selected="True" Text="10" Value="10" />
                                <asp:ListItem Text="20" Value="20" />
                                <asp:ListItem Text="50" Value="50" />
                                <asp:ListItem Text="100" Value="100" />
                            </asp:DropDownList>
                        </div>
                    </td>
                    <td  colspan="2">
                        <div class="paging" style="display: inline-flex;">
                            <p style="font-size: small; display: inline;">Export:</p>
                           
                            <asp:Button ID="btnPDF" ToolTip="Export table to PDF" Style="font-size: small;" CssClass="btn btn-danger" runat="server" Text="PDF" />
                        </div>
                    </td>
                    <td>
                        <div class="paging" style="display: inline-flex;">
                            <p style="font-size: small; display: inline-flex; margin:3px 9px 0px 0px">Search: </p>
                            <asp:TextBox Style="height: auto; font-size: 12px!important; width: 145px;" ID="txtSearch" runat="server"></asp:TextBox>
                            <asp:LinkButton ID="btnSearch" runat="server" Style="margin: 1px 0px 0px 10px; width: 30px; float: right; height: 0px; padding: 4px 0px 23px 0px;" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click1">
                            <i class="menu-icon icon-search" aria-hidden="true"></i></asp:LinkButton>
                        </div>
                    </td>
                    <td>
                        <div class="paging" style="display: inline-flex; width: 100%;margin-left: 5px;">
                            <p style="font-size: small; display: inline-flex;margin-right:18px;">Date Range: </p>
                            <asp:TextBox ID="txtDateFrom" Style="padding: 0px; height: 25px; width: 110px; font-size: 12px!important; line-height: 23px!important" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'From'"></asp:TextBox>
                            <p style="display: inline-flex">- </p>
                            <asp:TextBox ID="txtDateTo" Style="padding: 0px; height: 25px; font-size: 12px!important; line-height: 23px!important;width: 110px;" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'To'"></asp:TextBox>
                            <asp:LinkButton ID="btnDate" runat="server" Style="margin: 0px 0px 0px 10px; padding: 1px 3px 22px 3px; width: 30px; height: 0px;" CssClass="btn btn-primary form-control" OnClick="btnDate_Click">
                            <i class="menu-icon icon-calendar"></i></asp:LinkButton>
                        </div>
                    </td>
                    <%-- <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Subscribers:</p>
                            <asp:DropDownList ID="drpSubscribers" runat="server" Style="height: 25px!important; display: inline; width: 180px;" AutoPostBack="true" OnSelectedIndexChanged="drpSubscribers_SelectedIndexChanged">
                            </asp:DropDownList>
                        </div>
                    </td>===
                </tr>
            </thead>
        </table>--%>
        <table class="table table-striped table-hover">
            <thead>
                <tr>
                    <td class="filters">
                        <div class="paging" style="display: flex;">
                            <p style="font-size: small; display: inline-flex; margin:0px 0px 1px 8px;">PageSize:</p>
                            <asp:DropDownList ID="ddlPageSize" runat="server" Style="padding: 0px; margin-left:7px; height: 25px!important; display: inline-flex; width: 50px;" CausesValidation="false" OnSelectedIndexChanged="PageSize_Changed" AutoPostBack="true">
                                <asp:ListItem Selected="True" Text="10" Value="10" />
                                <asp:ListItem Text="20" Value="20" />
                                <asp:ListItem Text="50" Value="50" />
                                <asp:ListItem Text="100" Value="100" />
                            </asp:DropDownList>
                        </div>
                    </td>
                    <td  class="filters" style="padding-left: 2px;" colspan="2">
                        <div class="paging" style="display: inline-flex;">
                            <p style="font-size: small; display: inline; padding-right: 5px;">Export:</p>
<%--                            <asp:Button ID="btnExcel" ToolTip="Export table to Excel" Text="Excel" Style="font-size: small;" CssClass="btn btn-success" OnClick="ExportExcel" runat="server" />--%>
                            <asp:Button ID="btnPDF" ToolTip="Export table to PDF" Style="font-size: small;" CssClass="btn btn-danger" runat="server" Text="PDF" />
                        </div>
                    </td>
                    <td class="filters">
                        <div class="paging" style="display: block;">
                            <p style="font-size: small; display: inline-flex;float: left; margin:3px 9px 0px 0px">Search: </p>
                            <asp:TextBox Style="height: auto;font-size: 12px!important; float:left; width: auto;" ID="txtSearch" runat="server"></asp:TextBox>
                            <asp:LinkButton ID="btnSearch" runat="server" Style="width: 30px; height: 0px; padding: 1px 3px 26px 3px;" CssClass="btn btn-primary form-control" 
                                OnClick="btnSearch_Click1">
                            <i class="menu-icon icon-search" style="padding-top: 2px;" aria-hidden="true"></i></asp:LinkButton>
                        </div>
                    </td>
                    <td style="width:100%;display: inline-flex;padding-right: 0px;padding-left: 0px;">
                        <div class="paging" style="display: inline-flex; width: 93%;margin-left: 5px;">
                            <p style="font-size: small; display: block;margin-right:0px; margin-bottom:5px;padding-right: 6px;">Date: </p>
                            <asp:TextBox ID="txtDateFrom" Style="padding: 0px; height: 25px; width: 110px; font-size: 12px!important; line-height: 23px!important" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'From'"></asp:TextBox>
                            <p style="display: inline-flex">&nbsp-&nbsp</p>
                            <asp:TextBox ID="txtDateTo" Style="padding: 0px; height: 25px; font-size: 12px!important; line-height: 23px!important;width: 110px; display:inline-flex;" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'To'"></asp:TextBox>
                            <asp:LinkButton ID="btnDate" runat="server" Style="margin: 0px 0px 10px 10px; padding: 1px 3px 22px 3px; width: 30px; height: 0px;" CssClass="btn btn-primary form-control" OnClick="btnDate_Click">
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
            </thead>
        </table>
        <asp:Repeater ID="rptB2CHistory" runat="server" onitemdatabound="rptB2CHistory_ItemDataBound">
            <HeaderTemplate>
                <table class="table">
			<thead class="thead">
				<tr class="tbody">
                            <th>
                                <asp:Label ID="lblRow" Text="S/N" runat="server" />
                            </th>
                            <%if (dis_Hide == "0")
                            { %>
                            <th id="HcustomerNo" runat="server">
                                <asp:Label ID="lblCustomerNo" Text="Number" runat="server" />
                            </th>
                            <th id="HcustomerName" runat="server">
                                <asp:Label ID="lblCustomerName" Text="Name" runat="server" />
                            </th>
                            <%} %>
                            <th>
                                <asp:Label ID="lblPackageName" Text="Package" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblSubCategory" Text="Category" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblsubStartDate" Text="Start Date" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblsubEndDate" Text="Expiration Date" runat="server" />
                            </th>
                        </tr>
                    </thead>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td>
                        <asp:Label ID="lblRowNo" Text='<%# Eval("RowNumber") %>' runat="server" />
                    </td>
                    <%if(dis_Hide   ==  "0"){ %>
                    <td>
                        <asp:Label ID="lblCustNo" Text='<%# Eval("CustomerID") %>' runat="server" />
                    </td>
                    <td>
                        <asp:Label ID="lblcustName" Text='<%# Eval("CustomerName") %>' runat="server" />
                    </td>
                    <%} %>
                    <td>
                        <asp:Label ID="lblPackageName" Text='<%# Eval("packageName") %>' runat="server" />
                    </td>
                    <td>
                        <asp:Label ID="lblsubCategory" Text='<%# Eval("SubscriptionCategory") %>' runat="server" />
                    </td>
                    <td>
                        <asp:Label ID="lblsubStart" Text='<%#String.Format("{0:yyyy/MM/dd}", Eval("Subscription_start_timestamp")) %>' runat="server" />
                    </td>
                    <td>
                        <asp:Label ID="lblsubEnd" Text='<%#String.Format("{0:yyyy/MM/dd}", Eval("Subscription_end_timestamp")) %>' runat="server" />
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
<asp:Content ID="Content6" ContentPlaceHolderID="Scripts" runat="Server">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.2.61/jspdf.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.1.1/jspdf.umd.min.js"></script>
    <script src="assets/scripts/html2canvas.js"></script>
    <script>
        $(document).ready(function () {
            $("#btnPDF").click(function (event) {
                event.preventDefault();

                html2canvas(document.querySelector(".subscriptionHistory")).then(function (canvas) {
                    var base64image = canvas.toDataURL("image/png");

                    var pdf = new jsPDF(), border = 10, width = 210 - border * 2;
                    var useHeight = canvas.height * width;
                    useHeight = useHeight / canvas.width;
                    var options = {
                        pagesplit: true, // render all pages
                        //
                        background: '#FFFFFF',
                        width: 1000
                    };

                    //var pdf = new jsPDF('p', 'pt', 'a4');
                    pdf.addImage(base64image, 'JPEG',
                                  border, border, width, useHeight);
                    pdf.save('subscriptionHistory.pdf');
                });
            });
        });
    </script>
</asp:Content>

