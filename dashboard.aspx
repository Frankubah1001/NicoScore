<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="dashboard" %>
<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script>
        var initModal;
        function successMe() {
             initModal = 1;
            
        }
    </script>
    <style>
       

 .items {
	 width: 300px;
	 background: #fffffe;
	 box-shadow: 0 3px 6px rgba(0, 0, 0, 0.16), 0 3px 6px rgba(0, 0, 0, 0.23);
	 border-top: 10px solid #0b5aa2;
}
 .items-head p {
	 padding: 5px 20px;
	 margin: 10px;
	 color: navy;
	 font-weight: bold;
	 font-size: 20px;
}
 .items-head hr {
	 width: 20%;
	 margin: 0px 30px;
	 border: 1px solid #0b5aa2;
}
 .items-body {
	 padding: 10px;
	 margin: 10px;
	 display: grid;
	 grid-gap: 10px;
}
 .items-body-content {
	 padding: 10px;
	 padding-right: 0px;
	 display: grid;
	 grid-template-columns: 10fr 1fr;
	 font-size: 15px;
	 grid-gap: 10px;
	 border: 1px solid transparent;
	 cursor: pointer;
     font-family: 'Rubik', sans-serif;
     color:black;
}
 .items-body-content:hover {
	 border-radius: 15px;
	 border: 1px solid #0b5aa2;
}
 .items-body-content i {
	 align-self: center;
	 font-size: 15px;
	 color: #0b5aa2;
	 font-weight: bold;
	 animation: icon 1.5s infinite forwards;
}
 @keyframes icon {
	 0%, 100% {
		 transform: translate(0px);
	}
	 50% {
		 transform: translate(3px);
	}
}



 
    </style>
    <link href="//maxcdn.bootstrapcdn.com/font-awesome/4.2.0/css/font-awesome.min.css" rel="stylesheet">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Dashboard</li>
    </ol>
</asp:Content>
<asp:Content ID="content6" ContentPlaceHolderID="modal" runat="server">
    <!-- Button trigger modal -->
    <button type="button" class="btn btn-primary hide" style="display: none;" id="modalBtn" data-bs-toggle="modal" data-bs-target="#staticBackdrop">
        Launch static backdrop modal
    </button>

    <!-- Modal -->
    <div class="modal fade myModal" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="staticBackdropLabel">Notification</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p style="text-align: center; color: #333; font-size: large;">You have selected a &nbsp <span id="spSubcriptionType" runat="server" style="color: navy; font-size: x-large; font-weight: 700;"></span>&nbsp plan.</p>
                    <br />
                    <p style="text-align: center; color: #333; font-size: large;"><b style="color: red;">Note:</b>&nbsp&nbsp <a href="SubscriptionPage.aspx" style="color: navy; font-size: x-large; font-weight: 700;">Click Here</a>&nbsp&nbsp to complete the payment process.</p>

                    <div class="containe">
 
    <div class="items-head">
      <p>iCredit Guidelines</p>
      <hr>
    </div>
    
    <div class="items-body">
        
      <div class="items-body-content">

   
          <a href="SetupAccount.aspx"<span>

              
              Activate two factor authentication

          </span></a>
        <i class="fa fa-angle-right"></i> 
      </div>
      <div class="items-body-content">
        
          <a href="SubscriptionPage.aspx"<span>Subscribe to a plan</span></a>
        <i class="fa fa-angle-right"></i>
      </div>
        <div class="items-body-content">
        
            <a href="Reporting.aspx"<span>Generate Report</span></a>
        <i class="fa fa-angle-right"></i>
      </div>
     
    </div>
  
</div> 
                </div>
                                              
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" Runat="Server">
    <!-- Start dashboard for Admin user-->
    <div class="row" runat="server" id="adminDashboard" visible="false">
        <div class="col-xl-4 col-sm-6 mb-xl-0 mb-4" runat="server">
            <div class="card">
                <div class="card-header p-3 pt-2">
                    <div class="icon icon-lg icon-shape bg-gradient-dark shadow-dark text-center border-radius-xl mt-n4 position-absolute">
                        <i class="material-icons opacity-10">collections_bookmark</i>
                    </div>
                    <div class="text-end pt-1">
                        <p class="text-sm mb-0 text-capitalize">Total Reports Generated</p>
                    </div>
                </div>
                <hr class="dark horizontal my-0">
                <div class="card-footer p-3 text-right-end">
                     <h4 class="mb-0"><asp:Label ID="lblusersTotalReports" class="text-dark text-right text-lg font-weight-bolder" runat="server" Text=""></asp:Label></h4>
                   <%-- <p class="mb-0"><span class="text-success text-sm font-weight-bolder"></span></p>--%>
                </div>
            </div>
        </div>
        <div onclick="location.href='Users.aspx';" style="cursor: pointer;" class="col-xl-4 col-sm-6 mb-xl-0 mb-4" runat="server">
            <div class="card">
                <div class="card-header p-3 pt-2">
                    <div class="icon icon-lg icon-shape bg-gradient-primary shadow-primary text-center border-radius-xl mt-n4 position-absolute">
                        <i class="material-icons opacity-10">person</i>
                    </div>
                    <div class="text-end pt-1">
                        <p class="text-sm mb-0 text-capitalize">Total Users</p>
                    </div>
                </div>
                <hr class="dark horizontal my-0">
                <div class="card-footer p-3 text-right-end">
                   <%-- <p class="mb-0"><span class="text-success text-sm font-weight-bolder"></span></p>--%>
                    <h4 class="mb-0"><asp:Label ID="lblTotalUsers" class="text-dark text-right text-lg font-weight-bolder" runat="server" Text=""></asp:Label></h4>
                </div>
            </div>
        </div>
        <div class="col-xl-4 col-sm-6 mb-xl-0 mb-4" runat="server">
            <div class="card">
                <div class="card-header p-3 pt-2">
                    <div class="icon icon-lg icon-shape bg-gradient-success shadow-success text-center border-radius-xl mt-n4 position-absolute">
                        <i class="material-icons opacity-10">person</i>
                    </div>
                    <div class="text-end pt-1">
                        <p class="text-sm mb-0 text-capitalize">Total Paid Subscribers</p>
                    </div>
                </div>
                <hr class="dark horizontal my-0">
                <div class="card-footer p-3 text-right-end">
                   <%-- <p class="mb-0"><span class="text-danger text-sm font-weight-bolder"></span></p>--%>
                    <h4 class="mb-0"><asp:Label ID="lblTotalPaidSubscribers" class="text-dark text-right text-lg font-weight-bolder" runat="server" Text=""></asp:Label></h4>
                </div>
            </div>
        </div>
    </div>
    <!-- End dashboard for Admin user-->
    <div class="row" runat="server" id="userDashboard" visible="true">
        <div class="col-xl-3 col-sm-6 mb-xl-0 mb-4">
            <div class="card">
                <div class="card-header p-3 pt-2">
                    <div class="icon icon-lg icon-shape bg-gradient-dark shadow-dark text-center border-radius-xl mt-n4 position-absolute">
                        <i class="material-icons opacity-10">collections_bookmark</i>
                    </div>
                    <div class="text-end pt-1">
                        <p class="text-sm mb-0 text-capitalize">Total Report Generated</p>
                    </div>
                </div>
                <hr class="dark horizontal my-0">
                <div class="card-footer p-3 text-right-end">
                    <%--<p class="mb-0"><span class="text-success text-sm font-weight-bolder"></span></p>--%>
                    <h4 class="mb-0"><asp:Label ID="lblTotalreports" class="text-dark text-right text-lg font-weight-bolder" runat="server" Text=""></asp:Label></h4>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6 mb-xl-0 mb-4">
            <div class="card">
                <div class="card-header p-3 pt-2">
                    <div class="icon icon-lg icon-shape bg-gradient-primary shadow-primary text-center border-radius-xl mt-n4 position-absolute">
                        <i class="material-icons opacity-10">font_download</i>
                    </div>
                    <div class="text-end pt-1">
                        <p class="text-sm mb-0 text-capitalize">Account Type</p>
                       <%-- <h4 class="mb-0"></h4>--%>
                    </div>
                </div>
                <hr class="dark horizontal my-0">
                <div class="card-footer p-3 text-right-end">
                    <h4 class="mb-0"><asp:Label ID="lblAcctType" class="text-dark text-right text-lg font-weight-bolder" runat="server" Text=""></asp:Label></h4>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6 mb-xl-0 mb-4">
            <div class="card">
                <div class="card-header p-3 pt-2">
                    <div class="icon icon-lg icon-shape bg-gradient-success shadow-success text-center border-radius-xl mt-n4 position-absolute">
                        <i class="material-icons opacity-10">card_giftcard</i>
                    </div>
                    <div class="text-end pt-1">
                        <p class="text-sm mb-0 text-capitalize">Package Type</p>
                    </div>
                </div>
                <hr class="dark horizontal my-0">
                <div class="card-footer p-3 text-right-end">
                    <h4 class="mb-0"><asp:Label ID="lblPackage" runat="server" class="text-dark text-right text-lg font-weight-bolder" Text=""></asp:Label></h4>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6" runat="server" visible="true" id="lastGenerated">
            <div class="card">
                <div class="card-header p-3 pt-2">
                    <div class="icon icon-lg icon-shape bg-gradient-info shadow-info text-center border-radius-xl mt-n4 position-absolute">
                        <i class="material-icons opacity-10">event</i>
                    </div>
                    <div class="text-end pt-1">
                        <p class="text-sm mb-0 text-capitalize">Last Report Generation Date</p>
                    </div>
                </div>
                <hr class="dark horizontal my-0">
                <div class="card-footer p-3 text-right-end">
                    <h4 class="mb-0"><asp:Label ID="lbllastNotified" class="text-dark text-right text-lg font-weight-bolder" runat="server" Text=""></asp:Label></h4>
                </div>
            </div>
        </div>
    </div>
    <!-- Start Ranges-->
    <div class="row">
        <div class="col-xl-8 col-sm-12 mb-xl-0">
            <div class="card mt-4">
                <div class="card-header pb-0 p-3">
                    <div class="row">
                        <div class="col-12 d-flex align-items-center">
                            <h6 class="mb-0">Subscription Date</h6>
                        </div>
                    </div>
                </div>
                <div class="card-body p-3">
                    <div class="row">
                        <div class="col-md-6 col-sm-12 mb-md-0">
                            <div class="card card-body border card-plain border-radius-lg d-flex align-items-center flex-row">
                                <div class="w-50 me-3 mb-0">Start</div>
                                <h6 class="mb-0"><asp:Label ID="lblsubscriptionDate" runat="server" Text=""></asp:Label></h6>
                            </div>
                        </div>
                        <div class="col-md-6 col-sm-12"  runat="server" visible="true" id="Div1">
                            <div class="card card-body border card-plain border-radius-lg d-flex align-items-center flex-row">
                                 <div class="w-50 me-3 mb-0">End</div>
                                <h6 class="mb-0"><asp:Label ID="lblexpirationDate" runat="server" Text=""></asp:Label></h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-xl-4 col-sm-12 mb-xl-0 mb-4">
            <div class="card mt-4">
                <div class="card-header pb-0 p-3">
                    <div class="row">
                        <div class="col-6 d-flex align-items-center">
                            <h6 class="mb-0">Usage Volume</h6>
                        </div>
                        <div class="col-6 text-end">
                            <a class="btn bg-gradient-dark mb-0" href="javascript:;"><asp:Label ID="lblrecordCount" runat="server" Text=""></asp:Label>&nbsp;/&nbsp;<asp:Label ID="lblSubscriptionVolume" runat="server" Text="20"></asp:Label></a>
                        </div>
                    </div>
                </div>
                <div class="card-body p-3">
                    <div class="row">
                        <div class="col-12">
                            <div class="card card-body card-plain d-flex align-items-center flex-row">
                                <div class="progress-wrapper w-100 mx-auto">
                                    <div class="progress-info">
                                        <div class="progress-percentage">
                                            <span class="text-xs font-weight-bold">
                                                <asp:Label ID="lblVolumePercentage" runat="server" Text=""></asp:Label></span>
                                        </div>
                                    </div>
                                    <div class="progress" runat="server" id="progBar">
                                        <div class="progress-bar bar bg-gradient-info" style="width:100%;" id="progressBar" runat="server" role="progressbar" aria-valuenow="40" aria-valuemin="0" aria-valuemax="40"></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Start Ranges-->

    <!-- Start Table -->
    <div class="row mt-4">
        <div class="col-12">
            <div class="card my-4">
                <div class="card-header p-0 position-relative mt-n4 mx-3 z-index-2">
                    <div class="gradientBlue shadow-dark border-radius-lg pt-4 pb-3">
                        <h6 class="text-white text-capitalize ps-3">Top 10 reports</h6>
                    </div>
                </div>
                <div class="card-body px-0 pb-2">
                    <div class="table-responsive p-0">
                        <asp:Repeater ID="reportPreview" runat="server">
                            <HeaderTemplate>
                                <table class="table align-items-center mb-0">
                                    <thead>
                                        <tr class="text-center">
                                            <th class="text-uppercase text-secondary font-weight-bolder opacity-7">
                                                <asp:Label ID="lblRowNo" Text="S/N" runat="server" />
                                            </th>
                                            <%if (dis_Hide == "0")
                                                { %>
                                            <th id="HcustomerNo" runat="server" class="text-uppercase text-secondary font-weight-bolder opacity-7">
                                                <asp:Label ID="lblCustomerName" Text="Name" runat="server" />
                                            </th>
                                            <%} %>
                                            <th class="text-uppercase text-secondary font-weight-bolder opacity-7 ps-2">
                                                <asp:Label ID="lblenquiryType" Text="Type" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder opacity-7">
                                                <asp:Label ID="lblenquiryProduct" Text="Product" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder opacity-7">
                                                <asp:Label ID="lblenquiryDate" Text="Date" runat="server" />
                                            </th>
                                            <th class="text-uppercase text-secondary font-weight-bolder opacity-7">
                                                <asp:Label ID="lblReport" Text="Report" runat="server" />
                                            </th>
                                        </tr>
                                    </thead>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr class="text-center">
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
                                        <a href="Reporting.aspx?id=<%#DataBinder.Eval(Container.DataItem, "ConsumerEnquiryResultID")%>&amp;Value=history" data-ref='<%#DataBinder.Eval(Container.DataItem, "ConsumerEnquiryResultID") %>' title="Click Icon To View This Recent Enquiry Report" style="color: #ffffff" name="HistoryID" id="viewHistory" class="btn bg-gradient-warning viewRecord">View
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
                        <div class="container">
                            <div class="viewMore pull-right btn bg-gradient-warning" id="viewMoreBtn" runat="server" style="margin-top: 20px; float: right;">
                                <a style="color: #ffffff; text-decoration: none;" href="reportHistory.aspx">View More...</a>
                            </div>
                        </div>
                        
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- End Table--->
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="Server">
    <script>
        if (typeof (initModal) != "undefined" && initModal == 1) {
            document.getElementById("modalBtn").click();
        }
    </script>
</asp:Content>

