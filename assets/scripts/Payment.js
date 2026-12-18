
$(document).ready(function () {
    $('body').on('click', '.sendUpdate', function (e) {
        e.preventDefault();
      
        var Fname = $('#txtfirstName').val();
        var Lname = $('#txtlastName').val();
        if (Fname == "" || Lname == "") {
            $("#lblMessage").html("First name and lastname must be supplied");
        }
        else{
            var postData = { firstname: Fname, lastname: Lname};
        }
        postDataFn(postData);
      //  successCallback();
        //var postData = { firstname: Fname, lastname: Lname };
        //postDataFn(postData);
    });

});

$(document).ready(function () {
    $('body').on('click', '.updateDOB', function (e) {
        e.preventDefault();

        var txtDOB = $('#txtUpdateDateofBirth').val();
        if (txtDOB == "") {
            $("#lblDOBMessage").html("Birthday must be supplied");
        }
        else {
            var postDOB = { Birthdate: txtDOB };
        }
        postDOBFn(postDOB);
        //  successCallback();
        //var postData = { firstname: Fname, lastname: Lname };
        //postDataFn(postData);
    });

});


$(document).ready(function () {
    $('body').on('click', '.updateBVN', function (e) {
        e.preventDefault();

        var myBVN = $('#txtBVN').val();
        if (myBVN == "") {
            $("#lblBVNMessage").html("BVN must be supplied");
        }
        else {
            var postBVN = { BVN: myBVN };
        }
        postBVNFn(postBVN);
        //  successCallback();
        //var postData = { firstname: Fname, lastname: Lname };
        //postDataFn(postData);
    });

});


$(document).ready(function () {
    $('body').on('click', '.updateRCNumber', function (e) {
        e.preventDefault();

        var txtRCNumber = $('#txtRCNumber').val();
        if (txtRCNumber == "") {
            $("#lblRCNumberMessage").html("RCNumber must be supplied");
        }
        else {
            var postRCNumber = { myRCNumber: txtRCNumber };
        }
        postRCNumberFn(postRCNumber);
        //  successCallback();
        //var postData = { firstname: Fname, lastname: Lname };
        //postDataFn(postData);
    });

});

function postDataFn(postData) {
    postData = JSON.stringify(postData);
    $.ajax({
        type: "POST",
        url: "confirmpayment.aspx/UpdateJavaRecord",
        data: postData,
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        beforeSend: function () { },
        complete: function () { },
        success: function (feedback) {
            feedback = feedback["d"];
            feedback = JSON.parse(feedback);
            
            if (feedback["error"] && feedback["error"] == 1) {
                var errorMessage = feedback["message"];
                $("#lblMessage").html(errorMessage);
                console.log(errorMessage);
            }
            else if (feedback["success"] && feedback["success"] == 1) {
                inimyNameCountdownTimer();
                $("#first").hide();
                $("#last").hide();
                $("#txtfirstName").hide();
                $("#txtlastName").hide();
                $("#BtnUpdate").hide();
                $("#myName").hide();
                $("#lblMessage").addClass("hide");
                $("#divAlert3").removeClass("hide");

                //$("#success").show();
                //$("#popup").hide();
                //iniCountdownTimer();
                console.log(successMessage);
                if (feedback["message"]) {
                    var successMessage = feedback["message"];
                    $("#getSuccess").html(successMessage);
                    //console.log(successMessage);
                }
            }
            console.log(feedback); return;
        },
        error: function () { }
    });
}


function postDOBFn(postDOB) {
    postDOB = JSON.stringify(postDOB);
    $.ajax({
        type: "POST",
        url: "confirmpayment.aspx/UpdateDOBRecord",
        data: postDOB,
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        beforeSend: function () { },
        complete: function () { },
        success: function (feedback) {
            feedback = feedback["d"];
            feedback = JSON.parse(feedback);

            if (feedback["error"] && feedback["error"] == 1) {
                var errorMessage = feedback["message"];
                $("#lblDOBMessage").html(errorMessage);
                //console.log(errorMessage);
            }
            else if (feedback["error"] && feedback["error"] == 3) {
               
                inimyDateCountdownTimer();
                $("#txtUpdateDateofBirth").hide();
                $("#btnUpdateDateofBirth").hide();
                $("#myBdiv").hide();
                $("#divAlert2").removeClass("hide");
                $("#lblDOBMessage").addClass("hide");
                console.log("Hello");
               
            }
            else if (feedback["success"] && feedback["success"] == 1) {
               
                inimyDOBSuccessCountdownTimer();
                $("#txtUpdateDateofBirth").hide();
                $("#btnUpdateDateofBirth").hide();
                $("#myBdiv").hide();
                $("#divAlert2").removeClass("hide");
                $("#lblDOBMessage").addClass("hide");
                console.log("Hello");
                console.log(successMessage);
                if (feedback["message"]) {
                    var successMessage = feedback["message"];
                    $("#getSuccess").html(successMessage);
                    //console.log(successMessage);
                }
            }
            console.log(feedback); return;
        },
        error: function () { }
    });
}

function postBVNFn(postBVN) {
    postBVN = JSON.stringify(postBVN);
    $.ajax({
        type: "POST",
        url: "confirmpayment.aspx/UpdateBVNRecord",
        data: postBVN,
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        beforeSend: function () { },
        complete: function () { },
        success: function (feedback) {
            console.log("f:");
            feedback = feedback["d"];

            feedback = JSON.parse(feedback);
           
            console.log(feedback["error"]);
            if (feedback["error"] && feedback["error"] == 1) {
                var errorMessage = feedback["message"];
                $("#lblBVNMessage").html(errorMessage);
                console.log(errorMessage);
            }
            else if (feedback["error"] && feedback["error"] == 2) {
                
                inimyBVNCountdownTimer();
                $("#lblBVNMessage").addClass("hide");
                $("#txtBVN").hide();
                $("#btnBVNUpdate").hide(); 
                $("#myBVN").hide();
                $("#divAlert").removeClass("hide");
            }
            else if (feedback["error"] && feedback["error"] == 3) {
                
                //$("#popup").show();
                //$("#myDateofBirthModal").hide();
                //$("#myModal").hide();
                inimyBVNNameCountdownTimer();
                $("#lblBVNMessage").addClass("hide");
                $("#txtBVN").hide();
                $("#btnBVNUpdate").hide();
                $("#myBVN").hide();
                $("#divAlert").removeClass("hide");
            }
            else if (feedback["error"] && feedback["error"] == 4) {
                //var errorMessage = feedback["message"];
                //$("#lblBVNMessage").html(errorMessage);
                //console.log(errorMessage);
                $("#popup").show();
                $("#myDateofBirthModal").hide();
            }
            else if (feedback["success"] && feedback["success"] == 1) {
                
                inimyBVNSuccessCountdownTimer();
                $("#lblBVNMessage").addClass("hide");
                $("#txtBVN").hide();
                $("#btnBVNUpdate").hide();
                $("#myBVN").hide();
                $("#divAlert").removeClass("hide");
                console.log(successMessage);
                if (feedback["message"]) {
                    var successMessage = feedback["message"];
                    $("#getSuccess").html(successMessage);
                    //console.log(successMessage);
                }
            }
            console.log(feedback); return;
        },
        error: function () { }
    });
}

function postRCNumberFn(postRCNumber) {
    postRCNumber = JSON.stringify(postRCNumber);
    $.ajax({
        type: "POST",
        url: "confirmpayment.aspx/UpdateRCRecord",
        data: postRCNumber,
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        beforeSend: function () { },
        complete: function () { },
        success: function (feedback) {
            feedback = feedback["d"];
            feedback = JSON.parse(feedback);
            if (feedback["error"] && feedback["error"] == 1) {
                var errorMessage = feedback["message"];
                $("#lblRCNumberMessage").html(errorMessage);
                //console.log(errorMessage);
            }
            if (feedback["error"] && feedback["error"] == 3) {
                inimyPhoneEmailSuccessCountdownTimer();
                $("#txtRCNumber").hide();
                $("#btnRCNumber").hide();
                $("#myRCNumber").hide();
                $("#divRCNumberAlert").removeClass("hide");
                $("#lblRCNumberMessage").addClass("hide");
             
            }
            else if (feedback["success"] && feedback["success"] == 1) {
                inimyRCSuccessCountdownTimer();
                $("#txtRCNumber").hide();
                $("#btnRCNumber").hide();
                $("#myRCNumber").hide();
                $("#divRCNumberAlert").removeClass("hide");
                $("#lblRCNumberMessage").addClass("hide");
                console.log(successMessage);
                if (feedback["message"]) {
                    var successMessage = feedback["message"];
                    $("#getSuccess").html(successMessage);
                    //console.log(successMessage);
                }
            }
            console.log(feedback); return;
        },
        error: function () { }
    });
}
