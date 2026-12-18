<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="ChangePassword_old.aspx.cs" Inherits="ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" integrity="sha384-wvfXpqpZZVQGK6TAh5PVlGOfQNHSoD2xbE+QkPxCAFlNEevoEH3Sl0sibVcOQVnN" crossorigin="anonymous">
    <link type="text/css" href="assets/style/ChangePassword.css" rel="stylesheet">
    <style>
        #passwordhint {
            text-align: left !important;
            width: 97%;
            background-color: #fff;
            box-sizing: border-box;
            padding: 10px 25px 0 10px;
            border: 1px solid #f2f2f2;
            box-shadow: rgba(0, 0, 0, 0.1) 0px 2px 0px 1px;
            margin: -5% 0 4% 5px;
        }
        .red {
            background-color:red !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="dashboard" runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ModuleTitle" runat="Server">
    <div class="module-head">
        <h3>Change Password</h3>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
            </div>
            <button type="submit" id="btnSubmit" runat="server" onserverclick="btnSubmit_Click" class="submit-password">Submit</button>
        </main>
        <section id="invalid-password" class="">
            <div class="text">Error: Invalid Password</div>
        </section>
    </div>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="Scripts" runat="Server">
    <script type="text/javascript" src="assets/scripts/ChangePassword.js"></script>
</asp:Content>

