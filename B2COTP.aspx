<%@ Page Language="C#" AutoEventWireup="true" CodeFile="B2COTP.aspx.cs" Inherits="B2COTP" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://code.jquery.com/jquery-1.12.4.min.js"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>




   

    <style>
        /*OTP VERIFICATION Styling*/

.login {
  width: 400px;
  margin: 16px auto;
  font-size: 16px;
}

/* Reset top and bottom margins from certain elements */
.login-header,
.login p {
  margin-top: 0;
  margin-bottom: 0;
}

/* The triangle form is achieved by a CSS hack */
.login-triangle {
  width: 0;
  margin-right: auto;
  margin-left: auto;
  border: 12px solid transparent;
  border-bottom-color: #28d;
}

.login-header {
  background: #28d;
  padding: 20px;
  font-size: 1.4em;
  font-weight: normal;
  text-align: center;
  text-transform: uppercase;
  color: #fff;
}

.login-container {
  background: #ebebeb;
  padding: 12px;
}

/* Every row inside .login-container is defined with p tags */
.login p {
  padding: 12px;
}

.login input {
  box-sizing: border-box;
  display: block;
  width: 100%;
  border-width: 1px;
  border-style: solid;
  padding: 16px;
  outline: 0;
  font-family: inherit;
  font-size: 0.95em;
}

.login input[type="text"] {
  background: #fff;
  border-color: #bbb;
  color: #555;
}

/* Text fields' focus effect */
.login input[type="email"]:focus,
.login input[type="password"]:focus {
  border-color: #888;
}

.login input[type="submit"] {
  background: #28d;
  border-color: transparent;
  color: #fff;
  cursor: pointer;
}

.login input[type="submit"]:hover {
  background: #17c;
}

/* Buttons' focus effect */
.login input[type="submit"]:focus {
  border-color: #05a;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="content" id="c3">
            <div class="login">
                <div class="login-triangle"></div>

                <h2 class="login-header">OTP VERIFICATION</h2>

                <div class="login-container">
                    <p>
                        <asp:TextBox ID="txtVerify" MaxLength="6" onkeypress="return isNumberKey(event)" autocomplete="off" placeholder="Enter OTP" runat="server"></asp:TextBox>
                    </p>
                    <p>
                        <asp:Button ID="btnVerify" runat="server" ToolTip="Click to verify OTP" Text="Verify" OnClick="btnVerify_Click" />
                    </p>
                    <div>
                        <span>
                            <asp:Button ID="btnResend" runat="server" ToolTip="Click to resend OTP" class="btn btn-warning" Text="Resend OTP" style=" background-color:darkred ;
  border-radius: 30px;
  border: none;
  color: #fff;
  font-size: 16px;
  padding: 15px 30px;
  text-decoration: none;" OnClick="btnResend_Click" />
                        </span>
                    </div>
                    <br />
                    <div id="textDiv" runat="server" style="width: 100%;text-align:center;" visible="false" class="alert alert-danger">
                        <strong>Danger!</strong> You should <a href="#" class="alert-link">read this message</a>.
                    </div>
                    <div id="textDivWarning" runat="server" style="width: 100%;text-align:center;" visible="false" class="alert alert-info">
                        <strong>Warning!</strong> You should <a href="#" class="alert-link">read this message</a>.
                    </div>
                    <div id="textDivSuccess" runat="server" style="width: 100%;text-align:center;" visible="false" class="alert alert-success">
                        <strong>Danger!</strong> You should <a href="#" class="alert-link">read this message</a>.
                    </div>
                    <span id="seconds" style="font-size:20px;text-align:center;margin-left:170px;"></span>
                 

                </div>
            </div>
        </div>
    </form>
          <script>
            
    </script>
    <script>
        $(document).ready(function () {
            $("#btnResend").attr("disabled", true);
            $("#btnResend").css("opacity", "0.3");
            $("#btnResend").css("cursor", "none");
        });
        var seconds = 30; // seconds for HTML
        var foo; // variable for clearInterval() function

        function redirect() {
            iniiCountdownTimer();
            $('#btnResend').removeAttr('disabled');
            $("#btnResend").css("opacity", "1.0");
            $("#btnResend").css("cursor", "pointer");
            $("#seconds").css("display", "none");
            $("#otpMessage").css("display", "none");
            $("#verifyMessage").css("display", "none");
            
        }
        function updateSecs() {
            document.getElementById("seconds").innerHTML = seconds;
            seconds--;
            console.log(seconds);
            if (seconds == -1) {
                clearInterval(foo);
                redirect();
            }
        }
        function iniiCountdownTimer() {
            foo = setInterval(function () {
                updateSecs()
            }, 1000);
        }
        $(document).ready(function () {
           iniiCountdownTimer();
        });
       // function disableButton() {
       //     $('#btnResend').removeAttr('disabled');
       // }
      </script>
    <script>
      function isNumberKey(evt)
        {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57))
            return false;

            return true;
        }
</script>
</body>

</html>
