<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="SetupAccount.aspx.cs" Inherits="SetupAccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .QRimg {
            display: none;
            max-width: 100%;
        }

        #rbnEmail, #rbnSMS, #rbnGoogle, #rbnDisable {
            margin: -5px 0 0 !important;
        }

        .form-check-label {
            display: inline-block !important;
            padding-left: 10px

        }

        #txtPin{
            border: 1px solid #eee;
            height: fit-content;
            margin-right: 10px;
            padding-left: 8px;
        }

        .hide{
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" Runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Authentication</li>
    </ol>
    <h6 class="font-weight-bolder mb-0">2-Factor Authentication</h6>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" Runat="Server">
    <div class="col-lg-8 col-md-12 col-sm-12 centerDiv">
        <div class="alert alert-success mt-3" style="text-align: center; margin: 30px 50px;" runat="server" id="AuthSuccess" role="alert"></div>
        <div class="alert alert-danger mt-3" style="text-align: center; margin: 30px 50px;" runat="server" id="AuthFail" role="alert"></div>
        <div class="card">
            <div class="card-header">
                <div class="alert alert-info text-white" id="divAlert" style="text-align: center;" visible="false" runat="server">To ensure the safety of your account, please setup a 2-Factor Authentication method before you subscribe.</div>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="form-check">
                        <asp:RadioButton ID="rbnEmail" CssClass="form-check-input" name="authentication" GroupName="Authenticate" value="1" onclick="show1();" runat="server" />
                        <label class="form-check-label" style="font-size: 20px;" for="emailauth">
                            E-mail
                        </label>
                        <div style="color: red; display: inline-block; padding-left: 10px; width: 27em;" visible="false" runat="server" id="emailAlert" class="invalid-feedback">
                            This feature has been disabled because we don't have your email address. You can provide it below
                        </div>
                        <p class="textInfo" >
                            Using an email as a means of authentication means that when you login with the correct username and password,
                            a 6-digit (Timed One Time Password)TOTP will be sent to your provided email address. You will be asked to provide this 
                            password before your session can be created.
                        </p>
                    </div>
                </div>
                <br />
                <br />
                <div class="row">
                    <div class="form-check">
                        <asp:RadioButton ID="rbnSMS" CssClass="form-check-input" name="authentication" GroupName="Authenticate" value="2" onclick="show1();" runat="server" />
                        <label class="form-check-label" style="font-size: 20px;" for="smsauth">
                            SMS
                        </label>
                        <div style="color: red; display: inline-block; padding-left: 10px; width: 27em;" runat="server" visible="false" id="smsAlert" class="invalid-feedback">
                            This feature has been disabled because we don't 
                            have your phone number. You can provide it below
                        </div>
                        <p class="textInfo">
                            Using SMS as means of authentication means that when you login with the correct username and password,
                            a 6-digit (Timed One Time Password)TOTP will be sent to your provided phone number through SMS. You will be asked to provide this 
                            password before your session can be created.
                        </p>
                    </div>
                </div>
                <br />
                <br />

                <div class="row">
                    <div class="form-check">
                        <asp:RadioButton ID="rbnGoogle" CssClass="form-check-input" GroupName="Authenticate" runat="server" onclick="show2();" value="3" />
                        <label class="form-check-label" style="font-size: 20px;" for="googleauth">
                            Google Authenticator 
                        </label>
                        <p class="textInfo">
                            This option allows you to set up 2-Step Verification, using the Google Authenticator app to receive codes.
                            The best part is, <b>it works even if you don’t have an Internet connection or mobile service. </b>
                        </p>
                        <div class="row QRimg" runat="server" id="QrCode">
                            <div class="col-md-12">
                                <div class="card">
                                    <div class="card-body">
                                        <div class="col-md-6 col-sm-12">
                                            <!-- <asp:Image ID="imgQrCode"  runat="server" /> -->
                                            <qr-code id="imgQrCodes"> </qr-code>
                                            <!-- <%--<a href="SetupAccount.aspx"><i class="fa fa-refresh fa-2x"" aria-hidden="true" title="Refresh"></i></a>--%> -->
                                        </div>
                                        <div class="col-md-3 col-sm-12" style="padding-left: 40px;">
                                            <div>
                                                <span style="font-weight: bold; font-size: 14px;">Secret Key:</span>
                                            </div>
                                            <div>
                                                <asp:Label runat="server" ID="lblManualSetupCode"></asp:Label>
                                            </div>
                                        </div>
                                        <!--Textbox for pin input--->
                                        <div class="col-md-6 col-sm-12">
                                            <div class="form-inline">
                                                    <label for="inputPassword2">Please enter the PIN on your Google Authenticator app</label>
                                                <div class="form-group mx-sm-3 mb-2" style="display: flex;">
                                                    <asp:TextBox ID="txtPin" CssClass="form-control" placeholder="Enter PIN" runat="server" aria-describedby="basic-addon2" autocomplete="off"></asp:TextBox>
                                                    <asp:Button ID="btnSubmitPIN" type="button" CssClass="btn btn-success btnPIN b-2" runat="server" Text="Enter" />
                                                </div>
                                                <p class="alert alert-primary mt-3 hide" id="Result" role="alert"></p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-12">
                                <div class="accordion" id="accordionExample">
                                    <div class="accordion-item">
                                        <h2 class="accordion-header" id="headingTwo">
                                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                                                <h5 style="color: darkblue;">How does Google Authenticator work?</h5>
                                            </button>
                                        </h2>
                                        <div id="collapseTwo" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#accordionExample">
                                            <div class="accordion-body">
                                                <div class="row">
                                                    <div class="col-md-12 col-sm-12">
                                                        <div class="section">
                                                            <h6 class="text-info">Step 1: Install Google Authenticator</h6>
                                                            <p>Please download and install Google Authenticator on your IPhone/IPad/Android device, if already not installed.</p>
                                                        </div>
                                                    </div>

                                                    <div class="col-md-12 col-sm-12" style="margin-top: 35px;">
                                                        <div class="section">
                                                            <h6 class="text-info">Step 2: Link your device to your account:</h6>
                                                            <p>You have two options to link your device to your account:</p>
                                                            <p>
                                                                <u><b>Using QR Code:</b></u> Select<b> Scan a barcode</b>. If the Authenticator app cannot locate a barcode scanner app on your mobile device, 
                                                        you might be prompted to download and install one. If you want to install a barcode scanner app so you can complete the setup process, select Install, 
                                                        then go through the installation process. Once the app is installed, reopen Google Authenticator, then point your camera at the QR code on your computer 
                                                        screen.
                                                            </p>
                                                            <br />
                                                            <p>
                                                                <u><b>Using Secret Key:</b></u>
                                                                Select <b>Enter provided key</b>, then enter account name of your account in the <b>"Enter account name"</b> box. Next, enter the secret key appear on 
                                                        your computer screen in the <b>"Enter your key"</b> box. Make sure you've chosen to make the key Time based, then select Add.  
                                                            </p>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                    </div>
                </div>
                <br />
                <br />
                <div class="row centerDiv">
                    <asp:Button ID="btnSubmit" CssClass="btn bg-gradient-warning" runat="server" Text="Enable" OnClick="btnSubmit_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="scripts" Runat="Server">
    <script>
        
        window.addEventListener('DOMContentLoaded', (event) => {
            // Wait for the target element to be loaded
            const contentSource = document.getElementById('lblManualSetupCode');
            const qrCode = document.getElementById('imgQrCodes');

            // Check if the target element is loaded
            if (contentSource) {
                // Retrieve the content from the target element
                const content = contentSource.textContent;

                // var strContent = "otpauth%3A%2F%2Ftotp%2FB2C%3Fsecret%3D"+content+"%26issuer%3DFirstCentral%2520Credit%2520Bureau";
                // var strContent = "http://otpauth%3A%2F%2Ftotp%2FB2C%3Fsecret%3D"+content+"%26issuer%3DFirstCentral%2520Credit%2520Bureau";
                // var strContent = "otpauth://totp/Monwoe%20Fx%20Transaction?secret="+content+"&issuer=Monwoe%20Fx%20Transaction";
                // var strContent = "otpauth://totp/B2C%3Fsecret%3D"+content+"%26issuer%3DFirstCentral%2520Credit%2520Bureau";
                var strContent = "otpauth://totp/B2C%20?secret="+content+"&issuer=FirstCentral%20Credit%20Bureau";


                console.log(strContent);
                
                // Set the content as the contents attribute of the qr-code element
                qrCode.setAttribute('contents', strContent);
            }
        });
        function sayHi(e) {
            e.preventDefault();
        }
        function show1() {
            document.getElementById('QrCode').style.display = 'none';
        }
        function show2() {
            document.getElementById('QrCode').style.display = 'block';
        }

        $('.btnPIN').click(function (e) {
            e.preventDefault();
            var submitPin = $('#txtPin').val();
            $.ajax({
                type: "POST",
                url: "SetupAccount.aspx/submit",
                data: "{submit: " + submitPin + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () { },
                complete: function () { },
                success: function (feedback) {
                    feedback = feedback["d"];

                    feedback = JSON.parse(feedback);
                    if (feedback["data"] == "True") {
                        $("#Result").addClass('show')
                        $("#Result").removeClass('alert-primary hide').addClass('alert-success text-white').html("Success!! Google authentication process complete. <br /><br />Please click the button below to complete the registration of your chosen 2-Factor Authentication method.");
                        $(this).addClass('alert-primary').removeClass('alert-success')
                    }
                    else {
                        $("#Result").addClass('show')
                        $("#Result").removeClass('alert-primary hide').addClass('alert-danger text-white').html("The PIN is not correct, please try again.");
                        $(this).addClass('alert-primary').removeClass('alert-danger')
                    }
                },
                error: function () { }
            });
        });
    </script>
    <script>
        var seconds = 3; // seconds for HTML
        var foo; // variable for clearInterval() function

        function redirect() {
            document.getElementById("divAlert").style.display = "none";
        }

        function updateSecs() {
            //document.getElementById("seconds").innerHTML = seconds;
            seconds--;
            if (seconds == -1) {
                clearInterval(foo);
                redirect();
            }
        }
        function iniCountdownTimer() {
            foo = setInterval(function () {
                updateSecs()
            }, 1000);
        }
        $(document).ready(function () {
            if (typeof (countdownTimer) != "undefined") {

                iniCountdownTimer();
            }
        });
    </script>
</asp:Content>

