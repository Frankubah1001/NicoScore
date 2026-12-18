<%@ Page Title="" Language="C#" MasterPageFile="~/LandingPageMaster.master" AutoEventWireup="true" CodeFile="NigerianBanks.aspx.cs" Inherits="NigerianBanks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/tailwindcss/1.4.6/tailwind.min.css" rel="stylesheet" />
        <link href="NICO_Assets/css/NigerianBanks.css" rel="stylesheet" />
     <style>
        @media screen and (max-width: 974px) and (min-width: 958px) {
    .divider {
        margin-top: 450px !important;
    }
}
        .btn:hover
  {
     background-color: #CB6015;
     color: #ffffff;
  }
          .btn-more 
    {
        background-color: #CC5500;
        color: white;
    }
   .btn-more:hover{
        background-color: navy;
        color:white;
    }
   .btn-outline-more
   {
       background-color: #fff;
       border-radius: 20px; 
       border-color: #CC5500; 
       color: #CC5500 !important;
       width:200px;
   }
   .btn-outline-more:hover
   {
       background-color: navy;
       color:white !important;
       border: none;
   }
    
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="navbarContent" Runat="Server">
     <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu">
        <li class="active"><a class="font-weight-bolder text-dark" href="NICO_LandingPage.aspx">Home</a></li>
        <li <%--class="has-children"--%>>
        </li>
        <li><a href="Pricing.aspx" class="font-weight-bolder text-dark">Pricing</a></li>
        <li><a href="https://firstcentralcreditbureau.com/about/" class="font-weight-bolder text-dark">About Us</a></li>
    </ul>

    <ul class="js-clone-nav d-none d-lg-inline-block text-left site-menu float-right menu-absolute" style="margin-right: 10px;">
        <li class=""><a href="NICO_LoginPage.aspx" class="btn btn-more btn-sm font-weight-bolder text-white" style="width:200px; border-radius: 20px;">Login</a></li>
        <li class=""><a href="SignUp_New.aspx" class="btn btn-outline-more btn-sm font-weight-bolder" target="_blank">Start Plan</a></li>
    </ul>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="Body" Runat="Server">
    <div class="main" style="margin-top: 100px;">
        <ul class="cards">
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://www.accessbankplc.com/App_Themes/AccessBankGroup/img/logo-main.png"></div>
                    <div class="card_content">
                        <h2 class="card_title">Access Bank</h2>
                        <p class="card_text">www.accessbankplc.com</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://1000logos.net/wp-content/uploads/2016/11/Citibank-logo.jpg"></div>
                    <div class="card_content">
                        <h2 class="card_title">CitiBank Nigeria Limited</h2>
                        <p class="card_text">www.citigroup.com</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://ecobank.com/img/eco/eco_logo_blue.jpg"></div>
                    <div class="card_content">
                        <h2 class="card_title">EcoBank Nigeria PLC</h2>
                        <p class="card_text">www.ecobank.com</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://www.fidelitybank.ng/wp-content/uploads/2020/09/fidlogo.png"></div>
                    <div class="card_content">
                        <h2 class="card_title">Fidelity Bank PLC</h2>
                        <p class="card_text">https://www.fidelitybank.ng/</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://www.firstbanknigeria.com/wp-content/uploads/2020/01/First-Bank.svg"></div>
                    <div class="card_content">
                        <h2 class="card_title">First Bank of Nigeria PLC</h2>
                        <p class="card_text">www.firstbanknigeria.com</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://www.fcmb.com/themes/fcmb/logo.png"></div>
                    <div class="card_content">
                        <h2 class="card_title">First City Monument Bank PLC</h2>
                        <p class="card_text">www.fcmb.com</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://globusbank.com/Images/Globus%20Logo.svg"></div>
                    <div class="card_content">
                        <h2 class="card_title">Globus Bank</h2>
                        <p class="card_text">https://globusbank.com/</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="https://upload.wikimedia.org/wikipedia/commons/thumb/1/14/GTBank_logo.svg/1200px-GTBank_logo.svg.png" ></div>
                            <div class="card_content">
                        <h2 class="card_title">Guaranty Trust Bank PLC</h2>
                        <p class="card_text">www.gtbank.com</p>
                    </div>
                </div>
            </li>
            <li class="cards_item" data-aos="fade-up" data-aos-delay="0">
                <div class="card">
                    <div class="card_image">
                        <img class="bankImages img-fluid" src="http://www.autoreportafrica.com/wp-content/uploads/2018/04/HERITAGE-BANK-LOGO.png"></div>
                    <div class="card_content">
                        <h2 class="card_title">Heritage Banking Company Limited</h2>
                        <p class="card_text">https://www.hbng.com/</p>
                    </div>
                </div>
            </li>
        </ul>
    </div>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="Scripts" Runat="Server">
</asp:Content>

