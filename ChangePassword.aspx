<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs" Inherits="ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link type="text/css" href="assets/style/ChangePassword.css" rel="stylesheet">
    <style>
        #passwordhint {
            text-align: left !important;
            width: 89%;
            background-color: #fff;
            box-sizing: border-box;
            padding: 10px 25px 0 10px;
            border: 1px solid #f2f2f2;
            box-shadow: rgba(0, 0, 0, 0.1) 0px 2px 0px 1px;
            margin: -5% 0 4% 19px;
        }
        .red {
            background-color: red !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Change Password</li>
    </ol>
    <h6 class="font-weight-bolder mb-0">Change Password</h6>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" Runat="Server">
    <div class="col-md-6 col-lg-6 col-sm-12 centerDiv">
        <div class="box">
            <div class="alert alert-success mt-3" visible="false" style="text-align: center; margin: 30px 50px;" runat="server" id="AuthSuccess" role="alert"></div>
            <div class="alert alert-danger mt-3" visible="false" style="text-align: center; margin: 30px 50px;" runat="server" id="AuthFail" role="alert"></div>
            <main id="password-box">
                <h1>Change Password</h1>
                <div class="form-group input-icons">
                    <input type="password" value="" placeholder="Old Password" name="oldPass" id="passwordOld" class="password oldPassword" required>
                    <i class="fa fa-eye icon" id="oldPassword"></i>
                </div>
                <div class="form-group input-icons">
                    <input type="password" value="" placeholder="New Password" name="newPass" id="password" class="password newPassword" required>
                    <i class="fa fa-eye icon" id="newPassword"></i>
                </div>
                <div id="passwordhint">
                    <ul class="">
                        <li>Must have Uppercase</li>
                        <li>Must have Lowercase</li>
                        <li>At least 8 characters</li>
                        <li>Must include at least one number</li>
                        <li>Must include at least one special character</li>
                    </ul>
                </div>
                <div class="form-group input-icons">
                    <input type="password" value="" placeholder="Confirm Password" name="conPass" id="confirmPassword" class="password confirmPass" required>
                    <i class="fa fa-eye icon" id="confirmPass"></i>
                </div>
                <div id="password-strength">
                    <div class="">
                        <span>Needed: Eight characters/Lowercase/Capital/Number/Symbol</span>
                    </div>
                </div><br>
                <button type="submit" id="btnSubmit" runat="server" onserverclick="btnSubmit_Click" class="submit-password">Submit</button>
            </main><br><br><br>
            <section id="invalid-password" class="">
                <div class="text">Error: Invalid Password</div>
            </section>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="scripts" Runat="Server">
    <script type="text/javascript" src="assets/scripts/ChangePassword.js"></script>
</asp:Content>

