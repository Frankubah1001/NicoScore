<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Users.aspx.cs" Inherits="Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script type="text/javascript">
        function ShowPopup() {
            $("#btnShowPopup").click();
        }
        function ShowHistoryPopup() {
            $("#btnShowModal").click();
        }
    </script>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="modal" Runat="Server">
     <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
 <button type="button" style="display: none;" id="btnShowPopup" class="btn btn-primary btn-lg"
        data-toggle="modal" data-target="#myModal">
        Launch demo modal
    </button>

    <!--Edit Modal -->
    <div class="modal fade" style="display: none;" id="myModal">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLongTitle">User's Information</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body" style="display:flex;">
                    <div class="form-row BName" id="business" runat="server">
                        <div class="form-group col-md-12">
                            <label for="BName">BusinessName</label>
                            <asp:TextBox ID="txtBName" runat="server"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-row" id="personal" runat="server">
                        <div class="form-group col-md-4">
                            <label for="FName">FirstName</label>
                            <asp:TextBox ID="nrdID" runat="server" Visible="false" CssClass="hide"></asp:TextBox>
                            <asp:TextBox ID="txtFName" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group col-md-4">
                            <label for="Mname">MiddleName</label>
                            <asp:TextBox ID="txtMname" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group col-md-4">
                            <label for="Lname">LastName</label>
                            <asp:TextBox ID="txtLname" runat="server"></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group col-md-4">
                            <label for="email">Email</label>
                            <asp:TextBox ID="txtMail" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group col-md-4">
                            <label for="contact">Contact</label>
                            <asp:TextBox ID="txtContact" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group col-md-4">
                            <label for="date">Date Created</label>
                            <asp:TextBox ID="txtDate" runat="server" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group col-md-4">
                            <label for="channel">Subscription ID</label>
                            <asp:TextBox ID="txtSubID" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group col-md-4">
                            <label for="SubDate">Date Of Subscription</label>
                            <asp:TextBox ID="txtSubDate" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group col-md-4">
                            <label for="Exp">Date of Expiration</label>
                            <asp:TextBox ID="txtExpDate" runat="server"></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label class="col-sm-5 col-form-label" for="acctStatus">Account Status</label>
                            <div class="col-sm-7">
                                <asp:DropDownList ID="ddlStatus" runat="server">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="form-group col-md-6">
                            <label class="col-sm-5 col-form-label" for="userRole">User Role</label>
                            <div class="col-sm-7">
                                <asp:DropDownList ID="ddlRole" runat="server">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="form-group col-md-6">
                            <label class="col-sm-5 col-form-label" for="subCate">Subscription Category</label>
                            <div class="col-sm-7">
                                <asp:DropDownList ID="ddlSubCategory" runat="server">
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label class="col-sm-5 col-form-label" for="paid">Payment</label>
                            <div class="col-sm-7">
                                <asp:DropDownList ID="ddlPaid" runat="server">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="form-group col-md-6">
                            <label for="acctType" class="col-sm-5 col-form-label">Account Type</label>
                            <div class="col-sm-7">
                                <asp:DropDownList ID="ddlAcctT" runat="server">
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" data-dismiss="modal">Close</button>
                    <asp:Button ID="btnUpdate" CssClass="btn btn-primary" runat="server" OnClick="btnUpdate_Click" Text="Update" />
                </div>
            </div>
        </div>
    </div>
    <!---History Modal---->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="breadcrumb" Runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">User List</li>
    </ol>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="body" Runat="Server">
        <input type="hidden" value="1" id="hiddenState" runat="server" />
    <input type="hidden" value="" id="hiddenFilter" runat="server" />
    <div class="row">
        <div class="col-12">
            <div class="card my-4">
                <div class="card-header p-0 position-relative mt-n4 mx-3 z-index-2">
                    <div class="bg-gradient-warning shadow-dark border-radius-lg pt-4 pb-3">
                        <h6 class="widget-menu text-white text-capitalize ps-3 hide"><asp:Label ID="lblCurrentTable" runat="server" Text=""></asp:Label></h6>
                    </div>
                </div>
                <div class="card-body px-0 pb-2">
                    <div class="table-responsive p-0">
                        <!-- Start Filters -->
                        <table class="table">
                            <thead>
                                <tr>
                                     <td>
                                        <div class="container">
                                          <div class="row">
                                            <div class="col" style="margin-top: 10px;">
                                              <p style="display: inline-flex; margin: 0px 0px 1px 8px;" class="text-sm">PageSize:</p>
                                            <asp:DropDownList ID="ddlPageSize" runat="server" Style="padding: 0px; margin-left: 7px; height: 25px!important; display: inline-flex; width: 50px;" CausesValidation="false" OnSelectedIndexChanged="PageSize_Changed" AutoPostBack="true">
                                                <asp:ListItem Selected="True" Text="10" Value="10" />
                                                <asp:ListItem Text="20" Value="20" />
                                                <asp:ListItem Text="50" Value="50" />
                                                <asp:ListItem Text="100" Value="100" />
                                            </asp:DropDownList>
                                            </div>
                                            <div class="col" style="margin-top: 8px;">
                                            <asp:Button ID="btnPDF" ToolTip="Export table to PDF" Style="font-size: small;" CssClass="btn gradientBlue shadow-dark btn-sm text-white" runat="server" Text="Export" />
                                            </div>
                                            <div class="col">
                                               <span class="text-sm" display: inline; margin-right: 0px;">Date: </span>
                                            <asp:TextBox ID="txtDateFrom" Style="padding: 0px; height: 25px; width: 110px; font-size: 12px!important; line-height: 23px!important" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'From'"></asp:TextBox>
                                            <p style="display: inline-flex">&nbsp-&nbsp</p>
                                            <asp:TextBox ID="txtDateTo" Style="padding: 0px; height: 25px; font-size: 12px!important; line-height: 23px!important; width: 110px; display: inline-flex;" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'To'"></asp:TextBox>
                                            <asp:LinkButton ID="btnDate" runat="server" Style="margin: 9px 0px 10px 9px; padding: 4px 3px 22px 3px; width: 100px; height: 27px;" CssClass="btn gradientBlue shadow-dark btn-sm text-white" OnClick="btnDate_Click">
                                            Search</asp:LinkButton>
                                            </div>
                                          </div>
                                        </div>
                                    </td>
                                </tr>
                            </thead>
                        </table>
                        <!-- End Filters --->
                        <!-- Start Users Table -->
                        <asp:Repeater ID="rptReports" runat="server" OnItemCommand="rptReports_ItemCommand" OnItemDataBound="rptReports_ItemDataBound">
                            <HeaderTemplate>
                                <table class="table align-items-center mb-0">
                                    <thead class="thead">
                                        <tr class="tbody">
                                            <th data-html2canvas-ignore="true" class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblCheck" runat="server" Text="Check"></asp:Label>
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblId" Text="Id" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblName" Text="Name" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblEmail" Text="Email" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblContact" Text="Contact" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblDate" Text="Date" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblStatus" Text="Status" runat="server" />
                                            </th>
                                            <th data-html2canvas-ignore="true" class="text-uppercase text-secondary font-weight-bolder text-center">
                                                <asp:Label ID="lblAction" Text="Action" runat="server" />
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr>
                                    <td data-html2canvas-ignore="true" class="text-center">
                                        <asp:CheckBox ID="chkDelete" runat="server" />
                                    </td>
                                    <td style="cursor: pointer" class="text-center">
                                        <asp:Label ID="lblId" Visible="false" Text='<%#DataBinder.Eval(Container.DataItem, "ID")%>' runat="server" />
                                        <asp:LinkButton ID="lblrowNo" CommandName="View" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID")%>' Text='<%#DataBinder.Eval(Container.DataItem, "RowNumber")%>' runat="server"></asp:LinkButton>
                                    </td>
                                    <td class="text-center">
                                        <a href="reportHistory.aspx?id=<%#DataBinder.Eval(Container.DataItem, "ID")%>">
                                            <%-- <%#DataBinder.Eval(Container.DataItem, "FirstName") +" "+ DataBinder.Eval(Container.DataItem, "MiddleName") + " " + DataBinder.Eval(Container.DataItem, "LastName" ) %>--%>
                                            <asp:Label ID="CustomerName" Text='<%#DataBinder.Eval(Container.DataItem, "CustomerName") %>' runat="server" />
                                        </a>
                                        <%--                                        <asp:TextBox ID="txtMail" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "Email")%>' Visible="false"></asp:TextBox>--%>
                                    </td>

                                    <%--   <td>
                                        <asp:Label ID="lblMname" Text='<%#DataBinder.Eval(Container.DataItem, "MiddleName")%>' runat="server" />
          
                                    </td>
                                    <td>
                                        <asp:Label ID="lblLname" Text='<%#DataBinder.Eval(Container.DataItem, "LastName" )%>' runat="server" />
                                    </td>--%>
                                    <td class="text-center">
                                        <asp:Label ID="lblEmail" Text='<%#DataBinder.Eval(Container.DataItem, "Email") %>' runat="server" />
                                        <%--                                        <asp:TextBox ID="txtMail" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "Email")%>' Visible="false"></asp:TextBox>--%>
                                    </td>
                                    <td class="text-center">
                                        <asp:Label ID="lblContact" Text='<%#DataBinder.Eval(Container.DataItem, "Contact") %>' runat="server" />
                                        <%--                                        <asp:TextBox ID="txtContact" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "Contact")%>' Visible="false"></asp:TextBox>--%>
                                    </td>
                                    <td class="text-center">
                                        <asp:Label ID="lblDate" Text='<%#String.Format("{0:yyyy/MM/dd}",DataBinder.Eval(Container.DataItem, "DateCreated")) %>' runat="server" />
                                        <%--                                        <asp:TextBox ID="txtDate" runat="server" ReadOnly="true" Text='<%#DataBinder.Eval(Container.DataItem, "DateCreated")%>' Visible="false"></asp:TextBox>--%>
                                    </td>
                                    <td class="text-center">
                                        <asp:Label ID="lblStatus" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "Status") %>'></asp:Label>
                                        <%--                                        <asp:DropDownList ID="ddlStatus" runat="server" Visible="false"></asp:DropDownList>--%>
                                    </td>
                                    <td data-html2canvas-ignore="true" style="display: inline-flex" class="text-center">
                                        <asp:LinkButton ID="lnkEdit" ToolTip="Click to view and edit full user details" CssClass="btn btn-primary btn-sm text-white" Style="margin-right: 5px;" runat="server" CommandName="edit" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'>Edit</asp:LinkButton>
                                        <%--  <asp:LinkButton ID="lnkHistory" runat="server" CommandName="View" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'> | History | </asp:LinkButton>--%>
                                        <asp:LinkButton Visible="false" ID="lnkUpdate" runat="server" CommandName="update" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'>Update</asp:LinkButton>
                                        <asp:LinkButton Visible="false" ID="lnkCancel" runat="server" CommandName="cancel" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'>Cancel</asp:LinkButton>
                                        <asp:LinkButton ID="lnkDelete" ToolTip="Click to deactivate user's account" CssClass="btn btn-danger btn-sm" runat="server" CommandName="delete" OnClientClick='javascript:return confirm("Are you sure you want to DEACTIVATE user?")'
                                            CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'>Delete</asp:LinkButton>

                                    </td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate>
                                </table>
                            </FooterTemplate>
                        </asp:Repeater>
        <br />
        <br />
        <div id="dvNoRecords" runat="server" visible="false" style="padding: 20px 20px; text-align: center; color: Red;">
            No records available.
        </div>
                        <div style="margin-left:70px; margin-right:50px;">
        <asp:Repeater ID="rptPager" runat="server">
            <ItemTemplate>
                <asp:LinkButton ToolTip="Pagination" ID="lnkPage" runat="server" Text='<%#Eval("Text") %>' CommandArgument='<%# Eval("Value") %>'
                    CssClass='<%# Convert.ToBoolean(Eval("Enabled")) ? "page_enabled" : "page_disabled" %> btn btn-primary btn-sm'
                    OnClick="Page_Changed" OnClientClick='<%# !Convert.ToBoolean(Eval("Enabled")) ? "return false;" : "" %>'></asp:LinkButton>
            </ItemTemplate>
        </asp:Repeater>
                            
        <asp:LinkButton ID="lnkDelSelected" ForeColor="white" ToolTip="Click to deactivate multiple user's account" class="btn btn-danger btn-sm float-end" runat="server" OnClick="LinkButton1_Click" OnClientClick='javascript:return confirm("Are you sure you want to delete?")'>Deactivate Selected</asp:LinkButton>
    </div>
        <!-- End Users Table --->
                    </div>
                </div>
                <div class="card-footer">
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="scripts" Runat="Server">
    <script type="text/javascript">
        $(function () {
            $("[id*=Reports] td").click(function () {
                var row = $(this).parent();
                $("[id*=Reports] tr").each(function () {
                    if ($(this)[0] != row[0]) {
                        $("td", this).removeClass("selected_row");
                    }
                });
                $("td", row).each(function () {
                    if (!$(this).hasClass("selected_row")) {
                        $(this).addClass("selected_row");
                    } else {
                        $(this).removeClass("selected_row");
                    }
                });
                $('[id*=hfId]').val($(this).closest('tr').find('[id*=lblId]')[0].innerHTML);
                return false;
            });
        });
    </script>
      <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.2.61/jspdf.min.js"></script>
     <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.1.1/jspdf.umd.min.js"></script>
        <script src="assets/scripts/html2canvas.js"></script>
    <script>
        $(document).ready(function () {
            $("#btnPDF").click(function (event) {
                event.preventDefault();



                html2canvas(document.querySelector("#Reports")).then(function (canvas) {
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
                    pdf.save('users.pdf');
                });
            });
        });
    </script>
</asp:Content>

