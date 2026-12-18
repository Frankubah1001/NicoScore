<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="SubscriptionPage.aspx.cs" Inherits="SubscriptionPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <style>
      
 
/*styling for subscription category*/
/*:root {
	--primary-c: #2196F3;
	--secondary-c: #B2D7F5;
	
	--white: #FDFBFB;
	
	--text: #082943;	
	--bg: var(--primary-c);
}
ul {
	list-style-type: none;
	padding-left: 50px;
	margin: 0;
}

li {
	display: block;
	position: relative;
	padding: 20px 0px;
}

h2 {
	margin: 10px 0;
	font-weight: 900;
}*/


/* Card
–––––––––––––––––––––––––––––––––––––––––––––––––– */
.card {
	display: flex;
	flex-direction: column;	
	background: var(--white);
	width: 700px;
	padding: 20px 25px;
	border-radius: 20px;
	box-shadow: 0 19px 38px rgba(0, 0, 0, 0.13);
}


/* Radio Button
–––––––––––––––––––––––––––––––––––––––––––––––––– */


label { 
	cursor: pointer; 
	font-weight: 400;
}



/*datalist STYLING*/
.price {
  list-style-type: none;
  border: 1px solid #eee;
  margin: 0;
  padding: 0;
  -webkit-transition: 0.3s;
  transition: 0.3s;
}

.price:hover {
  box-shadow: 0 8px 12px 0 rgba(0,0,0,0.2)
}

.price .header {
  background-color: #008CBA;;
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
  background-color: #008CBA;;
  border: none;
  color: white;
  padding: 10px 25px;
  text-align: center;
  text-decoration: none;
  font-size: 18px;
  cursor:pointer;
}

@media only screen and (max-width: 600px) {
  .columns {
    width: 100%;
  }
}

th {
    color:white;
}


/*one off product styling*/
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
 .product-details button:hover, .product-details button:active, .product-details button:focus {
	 color: #fff;
}
 .product-image {
	 position: relative !important;
	 right: -0px;
	 top: -75px;
}
 .product-image img {
	 max-width: 300px;
}
 @media (max-width: 700px) {
	 .product-card {
		 margin-left: 20px;
		 margin-right: 20px;
	}
}
 @media (max-width: 540px) {
	 .product-card {
		 overflow: hidden;
		 margin-bottom: 50px;
	}
	 .product-details {
		 width: 60%;
		 z-index: 1;
	}
	 .product-image {
		 width: 100%;
		 left: 40%;
		 top: -50px;
	}
}
 @media (max-width: 440px) {
	 .product-details {
		 width: 65%;
	}
}
 @media (max-width: 365px) {
	 .product-details {
		 width: 80%;
		 position: relative;
		 color: #333;
		 background-color: rgba(255, 255, 255, 0.7);
	}
}
 
/*price tag styling*/
.saleCallout {
	 /*display: inline-block;*/
	 box-sizing: content-box;
	 height: 22px;
	 position: relative;
	 content: "";
	 cursor: pointer;
	 margin: 0 13px 0 0;
	 padding: 10px 20px 10px 8px;
	 border: none;
	 border-radius: 4px 1px 1px 4px;
	 color: rgba(255, 255, 255, 1);
	 text-align: center;
	 text-transform: uppercase;
	 -o-text-overflow: ellipsis;
	 text-overflow: ellipsis;
	 background: #008cba;
	 box-shadow: 0 5px 0 0 #272f75, 5px 5px 0 0 #272f75;
	 transform: rotate(-20deg);
	 top: 20px;
}
 .saleCallout h5 {
	 font-family: arial;
	 font-size: 20px;
	 color: #fff;
	 margin-top: 0;
}
 .saleCallout:before {
	 display: inline-block;
	 box-sizing: content-box;
	 z-index: 1;
	 width: 30px;
	 height: 30px;
	 position: absolute;
	 content: "";
	 cursor: pointer;
	 top: 6px;
	 right: -16px;
	 border: none;
	 border-radius: 1px 1px 4px;
	 color: #fff;
	 -o-text-overflow: clip;
	 text-overflow: clip;
	 background: #008cba;
	 box-shadow: 0 6px 0 0 #272f75;
	 text-shadow: none;
	 transform: rotateY(1deg) rotateZ(-45deg);
}
 .saleCallout:after {
	 display: inline-block;
	 box-sizing: content-box;
	 z-index: 2;
	 width: 12px;
	 height: 12px;
	 position: absolute;
	 content: "";
	 cursor: pointer;
	 top: 16px;
	 right: 0;
	 border: none;
	 border-radius: 10px;
	 color: rgba(255, 255, 255, 0.9);
	 -o-text-overflow: clip;
	 text-overflow: clip;
	 background: #fcfcfc;
	 box-shadow: 5px 5px 0 0 #272f75 inset;
	 text-shadow: none;
}
/*//For product details*/
/* Using the ITCSS (http://itcss.io/) architecture for CSS */


/* 1. Settings - Preprocessors variables, fonts, imports, etc. */

@import url(https://fonts.googleapis.com/css?family=Poppins);
@import url(https://fonts.googleapis.com/css?family=Montserrat);

/* 2. Tools - mixins */


/* 3. Generic - very generic CSS rules */

/** {
  box-sizing: border-box;
  font-family: Montserrat;
  font-size: 14px;
}*/

/*::selection{background-color: white;}

i {
  font-size: 20px;
}*/


/* 4. Elements - HTML Elements of the page h1-h6, etc. */

/*body {
  margin: 0;
  padding: 0;
  background-color: #222;
  color: #666;
}*/

a {
  color: #235ba8;
  text-decoration: none;
}

a:hover {
  text-decoration: underline;
}

input {}

input:focus {}

input[type="submit"],
input[type="button"] {}


/* 5. Objects - wrappers, cards, etc. */

/*.random-background {
  background-color: #36a88e;
  /*top colour*/
  /*background-image: -webkit-linear-gradient(top, #36a88e, #f35b47);
  background-image: -moz-linear-gradient(top, #36a88e, #f35b47);
  background-image: -o-linear-gradient(top, #36a88e, #f35b47);
  background-image: linear-gradient(to bottom, #36a88e, #f35b47);
  height: 200vh;
  width: 100vw;
}*/

/*.itemlist{ 
  max-width:1024px;  
  margin:auto; 
  padding:20px;
  display:flex;
  flex-wrap: wrap;
}

.itemlist-item-wrapper{width: calc(90% / 3); display:inline-block; font-size: 20px !important; margin:1% 0.5% 0.5% 0.5%; background-color:white; padding:10px;
box-sizing: content-box;}*/

/*@media(max-width: 800px){
  .itemlist{ width:auto; margin:auto; padding:0;}
  .itemlist-item-wrapper{width:48%; margin:auto; margin-bottom:0.5%; padding:30px;}
}

@media(max-width: 600px){
  .itemlist{ width:auto; margin:auto; padding:0;}
  .itemlist-item-wrapper{width:auto; margin:auto; margin-bottom:2%;}
}*/


.lightbox-blanket {
  background-color: rgba(30, 30, 30, 0.9);
  display: block;
  height: 100vh;
  position: fixed;
  overflow-y: scroll;
  top: 0;
  width: 100vw;
  z-index: 20;

}

.pop-up-container {
  /*height: 70%;
  width: auto;
  display: table-cell;
  margin: auto;
  position: static;
  width: 600px;*/

   /*height: 50%;
width: 600px;
display: table;*/

position: static;
margin-left: 200px !important;
}

@media (max-width:400px) {
  .pop-up-container {
  height: 70%;
vertical-align: middle;
display: table-cell;
width: 600px;



    /*height: 50%;
width: 600px;
display: table;

position: static;
margin-left: 200px !important;*/
  }
}

.pop-up-container-vertical {
  height: 100%;
  vertical-align: middle;
  display: table-cell;
}

.pop-up-wrapper {
  /*-webkit-box-shadow: -45px 49px 83px 1px rgba(0, 0, 0, 0.45);
  -moz-box-shadow: -45px 49px 83px 1px rgba(0, 0, 0, 0.45);
  box-shadow: -45px 49px 83px 1px rgba(0, 0, 0, 0.45);
  display: block;
  margin: 20px auto;
  width: auto;
  position: relative;*/

  background-color: white;
    display: block;
    padding: 30px;
}

.pop-up-wrapper {
  /*background-color: white;
  display: block;
  padding: 50px;*/
  background-color: white;
display: block;
padding: 30px;
  box-shadow: -45px 49px 83px 1px rgba(0, 0, 0, 0.45);
display: block;
margin: 20px auto;
width: auto;
position: relative;
}

.go-back {
  position: absolute;
  left: 10px;
  top: 10px;
  color:#222;
  width: 0;
  height: 0;
  border-top: 60px solid #CAE00D;
  border-right: 60px solid transparent;
}

.go-back i {
  font-size:20px;
  position: relative;
  top: -52px;
  left: 10px;
}

.product-details {
  max-width: 600px;
  float:none!important;
  height: 50% !important;
padding: 30px !important;
width:unset;
}

.product-left {
  display: inline-block;
  padding-right: 4%;
  vertical-align: top;
  width: 46%;
}

.product-right {
  display: inline-block;
  vertical-align: top;
  width: 49%;
}

.product-bottom{border-top:1px solid #ccc; position:relative; padding-top:20px;}

@media (max-width:650px){
  .product-left, .product-right, .product-bottom{
    width:100%;}
  .product-left{padding-right:0;}
  .product-info{display:inline-block; width:60%; vertical-align:top;}
   .product-image{display:inline-block; width:39%; vertical-align:top;}
}

@media (max-width:512px){
  .product-info, .product-image{width:100%;}
}

.product-manufacturer {
  color:#222;
  font-size: 40px;
  font-weight: bold;
  line-height: 1;
  margin: -2px;
}

.product-title {
  font-size: 28px;
  color: #888;
}

.product-price {
  color:#222;
  font-size: 24px;
  letter-spacing: 1px;
}

.product-price-cents {
  text-decoration: underline;
  vertical-align: top;
  padding-left:3px;
}

.product-image {
  padding: 10px 10px 0 10px;
}

.product-image img {
  width: 100%;
    height: 100%;
    object-fit: contain;
    height: 295px;
}

.product-description {line-height:1.5;}

.product-available {
  margin-top: 25px;
}

.product-rating{
  margin-top:25px;
}

i.fa-star{color:#aaa; display:inline-block;}
i.fa-star.rating{color: rgb(232, 217, 31);}
.product-rating-details{display:inline-block; padding-left: 10px;}
@media(max-width:515px){
  .product-rating-details{padding-left:0;}
}
.product-extended {
  color: #235ba8;
  padding-left: 5px;
}
.product-quantity{margin-top:25px;
  margin-bottom:25px;}

.product-checkout{position:absolute; left:0;font-size: 12px; text-transform: uppercase;}
.product-checkout-actions{position:absolute; right:0;}
.product-checkout-total, .product-checkout-total-amount{font-size: 20px; color: #C17A41;}
.product-checkout-total * {display:inline-block;}
.product-checkout-actions{}

/* 6. Components - buttons, menus, images, etc. */
.product-quantity-label{text-transform:uppercase;}
.product-quantity *{display:inline-block;}

#product-quantity-input{background-color: #eee;border: none; width:2.5em; text-align: center;}
.product-quantity-subtract, .product-quantity-add{margin-left: 20px; padding-left:5px; padding-right: 5px;}
.product-quantity-subtract{margin-right:20px;}


.toast{
  position: fixed;
  top: -50px;
  left: calc(50vw - 50px);
  z-index:25;
  padding:5px 10px;
  border-radius: 15px;
}

.toast-success{
  background-color: green;
  color:white;
  font-size: 9pt;
}

.toast-transition{
  top: calc(50px);
  transition:top 1s;
}


/* 7. Trumps - text helpers, often !important */

.hidden {
  display: none;
}

/*Another modal styling*/
@import url(//fonts.googleapis.com/css?family=Montserrat:300,400,500,600,700,800);

        .pricing6 {
            font-family: "Montserrat", sans-serif;
            color: #8d97ad;
            font-weight: 300;
        }

            .pricing6 h1,
            .pricing6 h2,
            .pricing6 h3,
            .pricing6 h4,
            .pricing6 h5,
            .pricing6 h6 {
                color: #3e4555;
            }

            .pricing6 .font-weight-medium {
                font-weight: 500;
            }

            .pricing6 .bg-light {
                background-color: #f4f8fa !important;
            }

            .pricing6 h5 {
                line-height: 22px;
                font-size: 18px;
            }

            .pricing6 .subtitle {
                color: #8d97ad;
                line-height: 24px;
            }

            .pricing6 .card.card-shadow {
                -webkit-box-shadow: 0px 0px 30px rgba(115, 128, 157, 0.1);
                box-shadow: 0px 0px 30px rgba(115, 128, 157, 0.1);
            }

            .pricing6 .price-box sup {
                top: -20px;
                font-size: 16px;
            }

            .pricing6 .price-box .display-5 {
                line-height: 58px;
                font-size: 3rem;
            }

            .pricing6 .btn-info-gradiant {
                background: #188ef4;
                background: -webkit-linear-gradient(legacy-direction(to right), #188ef4 0%, #316ce8 100%);
                background: -webkit-gradient(linear, left top, right top, from(#188ef4), to(#316ce8));
                background: -webkit-linear-gradient(left, #188ef4 0%, #316ce8 100%);
                background: -o-linear-gradient(left, #188ef4 0%, #316ce8 100%);
                background: linear-gradient(to right, #188ef4 0%, #316ce8 100%);
            }

                .pricing6 .btn-info-gradiant:hover {
                    background: #316ce8;
                    background: -webkit-linear-gradient(legacy-direction(to right), #316ce8 0%, #188ef4 100%);
                    background: -webkit-gradient(linear, left top, right top, from(#316ce8), to(#188ef4));
                    background: -webkit-linear-gradient(left, #316ce8 0%, #188ef4 100%);
                    background: -o-linear-gradient(left, #316ce8 0%, #188ef4 100%);
                    background: linear-gradient(to right, #316ce8 0%, #188ef4 100%);
                }

            .pricing6 .btn-md {
                padding: 15px 45px;
                font-size: 16px;
            }

            .pricing6 .text-info {
                color: #188ef4 !important;
            }

            .pricing6 .badge-danger {
                background-color: #ff4d7e;
            }

            .pricing6 .font-14 {
                font-size: 14px;
            }
            .bs-example {
            margin: 20px;
        }

        .modal-backdrop, .modal-backdrop.fade.in {
            background: #000 !important;
            opacity: .7 !important;
        }

        .BackgroundImg {
            background-image: linear-gradient(to bottom, red, red) !important;
        }

        .module-body {
            padding-bottom: 65px;
        }
    </style>
    <script type="text/javascript">
        function successMe() {
            $('#myNewModal').show();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="dashboard" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ModuleTitle" Runat="Server">
 
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div runat="server" id="SubscriptionOn" visible="false">

    </div>
    <div runat="server" id="SubscriptionOff" visible="false">
                  <div id="panelOneOff"  runat="server" visible="false">
                      <div class="product-card">
    <div class="product-image">
   <%--     <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>--%>
        <asp:Image ID="Image1" runat="server" src="/Images/creditscore.png" Width="" Style="display:inline;"/>
        <div class="saleCallout">
     <h5>20% OFF price <asp:Label ID="lblPrice" runat="server" Text="Label"></asp:Label></h5>
            
</div>
  </div>
  <div class="product-details">
    <h1>Instant Credit Report</h1>
      <br />
      <br />
      <br />
    <p>A credit score is a statistical number that evaluates a consumer’s creditworthiness and is based on the individuals credit history. </p>
    <asp:Button ID="btnPay" CssClass="button"  OnClick="btnPay_Click"  class="btn" runat="server" Text="Pay Now" />
  </div>
</div>
                  </div>

       <%-- Subscription plan container below--%>
                  <div id="panelSubscriptionPlan"  runat="server" visible="false">
                      <asp:Label ID="Label1" runat="server" Visible="false" Text="Label"></asp:Label>
                      <%--<div style="width:70%;margin: 0px auto;background-color:white;">--%>
             <asp:DataList ID="dlSubscribersPlan" runat="server"  RepeatColumns="3" CellSpacing ="3" OnItemCommand="dlSubscribersPlan_ItemCommand"   RepeatLayout="Table">
    <ItemTemplate>
        <table class="price">
            <tr>
                <th  class="header">  <b style="color:white!important;"><%# Eval("packageName") %></b>  </th>  </tr>
                <tr  class="header" ><asp:Label ID="lblPackageName" Visible="false" runat="server" Text='<%# Eval("packageName") %>' /></tr>
               <tr style="color:black  !important;" class="grey"><td><%# Eval("reportDescription") %>  </td></tr>
               <tr style="color:black  !important;"><td> <%# Eval("reportVolume").ToString() +" "+ "Report Views" %></td></tr><br />
               <tr style="color:black  !important;"><td> <%# Eval("Duration").ToString()+" "+ "Months"%></td></tr>    
                <tr style="color:black  !important;"> <td><asp:Label ID="lblVisiblePrice" Visible="true" runat="server" Text=' <%# "₦"+  Eval("Price").ToString()%>' /> </td></tr>
                <asp:Label ID="lblPrice" Visible="False" runat="server" Text=' <%#  Eval("Price").ToString()%>' />
            <tr style="color:black  !important;"><td ><asp:Button ID="btnPreview" runat="server" Text="Preview" CssClass="button"  CausesValidation="false"/></td></tr>
             <asp:Label ID="lblGetID" Visible="false" runat="server" Text='<%# Eval("packageID") %>' />
        </table>
    </ItemTemplate>
</asp:DataList>
        <%--</div>--%>

                     
                  </div>


        <%--//MODAL START HERE--%>
    <div class="lightbox-blanket" id="myModal" runat="server" visible="false">
    <div class="pop-up-container">
      <div class="pop-up-container-vertical">
        <div class="pop-up-wrapper">
          <div class="go-back" onclick="GoBack();"><i class="fa fa-arrow-left"></i>
          </div>
          <div class="product-details">
         
            <div class="product-left">
              <div class="product-info">
                <div class="product-manufacturer">
                   <asp:Label ID="lblProductTitle" runat="server" Text="Label"></asp:Label>
                </div>
                <div class="product-title">
                  
                </div>
                  <br />
                <div class="product-price" price-data="320.03">
                    <span class="product-price-cents"><asp:Label ID="lblModalPrice" runat="server" Text="Label"></asp:Label>
                 </span>
                </div>
              </div>
              <div class="product-image">
                  <br />
                  <br />
                <img src="http://3.design-milk.com/images/2013/07/Karim-Rashid-1-ChateauDAx_nook_chair.jpg" />
              </div>
            </div>
            <div class="product-right">
              <div class="product-description">
                Designer Karim Rashid continues to put his signature spin on all genres of design through various collaborations with top-notch companies. Another one to add to the win column is his work with Italian manufacturer Chateau d’Ax.
              </div>
              <div class="product-available">
                In stock. <span class="product-extended"><a href="#">Buy Extended Warranty</a></span>
              </div>
              <div class="product-rating">
                <i class="fa fa-star rating" star-data="1"></i>
                <i class="fa fa-star rating" star-data="2"></i>
                <i class="fa fa-star rating" star-data="3"></i>
                <i class="fa fa-star" star-data="4"></i>
                <i class="fa fa-star" star-data="5"></i>
                <div class="product-rating-details">(3.1 - <span class="rating-count">1203</span> reviews)
                </div>

              </div>
              <div class="product-quantity">
                <label for="product-quantity-input" class="product-quantity-label">Quantity</label>
                <div class="product-quantity-subtract">
                  <i class="fa fa-chevron-left"></i>
                </div>
                <div>
                  <input type="text" id="product-quantity-input" placeholder="0" value="0" />
                </div>
                <div class="product-quantity-add">
                  <i class="fa fa-chevron-right"></i>
                </div>
              </div>
            </div>
            <div class="product-bottom">
              <div class="product-checkout">
                Total Price
                <div class="product-checkout-total">
                  <i class="fa fa-usd"></i>
                  <div class="product-checkout-total-amount">
                    0.00
                  </div>
                </div>
              </div>
              <div class="product-checkout-actions">
                  <asp:LinkButton class="add-to-cart" ID="lnkSubscribe" OnClick="lnkSubscribe_Click" runat="server">Subscribe Now</asp:LinkButton>
              </div>
               
            </div>
    
          </div>
        </div>
      </div>
    </div>
  </div>
      
    </div>

    <%--Another Modal --%>
    <div class="pricing6 py-5 bg-light">
        <div class="container">
            
            <!-- row  -->
            <div class="row mt-4">
                <!-- column  -->
                <div class="col-md-6">
                    <div class="card card-shadow border-0 mb-4">
                        <div class="card-body p-4">
                            <div class="d-flex align-items-center">
                                <h5 class="font-weight-medium mb-0">Basic Plan</h5>
                                <div class="ml-auto"><span class="badge badge-danger font-weight-normal p-2">Popular</span></div>
                            </div>
                            <div class="row">
                                <div class="col-lg-5 text-center">
                                    <div class="price-box my-3">
                                        <sup>$</sup><span class="text-dark display-5">36</span>
                                        <h6 class="font-weight-light">MONTHLY</h6>
                                        <a class="btn btn-info-gradiant font-14 border-0 text-white p-3 btn-block mt-3" href="#">CHOOSE PLAN </a>
                                    </div>
                                </div>
                                <div class="col-lg-7 align-self-center">
                                    <ul class="list-inline pl-3 font-14 font-weight-medium text-dark">
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>6 Days a Week </span></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Dedicated Trainer</span></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Diet Plan Included </span></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Morning and Evening Batches</span></li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- column  -->
                <!-- column  -->
                
                <!-- column  -->
            </div>
        </div>
    </div>
        
        <%--Another Modal ends here--%>
       <%--The Original Modal--%>
        <div class="bs-example">
        <div id="myNewModal" class="modal fade" runat="server">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                        <h4 class="modal-title">Notification</h4>
                    </div>
                    <div class="modal-body">
                        <p></p>
                        <p class="text-warning"><small>You have no subscription available?</small></p>
                        <p><small><strong>Note:</strong> Kindly <a href="SubscriptionPage.aspx" class="text-info" style="font-size: large;">Subscribe</a>  to access the dashboard </small></p>
                    </div>
                    <%-- <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary">Save changes</button>
                </div>--%>
                </div>
            </div>
        </div>
       </div>
        <%--The Original Modal ends--%>
     <div id="iniPayment" runat="server"></div>
</asp:Content>
   
<asp:Content ID="Content5" ContentPlaceHolderID="Scripts" Runat="Server">
    <script type="text/javascript">
        function successMe() {
            $('#myNewModal').show();
        }
    </script>
    <script>
        //Go Back
        function OpenProduct(i) {
            var i = $('.product-image[item-data="' + i + '"] img');
            var lbi = $('.lightbox-blanket .product-image img');
            console.log($(i).attr("src"));
            $(lbi).attr("src", $(i).attr("src"));
            // var price =  $(i).attr("price-data");
            // var lbprice = $('.lightbox-blanket .product-info .product-price');
            // if(lbprice){
            //   price = price.split["."];
            //   $(lbprice).html("$" + price[0] + "<span class='product-price-cents'>"+price[1] +"</span>");
            //}

            $(".lightbox-blanket").toggle();


            $("#product-quantity-input").val("0");
            CalcPrice(0);

        }
        function GoBack() {
            $(".lightbox-blanket").toggle();
        }

        //Calculate new total when the quantity changes.
        function CalcPrice(qty) {
            var price = $(".product-price").attr("price-data");
            var total = parseFloat((price * qty)).toFixed(2);
            $(".product-checkout-total-amount").text(total);
        }

        //Reduce quantity by 1 if clicked
        $(document).on("click", ".product-quantity-subtract", function (e) {
            var value = $("#product-quantity-input").val();
            //console.log(value);
            var newValue = parseInt(value) - 1;
            if (newValue < 0) newValue = 0;
            $("#product-quantity-input").val(newValue);
            CalcPrice(newValue);
        });

        //Increase quantity by 1 if clicked
        $(document).on("click", ".product-quantity-add", function (e) {
            var value = $("#product-quantity-input").val();
            //console.log(value);
            var newValue = parseInt(value) + 1;
            $("#product-quantity-input").val(newValue);
            CalcPrice(newValue);
        });

        $(document).on("blur", "#product-quantity-input", function (e) {
            var value = $("#product-quantity-input").val();
            //console.log(value);
            CalcPrice(value);
        });


        function AddToCart(e) {
            e.preventDefault();
            var qty = $("#product-quantity-input").val();
            if (qty === '0') { return; }
            var toast = '<div class="toast toast-success">Added ' + qty + ' to cart.</div>';
            $("body").append(toast);
            setTimeout(function () {
                $(".toast").addClass("toast-transition");
            }, 100);
            setTimeout(function () {
                $(".toast").remove();
            }, 3500);
        }
    </script>
    
</asp:Content>

