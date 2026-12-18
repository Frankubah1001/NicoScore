<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="SetupAccount_old.aspx.cs" Inherits="SetupAccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .QRimg {
            display: none;
        }
        #rbnEmail, #rbnSMS, #rbnGoogle, #rbnDisable
        {
            margin: -5px 0 0!important;
        }
        .form-check-label{
            display: inline-block!important;
            padding-left: 10px
        }
        .textInfo{
            padding-top: 10px;
            padding-left: 26px;
            width: 60%;
        }
        .alert {
	 padding: 15px 30px;
	 margin-bottom: 15px;
	 border-radius: 3px;
	 border-bottom: 3px solid #22303d;
	 letter-spacing: 0.5px;
	 color: rgba(255, 255, 255, .8);
	 background-image: linear-gradient(#4f6f8f, #34495e);
	 box-shadow: 0 5px 10px rgba(0, 0, 0, .3);
}
 .alert--primary {
	 padding: 15px 30px;
	 margin-bottom: 15px;
	 border-radius: 3px;
	 border-bottom: 3px solid #217dbb;
	 letter-spacing: 0.5px;
	 color: rgba(255, 255, 255, .8);
	 background-image: linear-gradient(#75b9e7, #3498db);
	 box-shadow: 0 5px 10px rgba(0, 0, 0, .3);
}
        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="dashboard" runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ModuleTitle" runat="Server">
    <div class="alert alert--primary" id="divAlert" style="text-align:center;" visible="false" runat="server" >To ensure the safety of your account,please setup a 2-Factor Authentication method before you subscribe.</div>
    <div class="module-head">
        <h3>2-Factor Authentication</h3>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="alert alert-success mt-3" style="text-align: center; margin: 30px 50px;" runat="server" id="AuthSuccess" role="alert"></div>
    <div class="alert alert-danger mt-3" style="text-align: center; margin: 30px 50px;" runat="server" id="AuthFail" role="alert"></div>
    <div class="col-md-12" style="margin: 30px 50px;">
        <div class="card">
            <div class="card-body">
                <div class="card">
                    <div class="row">
                        <div class="form-check">
                            <asp:RadioButton ID="rbnEmail" CssClass="form-check-input" type="radio" name="authentication" GroupName="Authenticate" value="1" onclick="show1();" runat="server" />
                            <label class="form-check-label" style="font-size: 20px;" for="emailauth">
                                E-mail
                            </label>
                            <div style="color: red; display: inline-block; padding-left: 10px; width: 27em;" visible="false" runat="server" id="emailAlert" class="invalid-feedback">
                                This feature has been disabled because we don't have your email address. You can provide it below
                            </div>
                            <p class="textInfo" style="width: 60%;">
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
                        <asp:RadioButton ID="rbnSMS" CssClass="form-check-input" name="authentication" GroupName="Authenticate" value="2" onclick="show1();" type="radio" runat="server" />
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
                        <asp:RadioButton ID="rbnGoogle" type="radio" CssClass="form-check-input" GroupName="Authenticate" runat="server" onclick="show2();" value="3" />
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
                                        <div class="col-md-6">
                                            <asp:Image ID="imgQrCode" runat="server" />
                                            <%--<a href="SetupAccount.aspx"><i class="fa fa-refresh fa-2x"" aria-hidden="true" title="Refresh"></i></a>--%>
                                        </div>
                                        <div class="col-md-3" style="padding-left: 40px;">
                                            <div>
                                                <span style="font-weight: bold; font-size: 14px;">Secret Key:</span>
                                            </div>
                                            <div>
                                                <asp:Label runat="server" ID="lblManualSetupCode"></asp:Label>
                                            </div>
                                        </div>
                                        <!--Textbox for pin input--->
                                        <div class="col-md-6">
                                            <div class="input-group mt-3" style="width: 60%; padding-left: 40px; padding-top: 12px;">
                                                <label for="Pintextbox">Please enter the PIN on your Google Authenticator app</label>
                                                <asp:TextBox ID="txtPin" CssClass="form-control" placeholder="Enter PIN" runat="server" aria-describedby="basic-addon2" autocomplete="off"></asp:TextBox>

                                                <div class="input-group-append">
                                                    <asp:Button ID="btnSubmitPIN" type="button" CssClass="btn btn-success btnPIN" runat="server" Text="Enter" />
                                                </div>
                                                <br />
                                                <p class="alert alert-primary mt-3 hide" id="Result" role="alert">
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div id="accordion">
                            <div class="card">
                                <div class="card-header" id="headingOne">
                                    <h5 class="mb-0">
                                        <button class="btn btn-link" data-toggle="collapse" data-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne" onclick="sayHi(event);">
                                            How does Google Authenticator work?
                                        </button>
                                    </h5>
                                </div>

                                <div id="collapseOne" class="collapse" aria-labelledby="headingOne" data-parent="#accordion" style="padding-left: 60px;">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="section">
                                                    <h5 class="text-info">Step 1: Install Google Authenticator  
                                                    </h5>
                                                    <p>Please download and install Google Authenticator on your IPhone/IPad/Android device, if already not installed.</p>
                                                </div>
                                            </div>

                                            <div class="col-md-12" style="margin-top: 35px;">
                                                <div class="section">
                                                    <h5 class="text-info">Step 2: Link your device to your account:  
                                                    </h5>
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
                <br />
                <br />
                <%--<div class="row" runat="server" visible="false" id="DisableAuth" style="margin-bottom: 40px;">
                    <div class="form-check">
                        <asp:RadioButton ID="rbnDisable" type="radio" CssClass="form-check-input" GroupName="Authenticate" runat="server" value="0" onclick="show1();" />
                        <label class="form-check-label" style="font-size: 20px;" for="disableauth">
                            Disable 2-Factor Authenticator<sup style="font-size: 50%">(not recommended)</sup>
                        </label>
                        <p style="width: 60%;">
                        </p>
                    </div>
                </div>--%>
                <div class="row">
                    <asp:Button ID="btnSubmit" CssClass="btn btn-success" runat="server" Text="Enable" OnClick="btnSubmit_Click" />
                </div>
                    </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="Scripts" runat="Server">
    <script>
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
                        $("#Result").removeClass('alert-primary').addClass('alert-success').html("Success!! Google authentication process complete. <br /><br />Please click the button below to complete the registration of your chosen 2-Factor Authentication method.");
                        $(this).addClass('alert-primary').removeClass('alert-success')
                    }
                    else {
                        $("#Result").addClass('show')
                        $("#Result").removeClass('alert-primary').addClass('alert-danger').html("The PIN is not correct, please try again.");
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

