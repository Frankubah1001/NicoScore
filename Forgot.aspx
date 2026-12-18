<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Forgot.aspx.cs" Inherits="Forgot" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="author" content="Kodinger"/>
    <meta name="viewport" content="width=device-width,initial-scale=1"/>
    <title>Forgot Password</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css" integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T" crossorigin="anonymous"/>
    <link rel="stylesheet" type="text/css" href="assets/homeSource/my-login1.css"/>
    <style>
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
         .resetOpacity
        {
            opacity:1 !important;
            visibility:visible !important;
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
    </style>
</head>
<body class="my-login-page">
    <section class="h-100">
        <div class="container h-100">
            <div class="row justify-content-md-center align-items-center h-100">
                <div class="card-wrapper">
                    <div class="card fat">
                        <div class="card-body">
                            <div class="brand">
                        <img id="imgLogo" src="assets/images/FCBlogo.jpg"/>
                    </div>
                            <h4 class="card-title">Forgot Password</h4>
                            <form runat="server">
                                <div class="form-group">
                                    <label for="txtEmail">E-Mail Address</label>
                                   
                                    <asp:TextBox ID="txtEmail" class="form-control" runat="server"></asp:TextBox>
                                    <div class="invalid-feedback">
                                        Email is invalid
                                    </div>
                                    <div class="form-text text-muted">
                                        By clicking "Reset Password" we will send a password reset link
                                    </div>
                                </div>
                               
                                <div class="form-group m-0">
                                        <asp:Button class="btn btn-primary btn-block" ID="btnForgot" runat="server" Text="Reset Password" OnClick="btnForgot_Click" />
                                                                        </div>
                                <br />
                                 <div class="alert alert-success"  runat="server" visible="false" id="success">
    <strong>Success!</strong> This alert box could indicate a successful or positive action.
  </div>
  <div class="alert alert-danger" runat="server" id="danger" visible="false">
    <strong>Danger!</strong> This alert box could indicate a dangerous or potentially negative action.
  </div>
                            </form>
                        </div>
                    </div>
                    <div class="footer"></div>
                </div>
            </div>
        </div>
    </section>
    <div id="popup1" class="overlay">
	<div class="popup">
        <div style="width:80%!important;padding-left:10%!important;padding-right:10%!important;box-sizing:unset!important;">
		<h2 style="margin-bottom: .75rem;font-size: 1.19rem;line-height: 1.25">Password Request Submitted.</h2>
		<%--<a class="close" href="#">&times;</a>--%>
		<div class="content">
			<h3 style="opacity: .4;margin-bottom: 1.00rem;font-size: .8rem;line-height: 1.5;font-family: Axiforma,SF UI Text,system-ui,-apple-system,BlinkMacSystemFont,Segoe UI,Roboto,Helvetica Neue,Arial,Noto Sans,sans-serif,Apple Color Emoji,Segoe UI Emoji,Segoe UI Symbol,Noto Color Emoji;">Please check your mail for a link to reset your password. Don't forget to check your spam folder if you can't find it.</h3>
            <%--<a href="Home.aspx" target="_blank">Home</a>--%>
            
            <input type="button" style="width: 100%;cursor:pointer!important;" id="btnHomeRedirect" onclick="pageRedirect()" class="btn btn-primary" value="Okay"/>
            <br />
            <br />
            <br />
		</div>
        </div>
	</div>
</div>

    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
<script>
    $(document).ready(function () {
        if (regSuccess) {
            $('#popup1').show();
            $('#popup1').addClass('resetOpacity');
            $('#imgLogo').hide();
            $('.card-wrapper').hide();
        }
     
    });

</script>
    <script>
        function pageRedirect() {
            window.location.href = "NICO_LandingPage.aspx";
        }
    </script>
</body>
</html>
