<%@ Page Language="C#" AutoEventWireup="true" CodeFile="B2CLandingPage.aspx.cs" Inherits="B2CLandingPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <!-- The above 3 meta tags *must* come first in the head; any other head content must come *after* these tags -->
    <meta
        name="description"
        content="Borrow - is the loan company, Business Website Template." />
    <meta
        name="keywords"
        content="business, b2c, firstcentral" />
    <title>FirstCentral B2C</title>
    <!-- Bootstrap -->
    <link href="css/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <link rel="stylesheet" href="../../../cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.css" />
    <link href="css/fontello.css" rel="stylesheet" />
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700%7CMerriweather:300,300i,400,400i,700,700i"
        rel="stylesheet" />

    <link href="css/navbar.css" rel="stylesheet" />
    <link rel="icon" href="images/favicon-1.png" sizes="32x32" />
    <link rel="icon" href="images/favicon-2.png" sizes="192x192" />
    <link href="https://fonts.googleapis.com/css?family=Barlow+Semi+Condensed" rel="stylesheet" />

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.6/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0-beta.2/js/bootstrap.min.js"></script>
    <script type="text/javascript" src="assets/scripts/Login.js"></script>
    <style>
        body {
            font-family: 'Barlow Semi Condensed', sans-serif;
        }

        .main-section {
            margin: 0 auto;
            margin-top: 100px;
            background-color: #fff;
            border-radius: 5px;
            padding: 0px;
        }

        .user-img {
            margin-top: -50px;
        }

            .user-img img {
                height: 100px;
                width: 100px;
            }

        .user-name {
            margin: 10px 0px;
        }

            .user-name h1 {
                font-size: 30px;
                color: #676363;
            }

            .user-name button {
                position: absolute;
                top: -50px;
                right: 20px;
                font-size: 30px;
            }

        .form-input button {
            width: 100%;
            margin-bottom: 20px;
        }

        .link-part {
            border-radius: 0px 0px 5px 5px;
            background-color: #ECF0F1;
            padding: 15px;
            border-top: 1px solid #c2c2c2;
        }

        /*.open-modal {
            margin-top: -51px !important;
        }*/

        #lblMessage {
            color: #f02849;
        }

        .btn-outline-primary:hover {
            color: #fff;
            background-color: #1877f2 !important;
            border: 1px solid #15549a;
        }
        #btnLogin{
            width: 100%; 
            margin-bottom: 20px; 
            background-color: #1877f2; 
            color: white; 
            border: none; 
            font-size: 17px; 
            font-weight: bold; 
            text-transform: none!important; 
            font-family: Helvetica, Arial, sans-serif;
        }
        .hide{
            display: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sticky-top">
            <div class="collapse searchbar" id="searchbar">
                <div class="search-area bg-white">
                    <div class="container">
                        <div class="row">
                            <div class="offset-lg-3 col-lg-6 col-md-12 col-sm-12 col-12">
                                <div class="input-group">
                                    <input
                                        type="text"
                                        class="form-control"
                                        placeholder="Search for..." />
                                    <span class="input-group-btn">
                                        <button class="btn btn-secondary" type="button">Go!</button>
                                    </span>
                                    <div class="btn-close">
                                        <a
                                            class="close"
                                            aria-label="Close"
                                            data-toggle="collapse"
                                            href="#searchbar"
                                            aria-expanded="false">
                                            <span aria-hidden="true" class="fas fa-times"></span></a>
                                    </div>
                                </div>
                                <!-- /input-group -->
                            </div>
                            <!-- /.col-lg-6 -->
                        </div>
                    </div>
                </div>
            </div>
            <div class="bg-white">
                <nav class="navbar navbar-expand-lg navbar-light bg-white py-lg-3 border-top border-bottom">
                    <div class="container">
                        <a href="index.html">
                            <img src="images/FirstCentralAPPROVEDLogo.png" alt="FirstCentral B2C" /></a>
                    </div>
                </nav>
            </div>
        </div>
        <div class="bg-light">
            <div class="container">
                <div class="row d-flex align-items-center">
                    <div class="col-lg-5 col-md-12 col-12">
                        <div class="p-3 p-lg-0">
                            <h1 class="display-5">Get Your Credit Score - It's FREE</h1>
                            <p>
                                The smart choice when it comes to finding credit that’s just
                right for you
                            </p>
                            <div class="mb-4">
                                <div class="row justify-content-between">
                                    <div class="col-6">
                                        <a href="SignUp_New.aspx" class="btn btn-secondary">Sign up</a>
                                    </div>

                                    <div class="col-6 open-modal text-center">
                                        <a href="#myModal" class="btn btn-outline-primary" data-toggle="modal">Login</a>
                                    </div>
                                </div>
                                
                                <div class="mb-4">
                                     <div class="col-12 text-center">
                                        <a href="Forgot.aspx" class="btn btn-outline-success" style="margin-right: 40px; margin-top: 20px;">Forgot Password</a>
                                    </div>
                                </div>

                                <div id="myModal" class="modal fade text-center">
                                    <div class="modal-dialog">
                                        <div class="col-lg-8 col-sm-8 col-12 main-section">
                                            <div class="modal-content">
                                                <div class="col-lg-12 col-sm-12 col-12 user-img">
                                                    <img src="images/algiz-app-packaging-man-01.png">
                                                </div>
                                                <div class="col-lg-12 col-sm-12 col-12 user-name">
                                                    <h1>User Login</h1>
                                                    <button type="button" class="close" data-dismiss="modal">×</button>
                                                </div>
                                                <div class="col-lg-12 col-sm-12 col-12 form-input">
                                                    <div class="login" id="Login">
                                                        <div class="form-group">
                                                            <asp:TextBox ID="txtEmail" autocomplete="off" class="form-control" placeholder="Email" runat="server"></asp:TextBox>
                                                        </div>
                                                        <div class="form-group">
                                                            <asp:TextBox ID="txtPassword" autocomplete="off" class="form-control" TextMode="Password" placeholder="Password" runat="server"></asp:TextBox>
                                                        </div>
                                                        <button ID="btnLogin" class="sendInfo btn btn-outline-primary" runat="server">
                                                            <span class="spinner-border spinner-border-sm loadSpinner hide" role="status" aria-hidden="true"></span>
                                                            <span class="sr-only loadSpinner hide">Loading...</span>
                                                            Submit
                                                        </button>
                                                        <br />

                                                    </div>
                                                </div>
                                                <div class="col-lg-12 col-sm-12 col-12 form-input">
                                                    <div class="OTP" style="display: none;" id="otpModal">
                                                        <div class="form-group">
                                                            <asp:TextBox ID="txtOTP" Style="padding: .375rem .75rem;" class="form-control" placeholder="One-Time Password" runat="server"></asp:TextBox>
                                                        </div>
                                                        <asp:Label ID="lblComment" Visible="false" runat="server" Text=""></asp:Label>
                                                        <button ID="btnSubmit" class="sendOTP btn btn-primary" runat="server">
                                                            <span class="spinner-border spinner-border-sm loadSpinner hide" role="status" aria-hidden="true"></span>
                                                            <span class="sr-only loadSpinner hide">Loading...</span>
                                                            Click to Login
                                                        </button>
                                                        <button class="resendOTP btn btn-warning hide">
                                                            <span class="spinner-border spinner-border-sm loadSpinner hide" role="status" aria-hidden="true"></span>
                                                            <span class="sr-only loadSpinner hide">Loading...</span>
                                                            Resend OTP
                                                        </button>
                                                        <br />
                                                        <br />
                                                    </div>
                                                    <div>
                                                        <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                                                        <span id="divVerificationLink" style="display: none; color: #f02849;" runat="server">Account not verified.
                                                        <asp:LinkButton ID="lnkVerification" CssClass="sendVerificationEmail" runat="server">
                                                            Click </asp:LinkButton>
                                                            to send verification link to your email
                                                        </span>
                                                    </div>
                                                </div>


                                                <br />
                                                <br />
                                                <div class="col-lg-12 col-sm-12 col-12 link-part">
                                                    <a href="Forgot.aspx" target="_blank">Forgot Password?</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


                                <!--<a href="#!" class="btn btn-outline-primary">Login</a>-->
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-7 col-md-7 col-12 d-md-none d-lg-block">
                        <div class="pdt60">
                            <img
                                src="images/hero-creditstore.png"
                                alt="FirstCentral B2C"
                                class="img-fluid" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="section-space80 bg-white">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 col-md-12 col-12">
                        <div class="mb-5 text-center">
                            <h1>How the service works</h1>
                            <p>
                                Being aware of your credit score may allow you to negotiate a
                better rate
                                <br />
                                with some lenders.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-3 col-md-6 col-12 center">
                        <div class="card bg-white">
                            <div class="card-body">
                                <img src="icon/icon-1.svg" alt="FirstCentral B2C" class="mb-4 icon-lg" />
                                <p>
                                    Fill out your profile so that we can accurately determine your
                  credit rating.
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-12">
                        <div class="card bg-white">
                            <div class="card-body">
                                <img src="icon/icon-2.svg" alt="FirstCentral B2C" class="mb-4 icon-lg" />
                                <p>
                                    We got your form request and We will make your personal
                  rating and solutions.
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-12">
                        <div class="card bg-white">
                            <div class="card-body">
                                <img src="icon/icon-3.svg" alt="FirstCentral B2C" class="mb-4 icon-lg" />
                                <p>
                                    We will offer you recommendations on how to improve your
                  rating.
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-12">
                        <div class="card bg-white">
                            <div class="card-body">
                                <img src="icon/icon-4.svg" alt="FirstCentral B2C" class="mb-4 icon-lg" />
                                <p>
                                    An additional bouns for cutomers with a good rating is a
                  credit solution from banks online.
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <hr class="pdt100 mt100" />
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 col-md-12 col-12">
                        <div class="mb60 text-center">
                            <h1>We’ll help you make smarter choices</h1>
                            <p>
                                We’ve got the data that matters. We use it to benefit you best
                by finding
                                <br />
                                credit cards and personal loans that you’re more likely to get.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="row align-items-center">
                    <div class="offset-lg-1 col-lg-4 col-md-6 col-12">
                        <div class="media align-items-center mb-4">
                            <img
                                src="images/avatar-1.png"
                                class="mr-3 icon-md icon-shape rounded-circle"
                                alt="..." />
                            <div class="media-body">
                                <h5 class="mb-0">Hi, John Okon</h5>
                            </div>
                        </div>
                        <h5 class="mb-3">Your credit card result</h5>
                        <div class="card bg-white mb-3 shadow">
                            <span class="badge badge-info badge-rate font-11 float-right">Guaranteed Rate</span>
                            <div class="card-body p-4">
                                <div class="media align-items-center">
                                    <img src="images/card-1.png" alt="FirstCentral B2C" class="mr-3 w-25" />
                                    <div class="media-body">
                                        <h6 class="mb-1">Improve my credit score</h6>
                                        <p class="font-10 mb-0">
                                            <span class="font-14 text-dark">100%</span>
                                            <span class="mr-1">Guaranteed APR</span>
                                            <span><i class="fas fa-check-circle mr-1 text-success"></i>Pre Approved</span>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="card bg-white mt-2 mb-3 shadow">
                            <div class="card-body p-4">
                                <div class="media align-items-center">
                                    <img src="images/card-2.png" alt="FirstCentral B2C" class="mr-3 w-25" />
                                    <div class="media-body">
                                        <h6 class="mb-1">Get credit score analysis</h6>
                                        <p class="font-10 mb-0">
                                            <span class="font-14 text-dark">100%</span>
                                            <span class="mr-1">Guaranteed APR</span>
                                            <span><i class="fas fa-check-circle mr-1 text-success"></i>Pre Approved</span>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="card bg-white shadow">
                            <div class="card-body p-4">
                                <div class="media align-items-center">
                                    <img src="images/card-3.png" alt="FirstCentral B2C" class="mr-3 w-25" />
                                    <div class="media-body">
                                        <h6 class="mb-1">Check my credit score</h6>
                                        <p class="font-10 mb-0">
                                            <span class="font-14 text-dark">100%</span>
                                            <span class="mr-1">Guaranteed APR</span>
                                            <span>
                                                <img
                                                    src="images/dougnut-small.svg"
                                                    alt="FirstCentral B2C"
                                                    class="mr-1 icon" />
                                                Eligiblity</span>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="offset-lg-1 col-lg-5 col-md-6 col-12">
                        <div class="media mb-5">
                            <img src="images/analytics.png" class="mr-4" alt="..." />
                            <div class="media-body">
                                <h3 class="mt-0">Eligibility</h3>
                                See how likely you are to be accepted for certain offers, before
                applying
                            </div>
                        </div>
                        <div class="media mb-5">
                            <img src="images/approved.png" class="mr-4" alt="..." />
                            <div class="media-body">
                                <h3 class="mt-0">Pre-approval</h3>
                                Our green tick gives you the green-light to apply with
                confidence
                            </div>
                        </div>
                        <div class="media">
                            <img src="images/skills.png" class="mr-4" alt="..." />
                            <div class="media-body">
                                <h3 class="mt-0">Guaranteed rates</h3>
                                These rates are guaranteed, so the rate you see, is the rate
                you’ll get
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="section-space80 bg-primary">
            <div class="container">
                <div class="row">
                    <div class="offset-lg-3 col-lg-6 col-md-12 col-12">
                        <div class="text-center">
                            <h1 class="text-white">Get started - it's Easy!</h1>
                            <p class="text-white">
                                Receive & understand your credit score and access relevant
                financial information & offers.
                            </p>
                            <a href="SignUp_New.aspx" class="btn btn-secondary">Get Started Now!!</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="container">
            <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
                <div class="mt-5">
                    <p align="center">
                        Copyright © 2020 FirstCentral Credit Bureau. All
              Rights Reserved.
                    </p>
                </div>
            </div>
        </div>
        <!-- back to top icon -->
        <a href="#0" class="cd-top" title="Go to top">Top</a>

    </form>
    <!-- jQuery (necessary for Bootstrap's JavaScript plugins) -->
    <script src="js/jquery.min.js"></script>
    <!-- Include all compiled plugins (below), or include individual files as needed -->
    <script src="js/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="js/main.js"></script>
    <!-- Back to top script -->
    <script src="js/back-to-top.js"></script>
</body>
</html>
