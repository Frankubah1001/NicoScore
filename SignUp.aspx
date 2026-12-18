<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SignUp.aspx.cs" Inherits="SignUp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <title>Sign Up - Credit Report</title>
    <!-- Mobile Specific Metas -->
	<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1"/>

    <!-- Font-->
	<link rel="stylesheet" type="text/css" href="SignUpSource/css/opensans-font.css"/>
	<link rel="stylesheet" type="text/css" href="SignUpSource/css/roboto-font.css"/>
	<link rel="stylesheet" type="text/css" href="SignUpSource/fonts/material-design-iconic-font/css/material-design-iconic-font.min.css"/>
    
	<script src="//code.jquery.com/jquery-1.11.1.min.js"></script>
	<script src="https://use.fontawesome.com/b4564248e6.js"></script>

    <!-- Main Style Css -->
    <link rel="stylesheet" href="SignUpSource/css/style.css"/>
	<link href="assets/homeSource/style17.css" rel="stylesheet"/>


<!-- Latest compiled and minified JavaScript -->
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>

	<link rel="stylesheet" type="text/css" href="./resources/css/default.css"/>
	  <script src="https://code.jquery.com/jquery-3.3.1.min.js"></script>
    <script src="https://unpkg.com/gijgo@1.9.13/js/gijgo.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        function myModal() {
            $('#popup1').show();
        }
    </script>
    <style>
        .resetOpacity
        {
            opacity:1 !important;
            visibility:visible !important;
        }
        ul[role="menu"]
        {
            display:flex !important;
        }
        body{
            background-color: lightslategray;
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
  background-color: #008CBA!important; /* Green */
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
            font-family: Verdana,sans-serif !important;
            font-size: 15px !important;
            line-height: 1.5 !important;
        }

        /*modal start here*/
        .box {
  width: 40%;
  margin: 0 auto;
  background: rgba(255,255,255,0.2);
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

#btnHomeRedirect{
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
font-size: .8rem;
border: 1px solid transparent;

font-size: 13px;
outline: none !important;
}

@media screen and (max-width: 700px){
  .box{
    width: 70%;
  }
  .popup{
    width: 70%;
  }
}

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
	display: unset;	
	background: var(--white);
	width: 700px;
	padding: 20px 10px;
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

        .module-body {
            padding-bottom: 65px;
            padding:unset!important;
        }

        /*My new instant report DIV*/
         main {
	 max-width: 720px;
	 margin: 5% auto;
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
	 padding: 0 10px;
	 display: flex;
	 flex-flow: row no-wrap;
	 margin-bottom: 25px;
}
 .card .card__body > .half {
	 box-sizing: border-box;
	 padding: 0 5px;
     flex: 1 0 24%;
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
 
    </style>


</head>
<body>
                      <asp:Label ID="Label1" runat="server" Text="Registration Successful" Visible="false"></asp:Label>   
        	<div class="page-content" style="background-color: lightslategray;">
	  <div class="wizard-v4-content" style="margin: 20px 0!important;" id="f1">
		  <div class="wizard-form">
				<div class="wizard-header" style="padding: 10px 0 20px!important">
					<%--<div id="logo11"><a href="Home.aspx"><img src="SignUpSource/images/FCBlogo.jpg" alt="FirstCentral Credit Bureau"/></a><span class="step-icon"></span></div>
					--%><%--<h3 class="heading">&nbsp;</h3>
					<p>&nbsp;</p>--%>
					<h3 class="heading">Sign Up For Credit Report</h3>
					<p>Fill all form field to go next step</p>
				</div>
		        <form class="form-register" runat="server">
                     <%--<asp:RequiredFieldValidator  ControlToValidate="txtFirstName" Display="Dynamic" ErrorMessage="Enter First Name" ForeColor="Red" ID="reqValFirstName" runat="server"></asp:RequiredFieldValidator>
                               <asp:RequiredFieldValidator ControlToValidate="txtMiddleName" Display="Dynamic" ErrorMessage="Enter Middle Name" ForeColor="Red" ID="reqValMiddleName" runat="server"></asp:RequiredFieldValidator>
									  <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail"
    ForeColor="Red" ValidationExpression="^([\w-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([\w-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$"
    Display = "Dynamic" ErrorMessage = "Invalid email address"/>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtEmail"
    ForeColor="Red" Display = "Dynamic" ErrorMessage = "Enter valid email" />
                       <asp:RequiredFieldValidator id="passwordReq" runat="server" ControlToValidate="txtPassword"  ErrorMessage="Password is required!" SetFocusOnError="True" Display="Dynamic" ForeColor="Red" />
                      <asp:RequiredFieldValidator id="confirmPasswordReq" runat="server" ControlToValidate="txtConfirmPassword"  ErrorMessage="Password confirmation is required!"  SetFocusOnError="True"    Display="Dynamic" ForeColor="Red" />
								<asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtConfirmPassword"   
ControlToValidate="txtPassword" Display="Dynamic" ErrorMessage="Password does not match" ForeColor="Red"   
 Operator="Equal" Type="String"></asp:CompareValidator>	--%>	
		        	<div id="form-total">
		        		
		            <!-- SECTION 1 -->
			            <h2>
			            	<span class="step-icon"><i class="zmdi zmdi-lock"></i></span>
			            	<span class="step-text" style="margin-left:-14px;">Account Type</span>
			            </h2>
			            <section class="firstBox">
                            
			                <div class="inner firstBox">
			                	<h3>Select the type of account you wish to subscribe</h3>
								<div class="form-row">
									<div id="radio">
										<%--<input id="personalAccount" type="radio" class="accountType" name="accountType" value="1" class="radio-1"/>--%> 
                                        <asp:RadioButton ID="personalAccount" GroupName="rbnAccountType" class="accountType radio-1" value="1" name="accountType" runat="server" />
                                        <label id="personal" for="personalAccount" style="cursor:pointer;">Personal Account</label>
                                        
  										<%--<input type="radio" id="corporateAccount" class="accountType" name="accountType" value="2"/>--%> 
                                        <asp:RadioButton ID="corporateAccount" GroupName="rbnAccountType" class="accountType" name="accountType" value="2" runat="server" />
                                        <label id="corporate" for="corporateAccount" style="cursor:pointer;">Corporate Account</label>
                                     
                                       <%-- <asp:TextBox ID="txtServerValue" Visible="false" runat="server"></asp:TextBox>--%><asp:HiddenField ID="txtServerValue"  runat="server" />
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
                            <div runat="server" id="divDangerAlert" visible="false" style="padding: 20px!important; font-weight:800; text-align:center; align-content:center; line-height: 1.5;font-size: 15px;font-family: Verdana,sans-serif;margin-bottom: 15px;transition: opacity 0.6s;background-color: #f44336;color: white;opacity: 0.83;">
                            This alert box could indicate a dangerous or potentially negative action.
                             </div>
			                <div class="inner ">
			                	<h3 class="pacc">Personal Account:</h3>
			                	<h3 class="bacc">Business Account:</h3>
								<div class="form-row p-in">
									<div class="form-holder">
										<label class="form-row-inner" for="txtFirstName">
                                            <asp:TextBox ID="txtFirstName" placeholder="First Name" Style="border-bottom-color:lightslategray!important;" class="form-control required" runat="server"></asp:TextBox>
									 <%-- <span class="label"></span>
					  						<span class="border"></span>--%>
										</label>
									</div>
                                     
									<div class="form-holder p-in">
										<label class="form-row-inner" for="txtMiddleName">
                                             <asp:TextBox ID="txtMiddleName" placeholder="Middle Name" Style="border-bottom-color:lightslategray!important;" class="form-control" runat="server"></asp:TextBox>
                                  <%--		<span class="label"></span>
					  						<span class="border"></span>--%>
										</label>
									</div>
								</div>
								<div class="form-row p-in">
									<div class="form-holder form-holder-2">
										<label class="form-row-inner" for="txtLastName">
                                            <asp:TextBox ID="txtLastName" placeholder="Last Name" Style="border-bottom-color:lightslategray!important;" class="form-control required" runat="server"></asp:TextBox>
											<span class="label"></span>
					  						<span class="border"></span>
										</label>
									</div>
								</div>
								<div class="form-row p-in">
									<div class="form-holder form-holder-1">
										<label class="form-row-inner" for="txtDateofBirth">
											<span class="label"></span>
					  						<span class="border"></span>
                                            <asp:TextBox placeholder="Date of Birth" Style="border-bottom-color:lightslategray!important;" ID="txtDateofBirth" class="form-control required" onfocus="(this.type='date')" runat="server"></asp:TextBox>
										</label>
									</div>
									<div class="form-holder p-in">
										<label class="form-row-inner" for="txtBVN">
                                            <asp:TextBox class="form-control required" placeholder="BVN" Style="border-bottom-color:lightslategray!important;" ID="txtBVN" runat="server"></asp:TextBox>
											<span class="label"></span>
					  						<span class="border"></span>
										</label>
									</div>
								</div>
								<div class="form-row b-in">
									<div class="form-holder form-holder-2">
										<label class="form-row-inner" for="txtBusinessName">
											
                                            <asp:TextBox class="form-control required" placeholder="Business Name" Style="border-bottom-color:lightslategray!important;" ID="txtBusinessName" runat="server"></asp:TextBox>
											<span class="label"></span>
					  						<span class="border"></span>
										</label>
									</div>
								</div>
								<div class="form-row b-in">
									<div class="form-holder">
										<label class="form-row-inner" for="txtRCnumber">
											
                                            <asp:TextBox ID="txtRCnumber" placeholder="RC Number" Style="border-bottom-color:lightslategray!important;" class="form-control required" runat="server"></asp:TextBox>
											<span class="label"></span>
					  						<span class="border"></span>
										</label>
									</div>
									<div class="form-holder form-holder-1 b-in">
										<label class="form-row-inner">
											<span class="label"></span>
					  						<span class="border"></span>
                                           <asp:TextBox placeholder="Date of Incorporation" Style="border-bottom-color:lightslategray!important;" ID="txtDOI" class="form-control required" onfocus="(this.type='date')" runat="server"></asp:TextBox>
										</label>
									</div>
								</div>
								<div class="form-row">
									<div class="form-holder form-holder-2">
										<label class="form-row-inner" for="txtPhone">
                                            <asp:TextBox ID="txtPhone" placeholder="Phone Number" Style="border-bottom-color:lightslategray!important;" class="form-control required" runat="server"></asp:TextBox>
											<span class="label"></span>
					  						<span class="border"></span>
										</label>
									</div>
								</div>
								<div class="form-row">
									<div class="form-holder form-holder-2">
										<label class="form-row-inner" for="txtEmail">
                                            <asp:TextBox ID="txtEmail" placeholder="E-Mail" Style="border-bottom-color:lightslategray!important;" class="form-control required"  runat="server"></asp:TextBox>
                                           
											<span class="label"></span>
					  						<span class="border"></span>
										</label>
									</div>
							  </div>
								<div class="form-row">
									<div class="form-holder">
										<label class="form-row-inner" for="txtPassword">

                                             <asp:TextBox ID="txtPassword" placeholder="Password" Style="border-bottom-color:lightslategray!important;" class="form-control required"  TextMode="Password" runat="server"></asp:TextBox>
                                         <span class="label"></span>
											<span class="border"></span>
										</label>
									</div>
									<div class="form-holder">
										<label class="form-row-inner">
                                            <asp:TextBox ID="txtConfirmPassword" placeholder="Confirm Password" Style="border-bottom-color:lightslategray!important;" class="form-control required" TextMode="Password"  runat="server"></asp:TextBox>
                                          	<span class="label"></span>
											<span class="border"></span>
										</label>
									</div>
                                   
								</div>
								 
							</div>
                             <asp:Label ID="lblErrorMessage" Style="display:none;" runat="server" Text=""></asp:Label>
                            <%--<div runat="server" id="divDangerAlert" visible="false" style="padding: 20px!important; font-weight:800; text-align:center; align-content:center; line-height: 1.5;font-size: 15px;font-family: Verdana,sans-serif;margin-bottom: 15px;transition: opacity 0.6s;background-color: #f44336;color: white;opacity: 0.83;">
                            This alert box could indicate a dangerous or potentially negative action.
                             </div>--%>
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
			<!-- RADIO BUTTONS BLOCK -->
			<div class="col-xs-12 col-sm-6 col-md-5">
				<h3 class="text-center">Select A Plan</h3>
				<div class="frb-group">
			    <div class="frb frb-primary">
					 <%-- <input type="radio" id="radio-button-1" name="radio-button" value="1"/>--%>
                        <asp:RadioButton ID="rbnOneOff" Text="One Off Billing" GroupName="rbnSubscribe" runat="server" class="subscriptionType"/>
			            
						<label for="rbnOneOff" style="background-color:white; cursor:pointer;">
							<%--<span class="frb-title">One Off Billing</span>
							<span class="frb-description">This is a plan that enables you get your credit score at one time base. </span>--%>
						</label>
					</div>
					<div class="frb frb-success">
						<%--<input type="radio" id="radio-button-2" name="radio-button" value="2"/>--%>
                        <asp:RadioButton ID="rbnMonthly"  GroupName="rbnSubscribe" runat="server"  Text="Subscription Plan" class="subscriptionType" style="background-color:white;" />
			            
						<label for="rbnMonthly" style="background-color:white; cursor:pointer;">
							<%--<span class="frb-title">Subscription Plan</span>
							<span class="frb-description">This is a plan that enables you to subscribe for as long as a month.</span>--%>
						</label>
					</div>
				  </div>
				</div>
    <div runat="server" id="SubscriptionOff">
                  <div id="panelOneOff"  runat="server" style="display: none;">
    <main style="margin:unset!important">
        <div class="card" style="width:600px!important; padding:0px!important;">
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
                      <%--  <ul class="stars">
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star"></i></li>
                            <li><i class="fa fa-star-o"></i></li>
                        </ul>--%>
                        <%--<span>(64 reviews)</span>--%>
                    </div>
                </div>
            </div>
            <div class="card__footer">
                <div class="recommend">
                    <p style="font-size:smaller!important;">Recommended by</p>
                    <h6 style="font-size:smaller!important;color: #115dd8;">FirstCentral Credit Bureau</h6>
                </div>
                <div class="action">
                    
                    <%--<asp:Button ID="btnPay" CssClass="button"   class="btn" runat="server" Text="Continue" />--%>
                </div>
            </div>
        </div>
    </main>


                  </div>
        
       <%-- Subscription plan container below--%>
                  <div id="panelSubscriptionPlan"  runat="server" style="display: none;">
                      <asp:Label ID="Label2" runat="server" Visible="false" Text="Label"></asp:Label>
                      <%--<div style="width:70%;margin: 0px auto;background-color:white;">--%>
             <asp:DataList ID="dlSubscribersPlan" runat="server"  RepeatColumns="3" CellSpacing ="3"    RepeatLayout="Table">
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
            <tr style="color:black  !important;"><td ><asp:RadioButton ID="btnPreview"   runat="server" value='<%# Eval("packageID") %>' Text="Select" CssClass="newbutton" name="rbnPackage" GroupName="rbnPackage" /> </td></tr>
                <%--<tr style="color:black  !important;"><td ><label for="btnPreview" style="cursor:pointer;"><input type="radio" onclick="javascript: SelectSingleRadiobutton(this.id)" id="btnPreview" name="rbnPackage"    value='<%# Eval("packageID") %>' class="newbutton" /> 
                   Select Plan</label>
                                     </td></tr>--%>
           <%-- <asp:Label ID="lblGetID" style="display:none;" Visible="true" runat="server" Text='<%# Eval("packageID") %>' />--%>
        </table>
    </ItemTemplate>
</asp:DataList>
        <%--</div>--%>
                    
                  </div>
          <asp:TextBox ID="txtGetID" style="display:none;" runat="server"></asp:TextBox>

        <%--//MODAL START HERE--%>
    
      
    </div>
					
			  </div>
			</div>
		<!-- CHECKBOX BUTTON BLOCK -->
	
	<!-- JS -->
	<script type="text/javascript" src="./resources/plugins/jquery-3.2.1/js/jquery.min.js"></script>
	<script type="text/javascript" src="./resources/plugins/bootstrap-3.3.7/js/bootstrap.min.js"></script>
					</section>
			
	
		                	
			            <!-- SECTION 4 -->
			            <h2>
			            	<span class="step-icon"><i class="zmdi zmdi-check"></i></span>
			            	<span class="step-text">Final Submit</span>
			            </h2>
			            <section>
			                <div class="inner">
			                	<h3>Submit your Information</h3>
			         
								<h5 id="h5">A Confirmation link will be sent to your email address you supplied immediately after you submit. Please log in to your email and click on the link for verification. </h5>
                                <asp:Button ID="btnRegister" style="display:none!important"  OnClick="btnRegister_Click" runat="server" Text="Register"/>
                                
      
								<!--<div class="form-row">
									<div class="form-holder form-holder-2">
										<label class="form-row-inner">
											<input type="text" name="balance" id="balance" class="form-control" required>
											<span class="label">Current Balance</span>
											<span class="border"></span>
										</label>
									</div>
								</div>-->
							</div>
			            </section>
		        	</div>
		        </form>
		  </div>
	  </div>
</div>
    <div id="popup1" class="overlay">
	<div class="popup">
        <div style="width:80%!important;padding-left:10%!important;padding-right:10%!important;">
		<h2 style="margin-bottom: .75rem;font-size: 1.19rem;line-height: 1.25">Account Registration Successful.</h2>
		<%--<a class="close" href="#">&times;</a>--%>
		<div class="content">
			<h3 style="opacity: .4;margin-bottom: 1.00rem;font-size: .8rem;line-height: 1.5;font-family: Axiforma,SF UI Text,system-ui,-apple-system,BlinkMacSystemFont,Segoe UI,Roboto,Helvetica Neue,Arial,Noto Sans,sans-serif,Apple Color Emoji,Segoe UI Emoji,Segoe UI Symbol,Noto Color Emoji;">A Confirmation link has been sent to the email address you supplied. Please log in to your email and click on the link for verification.</h3>
            <%--<a href="Home.aspx" target="_blank">Home</a>--%>
            
            <input type="button" style="width: 100%;cursor:pointer;" id="btnHomeRedirect" onclick="pageRedirect()" class="btn btn-primary" value="Continue"/>
            <br />
            <br />
            <br />
		</div>
        </div>
	</div>
</div>
    <script>

        $('body').on('click', 'a[href="#previous"]', function (e) {
            var currentState = $('ul[aria-label="Pagination"]').attr("data-state");
            currentState--;
            $('ul[aria-label="Pagination"]').attr("data-state", currentState);
        });

        $('body').on('click', 'a[href="#next"]', function (e) {
            var currentState = $('ul[aria-label="Pagination"]').attr("data-state");
            currentState++;
            console.log(currentState);
            $('ul[aria-label="Pagination"]').attr("data-state", currentState);
            if (currentState == "3") {
                var feedback = validateInfo('info_in');
                if (feedback == 1) {
                    alert("One or more important fields are empty");
                    $('body').find('a[href = "#previous"]').click();
                    var currentState = $('ul[aria-label="Pagination"]').attr("data-state");
                    currentState--;
                    $('ul[aria-label="Pagination"]').attr("data-state", currentState);
                }
                if (feedback == 1) {
                    $('ul[aria-label="Pagination"]').show();
                }
                else if (feedback == 0) {
                    $('ul[aria-label="Pagination"]').hide();
                }
            }
            else if (currentState == "2") {
                var feedback = validateInfo('account_in');
                if (feedback == 1) {
                    alert("Kindly select a valid account type");
                    $('ul[aria-label="Pagination"]').attr("data-state", 1);
                    $('body').find('a[href = "#previous"]').click();
                }
            }
            else if (currentState == "4") {
                var feedback = validateInfo('account');
                if (feedback == 1) {
                    alert("Kindly select a valid plan option");
                    $('ul[aria-label="Pagination"]').attr("data-state", 1);
                    $('body').find('a[href = "#previous"]').click();
                }
            }
        });
        function validateInfo(info_in) 
        {
            var error = 0;
            if (info_in == "account_in") {
                if ($("#personalAccount").prop("checked") == false && $("#corporateAccount").prop("checked") == false) {
                    error = 1;
                }
                return error;
            }
            else if (info_in == "account") {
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
            window.location.href = "B2CLandingPage.aspx";
        }
    </script>
    <script src="SignUpSource/js/jquery-3.3.1.min.js"></script>
	<script src="SignUpSource/js/jquery.steps.js"></script>
	<script src="SignUpSource/js/jquery-ui.min.js"></script>
	<script src="SignUpSource/js/main.js"></script>
	<script>
        $(document).ready(function () {
            if ($('#lblErrorMessage').html() != "") {
                if ($("#personalAccount").prop("checked")) {
                    $(".bacc").hide();//b-in
                    console.log("personal");
                }
                else if ($("#corporateAccount").prop("checked")) {
                    $(".pacc").hide();
                    console.log("corporate");
                }
                $('#form-total-t-1').click();
                $('ul[aria-label="Pagination"]').attr("data-state", "2");
                }
            if (typeof (regSuccess) !=  "undefined") {
                $('#popup1').show();
                $('#popup1').addClass('resetOpacity');
                $('#f1').hide();
            }
            $('a[href="#next"]').html("Next");
            $('a[href="#previous"]').html("Previous");
            $('ul[aria-label="Pagination"]').attr("data-state", 1);
            
            
            $('ul[aria-label="Pagination"]').hide("");
            
            //$(".step-icon").click(function (e) {
            //    //e.preventDefault();
            //    //e.stopImmediatePropagation();
            //    $(".b-in").hide();
            //    $(".p-in").show();
            //    $(".bacc").hide();
            //    $(".pacc").show();
                
            //});

            $('a[href="#next"]').attr("disabled", "disabled");
            
        });
        $("document").ready(function () {
            //#finish

       

            $('#rbnOneOff, #rbnMonthly').click(function () {
                $('ul[role="menu"]').show();
            });

            //if ($('#rbnOneOff, #rbnMonthly').prop("checked", true)) {
            //    $('ul[role="menu"]').show();
            //}

            //if ($('#rbnOneOff, #rbnMonthly').attr('checked', 'checked')) {
            //    $('ul[role="menu"]').show();
            //}
            //$('#rbnOneOff, #rbnMonthly').checked(function () {
            //    $('ul[role="menu"]').show();
            //});

            $('a[href="#finish"]').click(function () {
                $('#btnRegister').click();
            });

            
            //e.preventDefault();
            $(".b-in").hide();
            $(".subscriptionType").change(function () {
                if ($("#rbnOneOff").prop("checked")) {
                    console.log("HelloNo");   
                    $('#panelSubscriptionPlan').hide();
                    $('#panelOneOff').show();
                }
                else if ($("#rbnMonthly").prop("checked")) {
                    console.log("HelloYes");
                    //("#panelSubscriptionPlan").style.display = "none";
                    $('#panelOneOff').hide();
                    $('#panelSubscriptionPlan').show();

                }
            });
            $(".accountType").change(function () {
                if ($("#personalAccount").prop("checked"))
					{
                        $(".info-in").html("Account Information");
						$(".b-in").hide();
						$(".p-in").show();
                    $(".p-in").find('input').addClass('required');
                    $(".p-in").find('#txtMiddleName').removeClass('required');
                        $(".b-in").find('input').removeClass('required');
                    /*
                    var inPT = $('body .b-in').find('input');
                   
                    $.each(inPT, function () {
                        console.log($(this));
                        $(this).removeAttribute('required');
                    });
                    */

						$(".bacc").hide();
                        $(".pacc").show();
                        $("#txtServerValue").val("1"); 

					}
                else if($("#corporateAccount").prop("checked"))
					{
						$(".info-in").html("Business Information");
                    $(".b-in").show();//b-in
                    $(".p-in").hide();

                    $(".b-in").find('input').addClass('required');
                    $(".p-in").find('input').removeClass('required');
                    /*
                    $(".b-in").find('input').attr('required', 'required');
                   // $(".p-in").find('input').removeAttribute('required');

                    $.each($(".p-in").find('input'), function () {
                        $(this).removeAttribute('required');
                    });
                    */
						$(".p-in").hide();
						$(".bacc").show();
                        $(".pacc").hide();
                        $("#txtServerValue").val("2");
                }


                $('ul[aria-label="Pagination"]').show();
            });
        });
        
	</script>
    <script>
        $(document).ready(function () {
         
            if ($("#personalAccount").prop("checked") == true) {
                $("#corporateAccount").click();
                $("#personalAccount").click();
            }
            else if ($("#corporateAccount").prop("checked") == true) {
                $("#personalAccount").click();
                $("#corporateAccount").click();
            }
            

        });
    </script>
     <script>
         $(document).ready(function () {
         var nullName = $("#panelSubscriptionPlan").find("input");
         console.log(nullName.length);
         nullName.attr("name", "rbnPackage");
         });
     </script>
      <script src="Scripts/jquery-1.10.2.min.js"></script>
<script type="text/javascript">
    $(document).ready(function () {
        $('input[type=radio][name=rbnPackage]').change(function () {
            var val = $('input[name=rbnPackage]:checked').val();
           
            $('#txtGetID').val(val);
        });
    });
</script>
</body>
</html>
