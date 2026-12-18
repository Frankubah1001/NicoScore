<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SignUp_New.aspx.cs" Inherits="SignUp_New" %>

  <!DOCTYPE html>

  <html xmlns="http://www.w3.org/1999/xhtml">

  <head runat="server">
    <meta charset="utf-8" />
    <title>Sign Up - Credit Report</title>
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />

    <link rel="stylesheet" type="text/css" href="SignUpSource/css/opensans-font.css" />
    <link rel="stylesheet" type="text/css" href="SignUpSource/css/roboto-font.css" />
    <link rel="stylesheet" type="text/css"
      href="SignUpSource/fonts/material-design-iconic-font/css/material-design-iconic-font.min.css" />

    <%-- FIXED: Single jQuery load only. Removed duplicate from SignUpSource/js/jquery-3.3.1.min.js which was reloading
      jQuery at the bottom and wiping all previously bound events. --%>
      <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
      <script src="https://use.fontawesome.com/b4564248e6.js"></script>
      <script src="https://code.iconify.design/iconify-icon/1.0.0/iconify-icon.min.js"></script>
      <script src="https://cdn.jsdelivr.net/npm/feather-icons/dist/feather.min.js"></script>

      <link rel="stylesheet" href="SignUpSource/css/style.css" />
      <link href="assets/homeSource/style17.css" rel="stylesheet" />

      <%-- FIXED: Removed Bootstrap 3 (bootstrap/3.3.7). Keeping only Bootstrap 4. Loading both versions corrupted the
        jQuery event queue in Firefox and Edge. --%>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.6/umd/popper.min.js"></script>
        <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0-beta.2/js/bootstrap.min.js"></script>

        <script src="https://unpkg.com/gijgo@1.9.13/js/gijgo.min.js" type="text/javascript"></script>
        <link href="css/bootstrap/bootstrap.min.css" rel="stylesheet" />
        <link href="css/style.css" rel="stylesheet" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.min.css" />
        <link href="css/fontello.css" rel="stylesheet" />
        <link
          href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700%7CMerriweather:300,300i,400,400i,700,700i"
          rel="stylesheet" />
        <link href="css/navbar.css" rel="stylesheet" />
        <link rel="icon" href="images/favicon-1.png" sizes="32x32" />
        <link rel="icon" href="images/favicon-2.png" sizes="192x192" />
        <link href="https://fonts.googleapis.com/css?family=Barlow+Semi+Condensed" rel="stylesheet" />

        <script type="text/javascript">
          function myModal() {
            $('#popup1').show();
          }
        </script>
        <style>
          .resetOpacity {
            opacity: 1 !important;
            visibility: visible !important;
          }

          ul[role="menu"] {
            display: flex !important;
          }

          #h5 {
            text-align: center;
          }

          #logo11 {
            width: 250px;
            float: left;
            padding: 5px 10px 0px 20px;
          }

          #doi {
            font-size: 15px;
            font-style: italic;
            color: inherit;
          }

          .btnRegister {
            background-color: #008CBA !important;
            border: none;
            color: white;
            padding: 15px 32px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 16px;
            margin: 4px 2px;
            cursor: pointer;
          }

          .divDangerAlert {
            padding: 20px !important;
            background-color: #f44336 !important;
            color: white !important;
            opacity: 0.83 !important;
            transition: opacity 0.6s !important;
            margin-bottom: 15px !important;
            font-family: Verdana, sans-serif !important;
            font-size: 15px !important;
            line-height: 1.5 !important;
          }

          .box {
            width: 40%;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.2);
            padding: 35px;
            border: 2px solid #fff;
            border-radius: 20px/50px;
            background-clip: padding-box;
            text-align: center;
          }

          .button {
            font-size: 1em;
            padding: 10px;
            color: #fff;
            border: 2px solid #06D85F;
            border-radius: 20px/50px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.3s ease-out;
          }

          .button:hover {
            background: #06D85F;
          }

          .overlay {
            position: fixed;
            top: 0;
            bottom: 0;
            left: 0;
            right: 0;
            background: rgba(0, 0, 0, 0.7);
            transition: opacity 500ms;
            visibility: hidden;
            opacity: 0;
          }

          .overlay:target {
            visibility: visible;
            opacity: 1;
          }

          .popup {
            margin: 200px auto;
            padding: 20px;
            background: #fff;
            border-radius: 5px;
            width: 30%;
            position: relative;
            transition: all 5s ease-in-out;
          }

          .popup h2 {
            margin-top: 0;
            color: #333;
            font-family: Tahoma, Arial, sans-serif;
          }

          .popup .close {
            position: absolute;
            top: 20px;
            right: 30px;
            transition: all 200ms;
            font-size: 30px;
            font-weight: bold;
            text-decoration: none;
            color: #333;
          }

          .popup .close:hover {
            color: #06D85F;
          }

          .popup .content {
            max-height: 30%;
            overflow: auto;
          }

          #btnHomeRedirect {
            background: #274fed;
            border-color: #274fed;
            color: #fff;
            padding-top: 1rem;
            padding-bottom: 1rem;
            padding-left: 2.5rem;
            padding-right: 2.5rem;
            height: 50px;
            transition-duration: .3s;
            display: inline-flex;
            font-weight: 700;
            align-items: center;
            justify-content: center;
            border-radius: .25rem;
            font-size: 13px;
            border: 1px solid transparent;
            outline: none !important;
          }

          @media screen and (max-width: 700px) {
            .box {
              width: 70%;
            }

            .popup {
              width: 70%;
            }
          }

          .card {
            display: unset;
            background: var(--white);
            width: 700px;
            padding: 20px 10px;
            border-radius: 20px;
            box-shadow: 0 19px 38px rgba(0, 0, 0, 0.13);
          }

          label {
            cursor: pointer;
            font-weight: 400;
          }

          .price {
            list-style-type: none;
            border: 1px solid #eee;
            margin: 0;
            padding: 0;
            -webkit-transition: 0.3s;
            transition: 0.3s;
          }

          .price:hover {
            box-shadow: 0 8px 12px 0 rgba(0, 0, 0, 0.2)
          }

          .price .header {
            background-color: #173875;
            color: white;
            font-size: 25px;
          }

          .price td {
            border-bottom: 1px solid #eee;
            padding: 20px;
            text-align: center;
          }

          .price .grey {
            background-color: #eee;
            font-size: 20px;
          }

          .button {
            cursor: pointer;
            border: 1px solid #115dd8;
            padding: 14px 30px;
            border-radius: 200px;
            color: #fff;
            background: #115dd8;
            font-family: "Open Sans", sans-serif;
            font-size: 16px;
            transition: 200ms;
          }

          .newbutton {
            background-image: linear-gradient(180deg, orange, #f37117);
            box-shadow: 0 1px 1px #0000002e;
            text-shadow: 0 1px 0px #79485f7a;
            border: none;
            color: white;
            padding: 10px 25px;
            text-align: center;
            text-decoration: none;
            font-size: 18px;
            cursor: pointer;
          }

          @media only screen and (max-width: 600px) {
            .columns {
              width: 100%;
            }
          }

          th {
            color: white;
          }

          .product-card {
            background-color: #fdfefe;
            max-width: 550px;
            min-height: 400px;
            margin: 0 auto;
            margin-top: 10px;
            margin-bottom: 150px;
            box-shadow: 8px 12px 30px #b3b3b3;
            color: #919495;
            font-weight: normal;
            text-align: left;
            font-size: 18px;
            position: relative;
          }

          .product-details {
            width: 53%;
            float: left;
            height: 100%;
            padding: 30px;
          }

          .product-details h1 {
            color: #333;
            font-family: 'Pacifico', cursive;
            margin-bottom: 35px;
          }

          .product-details button {
            width: 150px;
            height: 50px;
            margin-top: 20px;
            background-color: #337ab7;
            border-radius: 0;
            color: #fff;
            box-shadow: 2px 2px 7px #173853;
          }

          .saleCallout {
            box-sizing: content-box;
            height: 22px;
            position: relative;
            cursor: pointer;
            margin: 0 13px 0 0;
            padding: 10px 20px 10px 8px;
            border: none;
            border-radius: 4px 1px 1px 4px;
            color: rgba(255, 255, 255, 1);
            text-align: center;
            text-transform: uppercase;
            background: #008cba;
            box-shadow: 0 5px 0 0 #272f75, 5px 5px 0 0 #272f75;
            transform: rotate(-20deg);
            top: 20px;
          }

          .pricing6 {
            font-family: "Montserrat", sans-serif;
            color: #8d97ad;
            font-weight: 300;
          }

          .lis-bg-light {
            background-color: #f4f8fa !important;
          }

          .btn-primary {
            background-color: #173875;
            border-color: #173875;
            border-radius: 8px;
            height: 50px;
            padding-top: 17px;
          }

          .btn-secondary {
            border-radius: 8px;
            height: 50px;
            padding-top: 17px;
          }

          .btn-primary:hover,
          .btn-primary:focus {
            background-color: #ff214f;
            border-color: #ff214f;
          }

          .hn {
            position: inherit;
            left: 50%;
            bottom: 3%;
            transform: translate(-50%, -50%);
          }

          .mnmn {
            font-weight: bolder;
            color: #f37117 !important;
            font-size: 3em;
            font-family: serif;
            text-align: center;
            animation: animate 2.5s linear infinite;
          }

          @keyframes animate {
            0% {
              opacity: 0;
            }

            50% {
              opacity: 0.7;
            }

            100% {
              opacity: 0;
            }
          }

          .radio {
            padding: 4px;
            position: relative;
          }

          .radio input {
            width: 150px;
            height: 100%;
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
            outline: none;
            cursor: pointer;
            border-radius: 2px;
            padding: 4px 8px;
            background: #173875;
            color: white;
            font-size: 14px;
            transition: all 100ms linear;
          }

          .radio input:checked {
            background-image: linear-gradient(180deg, orange, #f37117);
            color: #fff;
            box-shadow: 0 1px 1px #0000002e;
            text-shadow: 0 1px 0px #79485f7a;
          }

          .radio input:before {
            content: attr(label);
            display: inline-block;
            text-align: center;
            width: 100%;
          }

          .content {
            padding-bottom: 50px !important;
            padding-top: 40px !important;
          }

          .module-body {
            padding-bottom: 65px;
            padding: unset !important;
          }

          main {
            max-width: 720px;
            margin: 5% auto;
          }

          .card {
            box-shadow: 0 6px 6px rgba(0, 0, 0, 0.3);
            transition: 200ms;
            background: #fff;
          }

          .form-row-inner {
            width: 100%;
          }

          .inner .form-row .form-holder .form-control:valid {
            border-bottom: 2px solid #6bc734;
          }

          .lis-bg-light {
            background-color: #00000005;
          }

          section {
            position: relative;
          }

          h1,
          h2,
          h3,
          h4,
          h5,
          h6 {
            color: #222222;
            margin: 0 0 15px;
            font-family: "Poppins", sans-serif;
            line-height: 1.75rem;
          }

          .lis-light {
            color: #707070;
          }

          .price-table {
            -webkit-transition: 0.3s ease;
          }

          .price-table.active {
            transform: scale(1.045);
            -webkit-transform: scale(1.045);
          }

          .btn {
            color: #fff;
            padding: 1rem 1.3rem;
            font-size: 1rem;
            word-wrap: break-word;
          }

          .btn-primary-outline {
            background-color: transparent;
            color: #173875 !important;
            border-color: #173875;
          }

          .btn-primary-outline:hover,
          .btn-primary-outline:focus {
            background-color: #ff214f;
            border-color: #ff214f;
            color: #fff !important;
          }

          .button1 {
            float: left;
            margin: 0 5px 0 0;
            width: 100px;
            height: 40px;
            position: relative;
          }

          .button1 label,
          .button1 input {
            display: block;
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
          }

          .button1 input[type="radio"] {
            opacity: 0.011;
            z-index: 100;
          }

          .button1 input[type="radio"]:checked+label {
            background: #20b8be;
            border-radius: 4px;
          }

          .button1 label {
            cursor: pointer;
            z-index: 90;
            line-height: 1.8em;
          }

          .hidden {
            display: none;
          }


          .sr-only-submit {
            position: absolute !important;
            left: -9999px !important;
            top: 0 !important;
            width: 1px !important;
            height: 1px !important;
            overflow: hidden !important;
            clip: rect(0, 0, 0, 0) !important;
          }

          /* COMPACT PRICING CARD STYLES FROM PRICING.ASPX */
          .pricing-item {
              background: white;
              border-radius: 12px;
              padding: 1.25rem;
              height: 100%;
              min-height: 280px;
              transition: all 0.3s ease;
              box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
              position: relative;
              overflow: visible;
              border: 2px solid rgba(204, 85, 0, 0.1);
              display: flex;
              flex-direction: column;
              justify-content: space-between;
          }

          .pricing-item:hover {
              transform: translateY(-5px);
              box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
              border-color: rgba(204, 85, 0, 0.3);
          }

          .pricing-item h3 {
              color: #CC5500;
              font-weight: 700;
              margin-bottom: 0.25rem;
              font-size: 1.25rem;
              text-align: center;
              min-height: 3rem;
              display: flex;
              align-items: center;
              justify-content: center;
          }

          .price-container {
              background: linear-gradient(135deg, rgba(204, 85, 0, 0.05) 0%, rgba(203, 96, 21, 0.05) 100%);
              border-radius: 10px;
              padding: 0.75rem;
              margin: 0.5rem 0;
              text-align: center;
              min-height: 70px;
              display: flex;
              flex-direction: column;
              justify-content: center;
          }

          .price-main {
              font-size: 1.6rem;
              font-weight: 800;
              color: #333;
              line-height: 1;
          }

          .price-subtext {
              font-size: 0.75rem;
              color: #666;
              margin-top: 0.25rem;
          }

          .features-list {
              flex: 1;
              margin: 0.25rem 0;
              min-height: auto;
          }

          .features-list li {
              padding: 0.25rem 0;
              border-bottom: 1px solid rgba(0, 0, 0, 0.03);
              font-size: 0.85rem;
          }

          .features-list li:last-child {
              border-bottom: none;
          }

          .feature-icon {
              color: #CC5500;
              font-size: 0.9rem;
              margin-right: 0.5rem;
              min-width: 18px;
          }
          .pricing-item .radio input {
              width: 100% !important;
              border-radius: 8px;
              font-weight: 600;
              font-size: 1rem;
          }

          .pricing-row > span {
              display: contents;
          }
        </style>
  </head>

  <body>

    <div class="sticky-top">
      <div class="collapse searchbar" id="searchbar">
        <div class="search-area bg-white">
          <div class="container">
            <div class="row">
              <div class="offset-lg-3 col-lg-6 col-md-12 col-sm-12 col-12">
                <div class="input-group">
                  <input type="text" class="form-control" placeholder="Search for..." />
                  <span class="input-group-btn">
                    <button class="btn btn-secondary" type="button">Go!</button>
                  </span>
                  <div class="btn-close">
                    <a class="close" aria-label="Close" data-toggle="collapse" href="#searchbar" aria-expanded="false">
                      <span aria-hidden="true" class="fas fa-times"></span></a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="bg-white">
        <nav class="navbar navbar-expand-lg navbar-light bg-white py-lg-3 border-top border-bottom">
          <div class="container">
            <a href="NICO_LandingPage.aspx" class="text-decoration-none" style="text-decoration: none !important;">
              <img src="NICO_Assets/images/snapcheck-transparent.png" style="width: 360px; height: 75px;" />
            </a>
          </div>
        </nav>
      </div>
    </div>

    <br />
    <br />

    <asp:Label ID="Label1" runat="server" Text="Registration Successful" Visible="false"></asp:Label>
    <div class="page-content">
      <div class="wizard-v4-content" style="margin: 20px 0!important; width: 1220px;" id="f1">
        <div class="wizard-form">
          <div class="wizard-header" style="padding: 10px 0 20px!important">
            <h3 class="heading">Sign Up For Credit Report</h3>
            <p>Fill all form field to go next step</p>
          </div>
          <form class="form-register" runat="server">
            <div id="form-total">

              <!-- SECTION 1 -->
              <h2>
                <span class="step-icon"><i class="zmdi zmdi-lock"></i></span>
                <span class="step-text" style="margin-left:-14px;">Account Type</span>
              </h2>
              <section class="firstBox">
                <div class="inner firstBox">
                  <h3>Select the type of account you wish to subscribe</h3><br />
                  <div class="form-row">
                    <div id="radio" class="col-12">
                      <div class="col-sm-6" style="float:left;">
                        <asp:RadioButton ID="personalAccount" GroupName="rbnAccountType" class="accountType radio-1"
                          value="1" name="accountType" runat="server" />
                        <label id="personal" for="personalAccount" class="btn btn-secondary"
                          style="cursor:pointer; margin-left: 10px; width:225px;">Personal Account</label>
                      </div>
                      <div class="col-sm-6" style="float:right; padding-right:0px;">
                        <asp:RadioButton ID="corporateAccount" GroupName="rbnAccountType" class="accountType"
                          name="accountType" style="" value="2" runat="server" />
                        <label id="corporate" for="corporateAccount" class="btn btn-primary"
                          style="cursor:pointer; margin-left: 10px;">Corporate Account</label>
                      </div>
                      <asp:HiddenField ID="txtServerValue" runat="server" />
                    </div>
                  </div>
                </div>
              </section>

              <!-- SECTION 2 -->
              <h2>
                <span class="step-icon"><i class="zmdi zmdi-account"></i></span>
                <span class="step-text info-in" style="margin-left:-34px;">Information</span>
              </h2>

              <section class="secondBox info_in">
                <div runat="server" id="divDangerAlert" visible="false"
                  style="padding: 20px!important; font-weight:800; text-align:center; align-content:center; line-height: 1.5;font-size: 15px;font-family: Verdana,sans-serif;margin-bottom: 15px;transition: opacity 0.6s;background-color: #f44336;color: white;opacity: 0.83;">
                  This alert box could indicate a dangerous or potentially negative action.
                </div>
                <div class="inner ">
                  <h3 class="pacc">Personal Account:</h3>
                  <h3 class="bacc">Business Account:</h3>
                  <div class="form-row p-in row">
                    <div class="form-holder col">
                      <label class="form-row-inner" for="txtFirstName">
                        <asp:TextBox ID="txtFirstName" placeholder="First Name"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;"
                          class="form-control required" runat="server"></asp:TextBox>
                      </label>
                    </div>
                    <div class="form-holder p-in col">
                      <label class="form-row-inner" for="txtMiddleName">
                        <asp:TextBox ID="txtMiddleName" placeholder="Middle Name"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;" class="form-control"
                          runat="server"></asp:TextBox>
                      </label>
                    </div>
                  </div>
                  <div class="form-row p-in row">
                    <div class="form-holder form-holder-2 col">
                      <label class="form-row-inner" for="txtLastName">
                        <asp:TextBox ID="txtLastName" placeholder="Last Name"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;"
                          class="form-control required" runat="server"></asp:TextBox>
                        <span class="label"></span>
                        <span class="border"></span>
                      </label>
                    </div>
                  </div>
                  <div class="form-row p-in row">
                    <div class="form-holder form-holder-1 col">
                      <label class="form-row-inner" for="txtDateofBirth">
                        <span class="label"></span>
                        <span class="border"></span>
                        <asp:TextBox placeholder="Date of Birth"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;" ID="txtDateofBirth"
                          class="form-control required" onfocus="(this.type='date')" runat="server"></asp:TextBox>
                      </label>
                    </div>
                    <div class="form-holder p-in col">
                      <label class="form-row-inner" for="txtBVN">
                        <asp:TextBox class="form-control required" placeholder="BVN"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;" ID="txtBVN"  minlength="11" maxlength="11"
                          runat="server"></asp:TextBox>
                        <span class="label"></span>
                        <span class="border"></span>
                      </label>
                    </div>
                  </div>
                  <div class="form-row b-in row">
                    <div class="form-holder form-holder-2 col">
                      <label class="form-row-inner" for="txtBusinessName">
                        <asp:TextBox class="form-control required" placeholder="Business Name"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;" ID="txtBusinessName"
                          runat="server"></asp:TextBox>
                        <span class="label"></span>
                        <span class="border"></span>
                      </label>
                    </div>
                  </div>
                  <div class="form-row b-in row">
                    <div class="form-holder col">
                      <label class="form-row-inner" for="txtRCnumber">
                        <asp:TextBox ID="txtRCnumber" placeholder="RC Number"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;"
                          class="form-control required" runat="server"></asp:TextBox>
                        <span class="label"></span>
                        <span class="border"></span>
                      </label>
                    </div>
                    <div class="form-holder form-holder-1 b-in col">
                      <label class="form-row-inner">
                        <span class="label"></span>
                        <span class="border"></span>
                        <asp:TextBox placeholder="Date of Incorporation"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;" ID="txtDOI"
                          class="form-control required" onfocus="(this.type='date')" runat="server"></asp:TextBox>
                      </label>
                    </div>
                  </div>
                  <div class="form-row row">
                    <div class="form-holder form-holder-2 col">
                      <label class="form-row-inner" for="txtPhone">
                        <asp:TextBox ID="txtPhone" placeholder="Phone Number"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;"  minlength="11" maxlength="11"
                          class="form-control required" runat="server"></asp:TextBox>
                        <span class="label"></span>
                        <span class="border"></span>
                      </label>
                    </div>
                    <div class="form-holder form-holder-2 col">
                      <label class="form-row-inner" for="txtEmail">
                        <asp:TextBox ID="txtEmail" placeholder="E-Mail"
                          Style="border-bottom-color:lightslategray!important; margin-top: 0px;"
                          class="form-control required" runat="server"></asp:TextBox>
                        <span class="label"></span>
                        <span class="border"></span>
                      </label>
                    </div>
                  </div>
                 <div class="form-row row">
  <div class="form-holder col">
    <label class="form-row-inner" for="txtPassword">
      <div style="position:relative;">
        <asp:TextBox ID="txtPassword" placeholder="Password"
          Style="border-bottom-color:lightslategray!important; margin-top: 0px; padding-right:36px;"
          class="form-control required" TextMode="Password" runat="server"></asp:TextBox>
        <span class="toggle-eye" data-target="txtPassword" style="position:absolute;right:8px;top:50%;transform:translateY(-50%);cursor:pointer;color:#888;">
          <i class="fa fa-eye-slash"></i>
        </span>
      </div>
      <span class="label"></span>
      <span class="border"></span>
    </label>
  </div>
  <div class="form-holder col">
    <label class="form-row-inner">
      <div style="position:relative;">
        <asp:TextBox ID="txtConfirmPassword" placeholder="Confirm Password"
          Style="border-bottom-color:lightslategray!important; margin-top: 0px; padding-right:36px;"
          class="form-control required" TextMode="Password" runat="server"></asp:TextBox>
        <span class="toggle-eye" data-target="txtConfirmPassword" style="position:absolute;right:8px;top:50%;transform:translateY(-50%);cursor:pointer;color:#888;">
          <i class="fa fa-eye-slash"></i>
        </span>
      </div>
      <span class="label"></span>
      <span class="border"></span>
    </label>
    <small id="pwMatchMsg" style="color:red;display:none;font-size:12px;">Passwords do not match.</small>
  </div>
</div>
                </div>
                <asp:Label ID="lblErrorMessage" Style="display:none;" runat="server" Text=""></asp:Label>
                <div class="box">
                  <a class="button" id="button" style="display:none;" href="#popup1">Let me Pop up</a>
                </div>
              </section>

              <!-- SECTION 3 -->
              <h2>
                <span class="step-icon"><i class="zmdi zmdi-receipt"></i></span>
                <span class="step-text" style="margin-left:-22px;">Subscription Plan</span>
              </h2>
              <section>
                <div class="container">
                  <div class="row">
                    <div>
                      <h2 class="text-center" style="margin-bottom: 40px;">Choose Your Plan</h2>
                      <div class="d-flex justify-content-center align-items-center mb-5" style="gap: 40px;">
                                <div class="d-flex align-items-center">
                                  <asp:RadioButton ID="rbnOneOff" GroupName="rbnoneoff" class="subscriptionType"
                                    value="1" name="oneoff" runat="server" />
                                  <label id="lbloneoff" for="rbnOneOff" class="btn btn-secondary mb-0"
                                    style="cursor:pointer; margin-left: 10px; width:220px; font-weight: bold;">ONE OFF BILLING</label>
                                </div>
                                <div class="d-flex align-items-center">
                                  <asp:RadioButton ID="rbnMonthly" GroupName="rbnoneoff" class="subscriptionType"
                                    name="subscription" value="2" runat="server" />
                                  <label id="lblsubscription" for="rbnMonthly" class="btn btn-primary mb-0"
                                    style="cursor:pointer; margin-left: 10px; width:230px; font-weight: bold;">SUBSCRIPTION PLAN</label>
                                </div>
                                <asp:HiddenField ID="HiddenField1" runat="server" />
                      </div>
                    </div>

                    <div runat="server" id="SubscriptionOff"
                      style="width: 100%; margin-top: 20px;">
                      
                      <div id="panelOneOff" runat="server" style="display: none; width: 100%;">
                        <div class="row justify-content-center">
                          <div class="col-12 col-md-6 col-lg-4">
                            <div class="pricing-item price-card mx-auto">
                              <h3>BASIC</h3>
                              <div class="price-container">
                                  <div class="price-main">&#8358;<asp:Label ID="lblPrice" runat="server" Text="Label"></asp:Label></div>
                                  <div class="price-subtext">One-Off Plan - For One Use Only</div>
                              </div>
                              <ul class="list-unstyled features-list">
                                  <li class="d-flex align-items-start">
                                      <i class="fas fa-check-circle feature-icon"></i>
                                      <span>Generate 1 Report</span>
                                  </li>
                                  <li class="d-flex align-items-start">
                                      <i class="fas fa-check-circle feature-icon"></i>
                                      <span>Download Report History</span>
                                  </li>
                                  <li class="d-flex align-items-start">
                                      <i class="fas fa-check-circle feature-icon"></i>
                                      <span>Support</span>
                                  </li>
                              </ul>
                            </div>
                          </div>
                        </div>
                      </div>

                      <div id="panelSubscriptionPlan" runat="server" style="display: none; width: 100%;">
                        <asp:Label ID="Label2" runat="server" Visible="false" Text="Label"></asp:Label>
                        <asp:DataList ID="dlSubscribersPlan" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="row pricing-row w-100 justify-content-center">
                          <ItemTemplate>
                            <div class='col-12 col-md-6 col-lg-4 mb-4 <%# (int)Eval("accountType") == 1 ? "personalclass" : "corporateclass" %>'>
                                <div class="pricing-item price-card h-100">
                                    <h3><%# Eval("packageName") %></h3>
                                    <asp:Label ID="lblPackageName" Visible="false" runat="server" Text='<%# Eval("packageName") %>' />
                                    <div class="price-container">
                                        <div class="price-main">
                                            <asp:Label ID="lblVisiblePrice" class="rptPrices" Visible="true" runat="server"
                                                Text='<%# "₦"+  Eval("Price").ToString()%>' />
                                        </div>
                                        <div class="price-subtext" style="display: block;">
                                            <%# Eval("Duration").ToString()+" "+ " Months"%>
                                        </div>
                                    </div>

                                    <ul class="list-unstyled features-list text-left">
                                        <li runat="server" class="align-items-start cosumerPlanFeats" style="display: flex;" Visible='<%# (int)Eval("sevenDaysFree")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon" style="color:green;"></i>
                                            <span>7 days free</span>
                                        </li>
                                        <li runat="server" class="align-items-start cosumerPlanFeats" style="display: flex;" Visible='<%# (int)Eval("verificationReport")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Verification Report</span>
                                        </li>
                                        <li runat="server" class="align-items-start cosumerPlanFeats" style="display: flex;" Visible='<%# (int)Eval("snapCheck")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Snap Check</span>
                                        </li>
                                        <li runat="server" class="align-items-start cosumerPlanFeats" style="display: flex;" Visible='<%# (int)Eval("consumerDetailedRepor")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Consumer Detailed Report</span>
                                        </li>
                                        <li runat="server" class="align-items-start cosumerPlanFeats" style="display: flex;" Visible='<%# (int)Eval("xScoreDeailedReport")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>XScore Detailed Report</span>
                                        </li>

                                        <li runat="server" class="align-items-start commercialPlanFeats" style="display: flex;" Visible='<%# (int)Eval("sevenDaysFree")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon" style="color:green;"></i>
                                            <span>7 days free</span>
                                        </li>
                                        <li runat="server" class="align-items-start commercialPlanFeats" style="display: flex;" Visible='<%# (int)Eval("commercialDetailedReport")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Commercial Detailed Report</span>
                                        </li>
                                        <li runat="server" class="align-items-start commercialPlanFeats" style="display: flex;" Visible='<%# (int)Eval("directorshipBasicReport")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Directorship Basic Report</span>
                                        </li>
                                        <li runat="server" class="align-items-start commercialPlanFeats" style="display: flex;" Visible='<%# (int)Eval("directorShipDetailedReport")==1 %>'>
                                            <i class="fas fa-check-circle feature-icon"></i>
                                            <span>Directorship Detailed Report</span>
                                        </li>
                                    </ul>

                                    <asp:Label ID="lblPrice" Visible="False" runat="server" Text='<%#  Eval("Price").ToString()%>' />
                                    <asp:Label ID="lblReportVolume" Visible="False" runat="server" Text='<%#  Eval("reportVolume").ToString()%>' />
                                    <asp:Label ID="lblDuration" Visible="False" runat="server" Text='<%#  Eval("Duration").ToString()%>' />

                                    <div class="mt-auto pt-3">
                                        <div class="radio w-100" style="height: 45px; padding: 0;">
                                            <input id="btnPreview" runat="server" value='<%# Eval("packageID") %>'
                                                label="Select" type="radio" name="rbnPackage" GroupName="rbnPackage" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                          </ItemTemplate>
                        </asp:DataList>
                      </div>
                      <asp:TextBox ID="txtGetID" style="display:none;" runat="server"></asp:TextBox>
                    </div>
                  </div>
                </div>

                <%-- REMOVED: duplicate jQuery and Bootstrap 3 loads that were inside <section> — these were
                  re-executing mid-page and
                  wiping all previously bound event handlers. --%>
              </section>

              <!-- SECTION 4 -->
              <h2>
                <span class="step-icon"><i class="zmdi zmdi-check"></i></span>
                <span class="step-text">Final Submit</span>
              </h2>
              <section>
                <div class="inner text-center hn">
                  <p class="mnmn">Submit your Information</p>
                </div>
                <h5 class="text-center" style="color: darkgreen" id="h5">
                  A Confirmation link will be sent to your email address you supplied immediately after you submit.
                  Please log in to your email and click on the link for verification.
                </h5>

                <%-- FIXED: Replaced visibility:hidden (blocks .click() in WebKit/Safari/Firefox) with an sr-only-submit
                  class that keeps the button fully interactive in the DOM while being invisible. pointer-events:none is
                  intentionally NOT used here because we need the button to receive programmatic clicks and form
                  submission. --%>
                  <asp:Button ID="btnRegister" CssClass="sr-only-submit" OnClick="btnRegister_Click" runat="server"
                    Text="Register" />
              </section>

            </div>
          </form>
        </div>
      </div>
    </div>

    <div id="popup1" class="overlay">
      <div class="popup text-center">
        <div>
          <h2 style="margin-bottom: 15px; margin-top: 40px;">Account Registration Successful.</h2>
          <div class="content">
            <h4 style="margin-bottom: 1.00rem; color: black;">
              A Confirmation link has been sent to the email address you supplied. Please log in to your email and
              click on the link for verification.</h4>
            <input type="button" style="width: 100%;cursor:pointer;" id="btnHomeRedirect" onclick="pageRedirect()"
              class="btn btn-primary" value="Continue" />
            <br />
          </div>
        </div>
      </div>
    </div>

    <br />
    <br />

    <div class="section-space80 bg-primary">
      <div class="container">
        <div class="row">
          <div class="offset-lg-3 col-lg-6 col-md-12 col-12">
            <div class="text-center">
              <h1 class="text-white">Get started - it's FREE!</h1>
              <p class="text-white">
                Receive & understand your credit score and access relevant
                financial information & offers.
              </p>
              <a href="SignUp_New.aspx" class="btn btn-secondary">Get Your Score Free</a>
            </div>
          </div>
        </div>
      </div>
    </div>
    <div class="container">
      <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12 col-12">
        <div class="mt-5">
          <p align="center">Copyright © 2020 FirstCentral Credit Bureau. All Rights Reserved.</p>
        </div>
      </div>
    </div>

    <a href="#0" class="cd-top" title="Go to top">Top</a>

    <script>
      $('body').on('click', 'a[href="#previous"]', function (e) {
        var currentState = $('ul[aria-label="Pagination"]').attr("data-state");
        currentState--;
        $('ul[aria-label="Pagination"]').attr("data-state", currentState);
      });

      $('body').on('click', 'a[href="#next"]', function (e) {
        var currentState = $('ul[aria-label="Pagination"]').attr("data-state");
        currentState++;
        $('ul[aria-label="Pagination"]').attr("data-state", currentState);
        if (currentState == "3") {
          var feedback = validateInfo('info_in');
          if (feedback == 1) {
            alert("One or more important fields are empty");
            $('body').find('a[href="#previous"]').click();
            var currentState = $('ul[aria-label="Pagination"]').attr("data-state");
            currentState--;
            $('ul[aria-label="Pagination"]').attr("data-state", currentState);
          }
          if (feedback == 1) {
            $('ul[aria-label="Pagination"]').show();
          } else if (feedback == 0) {
            $('ul[aria-label="Pagination"]').hide();
          }
        } else if (currentState == "2") {
          var feedback = validateInfo('account_in');
          if (feedback == 1) {
            alert("Kindly select a valid account type");
            $('ul[aria-label="Pagination"]').attr("data-state", 1);
            $('body').find('a[href="#previous"]').click();
          }
        } else if (currentState == "4") {
          var feedback = validateInfo('account');
          if (feedback == 1) {
            alert("Kindly select a valid plan option");
            $('ul[aria-label="Pagination"]').attr("data-state", 1);
            $('body').find('a[href="#previous"]').click();
          }
        }
      });

      function validateInfo(info_in) {
        var error = 0;
        if (info_in == "account_in") {
          if ($("#personalAccount").prop("checked") == false && $("#corporateAccount").prop("checked") == false) {
            error = 1;
          }
          return error;
        } else if (info_in == "account") {
          if ($("#rbnOneOff").prop("checked") == false && $("#rbnMonthly").prop("checked") == false) {
            error = 1;
          }
          return error;
        }
        var element = $('.' + info_in).find('.required');
        $.each(element, function () {
          if ($(this).val() == "") {
            error = 1;
          }
        });
        return error;
      }
    </script>

    <script>
      function pageRedirect() {
        window.location.href = "NICO_LoginPage.aspx";
      }
    </script>

    <%-- Load wizard dependencies ONCE, in correct order, at bottom of body. jquery-3.3.1.min.js and bootstrap-3.3.7
      have been REMOVED from here. They were reloading jQuery mid-page, wiping all event bindings set above. --%>
      <script src="SignUpSource/js/jquery.steps.js"></script>
      <script src="SignUpSource/js/jquery-ui.min.js"></script>
      <script src="SignUpSource/js/main.js"></script>

      <script>
        $(document).ready(function () {
          
          if ($('#lblErrorMessage').html() != "") {
            if ($("#personalAccount").prop("checked")) {
              $(".bacc").hide();
            } else if ($("#corporateAccount").prop("checked")) {
              $(".pacc").hide();
            }
            $('#form-total-t-1').click();
            $('ul[aria-label="Pagination"]').attr("data-state", "2");
          }

          if (typeof (regSuccess) != "undefined") {
            $('#popup1').show();
            $('#popup1').addClass('resetOpacity');
            $('#f1').hide();
          }

          $('a[href="#next"]').html("Next");
          $('a[href="#previous"]').html("Previous");
          $('ul[aria-label="Pagination"]').attr("data-state", 1);
          $('ul[aria-label="Pagination"]').hide();
          $('a[href="#next"]').attr("disabled", "disabled");

          $('#rbnOneOff, #rbnMonthly').click(function () {
            $('ul[role="menu"]').show();
          });

          $('#form-total').on('finished', function (event, currentIndex) {
            var form = document.forms[0];
            var btn = document.getElementById('<%= btnRegister.ClientID %>');

            try {
              if (btn && typeof form.requestSubmit === 'function') {
                // Best: triggers ASP.NET button's Click event server-side
                form.requestSubmit(btn);
              } else if (typeof __doPostBack !== 'undefined') {
                // Fallback: direct ASP.NET postback call
                __doPostBack('<%= btnRegister.UniqueID %>', '');
              } else {
                // Last resort: raw form submit (server must detect via hidden field)
                form.submit();
              }
            } catch (e) {
              // Catch any browser security errors and fall through to raw submit
              try { form.submit(); } catch (e2) { /* nothing more we can do */ }
            }

            return true; // REQUIRED — tells jquery.steps to allow wizard completion
          });

          // ----------------------------------------------------------------
          // Account type toggle
          // ----------------------------------------------------------------
          $(".b-in").hide();

          $(".subscriptionType").change(function () {
            if ($("#rbnOneOff").prop("checked")) {
              var formatPrice = document.getElementById("<%=lblPrice.ClientID %>").innerHTML.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ',');
              document.getElementById("<%=lblPrice.ClientID %>").innerHTML = formatPrice;
              $('#panelSubscriptionPlan').hide();
              $('#panelOneOff').show();
            } else if ($("#rbnMonthly").prop("checked")) {
              $('#panelOneOff').hide();
              $('#panelSubscriptionPlan').show();
            }
          });

          $(".accountType").change(function () {
            if ($("#personalAccount").prop("checked")) {
              $(".info-in").html("Account Information");
              $(".b-in").hide();
              $(".p-in").show();
              $(".p-in").find('input').addClass('required');
              $(".p-in").find('#txtMiddleName').removeClass('required');
              $(".b-in").find('input').removeClass('required');
              $(".bacc").hide();
              $(".pacc").show();
              $("#txtServerValue").val("1");
            } else if ($("#corporateAccount").prop("checked")) {
              $(".info-in").html("Business Information");
              $(".b-in").show();
              $(".p-in").hide();
              $(".b-in").find('input').addClass('required');
              $(".p-in").find('input').removeClass('required');
              $(".p-in").hide();
              $(".bacc").show();
              $(".pacc").hide();
              $("#txtServerValue").val("2");
            }
            $('ul[aria-label="Pagination"]').show();
          });

          // ----------------------------------------------------------------
          // Subscription plan table display by account type
          // ----------------------------------------------------------------
          $(".commercialPlanFeats").hide();
          $(".cosumerPlanFeats").hide();
          $(".corporateclass").css("display", "none");
          $(".personalclass").css("display", "none");

          $("#personalAccount").click(() => {
            $(".commercialPlanFeats").hide();
            $(".corporateclass").css("display", "none");
            $(".corporateclass").parents('td').css("display", "none");
            $(".cosumerPlanFeats").show();
            $(".personalclass").css("display", "block");
            $(".personalclass").parents('td').css("display", "");
          });

          $("#corporateAccount").click(() => {
            $(".cosumerPlanFeats").hide();
            $(".personalclass").css("display", "none");
            $(".personalclass").parents('td').css("display", "none");
            $(".commercialPlanFeats").show();
            $(".corporateclass").css("display", "block");
            $(".corporateclass").parents('td').css("display", "");
          });

          // Format prices with thousand separators
          var fmPrice = document.getElementsByClassName("rptPrices");
          for (let i = 0; i < fmPrice.length; i++) {
            fmPrice[i].innerHTML = fmPrice[i].innerHTML.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ',');
          }

          // Re-trigger account type display on postback
          if ($("#personalAccount").prop("checked") == true) {
            $("#corporateAccount").click();
            $("#personalAccount").click();
          } else if ($("#corporateAccount").prop("checked") == true) {
            $("#personalAccount").click();
            $("#corporateAccount").click();
          }

          // Fix radio button names in subscription datalist
          var nullName = $("#panelSubscriptionPlan").find("input");
          nullName.attr("name", "rbnPackage");

          // Capture selected package ID
          $('input[type=radio][name=rbnPackage]').change(function () {
            var val = $('input[name=rbnPackage]:checked').val();
            $('#txtGetID').val(val);
          });
          // ----------------------------------------------------------------
// Eye toggle for password fields
// ----------------------------------------------------------------
$(document).on('click', '.toggle-eye', function () {
  var targetId = $(this).data('target');
  // ASP.NET mangles IDs — find by ends-with
  var $input = $('[id$="' + targetId + '"]');
  var $icon  = $(this).find('i');
  if ($input.attr('type') === 'password') {
    $input.attr('type', 'text');
    $icon.removeClass('fa-eye-slash').addClass('fa-eye');
  } else {
    $input.attr('type', 'password');
    $icon.removeClass('fa-eye').addClass('fa-eye-slash');
  }
});

// ----------------------------------------------------------------
// Password match validation (live)
// ----------------------------------------------------------------
$(document).on('input', '[id$="txtConfirmPassword"]', function () {
  var pw  = $('[id$="txtPassword"]').val();
  var cpw = $(this).val();
  if (cpw.length === 0) {
    $('#pwMatchMsg').hide();
    return;
  }
  if (pw !== cpw) {
    $('#pwMatchMsg').show();
    $(this).css('border-bottom-color', 'red');
  } else {
    $('#pwMatchMsg').hide();
    $(this).css('border-bottom-color', '#6bc734');
  }
});

// ----------------------------------------------------------------
// Email format validation (live)
// ----------------------------------------------------------------
$(document).on('input', '[id$="txtEmail"]', function () {
  var val = $(this).val().trim();
  var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  var $msg = $('#emailFormatMsg');
  if ($msg.length === 0) {
    $(this).closest('.form-holder').append('<small id="emailFormatMsg" style="color:red;font-size:12px;display:none;">Enter a valid email address.</small>');
    $msg = $('#emailFormatMsg');
  }
  if (val.length > 0 && !emailRegex.test(val)) {
    $msg.show();
    $(this).css('border-bottom-color', 'red');
  } else {
    $msg.hide();
    $(this).css('border-bottom-color', val.length > 0 ? '#6bc734' : 'lightslategray');
  }
});

// ----------------------------------------------------------------
// Phone: digits only, 10–11 digits (Nigerian format)
// ----------------------------------------------------------------
$(document).on('input', '[id$="txtPhone"]', function () {
  // Strip non-digits as user types
  var cleaned = $(this).val().replace(/\D/g, '');
  $(this).val(cleaned);
  var $msg = $('#phoneMsg');
  if ($msg.length === 0) {
    $(this).closest('.form-holder').append('<small id="phoneMsg" style="color:red;font-size:12px;display:none;">Enter a valid 10 or 11-digit phone number.</small>');
    $msg = $('#phoneMsg');
  }
  if (cleaned.length > 0 && (cleaned.length < 10 || cleaned.length > 11)) {
    $msg.show();
    $(this).css('border-bottom-color', 'red');
  } else {
    $msg.hide();
    $(this).css('border-bottom-color', cleaned.length >= 10 ? '#6bc734' : 'lightslategray');
  }
});

// ----------------------------------------------------------------
// BVN: digits only, exactly 11 digits
// ----------------------------------------------------------------
$(document).on('input', '[id$="txtBVN"]', function () {
  var cleaned = $(this).val().replace(/\D/g, '');
  $(this).val(cleaned);
  var $msg = $('#bvnMsg');
  if ($msg.length === 0) {
    $(this).closest('.form-holder').append('<small id="bvnMsg" style="color:red;font-size:12px;display:none;">BVN must be exactly 11 digits.</small>');
    $msg = $('#bvnMsg');
  }
  if (cleaned.length > 0 && cleaned.length !== 11) {
    $msg.show();
    $(this).css('border-bottom-color', 'red');
  } else {
    $msg.hide();
    $(this).css('border-bottom-color', cleaned.length === 11 ? '#6bc734' : 'lightslategray');
  }
});

// ----------------------------------------------------------------
// Block form-next on step 2 if inline validations are failing
// ----------------------------------------------------------------
$('body').on('click', 'a[href="#next"]', function () {
  var state = parseInt($('ul[aria-label="Pagination"]').attr("data-state") || 1);
  // Only intercept on step 2 (information section)
  if (state === 3) {
    var pw  = $('[id$="txtPassword"]').val();
    var cpw = $('[id$="txtConfirmPassword"]').val();
    if (pw !== cpw) {
      alert("Passwords do not match.");
      return false;
    }
    var email = $('[id$="txtEmail"]').val().trim();
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
      alert("Please enter a valid email address.");
      return false;
    }
    var phone = $('[id$="txtPhone"]').val().replace(/\D/g, '');
    if (phone.length < 10 || phone.length > 11) {
      alert("Please enter a valid 10 or 11-digit phone number.");
      return false;
    }
    // BVN only required for personal account
    if ($("#personalAccount").prop("checked")) {
      var bvn = $('[id$="txtBVN"]').val().replace(/\D/g, '');
      if (bvn.length !== 11) {
        alert("BVN must be exactly 11 digits.");
        return false;
      }
    }
  }
});

        }); // end $(document).ready
      </script>

  </body>

  </html>