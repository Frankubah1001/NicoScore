/* =============================================================================
   Login.js  —  NICO_LoginPage
   ============================================================================= */

"use strict";

/* -----------------------------------------------------------------------------
   SPINNER HELPERS
----------------------------------------------------------------------------- */
function showSpinner() {
  $(".loadSpinner").removeClass("hide");
}

function hideSpinner() {
  $(".loadSpinner").addClass("hide");
}

$(document).ready(function () {
  $("body").on("click", ".sendInfo", function (e) {
    e.preventDefault();

    var Email = $("#txtEmail").val();
    var Pword = $("#txtPassword").val();

    if (Email === "" || Pword === "") {
      $("#lblMessagee").html("Enter Username and Password");
      return; // BUG FIX: stop here — do not call postDataFn with undefined postData
    }

    var postData = {
      UserEmail: Email,
      Password: Pword,
      VerifyOTP: "",
      flyUserId: "",
      verify_account: "",
      auth: "",
      app_fcb: ""
    };

    $(".sendInfo").prop("disabled", true);
    showSpinner();
    postDataFn(postData);
  });
});

$(document).ready(function () {
  $("body").on("click", ".sendVerificationEmail", function (e) {
    e.preventDefault();

    var Email = $("#txtEmail").val();

    if (Email === "") {
      $("#lblMessagee").html("Enter email address to receive verification email");
      return; // BUG FIX: stop here
    }

    var postData = { UserEmail: Email };
    postVerificationFn(postData);
  });
});
$(document).ready(function () {
  $("body").on("click", ".sendOTP", function (e) {
    e.preventDefault();

    var OTP = $("#txtOTP").val();

    if (OTP === "") {
      $("#lblMessagee").html("One-Time Password cannot be empty.");
      return; // BUG FIX: stop here
    }

    var postData = {
      UserEmail: "",
      Password: "",
      VerifyOTP: OTP,
      flyUserId: "",
      verify_account: "",
      auth: "",
      app_fcb: ""
    };

    showSpinner();
    $(".sendOTP").prop("disabled", true);
    postDataFn(postData);
  });
});

/* -----------------------------------------------------------------------------
   RESEND VERIFICATION — AJAX
----------------------------------------------------------------------------- */
function postVerificationFn(postData) {
  if (!postData) return; // BUG FIX: guard against undefined

  $.ajax({
    type: "POST",
    url: "NICO_LoginPage.aspx/ResendVerification",
    data: JSON.stringify(postData),
    contentType: "application/json; charset=utf-8",
    dataType: "json",
    success: function (response) {
      var feedback = JSON.parse(response["d"]);

      if (feedback["success"] && feedback["success"] == 1) {
        if (feedback["message"]) {
          $("#divVerificationLink").html(feedback["message"]);
          $("#lblMessagee").html("");
        }
      }
      // error code 4 is handled silently (no action needed on client)
    },
    error: function (request, error) {
      console.error("postVerificationFn error: " + error);
    }
  });
}

/* -----------------------------------------------------------------------------
   LOGIN VERIFICATION — AJAX
----------------------------------------------------------------------------- */
function postDataFn(postData) {
  if (!postData) return; // BUG FIX: guard against undefined

  $.ajax({
    type: "POST",
    url: "NICO_LoginPage.aspx/LoginVerification",
    data: JSON.stringify(postData),
    contentType: "application/json; charset=utf-8",
    dataType: "json",
    complete: function () {
      // Always re-enable buttons and hide spinner when call finishes
      $(".sendOTP").prop("disabled", false);
      $(".sendInfo").prop("disabled", false);
      hideSpinner();
    },
    success: function (response) {
      var feedback = JSON.parse(response["d"]);

      if (feedback["error"] && feedback["error"] == 1) {
        // Invalid credentials or other login error
        $("#lblMessagee").html(feedback["message"] || "Login failed.");

      } else if (feedback["error"] && feedback["error"] == 4) {
        // Account not verified — show the resend-verification link
        $("#divVerificationLink").css("display", "block");

      } else if (feedback["success"] && feedback["success"] == 1) {
        if (feedback["message"]) {
          $("#lblMessagee").html(feedback["message"]);
          $("#Login").hide();
        }

        if (feedback["OTP"] && feedback["OTP"] == 0) {
          // OTP not required — keep OTP box hidden
          $("#ex1").hide();
        } else {
          // OTP required — swap login fields for OTP field
          $(".loginField").addClass("hide");
          $(".OTP_field").removeClass("hide");
        }

        if (feedback["redirect"] && feedback["redirect"] == 1) {
          window.location.href = "dashboard.aspx";
        }
      }
    },
    error: function (request, error) {
      console.error("postDataFn error: " + error);
    }
  });
}