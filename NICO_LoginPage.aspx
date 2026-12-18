<%@ Page Language="C#" AutoEventWireup="true" CodeFile="NICO_LoginPage.aspx.cs" Inherits="NICO_LoginPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>NICO Login Page</title>

    <link rel="icon" href="NICO_Assets/images/favicon-1.png" sizes="32x32" />
    <link rel="icon" href="NICO_Assets/images/favicon-2.png" sizes="192x192" />

    <link href="NICO_Assets/css/LoginStyles.css" rel="stylesheet" />
    <link rel="stylesheet" href="NICO_Assets/css/bootstrap.min.css" />

    <%-- Font Awesome 6 for eye icon only — no jQuery, no extra deps --%>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        /* ── Brand buttons ── */
        .btn-more {
            background-color: #CC5500;
            color: white;
            border-radius: 10px;
            border: none;
        }
        .btn-more:hover, .btn-more:focus {
            background-color: navy;
            color: white;
        }
        .btn-outline-more {
            background-color: #fff;
            border-radius: 10px;
            border: 2px solid #CC5500;
            color: #CC5500 !important;
        }
        .btn-outline-more:hover, .btn-outline-more:focus {
            background-color: navy;
            color: white !important;
            border-color: navy;
        }

        /* ── .hide is used by Login.js to show/hide spinners & OTP block — do NOT remove ── */
        .hide { display: none !important; }

        /* ── Password wrapper + eye button ── */
        .pw-wrap { position: relative; }
        .pw-wrap .form-control { padding-right: 42px; }
        .pw-wrap .btn-eye {
            position: absolute;
            top: 50%; right: 10px;
            transform: translateY(-50%);
            background: none; border: none;
            padding: 0; line-height: 1;
            color: #6c757d; cursor: pointer; z-index: 4;
        }
        .pw-wrap .btn-eye:focus { outline: 2px solid #CC5500; border-radius: 3px; }

        /* ── Bootstrap validation ── */
        .form-control.is-invalid { border-color: #dc3545; background-image: none; }
        .form-control.is-valid   { border-color: #28a745; background-image: none; }

        .invalid-feedback {
            display: none; font-size: 0.81rem;
            color: #dc3545; margin-top: 4px;
        }
        .valid-feedback {
            display: none; font-size: 0.81rem;
            color: #28a745; margin-top: 4px;
        }
        .form-control.is-invalid ~ .invalid-feedback { display: block; }
        .form-control.is-valid   ~ .valid-feedback   { display: block; }

        /* For fields inside .pw-wrap the feedback is a sibling of the wrapper, not the input */
        .pw-wrap.is-invalid-wrap ~ .invalid-feedback { display: block; }
        .pw-wrap.is-valid-wrap   ~ .valid-feedback   { display: block; }
        .pw-wrap.is-invalid-wrap .form-control { border-color: #dc3545; }
        .pw-wrap.is-valid-wrap   .form-control { border-color: #28a745; }

     .server-message:not(:empty) {
    display: block;
    padding: 8px 12px;
    background: #f8d7da;
    border: 1px solid #f5c2c7;
    color: #842029;
    border-radius: 4px;
    margin-bottom: 10px;
}
    </style>
</head>

<body>
    <form runat="server" id="form1" novalidate>

        <div class="parent clearfix">

            <%-- Left panel --%>
            <div class="bg-illustration">
                <a href="NICO_LandingPage.aspx" class="text-decoration-none" style="text-decoration:none!important;">
                    <img src="NICO_Assets/images/snapcheck-transparent.png" style="width:115px;height:75px;" />
                </a>
                <div class="burger-btn">
                    <span></span><span></span><span></span>
                </div>
            </div>

            <%-- Right login panel --%>
            <div class="login">
                <div class="container">
                    <div align="center" style="width:54%;margin:0 auto;">
                        <h1>Login to access your account</h1>
                    </div>

                    <div class="login-form">

                        <%-- ID "lblMessagee" — .cs writes error messages here --%>
                        <asp:Label ID="lblMessagee" runat="server" Text=""></asp:Label>
                        <br />

                        <%-- ══════════════════════════════════════════
                             LOGIN FIELDS
                             Class "loginField" — Login.js references this div
                        ══════════════════════════════════════════ --%>
                        <div class="loginField">

                            <%-- Email --%>
                            <div class="form-group mb-3">
                                <%-- ID "txtEmail" — cs: txtEmail.Text + txtEmail.Attributes["AUTOCOMPLETE"] --%>
                                <asp:TextBox ID="txtEmail"
                                    autocomplete="off"
                                    CssClass="form-control"
                                    placeholder="Email"
                                    runat="server"></asp:TextBox>
                                <span class="invalid-feedback">Please enter a valid email address.</span>
                                <span class="valid-feedback">Looks good!</span>
                            </div>

                            <%-- Password + eye toggle --%>
                            <div class="form-group mb-3">
                                <div class="pw-wrap" id="pwWrapLogin">
                                    <%-- ID "txtPassword" — cs: txtPassword.Text + txtPassword.Attributes["AUTOCOMPLETE"] --%>
                                    <asp:TextBox ID="txtPassword"
                                        autocomplete="off"
                                        CssClass="form-control"
                                        TextMode="Password"
                                        placeholder="Password"
                                        runat="server"></asp:TextBox>
                                    <button type="button" class="btn-eye"
                                        data-target="<%= txtPassword.ClientID %>"
                                        aria-label="Show password">
                                        <i class="fa fa-eye" aria-hidden="true"></i>
                                    </button>
                                </div>
                                <span class="invalid-feedback">Password is required.</span>
                            </div>

                            <div class="remember-form">
                                <input type="checkbox" />
                                <span>Remember me</span>
                            </div>
                            <div class="forget-pass" style="margin-right:20px;">
                                <a href="Forgot.aspx">Forgot Password?</a>
                            </div>

                            <div class="row">
                                <div class="col-lg-6">
                                    <%--
                                        id="btnLogin" — Login.js binds its Ajax POST to this button
                                        class="sendInfo" — Login.js also selects by this class
                                        .loadSpinner spans — Login.js toggles these during Ajax
                                        All of the above MUST stay exactly as-is.
                                    --%>
                                    <button id="btnLogin" class="sendInfo btn btn-more float-right w-100" type="button">
                                        <span class="spinner-border spinner-border-sm loadSpinner hide"
                                            role="status" aria-hidden="true"></span>
                                        <span class="sr-only loadSpinner hide">Loading...</span>
                                        Submit
                                    </button>
                                </div>
                                <div class="col-lg-6">
                                    <a href="NICO_LandingPage.aspx" class="btn btn-outline-more w-100">HOME</a>
                                </div>
                            </div>

                        </div>
                        <%-- END .loginField --%>

                        <%-- ══════════════════════════════════════════
                             OTP FIELD
                             class "OTP_field hide" — Login.js shows this block after
                             a successful credential check that requires 2FA.
                        ══════════════════════════════════════════ --%>
                        <div class="OTP_field hide">
                            <div class="OTP" id="otpModal">

                                <div class="form-group mb-3">
                                    <%-- ID "txtOTP" — Login.js reads value to send VerifyOTP in Ajax --%>
                                    <asp:TextBox ID="txtOTP"
                                        Style="padding:.375rem .75rem;"
                                        CssClass="form-control"
                                        placeholder="One-Time Password"
                                        runat="server"></asp:TextBox>
                                    <span class="invalid-feedback">Please enter the OTP sent to you.</span>
                                    <span class="valid-feedback">OTP entered.</span>
                                </div>

                                <%-- ID "lblComment" — cs: lblComment.Visible / lblComment.Text --%>
                                <asp:Label ID="lblComment" Visible="false" runat="server" Text=""></asp:Label>

                                <%--
                                    id="btnSubmit" + class "sendOTP" — Login.js binds OTP-submit Ajax here
                                    .loadSpinner spans — Login.js toggles these
                                    All MUST stay exactly as-is.
                                --%>
                                <button id="btnSubmit" class="sendOTP btn btn-primary w-100 mb-2" type="button">
                                    <span class="spinner-border spinner-border-sm loadSpinner hide"
                                        role="status" aria-hidden="true"></span>
                                    <span class="sr-only loadSpinner hide">Loading...</span>
                                    Click to Login
                                </button>

                                <%-- class "resendOTP" — Login.js shows + binds this button --%>
                                <button class="resendOTP btn btn-warning w-100 hide" type="button">
                                    <span class="spinner-border spinner-border-sm loadSpinner hide"
                                        role="status" aria-hidden="true"></span>
                                    <span class="sr-only loadSpinner hide">Loading...</span>
                                    Resend OTP
                                </button>

                            </div>
                        </div>
                        <%-- END .OTP_field --%>

                        <br />
                        <div class="forget-pass2">
                            Don't have an account yet, <a href="SignUp_New.aspx">Sign Up Here</a>
                        </div>
                        <br /><br />

                        <%--
                            id="divVerificationLink" — Login.js sets this visible (display:block)
                            when error code "4" (unverified account) is returned from the server.
                            class "sendVerificationEmail" on lnkVerification — Login.js binds the
                            resend-verification Ajax call to this class.
                            Both MUST stay exactly as-is.
                        --%>
                        <div>
                            <span id="divVerificationLink" style="color:#f02849;display:none;">
                                Account not verified.
                                <asp:LinkButton ID="lnkVerification"
                                    CssClass="sendVerificationEmail"
                                    runat="server">Click</asp:LinkButton>
                                to send verification link to your email
                            </span>
                        </div>

                    </div><%-- END .login-form --%>
                </div>
            </div>

        </div><%-- END .parent --%>

    </form>

    <%-- ══════════════════════════════════════════════════════════
         SCRIPTS
         Load order matters:
           1. jQuery (single copy — Login.js needs it)
           2. Our validation + eye-toggle (registers handlers FIRST via capture)
           3. Login.js (registers its handlers second)

         Because our validation uses e.stopImmediatePropagation() when
         inputs are invalid, Login.js's handler never fires until the
         form is clean.  When inputs ARE valid our handler does nothing
         and Login.js fires normally.
    ══════════════════════════════════════════════════════════ --%>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

    <script>
    /* ── Validation + eye-toggle (runs before Login.js) ── */
    (function ($) {
        'use strict';

        /* ─── helpers ─── */
        function isEmail(v) {
            return /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(v.trim());
        }

        /* Mark an ordinary input valid/invalid */
        function markValid($el) {
            $el.removeClass('is-invalid').addClass('is-valid');
        }
        function markInvalid($el, msg) {
            $el.removeClass('is-valid').addClass('is-invalid');
            if (msg) { $el.nextAll('.invalid-feedback').first().text(msg); }
        }

        /* Mark a .pw-wrap div (password inside a wrapper) */
        function wrapValid($wrap) {
            $wrap.removeClass('is-invalid-wrap').addClass('is-valid-wrap');
        }
        function wrapInvalid($wrap, msg) {
            $wrap.removeClass('is-valid-wrap').addClass('is-invalid-wrap');
            if (msg) { $wrap.nextAll('.invalid-feedback').first().text(msg); }
        }

        /* ─── field refs ─── */
        var $email    = $('#<%= txtEmail.ClientID %>');
        var $pwInput  = $('#<%= txtPassword.ClientID %>');
        var $pwWrap   = $pwInput.closest('.pw-wrap');
        var $otp      = $('#<%= txtOTP.ClientID %>');

        /* ─── live validation ─── */
        $email.on('input blur', function () {
            var v = $(this).val();
            if (!v.trim())      { markInvalid($(this), 'Email is required.'); }
            else if (!isEmail(v)) { markInvalid($(this), 'Enter a valid email address.'); }
            else                  { markValid($(this)); }
        });

        $pwInput.on('input blur', function () {
            if (!$(this).val()) { wrapInvalid($pwWrap, 'Password is required.'); }
            else                { wrapValid($pwWrap); }
        });

        $otp.on('input blur', function () {
            if (!$(this).val().trim()) { markInvalid($(this), 'Please enter the OTP sent to you.'); }
            else                       { markValid($(this)); }
        });

        /* ─── gate for #btnLogin ───────────────────────────────────────
           Our handler is registered before Login.js so it fires first.
           stopImmediatePropagation blocks Login.js when form is invalid.
        ─────────────────────────────────────────────────────────────── */
        $('#btnLogin').on('click.validate', function (e) {
            var ok = true;

            var ev = $email.val();
            if (!ev.trim())       { markInvalid($email, 'Email is required.');          ok = false; }
            else if (!isEmail(ev)){ markInvalid($email, 'Enter a valid email address.'); ok = false; }
            else                  { markValid($email); }

            if (!$pwInput.val())  { wrapInvalid($pwWrap, 'Password is required.');      ok = false; }
            else                  { wrapValid($pwWrap); }

            if (!ok) {
                e.stopImmediatePropagation();
                return false;
            }
            /* pass — Login.js continues */
        });

        /* ─── gate for #btnSubmit (OTP) ─── */
        $('#btnSubmit').on('click.validate', function (e) {
            if (!$otp.val().trim()) {
                markInvalid($otp, 'Please enter the OTP sent to you.');
                e.stopImmediatePropagation();
                return false;
            }
            markValid($otp);
        });

        /* ─── password eye toggle ─── */
        $(document).on('click', '.btn-eye', function () {
            var $btn   = $(this);
            var $inp   = $('#' + $btn.data('target'));
            var $icon  = $btn.find('i');
            if ($inp.attr('type') === 'password') {
                $inp.attr('type', 'text');
                $icon.removeClass('fa-eye').addClass('fa-eye-slash');
                $btn.attr('aria-label', 'Hide password');
            } else {
                $inp.attr('type', 'password');
                $icon.removeClass('fa-eye-slash').addClass('fa-eye');
                $btn.attr('aria-label', 'Show password');
            }
        });

    }(jQuery));
    </script>

    <%-- Login.js — loaded after our script so its handlers are second in queue --%>
    <script src="assets/scripts/Login.js"></script>

</body>
</html>
