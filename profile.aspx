<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="profile.aspx.cs" Inherits="profile" %>

<%@ MasterType VirtualPath="~/MasterPage.master" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="http://netdna.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" />
    <link href="assets/homeSource/style11.css" rel="stylesheet" />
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

        .unstyled {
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
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" runat="Server">
    <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
        <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
        <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Profile</li>
    </ol>
    <h6 class="font-weight-bolder mb-0">Profile</h6>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="body" runat="Server">
    <div class="row">
        <div class="page-header min-height-300 border-radius-xl mt-4" >
            <span class="mask bg-gradient-warning"></span>
        </div>
        <div class="card card-body mx-3 mx-md-4 mt-n6" style="margin-top: -13em !important;">
            <div class="e-profile">
                <div class="row">
                    <div class="col d-flex flex-column flex-sm-row justify-content-between mb-3">
                        <div class="text-left text-sm-left mb-2 mb-sm-0">
                            <h4 runat="server" id="lblName" class="pt-sm-2 pb-1 mb-0">John Smith</h4>
                            <%--<asp:Label class="pt-sm-2 pb-1 mb-0 text-nowrap" ID="lblName" runat="server" Text="Label"></asp:Label>--%>
                            <p class="mb-0" id="lblEmail" runat="server">@johnny.s</p>

                            <%--<div class="text-muted"><small>Last seen 2 hours ago</small></div>--%>
                           
                        </div>
                        <div class="row">
                            <div class="col-6 mt-2">
                                <div class="badge gradientBlue">
                                    <%--  <i class="fa fa-fw fa-camera"></i>--%>
                                    <span runat="server" id="accountType" style="cursor: none;"></span>
                                </div>
                            </div>
                            <div class="col-6 text-center text-sm-right mt-2">
                                <span class="badge gradientBlue">User Profile</span>
                                <%--<div class="text-muted"><small>Joined 09 Dec 2017 <p runat="server" id="joinInfo"></p> </small></div>--%>
                            </div>
                        </div>
                    </div>
                    <br />
                     <asp:Label class="alert alert-success text-white" id="divAlert" style="text-align: center;" runat="server" Visible="false">Successfully Updated</asp:Label>
                </div>
               <%-- <div id="divAlert" visible="false" style="background-color:red; display:block;" runat="server"></div>--%>
                <%--<div class="wrapper">--%>
               
                <%--</div>--%>
                <br />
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
                                <asp:Button class="btn gradientBlue shadow-dark text-white" OnClientClick="" ID="btnSaveChanges" OnClick="btnSaveChanges_Click" runat="server" Text="Save Changes" />
                            </div>
                        </div>
                        <%--  </form>--%>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="Server">
</asp:Content>

