<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage_old.master" AutoEventWireup="true" CodeFile="Users_old.aspx.cs" Inherits="Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
        <link href="assets/homeSource/style13.css" rel="stylesheet"/>

    <style>
        .page_enabled, .page_disabled {
            display: inline-block;
            height: 20px;
            min-width: 20px;
            line-height: 20px;
            text-align: center;
            text-decoration: none;
            border: 1px solid #ccc;
        }

        .page_enabled {
            background-color: #eee;
            color: #000;
        }

        .page_disabled {
            background-color: #6C6C6C;
            color: #fff !important;
        }
        
        .customerHistory{
            margin-left: 0px !important;
        }

         .paging {
            color: black;
            float: left;
            text-decoration: none;
            font-size: 10px;
        }

            .paging a:hover:not(.active) {
                background-color: #ddd;
            }

            .paging .aspNetDisabled {
                background-color: cornflowerblue !important;
                color: white;
            }

        /*.module{
            width:max-content !important;
        }*/
   
        .filters{
            padding-left: 0px;
            padding-right: 5px;
        }
    </style>
    <script type="text/javascript">
        function ShowPopup() {
            $("#btnShowPopup").click();
        }

        function ShowHistoryPopup() {
            $("#btnShowModal").click();
        }
    </script>
</asp:Content>
<asp:Content ID="Content6" ContentPlaceHolderID="dashboard" runat="server">
    <!---Start Modal for edit user--->
    <!-- Button trigger modal -->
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
<asp:Content ID="Content3" ContentPlaceHolderID="ModuleTitle" runat="Server">
    <div class="module-head">
        <h3>User's List</h3>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <input type="hidden" value="1" id="hiddenState" runat="server" />
    <input type="hidden" value="" id="hiddenFilter" runat="server" />
    <h6 class="widget-menu hide">&nbsp; 	&nbsp;   <b>
        <asp:Label ID="lblCurrentTable" runat="server" Text=""></asp:Label>
    </b>&nbsp; 	&nbsp;
    </h6>
    <div class="widget-main no-padding table-responsive">
        <%--<table class="table table-bordered">
            <thead>
                <tr>
                    <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Page Size:</p>
                            <asp:DropDownList ID="ddlPageSize" ToolTip="Change maximum page size" runat="server" Style="padding: 0px; height: 25px!important; display: inline; width: 50px;" CausesValidation="false" OnSelectedIndexChanged="PageSize_Changed" AutoPostBack="true">

                                <asp:ListItem Selected="True" Text="10" Value="10" />
                                <asp:ListItem Text="20" Value="20" />
                                <asp:ListItem Text="50" Value="50" />
                                <asp:ListItem Text="100" Value="100" />
                            </asp:DropDownList>
                        </div>
                    </td>
                    <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Export:</p>
                            <asp:Button ID="btnPDF" ToolTip="Export table to PDF" Style="font-size: small;" CssClass="btn btn-danger" runat="server" Text="PDF" />
                        </div>
                    </td>
                    <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Search: </p>
                            <asp:TextBox Style="height: 25px; font-size: 12px!important; width: 145px;" ID="txtSearch" runat="server"></asp:TextBox>
                            <%--<button runat="server" ID="btnSearch" onclick="btnSearch_Click"><i class="fa fa-search"></i></button>--%>
                            <%--<asp:Button ID="btnSearch" runat="server" Text="Button" OnClick="btnSearch_Click1" />==
                            <asp:LinkButton ID="btnSearch" ToolTip="Click to filter by search" runat="server" Style="margin-top: 0px; width: 30px; float: right; height: 0px;padding: 6px 5px 26px 5px; margin-left: 10px;" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click1">
                                                <i class="menu-icon icon-search" aria-hidden="true"></i></asp:LinkButton>
                        </div>
                    </td>
                    <td>
                        <div class="paging" style="display: inline;">
                            <p style="font-size: small; display: inline;">Date Range: </p>
                            <asp:TextBox ID="txtDateFrom" Style="padding: 0px; width: 100px; height: 25px; font-size: 12px!important; line-height: 23px!important" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'From'"></asp:TextBox>
                            <p style="display: inline">- </p>
                            <asp:TextBox ID="txtDateTo" Style="padding: 0px; height: 25px; width: 100px; font-size: 12px!important; line-height: 23px!important" type="date" CssClass="date" runat="server" ToolTip="Select A Date Range 'To'"></asp:TextBox>
                            <asp:LinkButton ID="btnDate" ToolTip="Click to filter by date" runat="server" Style="margin-top: 0px; padding: 4px 3px 22px 3px; width: 30px; float: right; height: 0px;" CssClass="btn btn-primary form-control" OnClick="btnDate_Click">
                                                <i class="menu-icon icon-calendar"></i></asp:LinkButton>
                        </div>
                    </td>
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
                            <asp:LinkButton ID="btnSearch" runat="server" Style="width: 30px; height: 0px; padding: 1px 3px 26px 3px;" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click1">
                            <i class="menu-icon icon-search" style="padding-top: 2px;" aria-hidden="true"></i></asp:LinkButton>
                        </div>
                    </td>
                    <td style="width:100%;display: inline-flex;padding-right: 0px;padding-left: 0px;" class="filters">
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
        
        <asp:Repeater ID="rptReports" runat="server" OnItemCommand="rptReports_ItemCommand" OnItemDataBound="rptReports_ItemDataBound">
            <HeaderTemplate>
                <table class="table">
			<thead class="thead">
				<tr class="tbody">
                            <th data-html2canvas-ignore="true">
                                <asp:Label ID="lblCheck" runat="server" Text="Check"></asp:Label>
                            </th>
                            <th>
                                <asp:Label ID="lblId" Text="Id" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblName" Text="Name" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblEmail" Text="Email" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblContact" Text="Contact" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblDate" Text="Date" runat="server" />
                            </th>
                            <th>
                                <asp:Label ID="lblStatus" Text="Status" runat="server" />
                            </th>
                            <th data-html2canvas-ignore="true">
                                <asp:Label ID="lblAction" Text="Action" runat="server" />
                            </th>
                        </tr>
                    </thead>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td data-html2canvas-ignore="true">
                        <asp:CheckBox ID="chkDelete" runat="server" />
                    </td>
                    <td style="cursor: pointer">
                        <asp:Label ID="lblId" Visible="false" Text='<%#DataBinder.Eval(Container.DataItem, "ID")%>' runat="server" />
                        <asp:LinkButton ID="lblrowNo" CommandName="View" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID")%>' Text='<%#DataBinder.Eval(Container.DataItem, "RowNumber")%>' runat="server"></asp:LinkButton>
                    </td>
                    <td>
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
                    <td>
                        <asp:Label ID="lblEmail" Text='<%#DataBinder.Eval(Container.DataItem, "Email") %>' runat="server" />
                        <%--                                        <asp:TextBox ID="txtMail" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "Email")%>' Visible="false"></asp:TextBox>--%>
                    </td>
                    <td>
                        <asp:Label ID="lblContact" Text='<%#DataBinder.Eval(Container.DataItem, "Contact") %>' runat="server" />
                        <%--                                        <asp:TextBox ID="txtContact" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "Contact")%>' Visible="false"></asp:TextBox>--%>
                    </td>
                    <td>
                        <asp:Label ID="lblDate" Text='<%#String.Format("{0:yyyy/MM/dd}",DataBinder.Eval(Container.DataItem, "DateCreated")) %>' runat="server" />
                        <%--                                        <asp:TextBox ID="txtDate" runat="server" ReadOnly="true" Text='<%#DataBinder.Eval(Container.DataItem, "DateCreated")%>' Visible="false"></asp:TextBox>--%>
                    </td>
                    <td>
                        <asp:Label ID="lblStatus" runat="server" Text='<%#DataBinder.Eval(Container.DataItem, "Status") %>'></asp:Label>
                        <%--                                        <asp:DropDownList ID="ddlStatus" runat="server" Visible="false"></asp:DropDownList>--%>
                    </td>
                    <td data-html2canvas-ignore="true" style="display: inline-flex">
                        <asp:LinkButton ID="lnkEdit" ToolTip="Click to view and edit full user details" CssClass="btn btn-primary" Style="margin-right: 5px;" runat="server" CommandName="edit" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'><i class="icon-edit"></i></asp:LinkButton>
                        <%--  <asp:LinkButton ID="lnkHistory" runat="server" CommandName="View" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'> | History | </asp:LinkButton>--%>
                        <asp:LinkButton Visible="false" ID="lnkUpdate" runat="server" CommandName="update" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'>Update</asp:LinkButton>
                        <asp:LinkButton Visible="false" ID="lnkCancel" runat="server" CommandName="cancel" CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'>Cancel</asp:LinkButton>
                        <asp:LinkButton ID="lnkDelete" ToolTip="Click to deactivate user's account" CssClass="btn btn-danger" runat="server" CommandName="delete" OnClientClick='javascript:return confirm("Are you sure you want to DEACTIVATE user?")'
                            CommandArgument='<%# DataBinder.Eval(Container.DataItem, "ID") %>'><i class="icon-trash"></i></asp:LinkButton>
                   
                         </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>
        <br />
        <br />
        <br style="clear: both" />
        <div id="dvNoRecords" runat="server" visible="false" style="padding: 20px 20px; text-align: center; color: Red;">
            No records available.
        </div>
        <asp:Repeater ID="rptPager" runat="server">
            <ItemTemplate>
                <asp:LinkButton ToolTip="Pagination" ID="lnkPage" runat="server" Text='<%#Eval("Text") %>' CommandArgument='<%# Eval("Value") %>'
                    CssClass='<%# Convert.ToBoolean(Eval("Enabled")) ? "page_enabled" : "page_disabled" %> btn btn-primary btn-small'
                    OnClick="Page_Changed" OnClientClick='<%# !Convert.ToBoolean(Eval("Enabled")) ? "return false;" : "" %>'></asp:LinkButton>
            </ItemTemplate>
        </asp:Repeater>
        <asp:LinkButton ID="lnkDelSelected" ForeColor="white" ToolTip="Click to deactivate multiple user's account" class="btn btn-danger pull-right" runat="server" OnClick="LinkButton1_Click" OnClientClick='javascript:return confirm("Are you sure you want to delete?")'>Deactivate Selected</asp:LinkButton>

        <%--<asp:Button ID="btnEdit" Text="Edit" OnClick="OnEdit" runat="server" />--%>
    </div>

</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="Scripts" runat="Server">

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
        $(document).ready(function(){
            $("#btnPDF").click(function(event){
                event.preventDefault();
           
    
      
                html2canvas(document.querySelector("#Reports")).then(function (canvas) {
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
           pdf.save('users.pdf');
       });
            });
        });
    </script>
</asp:Content>
