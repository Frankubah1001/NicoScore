<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage_old.master" AutoEventWireup="true" CodeFile="SubscriptionPage_old.aspx.cs" Inherits="SubscriptionPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <link href="assets/homeSource/style123.css" rel="stylesheet"/>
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
	width: 600px;
	padding: 2px 2px;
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
.newbutton{
    background-color: #008CBA;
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
max-width: 700px;
float: none !important;
height: 50% !important;
padding: 30px !important;
width: 650px;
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

        /*.module-body {
            padding-bottom: 65px;
            padding:unset!important;
        }*/

        /*My new instant report DIV*/
         /*main {
	 max-width: 720px;
	 margin: 5% auto;*/
}
 .card {
	 box-shadow: 0 6px 6px rgba(0, 0, 0, 0.3);
	 transition: 200ms;
	 background: #fff;
}
 .card .card__title {
	 display: flex;
	 align-items: center;
	 padding: 30px 40px;
}
 .card .card__title h3 {
	 flex: 0 1 200px;
	 text-align: right;
	 margin: 0;
	 color: #252525;
	 font-family: sans-serif;
	 font-weight: 600;
	 font-size: 20px;
	 text-transform: uppercase;
}
 .card .card__title .icon {
	 flex: 1 0 10px;
	 background: #115dd8;
	 color: #fff;
	 padding: 10px 10px;
	 transition: 200ms;
}
 .card .card__title .icon > a {
	 color: #fff;
}
 .card .card__title .icon:hover {
	 background: #252525;
}
 .card .card__body {
	 padding: 0 40px;
	 display: flex;
	 flex-flow: row no-wrap;
	 margin-bottom: 25px;
}
 .card .card__body > .half {
	 box-sizing: border-box;
	 padding: 0 15px;
	 flex: 1 0 50%;
}
 .card .card__body .featured_text h1 {
	 margin: 0;
	 padding: 0;
	 font-weight: 800;
	 font-family: "Montserrat", sans-serif;
	 font-size: 50px;
	 line-height: 50px;
	 color: #181e28;
}
 .card .card__body .featured_text p {
	 margin: 0;
	 padding: 0;
}
 .card .card__body .featured_text p.sub {
	 font-family: "Montserrat", sans-serif;
	 font-size: 26px;
	 text-transform: uppercase;
	 color: #686e77;
	 font-weight: 300;
	 margin-bottom: 5px;
}
 .card .card__body .featured_text p.price {
	 font-family: "Fjalla One", sans-serif;
	 color: #252525;
	 font-size: 26px;
}
 .card .card__body .image {
	 padding-top: 15px;
	 width: 100%;
}
 .card .card__body .image img {
	 display: block;
	 max-width: 100%;
	 height: auto;
}
 .card .card__body .description {
	 margin-bottom: 25px;
}
 .card .card__body .description p {
	 margin: 0;
	 font-family: "Open Sans", sans-serif;
	 font-weight: 300;
	 line-height: 27px;
	 font-size: 16px;
	 color: #555;
}
 .card .card__body span.stock {
	 font-family: "Montserrat", sans-serif;
	 font-weight: 600;
	 color: #a1cc16;
}
 .card .card__body .reviews .stars {
	 display: inline-block;
	 list-style: none;
	 padding: 0;
}
 .card .card__body .reviews .stars > li {
	 display: inline-block;
}
 .card .card__body .reviews .stars > li .fa {
	 color: #f7c01b;
}
 .card .card__body .reviews > span {
	 font-family: "Open Sans", sans-serif;
	 font-size: 14px;
	 margin-left: 5px;
	 color: #555;
}
 .card .card__footer {
	 padding: 30px 40px;
	 display: flex;
	 flex-flow: row no-wrap;
	 align-items: center;
	 position: relative;
}
 .card .card__footer::before {
	 content: "";
	 position: absolute;
	 display: block;
	 top: 0;
	 left: 40px;
	 width: calc(100% - 40px);
	 height: 3px;
	 background: #115dd8;
	 background: linear-gradient(to right, #115dd8 0%, #115dd8 20%, #ddd 20%, #ddd 100%);
}
 .card .card__footer .recommend {
	 flex: 1 0 10px;
}
 .card .card__footer .recommend p {
	 margin: 0;
	 font-family: "Montserrat", sans-serif;
	 text-transform: uppercase;
	 font-weight: 600;
	 font-size: 14px;
	 color: #555;
}
 .card .card__footer .recommend h3 {
	 margin: 0;
	 font-size: 20px;
	 font-family: "Montserrat", sans-serif;
	 font-weight: 600;
	 text-transform: uppercase;
	 color: #115dd8;
}
 .card .card__footer .action button {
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
 .card .card__footer .action button:hover {
	 background: #fff;
	 color: #115dd8;
}
 /* The new card */
       .cardd {
            border: none;
            border-radius: 8px;
            box-shadow: 5px 6px 6px 2px #e9ecef
        }

        .heading {
            font-size: 23px;
            font-weight: 00
        }

        .text {
            font-size: 16px;
            font-weight: 500;
            color: #b1b6bd
        }

        .pricing {
            border: 2px solid #304FFE;
            background-color: #f2f5ff
        }

        .business {
            font-size: 20px;
            font-weight: 500
        }

        .plan {
            color: #aba4a4
        }

        .dollar {
            font-size: 16px;
            color: #6b6b6f
        }

        .amount {
            font-size: 50px;
            font-weight: 500
        }

        .year {
            font-size: 20px;
            color: #6b6b6f;
            margin-top: 19px
        }

        .detail {
            font-size: 22px;
            font-weight: 500
        }

        .cvv {
            height: 44px;
            width: 73px;
            border: 2px solid #eee
        }

            .cvv:focus {
                box-shadow: none;
                border: 2px solid #304FFE
            }

        .email-text {
            height: 55px;
            border: 2px solid #eee
        }

            .email-text:focus {
                box-shadow: none;
                border: 2px solid #304FFE
            }

        .payment-button {
            height: 70px;
            font-size: 20px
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
    <div>
   <%-- <div class="container mt-5 mb-5 d-flex justify-content-center"   style="display:none;"   >--%>
        <div class="cardd p-5" style="background-color:white;margin-top: 0px;display:none;" id="upgradePlan" >
            <div>
                <h4 class="heading">Change your plan</h4>
                <p class="text">Please make the payment to start enjoying all the features of our premium plan as soon as possible</p>
            </div>
            <div class="pricing p-3 rounded mt-4 d-flex justify-content-between">
                <div class="images d-flex flex-row align-items-center">
                    <img src="https://i.imgur.com/S17BrTx.png" class="rounded" width="60">
                    <div class="d-flex flex-column ml-4"> <span class="business">To View Report</span> <span class="plan">Subscribe</span> </div>
                </div>
                <!--pricing table-->
                <div class="d-flex flex-row align-items-center"> <sup class="dollar font-weight-bold"></sup> <span class="amount ml-1 mr-1">Select</span> <span class="year font-weight-bold"></span> </div> <!-- /pricing table-->
            </div> <span class="detail mt-5">Subscription Category</span>
            <div class="credit rounded mt-4 d-flex justify-content-between align-items-center">
                <div class="custom-control custom-radio custom-control-inline">
                    <input type="radio" class="custom-control-input" id="OneOffBilling" name="example1" />
                    <label class="custom-control-label" for="OneOffBilling">OneOffBilling</label>
                </div>
                <div class="custom-control custom-radio custom-control-inline">
                    <input type="radio" class="custom-control-input" id="SubscriptionPlan" name="example1" />
                    <label class="custom-control-label" for="SubscriptionPlan">Subscription Plan</label>
                </div>

                <%--<div class="d-flex flex-row align-items-center">
                    <img src="https://i.imgur.com/qHX7vY1.png" class="rounded" width="70">
                    <div class="d-flex flex-column ml-3"><span class="business">Credit Card</span> <span class="plan">1234 XXXX XXXX 2570</span> </div>
                </div>--%>
               <%-- <div>
                    <input type="text" class="form-control cvv" placeholder="CVC">
                </div>--%>
            </div>



       <%--     <div class="credit rounded mt-2 d-flex justify-content-between align-items-center">
                <div class="d-flex flex-row align-items-center">
                    <img src="https://i.imgur.com/qHX7vY1.png" class="rounded" width="70">
                    <div class="d-flex flex-column ml-3"> <span class="business">Credit Card</span> <span class="plan">2344 XXXX XXXX 8880</span> </div>
                </div>
                <div> <input type="text" class="form-control cvv" placeholder="CVC"> </div>
            </div>--%>
        </div>
    </div>

  <%--  </div>--%>
    <!--New Div ends here-->
    <%--<div class="inner firstBox" id="subscriptionType" runat="server" visible="false">
			                	<h3 style="margin-left:20px;">Select the type of account you wish to subscribe</h3>
								<div class="form-row" style="margin-left:20px;">
									<div id="radio">
										<input id="personalAccount" type="radio" class="accountType" name="accountType" value="1" class="radio-1"/> 
                                        <asp:RadioButton ID="rbnOneOff" AutoPostBack="true"  OnCheckedChanged="rbnOneOff_CheckedChanged" GroupName="rbnAccountType" class="accountType radio-1" value="1" name="accountType" runat="server" />
                                         <label for="rbnOneOff" style="background-color:white; cursor:pointer;">One Off Billing</label>
                                       
  										<input type="radio" id="corporateAccount" class="accountType" name="accountType" value="2"/> 
                                        <asp:RadioButton ID="rbnMonthly" AutoPostBack="true" OnCheckedChanged="rbnMonthly_CheckedChanged" GroupName="rbnAccountType" class="accountType" name="accountType" value="2" runat="server" />
                                        <label for="rbnMonthly" style="background-color:white; cursor:pointer;">Subscription Plan</label>
                                     
                                        <asp:TextBox ID="txtServerValue" Visible="false" runat="server"></asp:TextBox><asp:HiddenField ID="txtServerValue"  runat="server" />
									</div>
								</div>
						  </div>--%>
    <div id="subscriptionInfo" runat="server"  class="product-details">
           <%--Another Modal --%>
    <div class="pricing6 py-5 bg-light" style="padding:unset!important">
        <div class="container">
            <!-- row  -->
            <div class="row mt-4">
                <!-- column  -->
                <div class="col-md-6">
                    <div class="card card-shadow border-0 mb-4 " style="width:500px!important;">
                        <div class="card-body p-4">
                            <div class="d-flex align-items-center">
                                <h5  style="font-size:xx-large; font-weight:800;"> Summary</h5>
                                <div class="ml-auto"><span class="badge badge-danger font-weight-normal p-2"><asp:Label style="font-size:small; font-weight:400;" ID="lblPackageName"  runat="server" Text="Label"></asp:Label></span></div>
                            </div>
                            <div class="row">
                                <div class="col-lg-5 text-center">
                                    <div class="price-box my-3">
                                        <sup></sup><span class="text-dark display-5"><asp:Label style="font-size:x-large;font-weight:500;" ID="lblPackagePrice" runat="server" Text="Label"></asp:Label></span>
                                        <%--<h6 class="font-weight-light">MONTHLY</h6>--%>
                                     
                                            <asp:Button class="btn btn-info-gradiant font-14 border-0 text-white p-3 btn-block mt-3" ID="lnkPay" OnClick="lnkPay_Click" runat="server" Text="Pay Now" />
                                    </div>
                                </div>
                                <div class="col-lg-7 align-self-center">
                                    <ul class="list-inline pl-3 font-14 font-weight-medium text-dark" style="padding:unset!important;">
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>View Credit Report </span></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Download Credit Report</span></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Duration:</span> <p style="display:inline;font-size:smaller;font-weight:900;" runat="server" id="getloadDuration"></p></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Number of Reports: </span> <p style="display:inline;font-size:smaller;font-weight:900;" runat="server" id="getloadNumberofReport"></p></li>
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
        <%--<button ID="btnChangePlan" class="btn btn-primary" style="float: right;"  Text="Change Plan" />--%>
            <input id="btnChangePlan" type="button" class="btn btn-primary" style="float: right;"  value="Change Plan" />
        </div>
           <%--<input type="button" class="btn btn-primary" style="float: right;" value="Change Plan"/>--%>
    </div>
        
        <%--Another Modal ends here--%>
            
  
          </div>

    <div runat="server" id="SubscriptionOn" visible="true">

    </div>
    <div runat="server" id="SubscriptionOff" >
                  <div id="panelOneOff"  runat="server"  style="display:none;">
                   

    <main style="margin-left: 15px; margin-bottom: 10px;">
        <div class="card">
            <div class="card__title">
                <div class="icon">
                    <a href="#"><i class="fa fa-arrow-left"></i></a>
                </div>
                <h3>New products</h3>
            </div>
            <div class="card__body">
                <div class="half">
                    <div class="featured_text">
                        <h1>Instant Credit Report</h1>
                       <%-- <p class="sub">One Off</p>--%>
                        <br />
                        <p class="price"> ₦ <asp:Label ID="lblPrice" runat="server" Text="Label"></asp:Label></p>
                    </div>
                 <%--   <div class="image">
                        <img src="/Images/creditscore.png" alt=""/>
                    </div>--%>
                </div>
                <div class="half">
                    <div class="description">
                        <p>A credit report is a detailed breakdown of an individual's credit history prepared by a credit bureau. Credit bureaus collect financial information about individuals and create credit reports based on that information.</p>
                    </div>
                    <%--<span class="stock"><i class="fa fa-pen"></i> In stock</span>--%>
                    <div class="reviews">
                        <ul class="stars">
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star-o"></i></li>
                        </ul>
                        <%--<span>(64 reviews)</span>--%>
                    </div>
                </div>
            </div>
            <div class="card__footer">
                <div class="recommend">
                    <button type="button" id="btnGoBackInstantPay"  class="btn button" >Back</button>
                    <%--<p style="font-size:smaller!important;">Recommended by</p>
                    <h6 style="font-size:smaller!important;color: #115dd8;">FirstCentral Credit Bureau</h6>--%>
                </div>
                <div class="action">
                    
                    <asp:Button ID="btnPay" CssClass="button"  OnClick="btnPay_Click"  class="btn" runat="server" Text="Continue" />
                </div>
            </div>
        </div>
    </main>


                  </div>


       <%-- Subscription plan container below--%>
                  <div id="panelSubscriptionPlan"  runat="server"  style="display:none;">
                        <button type="button" id="btnGoBackSubPay" style="margin-bottom: 20px;"  class="btn button" >Back</button>
                      <asp:Label ID="Label1" runat="server" Visible="false" Text="Label"></asp:Label>
                      <%--<div style="width:70%;margin: 0px auto;background-color:white;">--%>
             <asp:DataList ID="dlSubscribersPlan" runat="server"  RepeatColumns="3" CellSpacing ="3" OnItemCommand="dlSubscribersPlan_ItemCommand"   RepeatLayout="Table">
    <ItemTemplate>
        <table class="price">
            <tr>
                <th  class="header" style="color:white!important;justify-content:center!important; text-align:center!important;">  <b style="color:white!important;justify-content:center!important;"><%# Eval("packageName") %></b>  </th>  </tr>
                <tr  class="header" ><asp:Label  ID="lblPackageName" Visible="false" runat="server" Text='<%# Eval("packageName") %>' /></tr>
               <tr style="color:black  !important;" class="grey"><td><%# Eval("reportDescription") %>  </td></tr>
               <%--<tr style="color:black  !important;"><td> <%# Eval("reportVolume").ToString() +" "+ "Report Views" %></td></tr><br />--%>
               <tr style="color:black  !important;"><td> <%# Eval("Duration").ToString()+" "+ "Months"%></td></tr>    
                <tr style="color:black  !important;"> <td><asp:Label ID="lblVisiblePrice" Visible="true" runat="server" Text=' <%# "₦"+  Eval("Price").ToString()%>' /> </td></tr>
                <asp:Label ID="lblPrice" Visible="False" runat="server" Text=' <%#  Eval("Price").ToString()%>' />
            <asp:Label ID="lblReportVolume" Visible="False" runat="server" Text=' <%#  Eval("reportVolume").ToString()%>' />
            <asp:Label ID="lblDuration" Visible="False" runat="server" Text=' <%#  Eval("Duration").ToString()%>' />
            <tr style="color:black  !important;"><td ><asp:Button ID="btnPreview" runat="server" OnClick="btnPreview_Click" Text="Select" CssClass="newbutton"  CausesValidation="false"/></td></tr>
             <asp:Label ID="lblGetID" Visible="false" runat="server" Text='<%# Eval("packageID") %>' />
        </table>
    </ItemTemplate>
</asp:DataList>
        <%--</div>--%>

                     
                  </div>

          

        </div>

        <%--//MODAL START HERE--%>
    <div class="lightbox-blanket" id="myModal" runat="server" visible="false">
    <div class="pop-up-container" style="margin-left:100px !important;">
      <div class="pop-up-container-vertical">
        <div class="pop-up-wrapper">
          <div class="go-back" onclick="GoBack();"><i class="fa fa-arrow-left"></i>
          </div>

            <%--I cut from here--%>
            <div class="product-details">
           <%--Another Modal --%>
    <div class="pricing6 py-5 bg-light" style="padding:unset!important">
        <div class="container">
            
            <!-- row  -->
            <div class="row mt-4">
                <!-- column  -->
                <div class="col-md-6">
                    <div class="card card-shadow border-0 mb-4" style="width:550px!important;">
                        <div class="card-body p-4">
                            <div class="d-flex align-items-center">
                                <h5  style="font-size:xx-large; font-weight:800;"> Summary</h5>
                                <div class="ml-auto"><span class="badge badge-danger font-weight-normal p-2"><asp:Label style="font-size:small; font-weight:400;" ID="lblProductTitle"  runat="server" Text="Label"></asp:Label></span></div>
                            </div>
                            <div class="row">
                                <div class="col-lg-5 text-center">
                                    <div class="price-box my-3">
                                        <sup></sup><span class="text-dark display-5"><asp:Label style="font-size:x-large;font-weight:500;" ID="lblModalPrice" runat="server" Text="Label"></asp:Label></span>
                                        <%--<h6 class="font-weight-light">MONTHLY</h6>--%>
                                     
                                            <asp:Button class="btn btn-info-gradiant font-14 border-0 text-white p-3 btn-block mt-3" ID="lnkSubscribe" OnClick="lnkSubscribe_Click" runat="server" Text="Pay Now" />
                                    </div>
                                </div>
                                <div class="col-lg-7 align-self-center">
                                    <ul class="list-inline pl-3 font-14 font-weight-medium text-dark" style="padding:unset!important;">
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>View Credit Report </span></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Download Credit Report</span></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Duration:</span> <p style="display:inline;font-size:smaller;font-weight:900;" runat="server" id="getDuration"></p></li>
                                        <li class="py-2"><i class="icon-check text-info mr-2"></i> <span>Number of Reports: </span> <p style="display:inline;font-size:smaller;font-weight:900;" runat="server" id="getNumberofReport"></p></li>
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
           <input type="button" onclick="GoBack();" class="btn btn-primary" style="float: right;" value="Close"/>
    </div>
        
        <%--Another Modal ends here--%>
            
  
          </div>


            <%--<input type="button" onclick="GoBack();" class="btn btn-primary" style="float: right;" value="Close"/>--%>
        </div>
          
      </div>
  
    </div>
        
  </div>
      
    

    <%--Another Modal --%>
    <%--<div class="pricing6 py-5 bg-light" runat="server">
        <div class="container">
            hello1
            <!-- row  -->
            <div class="row mt-4">
                hello2
                <!-- column  -->
                <div class="col-md-6">
                    hello3
                    <div class="card card-shadow border-0 mb-4">
                        hello4
                        <div class="card-body p-4">
                            hello5
                            <div class="d-flex align-items-center">
                                hello6
                                <h5 class="font-weight-medium mb-0">Basic Plan</h5>
                        
                                Hello
                                <div class="ml-auto"><span class="badge badge-danger font-weight-normal p-2">Popular</span></div>
                            </div>
                            <div class="row">
                                <div class="col-lg-5 text-center">
                                    <div class="price-box my-3">
                                        <sup>$</sup><span class="text-dark display-5"></span>
                                        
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
    </div>--%>
        
        <%--Another Modal ends here--%>
       
     <div id="iniPayment" runat="server"></div>
</asp:Content>
   
<asp:Content ID="Content5" ContentPlaceHolderID="Scripts" Runat="Server">
    <script type="text/javascript">
        function successMe() {
            $('#myNewModal').show();
        }
    </script>
    <script> 
        $("document").ready(function () {
            //#finish
            $('#btnChangePlan').click(function () {
                $("#upgradePlan").css("display", "block");
                $("#subscriptionInfo").css("display", "none");
                $("#OneOffBilling").prop('checked', false);
                $("#SubscriptionPlan").prop('checked', false);
            });

            $('#btnGoBackInstantPay').click(function () {
                $("#panelOneOff").css("display", "none");
                $("#upgradePlan").css("display", "block");
                $("#OneOffBilling").prop('checked', false);
                $("#SubscriptionPlan").prop('checked', false);

            });

            $('#btnGoBackSubPay').click(function () {
                $("#panelSubscriptionPlan").css("display", "none");
                $("#upgradePlan").css("display", "block");
                $("#OneOffBilling").prop('checked', false);
                $("#SubscriptionPlan").prop('checked', false);

            });
            $('#SubscriptionPlan').click(function () {
                $("#panelSubscriptionPlan").css("display", "block");
                $("#upgradePlan").css("display", "none");
                $("#panelOneOff").css("display", "none");
            });

            $('#OneOffBilling').click(function () {
                $("#panelOneOff").css("display", "block");
                $("#upgradePlan").css("display", "none");
                $("#panelSubscriptionPlan").css("display", "none");
            });
        });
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

