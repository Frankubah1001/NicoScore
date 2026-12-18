<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="profile_old.aspx.cs" Inherits="profile" %>
 <%@ MasterType VirtualPath ="~/MasterPage.master" %>  
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <meta charset="utf-8"/>
    <!--  This file has been downloaded from bootdey.com    @bootdey on twitter -->
    <!--  All snippets are MIT license http://bootdey.com/license -->
    <title>bs4 edit profile page - Bootdey.com</title>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
     <link href="http://netdna.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet"/>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.2/jquery.min.js"></script>
    <script src="assets/bootstrap/js/bootstrap.min.js"></script>  
    <link href="assets/bootstrap/css/bootstrap.min.css" rel="stylesheet" />  
    <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet"/>
    <link href="assets/homeSource/style11.css" rel="stylesheet"/>
    <style>
        * {
	 box-sizing: border-box;
}
/* ** just for example */
 h1 {
	 margin-bottom: 2rem;
	 text-transform: uppercase;
	 color: #34495e;
}

 .unstyled{
     width: max-content !important;
 }
 .wrapper {
	 display: flex;
	 flex-direction: column;
	 align-items: center;
	 justify-content: center;
	 min-height: 100vh;
	 padding: 30px;
}
/* ** Alert styles ** also we can use @each or some one else for generating this alert, but this solution looks simpler :) */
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
 .alert--warning {
	 padding: 15px 30px;
	 margin-bottom: 15px;
	 border-radius: 3px;
	 border-bottom: 3px solid #bf6516;
	 letter-spacing: 0.5px;
	 color: rgba(255, 255, 255, .8);
	 background-image: linear-gradient(#eea667, #e67e22);
	 box-shadow: 0 5px 10px rgba(0, 0, 0, .3);
}
 .alert--danger {
	 padding: 15px 30px;
	 margin-bottom: 15px;
	 border-radius: 3px;
	 border-bottom: 3px solid #d62c1a;
	 letter-spacing: 0.5px;
	 color: rgba(255, 255, 255, .8);
	 background-image: linear-gradient(#ef8b80, #e74c3c);
	 box-shadow: 0 5px 10px rgba(0, 0, 0, .3);
}
 .alert--success {
	 padding: 15px 30px;
	 margin-bottom: 15px;
	 border-radius: 3px;
	 border-bottom: 3px solid #25a25a;
	 letter-spacing: 0.5px;
	 color: rgba(255, 255, 255, .8);
	 background-image: linear-gradient(#69dd9a, #2ecc71);
	 box-shadow: 0 5px 10px rgba(0, 0, 0, .3);
}
 
    </style>
 
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="dashboard" runat="Server">

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ModuleTitle" runat="Server">
  
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="widget-main no-padding table-responsive">
        <div class="row flex-lg-nowrap">
            <div class="col">
                <div class="row">
                    <div class="col mb-3">
                        <div class="card">
                            <div class="card-body">
                                <div class="e-profile">
                                    <div class="row">
                                        <div class="col-12 col-sm-auto mb-3">
                                            <div class="mx-auto" style="width: 140px;">
                                                <div class="d-flex justify-content-center align-items-center rounded" style="height: 140px; background-color: rgb(233, 236, 239);">
                                                    <%--<span style="color: rgb(166, 168, 170); font: bold 8pt Arial;">140x140</span>--%>
                                                    <asp:Image runat="server" Style="height: 140px; width: 100%; background-color: rgb(233, 236, 239);" ImageUrl="~/Images/profileIcon.jpg" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col d-flex flex-column flex-sm-row justify-content-between mb-3">
                                            <div class="text-center text-sm-left mb-2 mb-sm-0">
                                                <h4 runat="server" id="lblName" class="pt-sm-2 pb-1 mb-0">John Smith</h4>
                                                <%--<asp:Label class="pt-sm-2 pb-1 mb-0 text-nowrap" ID="lblName" runat="server" Text="Label"></asp:Label>--%>
                                                <p class="mb-0" id="lblEmail" runat="server">@johnny.s</p>

                                                <%--<div class="text-muted"><small>Last seen 2 hours ago</small></div>--%>
                                                <div class="mt-2">
                                                    <button class="btn btn-primary" type="button">
                                                        <%--  <i class="fa fa-fw fa-camera"></i>--%>
                                                        <span runat="server" id="accountType" style="cursor: none;">Consumer</span>
                                                    </button>
                                                </div>
                                            </div>
                                            <div class="text-center text-sm-right">
                                                <span class="badge badge-secondary">User Profile</span>
                                                <%--<div class="text-muted"><small>Joined 09 Dec 2017 <p runat="server" id="joinInfo"></p> </small></div>--%>
                                            </div>
                                        </div>
                                    </div>
                                    <%--<div id="divAlert" visible="false" style="background-color:red; display:block;" runat="server">hELLO</div>--%>
                                    <%--<div class="wrapper">--%>
                                    <div class="alert alert--primary" id="divAlert" style="text-align: center;" runat="server" visible="false">Successfully Updated</div>
                                    <%--</div>--%>
                                    <br />
                                    <ul class="nav nav-tabs">
                                        <li class="nav-item"><a href="" class="active nav-link">Settings</a></li>
                                    </ul>
                                    <div class="tab-content pt-3" style="overflow: hidden!important">
                                        <div class="tab-pane active">
                                            <%-- <form runat="server" class="form" novalidate="">--%>
                                            <%--Personal  Starts here--%>
                                            <div runat="server" id="personalContent" visible="false">
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="row">
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>First Name</label>
                                                                    <asp:TextBox ID="txtFirstName" class="form-control" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>Middle Name</label>
                                                                    <asp:TextBox ID="txtMiddleName" class="form-control" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>Last Name</label>
                                                                    <asp:TextBox class="form-control" ID="txtLastName" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <%--<div class="col">
                                                                <div class="form-group">
                                                                    
                                                                </div>
                                                            </div>--%>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>Date of Birth</label>
                                                                    <asp:TextBox class="form-control" ReadOnly="true" ID="txtDateofBirth" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>BVN</label>
                                                                    <asp:TextBox class="form-control" ReadOnly="true" ID="txtBVN" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </div>


                                                    </div>
                                                </div>
                                            </div>
                                            <%--Personal  Ends here--%>
                                            <%--Corporate  Starts here--%>
                                            <div runat="server" id="corporateContent" visible="false">
                                                <div class="row">
                                                    <div class="col">
                                                        <div class="row">
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>Business Name</label>

                                                                    <asp:TextBox ID="txtBusinessName" class="form-control" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>RC Number</label>
                                                                    <asp:TextBox class="form-control" ReadOnly="true" ID="txtRCNumber" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>Date of Incorporation</label>
                                                                    <asp:TextBox class="form-control" ReadOnly="true" ID="txtDateofIncorporation" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="col">
                                                                <%--<div class="form-group">
                                                                    <label>BVN</label>
                                                                    <input class="form-control" type="text" name="username" placeholder="johnny.s" value="johnny.s"/>
                                                                </div>--%>
                                                            </div>
                                                        </div>


                                                    </div>
                                                </div>
                                            </div>


                                            <%--Corporate ends  here--%>
                                            <div runat="server" id="Div1">
                                                <div class="row">
                                                    <div class="col">


                                                        <div class="row">
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>Email</label>
                                                                    <asp:TextBox ID="txtEmail" ReadOnly="true" class="form-control" runat="server"></asp:TextBox>

                                                                </div>
                                                            </div>
                                                            <div class="col">
                                                                <div class="form-group">
                                                                    <label>Phone Number</label>
                                                                    <asp:TextBox ID="txtPhoneNumber" ReadOnly="true" CssClass="form-control" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </div>

                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col d-flex justify-content-end">

                                                    <asp:Button class="btn btn-primary" OnClientClick="" ID="btnSaveChanges" OnClick="btnSaveChanges_Click" runat="server" Text="Save Changes" />
                                                </div>
                                            </div>
                                            <%--  </form>--%>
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
 <style>
     .form-control {
    display: block !important;
    width: 100% !important;
    padding: 1.200rem .75rem !important;
    font-size: 1rem !important;
    line-height: 1.5 !important;
    color: #495057 !important;
    background-color: #fff !important;
    background-clip: padding-box !important;
    border: 1px solid #ced4da !important;
    border-radius: .25rem !important;
    transition: border-color .15s ease-in-out,box-shadow .15s ease-in-out  !important;
}
 </style>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="Scripts" runat="Server">
    <script src="http://code.jquery.com/jquery-1.10.2.min.js"></script>
    <script src="http://netdna.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>


     <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.1.3/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.3.1/js/bootstrap.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/2.2.2/jquery.min.js"></script>
     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.2/jquery.min.js"></script>
<script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.9/jquery-ui.js" type="text/javascript"></script>
<link href="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.9/themes/blitzer/jquery-ui.css"
    rel="stylesheet" type="text/css" />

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

