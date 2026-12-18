<%@ Page Language="C#" AutoEventWireup="true" CodeFile="B2cSettings_old.aspx.cs" Inherits="B2cSettings" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <script src="http://code.jquery.com/jquery-1.10.2.min.js"></script>


    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/2.2.2/jquery.min.js"></script>
     <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.2/jquery.min.js"></script>
<script src="http://ajax.aspnetcdn.com/ajax/jquery.ui/1.8.9/jquery-ui.js" type="text/javascript"></script>
    <style>
    body {
   font-family: "Raleway", Helvetica, sans-serif;
   font-size: 14px;
   color: #404040;
   background: #272727;
}

.wrap {
   margin: auto;
   position: absolute;
   top: -200px;
   bottom: 0;
   left: 0;
   right: 0;
   width: 270px;
   height: 300px;
   text-align: center;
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
.register-title {
   margin-top: 0;
   width: 270px;
   line-height: 43px;
   font-size: 19px;
   font-weight: 500;
   color: #EEEEEE;
   text-align: center;
   text-shadow: 0 1px rgba(0, 0, 0, 0.3);
   background: #d7604b;
   border-radius: 3px;
   background-color: #3290B1;
   box-shadow: inset 0 1px rgba(255, 255, 255, 0.1), inset 0 0 0 1px rgba(255, 255, 255, 0.05), 0 0 1px 1px rgba(0, 0, 0, 0.1), 0 1px 3px rgba(0, 0, 0, 0.3);
}

.register {
   margin: 0 auto;
   width: 230px;
   padding: 20px;
   background: #f4f4f4;
   border-radius: 3px;
   -webkit-box-shadow: 0 0 1px 1px rgba(0, 0, 0, 0.1), 0 1px 3px rgba(0, 0, 0, 0.3);
   box-shadow: 0 0 1px 1px rgba(0, 0, 0, 0.1), 0 1px 3px rgba(0, 0, 0, 0.3);
}

input {
   font-family: inherit;
   font-size: inherit;
   color: inherit;
   -webkit-box-sizing: border-box;
   -moz-box-sizing: border-box;
   box-sizing: border-box;
}

.register-input {
   display: block;
   width: 100%;
   height: 38px;
   margin-top: 2px;
   font-weight: 500;
   background: none;
   border: 0;
   border-bottom: 1px solid #d8d8d8;
}

.register-input:focus {
   border-color: #1e9ce6;
   outline: 0;
}

.register-button {
   display: block;
   width: 100%;
   height: 42px;
   margin-top: 25px;
   font-size: 16px;
   font-weight: bold;
   color: #494d59;
   text-align: center;
   text-shadow: 0 1px rgba(255, 255, 255, 0.5);
   background: #fcfcfc;
   border: 1px solid;
   border-color: #d8d8d8 #d1d1d1 #c3c3c3;
   border-radius: 2px;
   cursor: pointer;
   background-image: -webkit-linear-gradient(top, #fefefe, #eeeeee);
   background-image: -moz-linear-gradient(top, #fefefe, #eeeeee);
   background-image: -o-linear-gradient(top, #fefefe, #eeeeee);
   background-image: linear-gradient(to bottom, #fefefe, #eeeeee);
   -webkit-box-shadow: inset 0 -1px rgba(0, 0, 0, 0.03), 0 1px rgba(0, 0, 0, 0.04);
   box-shadow: inset 0 -1px rgba(0, 0, 0, 0.03), 0 1px rgba(0, 0, 0, 0.04);
}

.register-button:active {
   background: #eee;
   border-color: #c3c3c3 #d1d1d1 #d8d8d8;
   background-image: -webkit-linear-gradient(top, #eeeeee, #fcfcfc);
   background-image: -moz-linear-gradient(top, #eeeeee, #fcfcfc);
   background-image: -o-linear-gradient(top, #eeeeee, #fcfcfc);
   background-image: linear-gradient(to bottom, #eeeeee, #fcfcfc);
   -webkit-box-shadow: inset 0 1px rgba(0, 0, 0, 0.03);
   box-shadow: inset 0 1px rgba(0, 0, 0, 0.03);
}

.register-button:focus {
   outline: 0;
}

.register-switch {
   height: 32px;
   margin-bottom: 15px;
   padding: 4px;
   background: #6db244;
   border-radius: 2px;
   background-color: #78A781;
   -webkit-box-shadow: inset 0 1px rgba(0, 0, 0, 0.05), inset 1px 0 rgba(0, 0, 0, 0.02), inset -1px 0 rgba(0, 0, 0, 0.02);
   box-shadow: inset 0 1px rgba(0, 0, 0, 0.05), inset 1px 0 rgba(0, 0, 0, 0.02), inset -1px 0 rgba(0, 0, 0, 0.02);
}

.register-switch-input {
   display: none;
}

.register-switch-label {
   float: left;
   width: 50%;
   line-height: 32px;
   color: white;
   text-align: center;
   text-shadow: 0 -1px rgba(0, 0, 0, 0.2);
   cursor: pointer;
}

.register-switch-input:checked + .register-switch-label {
   font-weight: 500;
   color: #434248;
   text-shadow: 0 1px rgba(255, 255, 255, 0.5);
   background: white;
   border-radius: 2px;
   background-image: -webkit-linear-gradient(top, #fefefe, #eeeeee);
   background-image: -moz-linear-gradient(top, #fefefe, #eeeeee);
   background-image: -o-linear-gradient(top, #fefefe, #eeeeee);
   background-image: linear-gradient(to bottom, #fefefe, #eeeeee);
   -webkit-box-shadow: 0 1px 1px rgba(0, 0, 0, 0.15), 0 0 0 1px rgba(0, 0, 0, 0.1);
   box-shadow: 0 1px 1px rgba(0, 0, 0, 0.15), 0 0 0 1px rgba(0, 0, 0, 0.1);
}

:-moz-placeholder {
   color: #aaa;
   font-weight: 300;
}

::-moz-placeholder {
   color: #aaa;
   font-weight: 300;
   opacity: 1;
}

::-webkit-input-placeholder {
   color: #aaa;
   font-weight: 300;
}

:-ms-input-placeholder {
   color: #aaa;
   font-weight: 300;
}

::-moz-focus-inner {
   border: 0;
   padding: 0;
}
    </style>
</head>
<body>
   
        <div class="wrap">
   <h1 class="register-title">Welcome</h1>
   <form class="register" runat="server">
      <div class="register-switch">
         <%--<input type="radio" name="sex" value="F" id="sex_f" class="register-switch-input" checked>--%>
         <label for="sex_f" class="register-switch-label">B2C Settings</label>
        
      </div>
       <p>BVN,DOB,Name Attempt Count:</p>
       <asp:TextBox ID="txtBVNAttempt" onkeypress="return ValidNumeric()" class="register-input" placeholder="BVN " ToolTip="BVN" runat="server"></asp:TextBox>
       <br />
       <asp:TextBox ID="txtDOBAttempt" onkeypress="return ValidNumeric()" class="register-input" placeholder="DOB " ToolTip="DOB Attempt Count" runat="server"></asp:TextBox>
      <br />
       <asp:TextBox ID="txtNameAttempt" onkeypress="return ValidNumeric()" class="register-input" placeholder="Name " ToolTip="Name Attempt Count" runat="server"></asp:TextBox>
    <br />
       <asp:TextBox ID="txtRCNumberAttempt" onkeypress="return ValidNumeric()" class="register-input" placeholder="Name " ToolTip="RCNumber Attempt Count" runat="server"></asp:TextBox>
    
       <asp:Button ID="btnSave" runat="server" class="register-button" Text="Update" OnClick="btnSave_Click"/>
   </form>
            <div runat="server" id="divDangerAlert" visible="false" style="padding: 20px!important; font-weight:800; text-align:center; align-content:center; line-height: 1.5;font-size: 15px;font-family: Verdana,sans-serif;margin-bottom: 15px;transition: opacity 0.6s;background-color: #f44336;color: white;opacity: 0.83;">
                            This alert box could indicate a dangerous or potentially negative action.
                             </div>
</div>
    <script>

        function ValidNumeric() {

            var charCode = (event.which) ? event.which : event.keyCode;
            if (charCode >= 48 && charCode <= 57) { return true; }
            else { return false; }
        }
    </script>
    <script>
        var seconds = 2; // seconds for HTML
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
            }, 1000);
        }
        $(document).ready(function () {
            if (typeof (countdownTimer) != "undefined") {
                iniCountdownTimer();
            }
        });
    </script>


    
</body>
</html>
