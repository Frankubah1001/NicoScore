<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="paymentHistory.aspx.cs" Inherits="paymentHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .hide {
            display: none;
        }

        .invoice-head td {
            padding: 0 8px;
        }

        .container-pdf {
            padding-top: 30px;
        }

        .invoice-body {
            background-color: transparent;
        }

        .invoice-thank {
            margin-top: 60px;
            padding: 5px;
        }

        address {
            margin-top: 15px;
        }
        .row-pdf {
            margin-top: 40px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" Runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Payment History</li>
    </ol>
    <h6 class="font-weight-bolder mb-0">Payment History</h6>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" Runat="Server">
    <div class="pdf-document hide" id="pdf-document-print">
        <div class="container container-pdf">
            <div class="row row-pdf">
                <div class="span4">
                    <img src="NICO_Assets/images/snapcheck-transparent.png" class="img-rounded logo">
                </div>
                <div class="span4 well">
                    <table class="invoice-head">
                        <tbody>
                            <tr>
                                <td class="pull-left"><strong>Record #</strong></td>
                                <td id="report-record-count"></td>
                            </tr>
                            <tr>
                                <td class="pull-left"><strong>File name</strong></td>
                                <td id="report-name"></td>
                            </tr>
                            <tr>
                                <td class="pull-left"><strong>Date Requested</strong></td>
                                <td id="report-request-date"></td>
                            </tr>

                        </tbody>
                    </table>
                </div>
            </div>
            <div class="row row-pdf">
                <div class="span8">
                </div>
            </div>
            <div class="row row-pdf">
                <div class="span8 invoice-body">
                    <table class="table table-bordered" id="report-pdf-table">
                       
                    </table>
                </div>
            </div>
            <div class="row row-pdf">
                <div class="span3">
                    <strong>Phone:</strong>+234 817 837 7643 / +234 909 114 1981
                </div>
                <div class="span3">
                    <strong>Email:</strong> <a href="mailto:info@firstcentralcreditbureau.com">info@firstcentralcreditbureau.com</a>
                </div>
                <div class="span3">
                    <strong>Website:</strong> <a href="https://firstcentralcreditbureau.com/">https://firstcentralcreditbureau.com/</a>
                </div>
            </div>
        </div>
    </div>
    <input type="hidden" value="" id="hiddenFilter" runat="server" />
    <div class="row" id="userTable" runat="server">
        <div class="col-12">
            <div class="card my-4">
                <div class="card-header p-0 position-relative mt-n4 mx-3 z-index-2">
                    <div class="bg-gradient-warning shadow-dark border-radius-lg pt-4 pb-3">
                        <h6 class="text-white text-capitalize ps-3">User Details</h6>
                    </div>
                </div>
                <div class="card-body px-0 pb-2">
                    <ul class="list-group">
                        <li class="list-group-item border-0 d-flex p-4 mb-2 bg-gray-100 border-radius-lg">
                            <div class="d-flex flex-column" style="margin-left: 20px;">
                                <span class="mb-2 text-md">Customer ID: <span class="text-dark text-md font-weight-bold">
                                    <asp:Label ID="lblCustID" runat="server" Text=""></asp:Label></span></span>
                                <span class="mb-2 text-md">Customer Name: <span class="text-dark text-md text-uppercase font-weight-bold">
                                    <asp:Label ID="lblCustName" runat="server" Text=""></asp:Label></span></span>
                            </div>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-12">
            <div class="card my-4">
                <div class="card-header p-0 position-relative mt-n4 mx-3 z-index-2">
                    <div class="bg-gradient-warning shadow-dark border-radius-lg pt-4 pb-3">
                        <h6 class="text-white text-capitalize ps-3">Payment History</h6>
                    </div>
                </div>
                <div class="card-body px-0 pb-2">
                    <div class="table-responsive p-0">
                        <table class="table">
                            <thead>
                                <tr>
                                    <td>
                                        <div class="container">
                                          <div class="row">
                                            <div class="col">
                                               <p class="text-sm text-dark" style="display: inline-flex; margin: 0px 0px 1px 8px;">PageSize:</p>
                                            <asp:DropDownList ID="ddlPageSize" runat="server" Style="padding: 0px; margin-left: 7px; height: 25px!important; display: inline-flex; width: 50px;" CausesValidation="false" OnSelectedIndexChanged="PageSize_Changed" AutoPostBack="true">
                                                <asp:ListItem Selected="True" Text="10" Value="10" />
                                                <asp:ListItem Text="20" Value="20" />
                                                <asp:ListItem Text="50" Value="50" />
                                                <asp:ListItem Text="100" Value="100" />
                                            </asp:DropDownList>
                                            </div>
                                              <div class="col">
                                                <div class="col" style="margin-top: 8px;">
                                                    <asp:Button ID="btnCSV_Loading" Style="font-size: small;" CssClass="btn btn-primary shadow-dark btn-sm text-white hide" Enabled="false" runat="server" Text="Exporting..." />
                                            <asp:Button ID="btnCSV" data-item="CSV" ToolTip="Export to CSV" Style="font-size: small;" CssClass="exportButton btn btn-primary shadow-dark btn-sm text-white" runat="server" Text="CSV" />
                                            <asp:Button ID="btnExcel_Loading" Style="font-size: small;" CssClass="exportButton btn btn-success shadow-dark btn-sm text-white hide" Enabled="false" runat="server" Text="Exporting..." />
                                            <asp:Button ID="btnExcel" data-item="Excel" ToolTip="Export to Excel" Style="font-size: small;" CssClass="exportButton btn btn-success shadow-dark btn-sm text-white" runat="server" Text="EXCEL" />
                                            <asp:Button ID="btnPDF_Loading"  Style="font-size: small;" CssClass="exportButton btn btn-danger shadow-dark btn-sm text-white hide" Enabled="false" runat="server" Text="Exporting..." />
                                            <asp:Button ID="btnPDF" data-item="PDF" ToolTip="Export to PDF" Style="font-size: small;" CssClass="exportButton btn btn-danger shadow-dark btn-sm text-white" runat="server" Text="PDF" />
                                                   <%-- OnClick="ExportCSV" OnClick="ExportExcel" OnClick="ExportPDF"--%>
                                                    </div>                                              </div>
                                            <div class="col">
                                            <span class="text-sm text-dark" style="display: inline; margin-right: 10px;">Date: </span>
                                            <asp:TextBox ID="txtDateFrom" Style="" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'From'"></asp:TextBox>
                                            <p style="display: inline-flex">&nbsp-&nbsp</p>
                                            <asp:TextBox ID="txtDateTo" Style="display: inline-flex;" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'To'"></asp:TextBox>
                                            <asp:LinkButton ID="btnDate" runat="server" Style="margin: 9px 0px 10px 9px; padding: 4px 3px 22px 3px; width: 100px; height: 27px;" CssClass="btn gradientBlue shadow-dark btn-sm text-white" OnClick="btnDate_Click">
                                            Search</asp:LinkButton>
                                            </div>
                                          </div>
                                        </div>
                                  
                                    </td>

                                </tr>
                            </thead>
                        </table>
                        <asp:Panel ID="Panel1" runat="server">
                        <table class="table align-items-center mb-0">
                            <thead>
                                <tr>
                                    <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lblRow" Text="S/N" runat="server" />
                                    </th>
                                    <%if (dis_Hide == "0")
                                        { %>
                                    <th id="HcustomerNo" runat="server" class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lblCustomerNo" Text="Cust. No" runat="server" />
                                    </th>
                                    <th id="HcustomerName" runat="server" class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lblCustomerName" Text="Name" runat="server" />
                                    </th>
                                    <%} %>
                                    <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lblamount" Text="Amount" runat="server" />
                                    </th>
                                    <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lblstatus" Text="Status" runat="server" />
                                    </th>
                                    <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lblsubType" Text="Type" runat="server" />
                                    </th>
                                    <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lbldate" Text="Date" runat="server" />
                                    </th>
                                    <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                        <asp:Label ID="lblAuth" Text="Authorization" runat="server" />
                                    </th>
                                </tr>
                            </thead>
                            <tbody id="paymentHistoryTable" runat="server">
                            </tbody>
                        </table>
                        </asp:Panel>
                        <div id="dvNoRecords" runat="server" visible="false" style="padding: 20px 20px; text-align: center; color: Red;">
                            No records available.
                        </div>
                        <div style="margin-left: 30px;">
                        <asp:Repeater ID="rptPager" runat="server">
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkPage" runat="server" Text='<%#Eval("Text") %>' CommandArgument='<%# Eval("Value") %>'
                                    CssClass='btn gradientBlue shadow-dark text-white' Enabled='<%# Eval("Enabled") %>' data-pageIndex='<%# Eval("Value") %>'
                                    OnClick="Page_Changed" OnClientClick='<%# !Convert.ToBoolean(Eval("Enabled")) ? "return false;" : "" %>'></asp:LinkButton>
                            </ItemTemplate>
                        </asp:Repeater>
                            </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="Server">
    <script src="assets/scripts/include.js"></script>
    <script src="assets/scripts/exportAJAX_payment.js"></script>
</asp:Content>

