<%@ Page Language="C#" AutoEventWireup="true" CodeFile="B2CAdmin_old.aspx.cs" Inherits="B2CAdmin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.1.3/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.3.1/js/bootstrap.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/2.2.2/jquery.min.js"></script>

     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.2/jquery.min.js"></script>
<script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.9/jquery-ui.js" type="text/javascript"></script>
<link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.9/themes/blitzer/jquery-ui.css"
    rel="stylesheet" type="text/css" />

      <title>B2C Admin Page </title>
    <style>
        .hide{
            display:none;
        }
        .register {
            background: -webkit-linear-gradient(left, #3931af, #00c6ff);
            margin-top: 3%;
            padding: 3%;
        }

        .register-left {
            text-align: center;
            color: #fff;
            margin-top: 4%;
        }

            .register-left input {
                border: none;
                border-radius: 1.5rem;
                padding: 2%;
                width: 60%;
                background: #f8f9fa;
                font-weight: bold;
                color: #383d41;
                margin-top: 30%;
                margin-bottom: 3%;
                cursor: pointer;
            }

        .register-right {
            background: #f8f9fa;
            border-top-left-radius: 10% 50%;
            border-bottom-left-radius: 10% 50%;
        }

        .register-left img {
            margin-top: 15%;
            margin-bottom: 5%;
            width: 25%;
            -webkit-animation: mover 2s infinite alternate;
            animation: mover 1s infinite alternate;
        }

        @-webkit-keyframes mover {
            0% {
                transform: translateY(0);
            }

            100% {
                transform: translateY(-20px);
            }
        }

        @keyframes mover {
            0% {
                transform: translateY(0);
            }

            100% {
                transform: translateY(-20px);
            }
        }

        .register-left p {
            font-weight: lighter;
            padding: 12%;
            margin-top: -9%;
        }

        .register .register-form {
            padding: 10%;
            margin-top: 10%;
        }

        .btnRegister {
            float: right;
            margin-top: 10%;
            border: none;
            border-radius: 1.5rem;
            padding: 2%;
            background: #0062cc;
            color: #fff;
            font-weight: 600;
            width: 50%;
            cursor: pointer;
        }

        .register .nav-tabs {
            margin-top: 3%;
            border: none;
            background: #0062cc;
            border-radius: 1.5rem;
            width: 28%;
            float: right;
        }

            .register .nav-tabs .nav-link {
                padding: 2%;
                height: 34px;
                font-weight: 600;
                color: #fff;
                border-top-right-radius: 1.5rem;
                border-bottom-right-radius: 1.5rem;
            }

                .register .nav-tabs .nav-link:hover {
                    border: none;
                }

                .register .nav-tabs .nav-link.active {
                    width: 100px;
                    color: #0062cc;
                    border: 2px solid #0062cc;
                    border-top-left-radius: 1.5rem;
                    border-bottom-left-radius: 1.5rem;
                }

        .register-heading {
            text-align: center;
            margin-top: 8%;
            margin-bottom: -15%;
            color: #495057;
        }
        body{
  padding:20px 20px;
}

.results tr[visible='false'],
.no-result{
  display:none;
}

.results tr[visible='true']{
  display:table-row;
}

.counter{
  padding:8px; 
  color:#ccc;
}
.modal-box {
	display: none;
	position: absolute;
	z-index: 1000;
	width: 98%;
	background: white;
	border-bottom: 1px solid #aaa;
	border-radius: 4px;
	box-shadow: 0 3px 9px rgba(0, 0, 0, 0.5);
	border: 1px solid rgba(0, 0, 0, 0.1);
	background-clip: padding-box;
}

.modal-box header,
.modal-box .modal-header {
	padding: 1.25em 1.5em;
	border-bottom: 1px solid #ddd;
}

.modal-box header h3,
.modal-box header h4,
.modal-box .modal-header h3,
.modal-box .modal-header h4 {
	margin: 0;
}

.modal-box .modal-body {
	padding: 2em 1.5em;
}

.modal-box footer,
.modal-box .modal-footer {
	padding: 1em;
	border-top: 1px solid #ddd;
	background: rgba(0, 0, 0, 0.02);
	text-align: right;
}

.modal-overlay {
	opacity: 0;
	filter: alpha(opacity=0);
	position: absolute;
	top: 0;
	left: 0;
	z-index: 900;
	width: 100%;
	height: 100%;
	background: rgba(0, 0, 0, 0.3) !important;
}

a.close {
	line-height: 1;
	font-size: 1.5em;
	position: absolute;
	top: 5%;
	right: 2%;
	text-decoration: none;
	color: #bbb;
}

a.close:hover {
	color: #222;
	-webkit-transition: color 1s ease;
	-moz-transition: color 1s ease;
	transition: color 1s ease;
}
#txtReportDescription{
    height:90px !important;
}
@media (min-width: 32em) {
	.modal-box {
		width: 70%;
	}
}
    </style>
    <script type="text/javascript">
        function ViewModal() {

            $('#popup').show();
        }
    </script>

</head>
<body>
    <form id="form1" runat="server">
          
        <div class="container register">
            <div runat="server" id="divDangerAlert" visible="false" style="padding: 20px!important; font-weight:800; text-align:center; align-content:center; line-height: 1.5;font-size: 15px;font-family: Verdana,sans-serif;margin-bottom: 15px;transition: opacity 0.6s;background-color: #f44336;color: white;opacity: 0.83;">
                            This alert box could indicate a dangerous or potentially negative action.
                             </div>
        <div class="row">
            <div class="col-md-3 register-left">
                <img src="https://image.ibb.co/n7oTvU/logo_white.png" alt="" />
                <h3>Welcome</h3>
                <p>This is the B2C Admin Homepage!</p>
                <%--<input type="submit" name="" value="Login" /><br />--%>
            </div>
            
            <div class="col-md-9 register-right">
                <ul class="nav nav-tabs nav-justified" id="myTab" role="tablist">
                    <li class="nav-item">
                        <a class="nav-link active" id="home-tab" data-toggle="tab" href="#home" role="tab" aria-controls="home" aria-selected="true">Subscription</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" id="profile-tab" data-toggle="tab" href="#profile" role="tab" aria-controls="profile" aria-selected="false">One Off</a>
                    </li>
                </ul>
                <div class="tab-content" id="myTabContent">
                    <div class="tab-pane fade show active" id="home" role="tabpanel" aria-labelledby="home-tab">
                        <!--<h3 class="register-heading">Subscription Plan</h3>-->
                        <div class="row register-form"  style="width:100% !important; margin-top:0% !important; padding: 6% !important;padding-top:3% !important;">
                            <div style="width:100%;float:right;position:relative;display:none;">
                                <input type="text" class="search form-control" placeholder="What you looking for?" style="width:40%;float:right;margin-right: -58px !important;"/>
                              <%--  <h3 class="register-heading">Subscription Plan</h3>--%>
                            </div>
                            <br />
                            <!--<div class="form-group pull-left">

                            </div>-->
                            <span class="counter pull-right"></span>
                            <asp:Repeater ID="rptLoadSubscriber" runat="server" OnItemDataBound="rptLoadSubscriber_ItemDataBound">
                            <HeaderTemplate>
                                <table class="table table-hover table-bordered results">
            
                                  <thead>
                                    <tr>
                                        <th  class="col-md-5 col-xs-5">Package ID</th>
                                        <th class="col-md-4 col-xs-4">Package Name</th>
                                        <th class="col-md-3 col-xs-3">Report Description</th>
                                        <th class="col-md-5 col-xs-5">Volume</th>
                                        <th class="col-md-4 col-xs-4">Duration</th>
                                        <th class="col-md-3 col-xs-3">Price</th>
                                        <th class="col-md-5 col-xs-5">Insertion Date</th>
                                        
                                        <th>
                                            <asp:Button ID="btnAddNew" class="btn btn-danger" runat="server" Text=" AddNew" OnClick="PopModal" />
                                        </th>
                                    </tr>
                                    <tr class="warning no-result">
                                        <td colspan="4"><i class="fa fa-warning"></i> No result</td>
                                    </tr>
                                </thead>
    </HeaderTemplate>
    <ItemTemplate>
        <tbody>
            <tr id="tRow" runat="server" >
                         <th scope="row"><asp:Label ID="lblpackageID" runat="server" Visible="true" Text='<%# Eval("packageID") %>' /></th>
                 <td><asp:Label ID="lblpackageName" runat="server" Text='<%# Eval("packageName")%>' /></td>
                        <td><asp:Label ID="lblreportDescription" runat="server" Text='<%# Eval("reportDescription") %>' /></td>    
                        <td> <asp:Label ID="lblreportVolume" runat="server" Text='<%# Eval("reportVolume") %>' /></td>
						<td> <asp:Label ID="lblduration" runat="server" Text='<%# Eval("duration") %>' /></td>
                        <td> <asp:Label ID="lblprice" runat="server" Text='<%# Eval("price") %>' /></td>
                       <td> <asp:Label ID="lblinsertionDate" runat="server" Visible="true" Text='<%# Eval("insertionDate", "{0:dd/MM/yyyy}") %>' /></td>
                    <td style="display:none;"> <asp:Label ID="lbliTracker" runat="server" Text='<%# Eval("iTracker") %>' /></td>
						<td style="display:none;" > <asp:Label ID="lblfraudAlert" runat="server" Text='<%# Eval("fraudAlerting") %>' /></td>
                        <td style="display:none;" > <asp:Label ID="lblreportHistory" runat="server" Text='<%# Eval("reportHistory") %>' /></td>       
                <td> <asp:Button id="btnEdit" runat="server"  class="btn btn-primary" Text="Edit !!!!!!" CommandName="pop" OnClick="GetValue"/></td>
                                                          

                                                    
             </tr>
            </tbody>
    </ItemTemplate>
    <FooterTemplate>
        </table>
    </FooterTemplate>
</asp:Repeater>
                          
                        </div>
                    </div>
                    <div class="tab-pane fade show" id="profile" role="tabpanel" aria-labelledby="profile-tab">
                        <h3 class="register-heading">One Off Price</h3>     
                            <div class="row register-form">
                            <div class="col-md-6">
                                <div class="form-group">
                                    Price:
                                    <asp:TextBox ID="txtOneOffPrice" Enabled="false" onkeypress="return ValidNumeric()"  class="form-control" placeholder="Price *" runat="server"></asp:TextBox>
                                </div>
                              <div class="form-group">
                                    Number of Report:
                                    <asp:TextBox ID="txtnumberofReport" Enabled="false"  onkeypress="return ValidNumeric()" class="form-control" placeholder="Number of Report *" runat="server"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group"> 
                                    Report Description:
                                    <asp:TextBox ID="txtOneOffReportDesc"  Enabled="false" class="form-control" placeholder="Report Description *" runat="server"></asp:TextBox>
                                </div>
                                <asp:Label ID="Label1" style="color:white;display:block;" runat="server" Text="Label"></asp:Label>
                                <asp:Button ID="btnEnable" runat="server" Text="Update Price"  CssClass="btn btn-info" OnClick="enable"/>
                                <asp:Button ID="btnRegister" class="btn btn-primary" runat="server" Text="Save"  OnClick="btnRegister_Click"/>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>
        
                                <div id="popup" class="modal-box" style="width:600px !important;">
	<header>
		<a href="#" class="js-modal-close close">×</a>
		<div id="lblModalHeader" runat="server">Add New Subscription Plan</div> 
	</header>
	<div class="modal-body">
                        <div class="row register-form">
                            <div class="col-md-6">
                                <asp:Label ID="lblPackageID" Visible="false" runat="server" Text="Label"></asp:Label>
                                <div class="form-group">
                                    Package Name:
                                    <asp:TextBox ID="txtPackageName" runat="server" class="form-control" placeholder="Package Name *" ></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    Price:
                                    <asp:TextBox ID="txtPrice" onkeypress="return ValidNumeric()" runat="server" class="form-control" placeholder="Price*"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <asp:RadioButton ID="radLimited" Checked="true" ToolTip="Click Me!!!" name="accountType" class="accountType" Text="Limited" GroupName="ReportVolume" runat="server" /> <asp:RadioButton name="accountType" GroupName="ReportVolume" class="accountType"  ID="radUnlimited" Text="Unlimited" runat="server" />
                                </div>
                                <div class="form-group">
                                    <asp:TextBox ID="txtReportVolume" onkeypress="return ValidNumeric()"  class="form-control hide" placeholder="Report Volume *" runat="server"></asp:TextBox>
                                    
                                </div>
                                
                                <div class="form-group">
                                  Select Duration in Months
                                    <asp:DropDownList ID="txtDuration"  placeholder="Duration in months *" class="form-control" value="Select Duration in Months"  runat="server">
                                        <asp:listitem  value="1">1</asp:listitem>
                                         <asp:listitem  value="2">2</asp:listitem>
                                         <asp:listitem value="3">3</asp:listitem>
                                         <asp:listitem  value="4">4</asp:listitem>
                                         <asp:listitem  value="5">5</asp:listitem>
                                        <asp:listitem value="6">6</asp:listitem>
                                         <asp:listitem value="7">7</asp:listitem>
                                         <asp:listitem  value="8">8</asp:listitem>
                                         <asp:listitem  value="9">9</asp:listitem>
                                         <asp:listitem  value="10">10</asp:listitem>
                                         <asp:listitem  value="11">11</asp:listitem>
                                         <asp:listitem  value="12">12</asp:listitem>
                                    </asp:DropDownList>
                                </div>
              
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    Report Description:
                                    <asp:TextBox ID="txtReportDescription" class="form-control" TextMode="MultiLine"   placeholder="Report Description *"  runat="server"></asp:TextBox>
                                </div>
                                 <div class="form-group">
                                     <asp:Label style="display:none;" ID="lblMITracker" runat="server" Text="Label"></asp:Label>
                                    <asp:CheckBox ID="chkITracker" Text="i-Tracker" runat="server" Checked="false"/>
                                </div>
                                 <div class="form-group">
                                     <asp:Label style="display:none;" ID="lblMFraudlert" runat="server" Text="Label"></asp:Label>
                                    <asp:CheckBox ID="chkFraudlert" Text="Fraud Alert" runat="server" Checked="false"/>
                                 </div>
                                 <div class="form-group">
                                     <asp:Label style="display:none;" ID="lblMReportHistory" runat="server" Text="Label"></asp:Label>
                                   <asp:CheckBox ID="chkReportHistory" Text="Report History" runat="server" Checked="false"/>
                                 </div>
                                <asp:Button ID="btnSave" class="btn btn-primary" runat="server" OnClick="btnSave_Click" Text="Save" />
                                <asp:Button ID="btnUpdate" runat="server" Text="Update" class="btn btn-primary" Onclick="UpdateRecord"/>
                            </div>
                            
                        </div>

	</div>
	<footer>
		<a href="#" class="js-modal-close" style="font-weight:900;font-size:large;">Close</a>
	</footer>
</div>
    </form>
    <script>
        $(document).ready(function () {
            
            $('#radLimited, #radUnlimited').click(function () {
                if ($("#radLimited").prop("checked")) {
                    $("#txtReportVolume").removeClass('hide');
                }
                else if ($("#radUnlimited").prop("checked")) {
                    $("#txtReportVolume").addClass('hide');
                }
            });
            $('.accountType').change(function () {
                if ($("#radLimited").prop("checked")) {
                    $("#txtReportVolume").removeClass('hide');
                }
                else if ($("#radUnlimited").prop("checked")) {
                    $("#txtReportVolume").addClass('hide');
                }
            });
            $('#btnEdit').click(function () {
                if ($("#radLimited").prop("checked")) {
                    $("#txtReportVolume").removeClass('hide');
                }
                else if ($("#radUnlimited").prop("checked")) {
                    $("#txtReportVolume").addClass('hide');
                }
            });
        });
     

        $(document).ready(function () {
            $(".search").keyup(function () {
                var searchTerm = $(".search").val();
                var listItem = $('.results tbody').children('tr');
                var searchSplit = searchTerm.replace(/ /g, "'):containsi('")

                $.extend($.expr[':'], {
                    'containsi': function (elem, i, match, array) {
                        return (elem.textContent || elem.innerText || '').toLowerCase().indexOf((match[3] || "").toLowerCase()) >= 0;
                    }
                });

                $(".results tbody tr").not(":containsi('" + searchSplit + "')").each(function (e) {
                    $(this).attr('visible', 'false');
                });

                $(".results tbody tr:containsi('" + searchSplit + "')").each(function (e) {
                    $(this).attr('visible', 'true');
                });

                var jobCount = $('.results tbody tr[visible="true"]').length;
                $('.counter').text(jobCount + ' item');

                if (jobCount == '0') { $('.no-result').show(); }
                else { $('.no-result').hide(); }
            });
        });

        $(function () {

            var appendthis = ("<div class='modal-overlay js-modal-close'></div>");

            $("a[data-modal-id]").click(function (e) {
                e.preventDefault();
                $("body").append(appendthis);
                $(".modal-overlay").fadeTo(500, 0.7);
                //$(".js-modalbox").fadeIn(500);
                var modalBox = $(this).attr('data-modal-id');
                $("#" + modalBox).fadeIn($(this).data());
            });

            $(".js-modal-close, .modal-overlay").click(function () {
                $(".modal-box, .modal-overlay").fadeOut(500, function () {
                    $(".modal-overlay").remove();
                });
            });

            $(window).resize(function () {
                $(".modal-box").css({
                    top: ($(window).height() - $(".modal-box").outerHeight()) / 2,
                    left: ($(window).width() - $(".modal-box").outerWidth()) / 2
                });
            });

            $(window).resize();

        });



        function ValidNumeric() {

            var charCode = (event.which) ? event.which : event.keyCode;
            if (charCode >= 48 && charCode <= 57) { return true; }
            else { return false; }
        }



    </script>
    
   
</body>
</html>
