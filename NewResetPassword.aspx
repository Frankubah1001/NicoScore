<%@ Page Language="C#" AutoEventWireup="true" CodeFile="NewResetPassword.aspx.cs" Inherits="NewResetPassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="utf-8"/>
	<meta name="author" content="Kodinger"/>
	<meta name="viewport" content="width=device-width,initial-scale=1"/>
	<title>Reset Password</title>
	<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"/>
	<link rel="stylesheet" type="text/css" href="SignUpSource/css/my-login1.css"/>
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
					<div class="brand">
						<img id="imgLogo" src="SignUpSource/images/FCBlogo.jpg"/>
					</div>
					<div class="card fat">
                        
						<div  class="card-body">
							
                             <form id="form1" runat="server" class="my-login-validation">
                                 <div id="divExpired" runat="server" visible="false">
                                     <span style="display:inline;color:red;font-size:small;">Reset password link has expired.It was for one time use only</span>
                                                            <a href='Home.aspx' style="color:#66c2ff; text-align:center;display:block;"> RETURN TO LOGIN </a>
                                                            <asp:LinkButton ID="LinkButton1" runat="server">LinkButton</asp:LinkButton>
                                 </div>
								<div class="form-group" id="signup" runat="server" visible="false">
                                    <h4 class="card-title">Reset Password</h4>
									<label for="txtPassword">Enter New Password</label>
                                    <asp:TextBox ID="txtPassword" TextMode="Password" class="form-control" runat="server"></asp:TextBox>
									<label for="txtConfirmPassword">Confirm Password</label>
                                    <asp:TextBox ID="txtConfirmPassword" TextMode="Password" class="form-control" runat="server"></asp:TextBox>
								 <br />
                                    <br />
										<div class="form-group m-0">
                                    <asp:Button ID="btnSubmit" class="btn btn-primary btn-block" runat="server" Text="Reset Password" OnClick="btnSubmit_Click" />
                                        </div>
                                    <br />
                                    <div class="alert alert-success"  runat="server" visible="false" id="success">
    <strong>Success!</strong> This alert box could indicate a successful or positive action.
  </div>
  <div class="alert alert-danger" runat="server" id="danger" visible="false">
    <strong>Danger!</strong> This alert box could indicate a dangerous or potentially negative action.
  </div>
                                  <div class="form-text text-muted">
                                 <asp:Label ID="lblStatus" style="display:inline" runat="server" Text=""/>
                                       </div>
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
		<h2 style="margin-bottom: .75rem;font-size: 1.19rem;line-height: 1.25">Password Successfully Changed.</h2>
		<%--<a class="close" href="#">&times;</a>--%>
		<div class="content">
			<h3 style="opacity: .4;margin-bottom: 1.00rem;font-size: .8rem;line-height: 1.5;font-family: Axiforma,SF UI Text,system-ui,-apple-system,BlinkMacSystemFont,Segoe UI,Roboto,Helvetica Neue,Arial,Noto Sans,sans-serif,Apple Color Emoji,Segoe UI Emoji,Segoe UI Symbol,Noto Color Emoji;">Kindly login to the B2C Portal with your new password.</h3>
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
	<script src="js/my-login.js"></script>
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
            window.location.href = "B2CLandingPage.aspx";
        }
    </script>
</body>
</html>
