<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage_old.master" AutoEventWireup="true" CodeFile="dashboard_old.aspx.cs" Inherits="dashboard_old" %>

<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link type="text/css" href="assets/css/dashboard.css" rel="stylesheet" />
    <link href="assets/homeSource/style11.css" rel="stylesheet"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ModuleTitle" runat="Server">
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="dashboard" runat="server">
    <div class="bs-example">
        <!-- Button HTML (to Trigger Modal) -->
        <%--<input type="button" class="btn btn-lg btn-primary launch-modal" value="Launch Demo Modal"/>--%>
        <div id="myModal" class="modal fade" role="dialog" style="margin-top: 100px !important;">
            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Notification</h4>
                </div>
                <div class="modal-body">
                    <p style="text-align: center; color: #333; font-size: large;">You have selected a &nbsp <span id="spSubcriptionType" runat="server" style="color: navy; font-size: x-large; font-weight: 700;"></span>&nbsp plan.</p>
                    <br />
                    <p style="text-align: center; color: #333; font-size: large;"><b style="color: red;">Note:</b>&nbsp&nbsp <a href="SubscriptionPage.aspx" style="color: navy; font-size: x-large; font-weight: 700;">Click Here</a>&nbsp&nbsp to complete the payment process.</p>
                    <%--     <p class="text-warning"><small style="color: black;">You have selected &nbsp <span class="text-info" style="font-size: large;" id="" runat="server"></span>&nbsp Plan</small></p>--%>
                    <%--      <p><small><strong>Note:</strong> Kindly <a href="SubscriptionPage.aspx" class="text-info" style="font-size: large;">Complete</a> the payment process to use the services. </small></p>--%>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    <!-- Start dashboard for Admin user-->
    <div class="btn-controls" runat="server" id="adminDashboard" visible="false">
        <div class="btn-box-row row-fluid dashboard-card__container">
            <div class="btn-box big dashboard-card">
                <i class=" icon-random"></i>
                <h4> Total Reports Generated</h4>
                <b>
                    <asp:Label ID="lblusersTotalReports" runat="server" Text=""></asp:Label></b>
            </div>

            <div onclick="location.href='Users.aspx';" style="cursor: pointer;" class="btn-box big dashboard-card" runat="server">
                <i class="icon-user"></i>
                <h4> Total Users</h4>
                <b>
                    <asp:Label ID="lblTotalUsers" runat="server" Text=""></asp:Label></b>
               
            </div>

            <div class="btn-box big dashboard-card" runat="server">
                <i class="icon-money"></i>
                <h4>Total Paid Subscribers</h4>
                <b>
                    <asp:Label ID="lblTotalPaidSubscribers" runat="server" Text=""></asp:Label></b>
              
            </div>
        </div>

       <%-- <div class="btn-box-row row-fluid dashboard-card__container">
            <div class="btn-box big dashboard-card">
                
            </div>
        </div>--%>
    </div>
    <!-- End dashboard for Admin user-->

    <div class="btn-controls" runat="server" id="userDashboard" visible="true">
        <div class="btn-box-row row-fluid dashboard-card__container">
            <div class="btn-box small dashboard-card main" >
               
                <i class=" icon-random"></i>
                 <h4>Total Report Generated</h4>
                <b >
                    <asp:Label ID="lblTotalreports" runat="server" Text=""></asp:Label></b>
               
            </div>
            <div>

            </div>

            <%--<div onclick="location.href='fraudAlert.aspx';" style="cursor: pointer;" class="btn-box small dashboard-card main" runat="server" visible="false" id="fraudCounter">
                <i class="icon-screenshot"></i>
                <h4>Fraud Alert Notification</h4>
                <b>
                    <asp:Label ID="lblfraudAlert" runat="server" Text=""></asp:Label></b>
                
            </div>

            <div class="btn-box small dashboard-card main" runat="server" visible="false" id="trackerCounter">
                <i class="icon-money"></i>
                <h4> i-Tracker</h4>
                <b>
                    <asp:Label ID="lblTracker" runat="server" Text=""></asp:Label></b>
                
            </div>--%>
        </div>

        <div class="btn-box-row row-fluid dashboard-card__container">
            <div class="btn-box small dashboard-card main">
                <i class="icon-certificate"></i>
                <h4>Account Type</h4>
                <b style="font-weight: bolder; font-size: 14px;">
                    <asp:Label ID="lblAcctType" runat="server" Text=""></asp:Label></b>
            </div>
            <div class="btn-box small dashboard-card main" style="margin-right: 0px; margin-left: 0px;">
                <i class="icon-suitcase"></i>
                <h4>Package Type</h4>
                <b style="font-weight: bolder; font-size: 14px;">
                    <asp:Label ID="lblPackage" runat="server" Text=""></asp:Label></b>
                
            </div>
            <div class="btn-box small dashboard-card main" runat="server" visible="true" id="lastGenerated">
                <i class="icon-exchange"></i>
                <h4>Last Report Generation Date</h4>
                <b style="font-weight: bolder; font-size: 11px;">
                    <asp:Label ID="lbllastNotified" runat="server" Text=""></asp:Label></b>
                
            </div>
        </div>

        <div class="btn-box-row row-fluid dashboard-card__container">
            <div class="btn-box small dashboard-card main">
                <i class="icon-filter"></i>
                <h4>Usage Volume</h4>
                <b style="font-weight: bolder;">
                    <asp:Label ID="lblrecordCount" runat="server" Text=""></asp:Label>&nbsp;/&nbsp;<asp:Label ID="lblSubscriptionVolume" runat="server" Text="20"></asp:Label>
                    <span class=" small muted pull-right">
                        <asp:Label ID="lblVolumePercentage" runat="server" Text=""></asp:Label>
                    </span></b>
                <div class="progress tight" runat="server" id="progBar" style="margin-bottom: 0px;">
                    <div class="bar" id="progressBar" runat="server">
                        <%--style="width: 78%;"--%>
                    </div>
                </div>
                
            </div>
            <div class="btn-box small dashboard-card main" style="margin-right: 0px; margin-left: 0px;">
                <i class="icon-calendar"></i>
                <h4>Subscription Start Date</h4>
                <b style="font-weight: bolder;">
                    <asp:Label ID="lblsubscriptionDate" runat="server" Text=""></asp:Label></b>
                
            </div>
            <div class="btn-box small dashboard-card main" runat="server" visible="true" id="Div1">
                <i class="icon-calendar"></i>
                <h4>Subsctription End Date</h4>
                <b style="font-weight: bolder;">
                    <asp:Label ID="lblexpirationDate" runat="server" Text=""></asp:Label></b>
                
            </div>
        </div>
        <%--<div class="row-fluid">
                    <div class="span12">
                        <a href="#" class="btn-box small span4"><i class="icon-suitcase"></i><b>Total Reports</b>
                        </a><a href="#" class="btn-box small span4"><i class="icon-file"></i><b>Reports Consumed</b>
                        </a><a href="#" class="btn-box small span4"><i class="icon-sort-down"></i><b>Subscription Usage</b> </a>
                    </div>
                </div>--%>
    </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server" Visible="false">
    <asp:Repeater ID="reportPreview" runat="server">
        <HeaderTemplate>
            <b style="font-size: 14px;">Report History</b>
            <br />
            <br />
            <table class="table">
			<thead class="thead">
				<tr class="tbody">
                        <th >
                            <asp:Label ID="lblRowNo" Text="S/N" runat="server" />
                        </th>
                        <%if (dis_Hide == "0")
                        { %>
                        <th id="HcustomerNo" runat="server">
                            <asp:Label ID="lblCustomerName" Text="Name" runat="server" />
                        </th>
                        <%} %>
                        <th>
                            <asp:Label ID="lblenquiryType" Text="Type" runat="server" />
                        </th>
                        <th>
                            <asp:Label ID="lblenquiryProduct" Text="Product" runat="server" />
                        </th>
                        <th>
                            <asp:Label ID="lblenquiryDate" Text="Date" runat="server" />
                        </th>
                        <th>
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
                <%if (dis_Hide == "0")
                    { %>
                <td>
                    <asp:Label ID="lblName" Text='<%# Eval("userName") %>' runat="server" />
                </td>
                <%} %>
                <td>
                    <asp:Label ID="lbleType" Text='<%# Eval("enquiryType") %>' runat="server" />
                </td>
                <td>
                    <asp:Label ID="lbleProduct" Text='<%# Eval("enquiryProduct") %>' runat="server" />
                </td>
                <td>
                    <asp:Label ID="lbleDate" Text='<%# Eval("enquiryDate") %>' runat="server" />
                </td>
                <td>
                    <a href="Reporting.aspx?id=<%#DataBinder.Eval(Container.DataItem, "ConsumerEnquiryResultID")%>&amp;Value=history" data-ref='<%#DataBinder.Eval(Container.DataItem, "ConsumerEnquiryResultID") %>' title="Click Icon To View This Recent Enquiry Report" style="background-color: #f76c19; color: #ffffff" name="HistoryID" id="viewHistory" class="btn viewRecord">View
                    </a>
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
    <div class="viewMore pull-right btn btn-primary" id="viewMoreBtn" runat="server" style="margin-top: 20px;">
        <a style="color: #ffffff; text-decoration: none;" href="reportHistory.aspx">View More...</a>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="Scripts" runat="Server">
    <%--    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css"/>--%>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    <script type="text/javascript">
        function successMe() {
            $(window).load(function () {
                $('#myModal').modal({
                    backdrop: 'static'
                });
            });
        }
    </script>
</asp:Content>

