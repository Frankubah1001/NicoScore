<%@ Page Title="Payment" Language="C#" AutoEventWireup="true" CodeFile="confirmpayment.aspx.cs" Inherits="_Payment" %>
    <html lang="en">

    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>NICO Payment confirmation</title>
        <%--<link href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round" rel="stylesheet">
            <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
            <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
            <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
            <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
            <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>--%>

            <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.1.3/css/bootstrap.min.css"
                rel="stylesheet" />
            <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
            <script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.3.1/js/bootstrap.min.js"></script>
            <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/2.2.2/jquery.min.js"></script>
            <script type="text/javascript"
                src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.2/jquery.min.js"></script>
            <script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.9/jquery-ui.js" type="text/javascript"></script>
            <link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.9/themes/blitzer/jquery-ui.css" rel="stylesheet"
                type="text/css" />
            <script src="assets/scripts/Payment.js" type="text/javascript"></script>

            <style type="text/css">
                .hide {
                    display: none;
                }

                .aler {
                    padding: 15px 30px;
                    margin-bottom: 15px;
                    border-radius: 3px;
                    border-bottom: 3px solid #22303d;
                    letter-spacing: 0.5px;
                    color: rgba(255, 255, 255, .8);
                    background-image: linear-gradient(#4f6f8f, #34495e);
                    box-shadow: 0 5px 10px rgba(0, 0, 0, .3);
                }

                .aler--primary {
                    padding: 15px 30px;
                    margin-bottom: 15px;
                    border-radius: 3px;
                    border-bottom: 3px solid #217dbb;
                    letter-spacing: 0.5px;
                    color: rgba(255, 255, 255, .8);
                    background-image: linear-gradient(#75b9e7, #3498db);
                    box-shadow: 0 5px 10px rgba(0, 0, 0, .3);
                }

                #popup {
                    top: 5% !important;
                }

                #myModal {
                    top: 20% !important;
                }

                #myDateofBirthModal {
                    top: 28% !important;
                }

                /*body {
		font-family: 'Varela Round', sans-serif;
	}
	.modal-confirm {		
		color: #636363;
		width: 325px;
	}
	.modal-confirm .modal-content {
		padding: 20px;
		border-radius: 5px;
		border: none;
	}
	.modal-confirm .modal-header {
		border-bottom: none;   
        position: relative;
	}
	.modal-confirm h4 {
		text-align: center;
		font-size: 26px;
		margin: 30px 0 -15px;
	}
	.modal-confirm .form-control, .modal-confirm .btn {
		min-height: 40px;
		border-radius: 3px; 
	}
	.modal-confirm .close {
        position: absolute;
		top: -5px;
		right: -5px;
	}	
	.modal-confirm .modal-footer {
		border: none;
		text-align: center;
		border-radius: 5px;
		font-size: 13px;
	}	
	.modal-confirm .icon-box {
		color: #fff;		
		position: absolute;
		margin: 0 auto;
		left: 0;
		right: 0;
		top: -70px;
		width: 95px;
		height: 95px;
		border-radius: 50%;
		z-index: 9;
		background: #82ce34;
		padding: 15px;
		text-align: center;
		box-shadow: 0px 2px 2px rgba(0, 0, 0, 0.1);
	}
	.modal-confirm .icon-box i {
		font-size: 58px;
		position: relative;
		top: 3px;
	}
	.modal-confirm.modal-dialog {
		margin-top: 80px;
	}
    .modal-confirm .btn {
        color: #fff;
        border-radius: 4px;
		background: #82ce34;
		text-decoration: none;
		transition: all 0.4s;
        line-height: normal;
        border: none;
    }
	.modal-confirm .btn:hover, .modal-confirm .btn:focus {
		background: #6fb32b;
		outline: none;
	}
	.trigger-btn {
		display: inline-block;
		margin: 100px auto;
	}*/
                /*//NEW COPIEDBVN CSS*/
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
                    /*border-bottom: 1px solid #ddd;*/
                    /*padding-bottom: 0px !important;*/
                }

                .modal-box header h3,
                .modal-box header h4,
                .modal-box .modal-header h3,
                .modal-box .modal-header h4 {
                    margin: 0;
                }

                .modal-box .modal-body {
                    padding: 2em 1.5em;
                    padding-top: 0px !important;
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

                @media (min-width: 32em) {
                    .modal-box {
                        width: 70%;
                    }
                }
            </style>
            <script type="text/javascript">
                function RcnumberFeedbackInfoModal() {
                    //This modal is for User to retype there first and last name
                    $('#RcnumberFeedbackModal').show();
                }
            </script>
            <script type="text/javascript">
                function nameUpdateModal() {
                    //This modal is for User to retype there first and last name
                    $('#popup').show();
                }
            </script>
            <script type="text/javascript">
                function RCNumberUpdateModal() {
                    //This modal is for User to retype there first and last name
                    $('#myRCNumberModal').show();
                }
            </script>
            <script type="text/javascript">
                function nameDateofBirthModal() {
                    //This modal is for User to retype there first and last name
                    $('#myDateofBirthModal').show();
                }
            </script>
            <script type="text/javascript">
                //This modal is for User to retype there BVN
                function bvnModal() {
                    $('#myModal').show();

                }
            </script>
            <script type="text/javascript">
                //This modal is for the user feedback
                function publicModal() {
                    $('#publicModal').show();
                }
            </script>
            <script type="text/javascript">
                //This modal is for the user feedback
                function success() {
                    $('#success').show();

                }
            </script>
            <script type="text/javascript">
                // This modal is for when payment is successful but BVN/RC verification
                // was skipped (mismatch or not found) — redirects to Reporting.aspx
                function successRedirectReport() {
                    $('#successRedirectReport').show();
                    var secs = 3;
                    var interval = setInterval(function () {
                        $('#reportRedirectCountdown').text(secs);
                        secs--;
                        if (secs < 0) {
                            clearInterval(interval);
                            window.location.href = 'Reporting.aspx';
                        }
                    }, 1000);
                }
            </script>
    </head> <%-- //class="modal-open" --%>

        <body>
            <form id="form1" runat="server">

                <div class="container">
                    <div id="RcnumberFeedbackModal" class="modal-box" style="width:400px !important;">
                        <header>

                            <div id="Div3" runat="server">Payment Process</div>
                        </header>
                        <div class="modal-body" style="margin:0 auto !important;">
                            <div class="modal-body" style="padding:0px 0px !important">
                                <p class="text-center">You have no phone or email available for verification</p>
                                <p class="text-center">Kindly contact FCB to update your information</p>

                            </div>
                            <div class="modal-footer">
                                <asp:Button ID="btnHomee" class="btn btn-danger btn-block" runat="server"
                                    Text="Back to Dashboard" OnClick="goHome" />
                            </div>
                        </div>

                    </div>
                    <div class='modal-overlay' style='opacity:0.9!important;'></div>
                </div>





                <div class="container">
                    <div id="publicModal" class="modal-box" style="width:400px !important;">
                        <header>

                            <div id="Div2" runat="server">Payment Process</div>
                        </header>
                        <div class="modal-body" style="margin:0 auto !important;">
                            <div class="modal-body" style="padding:0px 0px !important">
                                <p class="text-center">
                                    <%=appendPaymentStatus%>
                                </p>
                                <p class="text-center">
                                    <%=OTPMessage%>
                                </p>

                            </div>
                            <div class="modal-footer">
                                <asp:Button ID="btnHome" class="btn btn-danger btn-block" runat="server"
                                    Text="Back to Dashboard" OnClick="goHome" />
                            </div>
                        </div>

                    </div>
                    <div class='modal-overlay' style='opacity:0.9!important;'></div>
                </div>


                <div class="container">
                    <div id="success" class="modal-box" style="width:400px !important;">
                        <header>

                            <div class="alert alert-success">Payment Process</div>
                        </header>
                        <div class="modal-body" style="margin:0 auto !important;">
                            <div class="modal-body" style="padding:0px 0px !important">

                                <p class="text-center">
                                    <%=appendPaymentStatus%>
                                </p>
                                <p class="text-center" id="getSuccess">
                                    <%=OTPMessage%>
                                </p>
                                <p class="text-center">You will be automatically redirected in <span
                                        id="seconds">10</span> seconds to the OTP verification page</p>
                            </div>
                            <%--<div class="modal-footer">
                                <asp:Button ID="Button1" class="btn btn-danger btn-block" runat="server"
                                    Text="Back to Dashboard" OnClick="goHome" />
                                </div--%>
                        </div>


                    </div>
                    <div class='modal-overlay' style='opacity:0.9!important;'></div>
                </div>

                <%-- successRedirectReport modal: shown when payment succeeded but BVN/RC verification was skipped
                    (name/DOB mismatch or record not found). Redirects to Reporting.aspx. --%>
                    <div class="container">
                        <div id="successRedirectReport" class="modal-box" style="width:400px !important; display:none;">
                            <header>
                                <div class="alert alert-success">Payment Process</div>
                            </header>
                            <div class="modal-body" style="margin:0 auto !important;">
                                <div class="modal-body" style="padding:0px 0px !important">
                                    <p class="text-center">
                                        <%=appendPaymentStatus%>
                                    </p>
                                    <p class="text-center">You will be automatically redirected in <span
                                            id="reportRedirectCountdown">3</span> seconds to generate your report.</p>
                                </div>
                                <div class="modal-footer">
                                    <a href="Reporting.aspx" class="btn btn-success btn-block">Go to Report Now</a>
                                </div>
                            </div>
                        </div>
                        <div class='modal-overlay' style='opacity:0.9!important;'></div>
                    </div>


                    <div class="container">
                        <div id="myModal" class="modal-box" style="width:400px !important;top:20% !important;">
                            <header>
                                <%--<a href="#" class="js-modal-close close">×</a>--%>
                                    <%--<div id="Div1" runat="server">BVN Verification
                        </div> --%>
                        <div class="alert alert-danger">
                            BVN Verification
                        </div>
                        <hr />
                        <p>
                            <asp:Label ID="lblInterruptMessage" runat="server" Visible="false"
                                Text="Payment successful. Continue to update your BVN"></asp:Label>
                        </p>
                        <div class="alert alert-warning" id="myBVN">

                            The BVN provided during registration is invalid. Kindly supply the valid BVN.
                        </div>
                        <%--<p style="font-size:small;">The BVN provided during registration is invalid. Kindly supply
                            the valid BVN.</p>--%>

                            </header>
                            <div class="modal-body" style="margin:0 auto !important;">
                                <div class="modal-body" style="padding:0px 0px !important">
                                    <%--<p class="text-center">
                                        <%=appendPaymentStatus%>
                                            </p>--%>
                                            <p class="text-center">
                                                <%=OTPMessage%>
                                            </p>
                                            <asp:TextBox ID="txtBVN" CssClass="form-control" runat="server">
                                            </asp:TextBox><br />
                                            <asp:Button ID="btnBVNUpdate" runat="server"
                                                CssClass="btn btn-primary btn-block updateBVN" Text="Update BVN" />

                                            <asp:Label ID="lblBVNMessage" runat="server" Text=""></asp:Label>
                                            <div class="aler aler--primary hide" id="divAlert"
                                                style="text-align:center;" runat="server">BVN Successfully Updated</div>
                                </div>
                                <%-- <div class="modal-footer">
                                    <asp:Button ID="btnHome" class="btn btn-success btn-block" runat="server"
                                        Text="Back to Dashboard" OnClick="goHome" />
                            </div>--%>
                    </div>
                    <%--<footer>
                        <a href="#" class="js-modal-close" style="font-weight:900;font-size:large;">Close</a>
                        </footer>--%>

                        </div>
                        <div class='modal-overlay' style='opacity:0.9!important;'></div>
                        </div>


                        <%-- //BVN VERICATION INFORMATION MODAL--%>

                            <div class="container">
                                <div id="popup" class="modal-box" style="width:400px !important;">
                                    <header>
                                        <%--<a href="#" class="js-modal-close close">×</a>--%>
                                            <div class="alert alert-danger">
                                                Re-enter Firstname and Lastname appropriately
                                            </div>
                                            <hr />
                                            <div id="myName" class="alert alert-warning"
                                                style="margin-bottom:unset !important;">
                                                The registered Firstname and Lastname does not match the name attached
                                                to your BVN . Kindly supply the name attached to your BVN information.
                                            </div>

                                    </header>
                                    <%--<div class="modal-body" style="margin:0 auto !important;">--%>

                                        <div class="row register-form" style="padding: 20px!important;">
                                            <div class="col-md-12">
                                                <asp:Label ID="lblPackageID" Visible="false" runat="server"
                                                    Text="Label"></asp:Label>
                                                <div class="form-group">



                                                    <p id="first">First Name</p>
                                                    <asp:TextBox ID="txtfirstName" runat="server"
                                                        class="form-control input-lg" placeholder="First Name *">
                                                    </asp:TextBox>
                                                </div>
                                                <div class="form-group">
                                                    <p id="last">Last Name</p>
                                                    <asp:TextBox ID="txtlastName" runat="server"
                                                        class="form-control input-lg" placeholder="Last Name*">
                                                    </asp:TextBox>
                                                </div>
                                                <%-- <asp:Label ID="lblMessage" runat="server" Text="Label"></asp:Label>
                                                    <br />--%>


                                                    <asp:Button ID="BtnUpdate" runat="server" Text="Update"
                                                        CssClass="btn btn-primary btn-block sendUpdate" />
                                                    <br />
                                                    <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                                                    <div class="aler aler--primary hide" id="divAlert3"
                                                        style="text-align:center;" runat="server">Firstname & Lastname
                                                        Successfully Updated</div>

                                            </div>
                                        </div>

                                </div>
                                <%--<footer>
                                    <a href="#" class="js-modal-close"
                                        style="font-weight:900;font-size:large;">Close</a>
                                    </footer>--%>

                                    <div class='modal-overlay' style='opacity:0.9!important;'></div>
                            </div>


                            <%--Date of Birth Modal--%>
                                <div class="container">
                                    <div id="myDateofBirthModal" class="modal-box"
                                        style="width:400px !important;margin: -40px auto!important;top: 20% !important;">
                                        <header>
                                            <%--<a href="#" class="js-modal-close close">×</a>--%>

                                                <div class="alert alert-danger">
                                                    Update Date of Birth
                                                </div>
                                                <hr />
                                                <div class="alert alert-warning" id="myBdiv"
                                                    style="margin-bottom:unset !important;">The registered Date of Birth
                                                    does not match the BVN DOB. Kindly supply the DOB attached to your
                                                    BVN information.</div>

                                        </header>

                                        <div class="modal-body" style="margin:0 auto !important;">

                                            <div class="modal-body" style="padding:0px 0px !important">
                                                <%--<p class="text-center">
                                                    <%=appendPaymentStatus%>
                                                        </p>--%>
                                                        <%-- <p class="text-center">
                                                            <%=OTPMessage%>
                                                                </p>--%>
                                                                <asp:TextBox ID="txtUpdateDateofBirth"
                                                                    onfocus="(this.type='date')" CssClass="form-control"
                                                                    runat="server"></asp:TextBox><br />
                                                                <asp:Button ID="btnUpdateDateofBirth" runat="server"
                                                                    CssClass="btn btn-primary btn-block updateDOB"
                                                                    Text="Update Date of Birth" />

                                                                <asp:Label ID="lblDOBMessage" runat="server" Text="">
                                                                </asp:Label>
                                                                <div class="aler aler--primary hide" id="divAlert2"
                                                                    style="text-align:center;" runat="server">Date of
                                                                    Birth Successfully Updated</div>
                                            </div>
                                            <%-- <div class="modal-footer">
                                                <asp:Button ID="btnHome" class="btn btn-success btn-block"
                                                    runat="server" Text="Back to Dashboard" OnClick="goHome" />
                                        </div>--%>
                                    </div>
                                    <%--<footer>
                                        <a href="#" class="js-modal-close"
                                            style="font-weight:900;font-size:large;">Close</a>
                                        </footer>--%>

                                </div>
                                <div class='modal-overlay' style='opacity:0.9!important;'></div>
                                </div>


                                <div class="container">
                                    <div id="myRCNumberModal" class="modal-box"
                                        style="width:400px !important;top:20% !important;">
                                        <header>
                                            <%--<a href="#" class="js-modal-close close">×</a>--%>
                                                <%--<div id="Div1" runat="server">BVN Verification
                                    </div> --%>
                                    <div class="alert alert-danger">
                                        RCNumber Verification
                                    </div>
                                    <hr />
                                    <div class="alert alert-warning" id="myRCNumber">
                                        The RCNumber provided during registration is invalid. Kindly supply the valid
                                        RCNumber.
                                    </div>

                                    </header>
                                    <div class="modal-body" style="margin:0 auto !important;">
                                        <div class="modal-body" style="padding:0px 0px !important">
                                            <%--<p class="text-center">
                                                <%=appendPaymentStatus%>
                                                    </p>--%>
                                                    <p class="text-center">
                                                        <%=OTPMessage%>
                                                    </p>
                                                    <asp:TextBox ID="txtRCNumber" CssClass="form-control"
                                                        runat="server"></asp:TextBox><br />
                                                    <asp:Button ID="btnRCNumber" runat="server"
                                                        CssClass="btn btn-primary btn-block updateRCNumber"
                                                        Text="Update RCNumber" />

                                                    <asp:Label ID="lblRCNumberMessage" runat="server" Text="">
                                                    </asp:Label>
                                                    <div class="aler aler--primary hide" id="divRCNumberAlert"
                                                        style="text-align:center;" runat="server">RCNumber Successfully
                                                        Updated</div>
                                        </div>
                                        <%-- <div class="modal-footer">
                                            <asp:Button ID="btnHome" class="btn btn-success btn-block" runat="server"
                                                Text="Back to Dashboard" OnClick="goHome" />
                                    </div>--%>
                                </div>
                                <%--<footer>
                                    <a href="#" class="js-modal-close"
                                        style="font-weight:900;font-size:large;">Close</a>
                                    </footer>--%>

                                    </div>
                                    <div class='modal-overlay' style='opacity:0.9!important;'></div>
                                    </div>


            </form>
        </body>
        <script>
            var seconds = 10; // seconds for HTML
            var foo; // variable for clearInterval() function

            function redirect() {
                document.location.href = 'B2COTP.aspx';
            }
            function updateSecs() {
                document.getElementById("seconds").innerHTML = seconds;
                seconds--;
                if (seconds == -1) {
                    clearInterval(foo);
                    redirect();
                }
            }
            function iniiCountdownTimer() {
                foo = setInterval(function () {
                    updateSecs()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {

                    iniiCountdownTimer();
                }
            });
        </script>
        <script>
            $(function () {

                //var appendthis = ("<div class='modal-overlay js-modal-close' style='opacity:0.9!important;'></div>");

                //$("a[data-modal-id]").click(function (e) {
                //    e.preventDefault();
                //    $("body").append(appendthis);
                //    $(".modal-overlay").fadeTo(500, 0.7);
                //    //$(".js-modalbox").fadeIn(500);
                //    var modalBox = $(this).attr('data-modal-id');
                //    $("#" + modalBox).fadeIn($(this).data());
                //});

                //$(".js-modal-close, .modal-overlay").click(function () {
                //    $(".modal-box, .modal-overlay").fadeOut(500, function () {
                //        $(".modal-overlay").remove();
                //    });
                //});

                $(window).resize(function () {
                    $(".modal-box").css({
                        top: ($(window).height() - $(".modal-box").outerHeight()) / 2,
                        left: ($(window).width() - $(".modal-box").outerWidth()) / 2
                    });
                });

                $(window).resize();

            });
        </script>
        <script>
            var secondsBVN = 5; // seconds for HTML
            var fooBVN; // variable for clearInterval() function

            function redirectBVN() {
                $("#myDateofBirthModal").show();
                $("#myModal").hide();
            }

            function updateSecsBVN() {
                //document.getElementById("seconds").innerHTML = seconds;
                secondsBVN--;
                if (secondsBVN == -1) {
                    clearInterval(fooBVN);
                    redirectBVN();
                }
            }

            function inimyBVNCountdownTimer() {
                fooBVN = setInterval(function () {
                    updateSecsBVN()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyBVNCountdownTimer();
                }
            });
        </script>
        <script>
            var secondsDate = 5; // seconds for HTML
            var fooDate; // variable for clearInterval() function

            function redirectt() {
                $("#popup").show();
                $("#myDateofBirthModal").hide();
            }
            function updateSecsDob() {
                //document.getElementById("seconds").innerHTML = seconds;
                secondsDate--;
                if (secondsDate == -1) {
                    clearInterval(fooDate);
                    redirectt();
                }
            }
            function inimyDateCountdownTimer() {
                fooDate = setInterval(function () {
                    updateSecsDob()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyDateCountdownTimer();
                }
            });
        </script>
        <script>
            var secondsName = 5; // seconds for HTML
            var fooName; // variable for clearInterval() function

            function redirectName() {
                $("#success").show();
                $("#popup").hide();
                iniiCountdownTimer();
            }
            function updateSecsName() {
                //document.getElementById("seconds").innerHTML = seconds;
                secondsName--;
                if (secondsName == -1) {
                    clearInterval(fooName);
                    redirectName();
                }
            }
            function inimyNameCountdownTimer() {
                fooName = setInterval(function () {
                    updateSecsName()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyNameCountdownTimer();
                }
            });
        </script>

        <script>
            var secondsBVNName = 5; // seconds for HTML
            var fooBVNName; // variable for clearInterval() function

            function redirectBVNName() {

                $("#popup").show();
                $("#myDateofBirthModal").hide();
                $("#myModal").hide();
            }
            function updateSecsBVNName() {
                //document.getElementById("seconds").innerHTML = seconds;
                secondsBVNName--;
                if (secondsBVNName == -1) {
                    clearInterval(fooBVNName);
                    redirectBVNName();
                }
            }
            function inimyBVNNameCountdownTimer() {
                fooBVNName = setInterval(function () {
                    updateSecsBVNName()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyBVNNameCountdownTimer();
                }
            });
        </script>
        <script>
            var secondsBVNSuccess = 5; // seconds for HTML
            var fooBVNSuccess; // variable for clearInterval() function

            function redirectBVNSuccess() {
                $("#success").show();
                $("#popup").hide();
                $("#myModal").hide();
                iniiCountdownTimer();
            }
            function updateSecsBVNSuccess() {
                secondsBVNSuccess--;
                if (secondsBVNSuccess == -1) {
                    clearInterval(fooBVNSuccess);
                    redirectBVNSuccess();
                }
            }
            function inimyBVNSuccessCountdownTimer() {
                console.log("Called");
                fooBVNSuccess = setInterval(function () {
                    updateSecsBVNSuccess()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyBVNSuccessCountdownTimer();
                }
            });
        </script>
        <script>
            var secondsDOBSuccess = 5; // seconds for HTML
            var fooDOBSuccess; // variable for clearInterval() function

            function redirectDOBSuccess() {
                $("#success").show();
                $("#myDateofBirthModal").hide();
                $("#popup").hide();
                $("#myModal").hide();
                iniiCountdownTimer();
            }
            function updateSecsDOBSuccess() {
                secondsDOBSuccess--;
                if (secondsDOBSuccess == -1) {

                    clearInterval(fooDOBSuccess);
                    redirectDOBSuccess();
                }
            }
            function inimyDOBSuccessCountdownTimer() {
                fooDOBSuccess = setInterval(function () {
                    updateSecsDOBSuccess()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyDOBSuccessCountdownTimer();
                }
            });
        </script>

        <script>
            var secondsRCSuccess = 5; // seconds for HTML
            var fooRCSuccess; // variable for clearInterval() function

            function redirectRCSuccess() {
                $("#success").show();
                $("#myRCNumberModal").hide();
                iniiCountdownTimer();
            }
            function updateSecsRCSuccess() {
                secondsRCSuccess--;
                if (secondsRCSuccess == -1) {

                    clearInterval(fooRCSuccess);
                    redirectRCSuccess();
                }
            }
            function inimyRCSuccessCountdownTimer() {
                fooRCSuccess = setInterval(function () {
                    updateSecsRCSuccess()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyRCSuccessCountdownTimer();
                }
            });
        </script>
        <script>
            var secondsPhoneEmailSuccess = 5; // seconds for HTML
            var fooPhoneEmailSuccess; // variable for clearInterval() function

            function redirectPhoneEmailSuccess() {
                $("#RcnumberFeedbackModal").show();
                $("#myRCNumberModal").hide();

            }
            function updateSecsPhoneEmailSuccess() {
                secondsPhoneEmailSuccess--;
                if (secondsPhoneEmailSuccess == -1) {

                    clearInterval(fooPhoneEmailSuccess);
                    redirectPhoneEmailSuccess();
                }
            }
            function inimyPhoneEmailSuccessCountdownTimer() {
                fooPhoneEmailSuccess = setInterval(function () {
                    updateSecsPhoneEmailSuccess()
                }, 1000);
            }
            $(document).ready(function () {
                if (typeof (countdownTimer) != "undefined") {
                    inimyPhoneEmailSuccessCountdownTimer();
                }
            });
        </script>

    </html>