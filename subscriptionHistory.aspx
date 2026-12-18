<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="subscriptionHistory.aspx.cs" Inherits="subscriptionHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Subscription History</li>
    </ol>
    <h6 class="font-weight-bolder mb-0">Subscription History</h6>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" runat="Server">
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
                                <span class="mb-2 text-md">Customer ID: <span class="text-dark font-weight-bold text-md"><asp:Label ID="lblCustID" runat="server" Text=""></asp:Label></span></span>
                                <span class="mb-2 text-md">Customer Name: <span class="text-dark font-weight-bold text-md text-uppercase"><asp:Label ID="lblCustName" runat="server" Text=""></asp:Label></span></span>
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
                        <h6 class="text-white text-capitalize ps-3">Subscription History</h6>
                    </div>
                </div>
                <div class="card-body px-0 pb-2">
                    <div class="table-responsive p-0">
                        <table class="table table-striped table-hover">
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
                                                 <asp:Button ID="btnPDF" ToolTip="Export table to PDF" Style="" CssClass="btn gradientBlue shadow-dark btn-sm text-white" runat="server" Text="Export" />
                                              </div>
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
                        <asp:Repeater ID="rptB2CHistory" runat="server" OnItemDataBound="rptB2CHistory_ItemDataBound">
                            <HeaderTemplate>
                                <table class="table align-items-center mb-0">
                                    <thead>
                                        <tr>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblRow" Text="S/N" runat="server" />
                                            </th>
                                            <%if (dis_Hide == "0")
                                                { %>
                                            <th id="HcustomerNo" runat="server" class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblCustomerNo" Text="Number" runat="server" />
                                            </th>
                                            <th id="HcustomerName" runat="server" class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblCustomerName" Text="Name" runat="server" />
                                            </th>
                                            
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblPackageName" Text="Package" runat="server" />
                                            </th>
                                            <%} %>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblSubCategory" Text="Category" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblsubStartDate" Text="Start Date" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblsubEndDate" Text="Expiration Date" runat="server" />
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr>
                                    <td class="text-center">
                                        <asp:Label ID="lblRowNo" Text='<%# Eval("RowNumber") %>' runat="server" />
                                    </td>
                                    <%if (dis_Hide == "0")
                                        { %>
                                    <td class="text-center">
                                        <asp:Label ID="lblCustNo" Text='<%# Eval("CustomerID") %>' runat="server" />
                                    </td>
                                    <td class="text-center">
                                        <asp:Label ID="lblcustName" Text='<%# Eval("CustomerName") %>' runat="server" />
                                    </td>
                                    
                                    <td class="text-center">
                                        <asp:Label ID="lblPackageName" Text='<%# Eval("packageName") %>' runat="server" />
                                    </td>
                                    <%} %>
                                    <td class="text-center">
                                        <asp:Label ID="lblsubCategory" Text='<%# Eval("SubscriptionCategory") %>' runat="server" />
                                    </td>
                                    <td class="text-center">
                                        <asp:Label ID="lblsubStart" Text='<%#String.Format("{0:yyyy/MM/dd}", Eval("Subscription_start_timestamp")) %>' runat="server" />
                                    </td>
                                    <td class="text-center">
                                        <asp:Label ID="lblsubEnd" Text='<%#String.Format("{0:yyyy/MM/dd}", Eval("Subscription_end_timestamp")) %>' runat="server" />
                                    </td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate>
                                </table>
                            </FooterTemplate>
                        </asp:Repeater>
                        <br />
                        <div id="dvNoRecords" runat="server" visible="false" style="padding: 20px 20px; text-align: center; color: Red;">
                            No records available.
                        </div>
                        <div style="margin-left: 30px;">
                        <asp:Repeater ID="rptPager" runat="server">
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkPage" ToolTip="Pagination" runat="server" Text='<%#Eval("Text") %>' CommandArgument='<%# Eval("Value") %>'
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

