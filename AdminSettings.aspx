<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="AdminSettings.aspx.cs" Inherits="AdminSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="modal" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="breadcrumb" runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Admin Settings</li>
    </ol>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="body" Runat="Server">
    <div class="row">
        <div class="col-6" style="margin: 0 auto;">
            <div class="card my-4">
                <div class="card-header p-0 position-relative mt-n4 mx-3 z-index-2">
                    <div class="bg-gradient-warning shadow-dark border-radius-lg pt-4 pb-3">
                        <h6 class="text-white text-capitalize ps-3">Admin Settings</h6>
                        <p class="text-white ps-3">This allows the Administrator set limits for the user.</p>
                    </div>
                </div>
                <div class="card-body px-0 pb-2 mx-3">
                    <div >
                        <div class="input-group input-group-outline mb-3 focused is-focused">
                            <label class="form-label" for="txtBVNAttempt">Change BVN Attempts</label>
                            <asp:TextBox type="text" ID="txtBVNAttempt" onkeypress="return ValidNumeric()" class="form-control register-input" placeholder="BVN " ToolTip="BVN" runat="server"></asp:TextBox>
                        </div>
                        <div class="input-group input-group-outline mb-3 focused is-focused">
                            <label class="form-label" for="txtDOBAttempt">Change DOB Attempts</label>
                            <asp:TextBox ID="txtDOBAttempt" onkeypress="return ValidNumeric()" class="form-control register-input" placeholder="DOB " ToolTip="DOB Attempt Count" runat="server"></asp:TextBox>
                        </div>
                        <div class="input-group input-group-outline mb-3 focused is-focused">
                            <label class="form-label" for="txtNameAttempt">Change Name Attempts</label>
                            <asp:TextBox ID="txtNameAttempt" onkeypress="return ValidNumeric()" class="form-control register-input" placeholder="Name " ToolTip="Name Attempt Count" runat="server"></asp:TextBox>
                        </div>
                        <div class="input-group input-group-outline mb-3 focused is-focused">
                            <label class="form-label" for="txtRCNumberAttempt">Change RC Number Attempts</label>
                            <asp:TextBox ID="txtRCNumberAttempt" onkeypress="return ValidNumeric()" class="form-control register-input" placeholder="RC Number " ToolTip="RCNumber Attempt Count" runat="server"></asp:TextBox>
                        </div>
                        <div class="input-group input-group-outline mb-3 focused is-focused">
                            <label class="form-label" for="ddl_duration">Login Suspension Duration</label>
                            <asp:DropDownList onkeypress="return ValidNumeric()" runat="server" class="form-control" id="ddl_duration">
                                <asp:ListItem runat="server" Text="5 minutes" Value="5"></asp:ListItem>
                                <asp:ListItem runat="server" Text="15 minutes" Value="15"></asp:ListItem>
                                <asp:ListItem runat="server" Text="30 minutes" Value="30"></asp:ListItem>
                                <asp:ListItem runat="server" Text="45 minutes" Value="45"></asp:ListItem>
                                <asp:ListItem runat="server" Text="1 hour" Value="60"></asp:ListItem>
                                <asp:ListItem runat="server" Text="1 hour 30 minutes" Value="90"></asp:ListItem>
                                <asp:ListItem runat="server" Text="2 hours" Value="120"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div runat="server" id="divDangerAlert" class="alert alert-success text-white text-center" visible="false">
                        This alert box could indicate a dangerous or potentially negative action.
                    </div>
                </div>
                <div class="card-footer">
                    <div>
                        <div class="text-center">
                            <asp:Button ID="btnSave" runat="server" class="text-white register-button btn btn-lg gradientBlue btn-lg w-100 mb-0" Text="Update" OnClick="btnSave_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="scripts" Runat="Server">
    <script>

        function ValidNumeric() {

            var charCode = (event.which) ? event.which : event.keyCode;
            if (charCode >= 48 && charCode <= 57) { return true; }
            else { return false; }
        }
    </script>
    <script>
        var seconds = 9; // seconds for HTML
        var foo; // variable for clearInterval() function

        function redirect() {
            document.getElementById("divDangerAlert").style.display = "none";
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
            }, 9000);
        }
        $(document).ready(function () {
            if (typeof (countdownTimer) != "undefined") {
                iniCountdownTimer();
            }
        });
    </script>
</asp:Content>

