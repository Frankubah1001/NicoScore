$.ajaxSetup({ async: true });
var filterParams;
var protalOrigin = location.origin;
if (window.addEventListener) {
    window.addEventListener("message", onMessage, false);
}
else if (window.attachEvent) {
    window.attachEvent("onmessage", onMessage, false);
}

var searchTimer;
$('body').on('keypress input', '.searchHeaders', function (event) {
    clearTimeout(searchTimer);
    if (event.which == '13') {
        event.preventDefault();
        filterSearchResult();
    }
    else {
        searchTimer = setTimeout(filterSearchResult, 3000);
    }



});

function filterSearchResult() {
    var filterId = $(".filter_list").attr("data-id");
    filterParams = $(".filter_list").find(".searchHeaders");
    var queryType = $(".filter_list").attr("data-type");
    var paramHolder = {};



    var paramCount = 0;

    $.each(filterParams, function (index, value) {

        var thisParamName = $(this).attr('name');
        var thisParamValue = $(this).val();
        //console.log(thisParamName	+":"+thisParamValue);
        paramHolder[thisParamName] = thisParamValue;
        paramCount++;
    });
    paramHolder = JSON.stringify(paramHolder);
    //var useIndex = 1;	
    if ($(".current-page").length > 0) {

    }

    var dataPost =
    {
        type: "filtering",
        id: filterId,
        index: 1,
        queryType: queryType,
        filter_params: paramHolder
    };
    //
    $("#filter_loading_wrapper").show();
    $.ajax({
        async: true,
        traditional: true,
        type: "POST",
        url: "search.aspx",
        data: dataPost,
        //contentType: "application/json; charset=utf-8",
        // dataType: "json",
        success: function (result) {
            $("#filter_loading_wrapper").hide();
            //start mg
            feedbackProcessor(result);
            //end mg
        }
    });

}


function onMessage(event) {
    // Check sender origin to be trusted
    if (event.origin !== protalOrigin) return;

    var data = event.data;

    if (typeof (window[data.func]) == "function") {
        window[data.func].call(null, data.message);
    }
}

// Function to be called from iframe
function parentFunc(message) {

    if (message == "0") {
        window.location.href = "Default.aspx";
    } else if (message == "1") {
        downloadRequests();

        $(".exportReport").attr("data-status", 0);
        $(".exportReport").attr("src", "images/report-saveIcon.PNG");
    }

}

var nullReportType;
var retainMergedList = {};
if (typeof (jsReport) != "undefined") {
    $("#report-nav").hide();
}
$('body').on('click', '.exportReport', function () {
    var currentSaveStatus = $(this).attr("data-status");
    if (currentSaveStatus == 1) {
        return;
    }
    $(this).attr("src", "assets/images/loading-spinner.gif");
    $(this).attr("data-status", "1");
    var reportToExport = $(this).attr('data-report');
    var report_identifier = $(this).attr('data-identity');
    var print_options = $("#print_options").val();

    $("#nullForm input[name='dl_name']").val(reportToExport);
    $("#nullForm input[name='dl_format']").val(print_options);
    $("#nullForm input[name='dl_report']").val(report_identifier);
    //show processing
    $("#nullForm").submit();
    console.log("Sending:: " + $('iframe[name=print_report]').length);
    var print_reportFrame = document.getElementsByName("print_report")[0];
    console.log(print_reportFrame);
    print_reportFrame.onreadystatechange = function () {
        console.log("Hi"); print_reportFrame
        if (print_reportFrame.readyState == 'complete') {
            //	iframeIsLoaded();
            console.log("hi");
        }
    }

});


$("document").ready(function () {
    $("#default_product").click();
});
$("body").on('click', '.checkall', function () {
    var checkedStatus = $(this).prop("checked");
    //console.log(checkedStatus);

    $('#search-result').find("input[type=checkbox]").prop('checked', checkedStatus);

});

$("#enquiry-panel-tab").click(function () {
    $(this).addClass("active");
    $("#report-panel-tab").removeClass("active");
    $("#report-request-tab").removeClass("active");
    $("#tab1info").addClass("active");
    $("#tab2info").removeClass("active");
    $("#tab3info").removeClass("active");
});

$("#report-panel-tab").click(function () {
    $(this).addClass("active");
    $("#enquiry-panel-tab").removeClass("active");
    $("#report-request-tab").removeClass("active");
    $("#tab2info").addClass("active");
    $("#tab1info").removeClass("active");
    $("#tab3info").removeClass("active");
});

$("#report-request-tab").click(function () {
    $(this).addClass("active");
    $("#enquiry-panel-tab").removeClass("active");
    $("#report-panel-tab").removeClass("active");
    $("#tab3info").addClass("active");
    $("#tab1info").removeClass("active");
    $("#tab2info").removeClass("active");
});

$('.product_in').click(function (e) {
    e.preventDefault();
    clearMergeList();
    $("#report-paging").html("");
    $('#search-result').find('tbody').html("");

    $('#enquiry-panel-tab').click();
    $('.product_in').removeClass("active");
    $(this).addClass("active");
    var searchSummary = "";
    if ($(this).attr("data-type") == "consumer") {
        searchSummary = "Enquiry Type : Consumer Search - " + $(this).find("a").html();

    }
    else if ($(this).attr("data-type") == "commercial") {
        searchSummary = "Enquiry Type : Commercial Search - " + $(this).find("a").html();
    }
    else if ($(this).attr("data-type") == "director") {
        searchSummary = "Enquiry Type : Consumer Search - " + $(this).find("a").html();
    }
    $('#search_product').val(searchSummary);
    var bindSearchType = "";
    if ($(this).attr("data-bound") == 1) {
        /*
        $('.wrapper').show();
        $('.wrapper').hide();

        $('#wrapper').show();
        $('#wrapper').hide();
        */
        $(".consumer_wrapper").show();
        $(".commercial_wrapper").hide();
        $('#search_type').val('consumer');
        bindSearchType = "Consumer";
    }
    else if ($(this).attr("data-bound") == 2) {
        /*
            $('.wrapper').hide();
            $('.wrapper').show();
    
            $('#wrapper').hide();
            $('#wrapper').show();
            */
        $(".consumer_wrapper").hide();
        $(".commercial_wrapper").show();
        $('#search_type').val('commercial');
        bindSearchType = "Commercial";
    }
    else if ($(this).attr("data-bound") == 3) {
        //	console.log("director search");
        /*
        $('.wrapper').show();
        $('.wrapper').hide();

        $('#wrapper').show();
        $('#wrapper').hide();

        */

        $(".consumer_wrapper").show();
        $(".commercial_wrapper").hide();

        $('#search_type').val('director');
        bindSearchType = "Director";
    }
    $('#search_summary').html(searchSummary);
    $('.consumerResultHeader').html(bindSearchType + " Match");

});
$('#submit_btn').click(function (e) {
    e.preventDefault();
    filterParams = "";
    $('#report-container').hide();
    var searchedEntry = $('#search_type').val();
    var formData = $("#form1").serializeArray();
    $(document).ready(function () {
        $("#unifiedSearch").val(0);
    });
    var error = 0;

    if (searchedEntry == "consumer" || searchedEntry == "director") {

        if ($('#ContentPlaceHolder2_reasons').val() == "") {
            alert("Please select the enquiry reason");
            error = 1;
        }
        if ($('#ContentPlaceHolder2_subject_names').val() == "" && $('#ContentPlaceHolder2_identification_number').val() == "" && $('#ContentPlaceHolder2_account_number').val() == "") {
            alert("Please enter either Subject Names or Identification or Phone Number or Account Number.");
            error = 1;
        }

    }
    else if (searchedEntry == "commercial") {
        if ($('#ContentPlaceHolder2_comreasons').val() == "") {
            alert("Please select the enquiry reason");
            error = 1;
        }
        if ($('#ContentPlaceHolder2_com_subject_names').val() == "" && $('#ContentPlaceHolder2_com_identification_number').val() == "") {
            alert("Please enter either Subject Names or Identification.");
            error = 1;
        }

    }
    else {
        alert("Critical error. Unable to determine search mode");
        error = 1;
    }

    if (error == 0) {
        $('#submit_btn').attr("disabled", true);
        //console.log("No error");
        $('#searching').css("visibility", "visible");
        //post data to server 
        var fly_searchSummary = $('#search_summary').html();
        $("#lastSearchedProduct").attr("data-product", fly_searchSummary);//
        //$.post("search.aspx", formData, function (result) {
        //	//  console.log(result);
        //	$('#searching').css("visibility", "hidden");
        //	$('#submit_btn').attr("disabled", false);
        //	$('#search-result').show();
        //	feedbackProcessor(result);
        //});

        $.ajax({
            async: true,
            traditional: true,
            type: "POST",
            url: "search.aspx/search",
            data: formData,
            //contentType: "application/json; charset=utf-8",
            // dataType: "json",
            success: function (result) {
                //start mg
                //  console.log(result);
                $('#searching').css("visibility", "hidden");
                $('#submit_btn').attr("disabled", false);
                $('#search-result').show();
                feedbackProcessor(result);
                //end mg
            }
        });

    }
});

function getProductName(data) {

    if (data == 45) {
        data = "Consumer Detailed Credit";
    }
    else if (data == 44) {
        data = "Consumer Basic Credit";
    }
    else if (data == 43) {
        data = "Consumer Basic Trace";
    }
    else if (data == 42) {
        data = "Consumer Snap Check";
    }
    else if (data == 47) {
        enType = "Commercial Detailed Credit";
    }
    else if (data == 46) {
        data = "Commercial Basic Credit";
    }

    else if (data == 57) {
        data = "Director Basic Credit";
    }
    else if (data == 56) {
        data = "Director Detailed Credit";
    }
    else if (data == 50) {
        data = "X - SCore Consumer Detailed Credit";
    }
    else if (data == 70) {
        data = "X-Score Consumer Prime";
    }
    return data;
}

function enquiryDetailsHandler(data) {
    if (data["enquiryDate"]) {
        localStorage.setItem("eD", data["enquiryDate"]);
        // $("#enquiry-date").html(data["enquiryDate"]);
        //$("#extractedOn").html("Report&nbsp;Extracted&nbsp;on:&nbsp;" + data["enquiryDate"]);
    }
    else {
        localStorage.setItem("eD", "");
    }

    if (data["enquiryType"]) {
        localStorage.setItem("eT", data["enquiryType"]);
        // $("#enquiry-type").html(data["enquiryType"]);
    }
    else {
        localStorage.setItem("eT", "");
    }
    if (data["enquiryReason"]) {
        localStorage.setItem("eR", data["enquiryReason"]);
        // $("#enquiry-reason").html(data["enquiryReason"]);
    }
    else {
        localStorage.setItem("eR", "");
    }
    if (data["enquirySubscriberName"]) {
        localStorage.setItem("eSN", data["enquirySubscriberName"]);
        //    $("#enquiry-subscriber-name").html(data["eqnuirySubscriberName"]);
    }
    else {
        localStorage.setItem("eSN", "");
    }



    if (data["enquirySubscriberUsername"]) {
        localStorage.setItem("eSUN", data["enquirySubscriberUsername"]);
        //   $("#enquiry-subscriber-username").html(data["enquirySubscriberUsername"]);
    }
    else {
        localStorage.setItem("eSUN", "");
    }

}

function feedbackProcessor(data) {
    //console.log("Processing");
    data = JSON.parse(data);

    if (data["reauthenticate"] && data["reauthenticate"] == 1) {
        window.location.href = "Login.aspx?errror=Please+signin+to+continue";
    }
    else if (data["error"] && data["error"] == 1) {
        alert(data["message"]);
    }

    else if ((data["success"] && data["success"] == 1) || (data["ConsumerMtaching"] && data["ConsumerMtaching"] != "") || (data["ConsumerMatching"] && data["ConsumerMatching"] != "") || (data["CommercialMatching"] && data["CommercialMatching"] != "") || (data["ReportData"] && data["ReportData"]["paging-report-type"])) {

        /*
        if (data["EnquiryInput"] && typeof (data["EnquiryInput"]) != null) {
            console.log("Yes");
            data["enquiryDate"] = data["EnquiryInput"]["EnquiryDate"];
            data["enquiryType"] = data["EnquiryInput"]["EnquiryType"];
            data["eqnuirySubscriberName"] = data["EnquiryInput"]["SubscriberName"];
            data["SubscriberUsername"] = data["EnquiryInput"]["enquirySubscriberUsername"];
        }
        */
        var searchRecordCount = 0;
        var profiling = 0;

        if (data["CommercialMatching"] && data["CommercialMatching"] != "") {
            data = data["CommercialMatching"];
            if (data["Table2"] && data["Table2"] != "") {
                enquiryDetailsHandler(data["Table2"]);
            }
            if (data["Table3"] && data["Table3"] != "") {
                searchRecordCount = data["Table3"]["record-count"];
            }
            search_data = data["Table1"];
            data = search_data;
            //   console.log(data);
            profiling = 1;
        }
        else if (data["ConsumerMtaching"] && data["ConsumerMtaching"] != "") {
            data = data["ConsumerMtaching"];
            //console.log(0);
            //console.log(data);
            if (data["Table2"] && data["Table2"] != "") {
                enquiryDetailsHandler(data["Table2"]);
            }
            if (data["Table3"] && data["Table3"] != "") {
                searchRecordCount = data["Table3"]["record-count"];
            }
            search_data = data["Table1"];
            data = search_data;
            profiling = 2;
            //console.log(search_data);
        }
        else if (data["ConsumerMatching"] && data["ConsumerMatching"] != "") {
            console.log(1);
            console.log(data["ConsumerMatching"]);
            data = data["ConsumerMatching"];
            if (data["Table3"] && data["Table3"] != "") {
                searchRecordCount = data["Table3"]["record-count"];
            }
            search_data = data["Table1"];
            data = search_data;
            profiling = 2;
        }

        else {
            // console.log("Cannot proceed");
        }
        /*
    else if (data["MatchedCommercial"] && data["MatchedCommercial"] != "")
    {
        data = data["MatchedCommercial"];
        console.log("Is commercial");
    }
    */
        /*
        if (data["enquiryDate"]) {
            localStorage.setItem("eD", data["enquiryDate"]);
            // $("#enquiry-date").html(data["enquiryDate"]);
            //$("#extractedOn").html("Report&nbsp;Extracted&nbsp;on:&nbsp;" + data["enquiryDate"]);
        }
        else {
            localStorage.setItem("eD", "");
        }

        if (data["enquiryType"]) {
            localStorage.setItem("eT", data["enquiryType"]);
            // $("#enquiry-type").html(data["enquiryType"]);
        }
        else {
            localStorage.setItem("eT", "");
        }
        if (data["enquiryReason"]) {
            localStorage.setItem("eR", data["enquiryReason"]);
            // $("#enquiry-reason").html(data["enquiryReason"]);
        }
        else {
            localStorage.setItem("eR", "");
        }
        if (data["enquirySubscriberName"]) {
            localStorage.setItem("eSN", data["enquirySubscriberName"]);
            //    $("#enquiry-subscriber-name").html(data["eqnuirySubscriberName"]);
        }
        else {
            localStorage.setItem("eSN", "");
        }



        if (data["enquirySubscriberUsername"]) {
            localStorage.setItem("eSUN", data["enquirySubscriberUsername"]);
            //   $("#enquiry-subscriber-username").html(data["enquirySubscriberUsername"]);
        }
        else {
            localStorage.setItem("eSUN", "");
        }
        */


        if (profiling == 2) {
            //console.log(search_data);
            if (typeof (search_data[0]) != "undefined") {
                var flyNulledEnquiryId = search_data[0]["SubscriberEnquiryID"];
            } else {
                var flyNulledEnquiryId = search_data["SubscriberEnquiryID"];
            }

            var bindData = "";
            var searchHeaders = '<tr><th class="center"><label class="position-relative"><input type="checkbox" class="ace" /><span class="lbl"></span></label></th><th>Confidence Rating</th><th>First Central Ref No.</th><th>Identifications</th><th>BirthDate</th><th>Telephone Number</th><th id="feedback-subject-details">Subject Details</th><th>View</th>';
            searchHeaders += "<tr class='filter_list' data-id='" + flyNulledEnquiryId + "' data-type='c'><td><input type='checkbox' class='checkall' /></td><td><input class='searchHeaders' name='filter_rating' /></td><td><input class='searchHeaders' name='filter_ref_no' /></td><td><input class='searchHeaders' name='filter_identification' /></td><td><input class='searchHeaders' name='filter_birthdate' type='date' /></td><td><input class='searchHeaders' name='filter_telephone' /></td><td><input class='searchHeaders' name='filter_subject' /></td><td>&nbsp;</td></tr>";

            if (typeof (search_data.length) == "undefined") {
                search_data = [search_data];
            }


            //  $('#search-result').find('tbody').html(searchHeaders + bindData);

        }
        else if (profiling == 1) {
            if (typeof (search_data[0]) != "undefined") {
                var flyNulledEnquiryId = search_data[0]["SubscriberEnquiryID"];
            } else {
                var flyNulledEnquiryId = search_data["SubscriberEnquiryID"];
            }
            var bindData = "";
            var searchHeaders = '<tr><th class="center"><label class="position-relative"><input type="checkbox" class="ace" /><span class="lbl"></span></label></th><th>Confidence Rating</th><th>First Central Ref No.</th><th>Identifications</th><th id="feedback-subject-details">Subject Details</th><th>View</th></tr>';
            searchHeaders += "<tr class='filter_list' data-id='" + flyNulledEnquiryId + "' data-type='b'><td><input type='checkbox' class='checkall' /></td><td><input class='searchHeaders' name='filter_rating' /></td><td><input class='searchHeaders' name='filter_ref_no' /></td><td><input class='searchHeaders' name='filter_identification'/></td><td><input class='searchHeaders' name='filter_subject' /></td><td>&nbsp;</td></tr>";

            if (typeof (search_data.length) == "undefined") {
                search_data = [search_data];
            }


        }




        if (data["ReportData"] && data["ReportData"]["paging-report-type"]) {
            var pagingType = data["ReportData"]["paging-report-type"];
            var search_data = data["ReportData"]["Table1"];

            if (pagingType == "b") {
                profiling = 1;
            }
            else if (pagingType == "c") {
                profiling = 2;
            }
        }

        else {

            var nullTotalCount = parseInt(searchRecordCount / 10);
            console.log(searchRecordCount + ":	Cool: " + nullTotalCount);
            var newPaging = "";
            var isActive = startBracket = endBracket = "";
            //SubscriberEnquiryID 
            if (typeof (search_data[0]["SubscriberEnquiryID"]) != "undefined") {
                var flyEnquiryId = search_data[0]["SubscriberEnquiryID"];
                var flyKeyType = search_data[0]["KeyType"];

            }
            else {
                var flyEnquiryId = search_data["SubscriberEnquiryID"];
                var flyKeyType = search_data["KeyType"];

            }
            if (nullTotalCount > 1) {
                newPaging = reportPagingHandler(0, nullTotalCount, flyKeyType, flyEnquiryId, 0);
                if (newPaging != "") {
                    $("#report-paging").html("<div class='paging-summary'>Page</div><div class='current-page paging-summary'>1</div><div class='paging-summary'>of</div><div class='total-pages paging-summary' data-key_type='" + flyKeyType + "' data-enquiry_id='" + flyEnquiryId + "' data-record_count='" + searchRecordCount + "'>" + nullTotalCount + "</div><div class='total-items paging-summary'> (" + searchRecordCount + " items)</div><div class='paging-summary paging-next-prev' data-type='previous'><<</div>" + newPaging + "<div class='paging-summary paging-next-prev' data-type='next'>>></div>");
                }
            }
            else {
                $("#report-paging").html("");
            }


        }

        for (var i = 0; i < search_data.length; i++) {
            var thisRow = search_data[i];

            var BirthDate = thisRow["BirthDate"];
            if (BirthDate == null || BirthDate == "null") {
                BirthDate = "";
            }

            var KeyID = thisRow["ConsumerID"];
            //var MatchingField = thisRow["MatchingField"];
            var MatchingRate = thisRow["MatchingRate"] + "%";
            //var PassportNo = thisRow["PassportNo"];
            var Reference = thisRow["Reference"];
            var SearchIdentity = thisRow["SearchIdentity"];
            //var Address = thisRow["Address"];
            var SearchOutput = thisRow["SearchOutput"];
            var KeyType = thisRow["KeyType"];
            //var MergeKeyID = thisRow["MergeKeyID"];
            var SubscriberEnquiryID = thisRow["SubscriberEnquiryID"];
            //var SubscriberEnquiryEngID = thisRow["EnquiryID"];
            //var IDNo = thisRow["IDNo"];
            var SubscriberEnquiryMatchingEngineID = thisRow["MatchingEngineID"];
            var TelePhoneNumber = thisRow["TelePhoneNumber"];
            if (TelePhoneNumber == null) {
                TelePhoneNumber = "";
            }
            if (SearchIdentity == null) {
                SearchIdentity = "";
            }
            var preChecked = "";
            if (retainMergedList["@" + KeyID]) {
                preChecked = "checked = 'checked'";
            }

            if (profiling == 1) {
                bindData = bindData + "<tr><td><input type='checkbox' " + preChecked + " class='mergedList' name='mergedList'  data-key='" + KeyID + "' data-type='" + KeyType + "' data-mrate='" + MatchingRate + "' data-reference='" + Reference + "' data-sEnquiryEngId='" + SubscriberEnquiryMatchingEngineID + "' data-sEnquiryId='" + SubscriberEnquiryID + "' data-vSubject='" + SearchOutput + "' value='" + KeyID + "'></td><td><div class='ratingUi' style='width:" + MatchingRate + ";'></div><div class='rating-span'></div><div class='ratingText'>" + MatchingRate + "</div></td><td>" + Reference + "</td><td>" + SearchIdentity + "</td><td class='feedb-search-details'>" + SearchOutput + "</td><td><img class='view-report' data-reference='" + Reference + "' data-key='" + KeyID + "' data-type='" + KeyType + "' data-mrate='" + MatchingRate + "' data-sEnquiryEngId='" + SubscriberEnquiryMatchingEngineID + "' data-sEnquiryId='" + SubscriberEnquiryID + "' src='assets/images/viewreport_1.png'></td></tr>";

            }
            else {

                bindData = bindData + "<tr><td><input type='checkbox' " + preChecked + " class='mergedList' name='mergedList'  data-key='" + KeyID + "' data-type='" + KeyType + "' data-mrate='" + MatchingRate + "' data-reference='" + Reference + "' data-sEnquiryEngId='" + SubscriberEnquiryMatchingEngineID + "' data-sEnquiryId='" + SubscriberEnquiryID + "' data-vSubject='" + SearchOutput + "' value='" + KeyID + "'></td><td><div class='ratingUi' style='width:" + MatchingRate + ";'></div><div class='rating-span'></div><div class='ratingText'>" + MatchingRate + "</div></td><td>" + Reference + "</td><td>" + SearchIdentity + "</td><td>" + BirthDate + "</td><td>" + TelePhoneNumber + "</td><td class='feedb-search-details'>" + SearchOutput + "</td><td><img class='view-report' data-reference='" + Reference + "' data-key='" + KeyID + "' data-type='" + KeyType + "' data-mrate='" + MatchingRate + "' data-sEnquiryEngId='" + SubscriberEnquiryMatchingEngineID + "' data-sEnquiryId='" + SubscriberEnquiryID + "' src='assets/images/viewreport_1.png'></td></tr>";

            }


        }



        $('#search-result').find('tbody').html(searchHeaders + bindData);

        if (filterParams != null && filterParams != "") {
            console.log(filterParams);
            $.each(filterParams, function (index, value) {

                var thisParamName = $(this).attr('name');
                var thisParamValue = $(this).val();
                $(".filter_list").find("input[name='" + thisParamName + "']").val(thisParamValue);
            });
        }

        $([document.documentElement, document.body]).animate({
            scrollTop: $("#search-result").offset().top
        }, 2000);

        $('#mergeSelection').click(function (e) {
            //mergedList
            $('#MergeListModal').addClass("opacity1");
            $('#MergeListModal').show();
            //open modal

            var mergedList = $('.mergedList');
            var checkedStatus = "";
            var mergedCount = 0;
            var mergeTable = "";
            $("#MergeListModal").find(".modal-body").html("");



            for (var key in retainMergedList) {

                if (retainMergedList[key] != "") {
                    mergedCount++;
                    var thisMergeData = JSON.parse(retainMergedList[key]);

                    var selectedMergeValue = thisMergeData["key"];
                    var selectedMergeOutPut = thisMergeData["vsubject"];
                    //    console.log(thisMergeData);
                    mergeTable = mergeTable + "<tr><td class='mergeOutbound' data-key='" + thisMergeData["key"] + "' data-type='" + thisMergeData["type"] + "' data-mrate='" + thisMergeData["mrate"] + "' data-reference='" + thisMergeData["reference"] + "' data-sEnquiryId='" + thisMergeData["senquiryid"] + "' data-sEnquiryEngId='" + thisMergeData["senquiryengid"] + "' data-id='" + selectedMergeValue + "'>" + selectedMergeOutPut + "</td></tr>";


                }
                // console.log(key);
                // console.log(retainMergedList[key]);
            }

            /*
            $.each(mergedList, function () {
                mergedCount++;
                checkedStatus = $(this).prop("checked");
                if (checkedStatus == true) {
                    var selectedMergeValue = $(this).val();
                    var selectedMergeOutPut = $(this).attr("data-vSubject");

                	

                    mergeTable = mergeTable + "<tr><td class='mergeOutbound' data-key='" + $(this).attr("data-key") + "' data-type='" + $(this).attr("data-type") + "' data-mrate='" + $(this).attr("data-mrate") + "' data-reference='" + $(this).attr("data-reference") + "' data-sEnquiryId='" + $(this).attr("data-sEnquiryId") + "' data-id='" + selectedMergeValue + "'>" + selectedMergeOutPut + "</td></tr>";
                }
            });

            */
            if (mergedCount < 2) {
                alert("Kindly select a minimum of 2 reports to merge");
            }
            else {
                $("#MergeListModal").find(".modal-body").html("<table class='table table-striped'>" + mergeTable + "</table>");
            }

        });

        $("#MergeListModal").find(".close").click(function (e) {
            //hide popup
            $('#MergeListModal').removeClass("opacity1");
            $('#MergeListModal').hide();
        });




        /*
        $('body').on('click','.view-report').click(function (e) {

            console.log("Report clicked");
            var keyIn = $(this).attr("data-key");
            var type = $(this).attr("data-type");
            var data_mrate = $(this).attr("data-mrate");
            $("#matching-rate").html(data_mrate);
            var product = $("#lastSearchedProduct").attr("data-product");

            $('#enquiry-panel').removeClass("active show");
            $('#enquiry-panel-tab').removeClass('active show');
            $('#enquiry-panel-tab').attr("aria-selected", "false");


            $('#report-panel-tab').addClass('active show');
            $('#report-panel-tab').attr("aria-selected", "true");
            $('#report-panel').addClass("active show");
            $('#report-panel-tab').find("a").click();
            $('#reportLoading').show();


            //$("document").ready(function () {
                processReport(keyIn, product, type);
           //});

        });

        */
        $('.searchHeaders').keyup(function (e) {
            e.preventDefault();
            if (e.keyCode == 13) {

                //   console.log("Yes");
            }
        });
    }

    else {
        //    console.log(data);
        //    console.log("End");
    }

    //   console.log(data);
}

$('body').on('click', '.mergeOutbound', function (e) {
    $('.mergeOutbound').removeClass("rowClicked");
    $(this).addClass("rowClicked");
});


$('body').on('click', '#completeMerge', function (e) {
    e.preventDefault();


    var mergeList = $(".mergeOutbound");
    var primaryMerge = $(".rowClicked");
    var secondaryMergeList = $(".mergeOutbound:not(.rowClicked)");
    if (mergeList.length < 2) {
        alert("Kindly select minimum of 2 reports to merge");
    }
    else if (typeof (primaryMerge) == "undefined" || primaryMerge.length == 0) {
        alert("Please select the main subject for the Merge Report");
    }
    else {

        var keyIn = $(".primaryMerge").attr("data-id");
        var keyIn = $(".rowClicked").attr("data-key");
        var dMergeList = "";
        var comma = "";
        $.each(secondaryMergeList, function () {

            dMergeList = dMergeList + comma + $(this).attr("data-id");
            comma = ",";
        });
        if (dMergeList != "") {
            dMergeList = keyIn + "," + dMergeList;
        }

        var type = $(".rowClicked").attr("data-type");
        var data_mrate = $(".rowClicked").attr("data-mrate");
        var data_reference = $(".rowClicked").attr("data-reference");
        var data_sEnquiryId = $(".rowClicked").attr("data-sEnquiryId");
        var data_sEnquiryEngId = $(".rowClicked").attr("data-sEnquiryEngId");
        var product = $("#lastSearchedProduct").attr("data-product");
        //hide popup
        $('#MergeListModal').removeClass("opacity1");
        $('#MergeListModal').hide();
        loadReporTemplate();
        bindEnquiryDetails();
        processReport(keyIn, product, type, data_reference, data_sEnquiryId, data_mrate, dMergeList, data_sEnquiryEngId)
    }
});

function bindEnquiryDetails() {
    //var reportDate = new Date();
    //var AMPM = "";
    //var reportHour = reportDate.getHours() < 10 ? "0" + reportDate.getHours() : reportDate.getHours();
    //var reportMinute = reportDate.getMinutes() < 10 ? "0" + reportDate.getMinutes() : reportDate.getMinutes();
    //AMPM = reportHour >= 12 ? "PM" : "AM";
    //reportHour = ((reportHour + 11) % 12 + 1);
    //reportDate = reportDate.getDate() + "/" + (reportDate.getMonth() + 1) + "/" + reportDate.getFullYear() + " " + reportHour + ":" + reportMinute + " " + AMPM;

    $("#enquiry-date").html(localStorage.getItem("eD"));

    $("#extractedOn").html("Report&nbsp;Extracted&nbsp;on:&nbsp;" + localStorage.getItem("eD"));
    //$("#extractedOn").html("Report&nbsp;Extracted&nbsp;on:&nbsp;" + reportDate);




    $("#enquiry-type").html(getProductName(localStorage.getItem("eT")));


    $("#enquiry-reason").html(localStorage.getItem("eR"));


    $("#enquiry-subscriber-name").html(localStorage.getItem("eSN"));


    $("#enquiry-subscriber-username").html(localStorage.getItem("eSUN"));

}

$('body').on('click', '.view-report', function (e) {
    e.preventDefault();
    if (typeof loadReporTemplate == 'function') {
        loadReporTemplate();
    }
    else {
        //	console.log("report template funtion not available");
    }
    //bind en details
    bindEnquiryDetails();


    //end bind en details

    //console.log("Report clicked");
    var keyIn = $(this).attr("data-key");
    var type = $(this).attr("data-type");
    var data_mrate = $(this).attr("data-mrate");
    var data_reference = $(this).attr("data-reference");
    var data_sEnquiryEngId = $(this).attr("data-sEnquiryEngId");
    var data_sEnquiryId = $(this).attr("data-sEnquiryId");

    $("#matching-rate").html(data_mrate);
    var product = $("#lastSearchedProduct").attr("data-product");

    $('#enquiry-panel').removeClass("active show");
    $('#enquiry-panel-tab').removeClass('active show');
    $('#enquiry-panel-tab').attr("aria-selected", "false");


    $('#report-panel-tab').addClass('active show');
    $('#report-panel-tab').attr("aria-selected", "true");
    $('#report-panel').addClass("active show");
    $('#report-panel-tab').find("a").click();
    $('#reportLoading').show();

    console.log("Calling");
    //$("document").ready(function () {
    processReport(keyIn, product, type, data_reference, data_sEnquiryId, data_mrate, "", data_sEnquiryEngId);
    //});

});

function mergeData(arr1, arr2) {
    for (var key in arr2) {
        var keyValue = arr2[key];
        //console.log("key "+key + " key data "+keyValue);
        arr1[key] = keyValue;
    }
    return arr1;
}
function reporthandler(data, maskData) {
    console.log("reporthandler started. maskData present: " + (maskData != ""));

    $('[data-nosubject], [data-xscoreconsumerdetailedcredit],[data-consumerdetailedcredit], [data-consumerbasiccredit], [data-consumerbasictrace], [data-consumersnapcheck],  [data-commercialdetailedcredit], [data-commercialbasicdcredit], [data-directorbasiccredit], [data-directordetailedcredi]').addClass("hiddenC");
    //console.log("Handling");
    var b2cReport = $("#b2c_report");
    if (b2cReport.length > 0) {
        $("#b2c_report").removeClass("hide");
    }
    if (maskData != "") {
        data = mergeData(data, maskData)
        //	console.log("Mask mode");
        //data	=	
        //	console.log(mergeUnique(data,maskData));
        //	

    }
    else {
        console.log("Mask Data is not available.")
    }
    nullReportType = "";
    //	console.log("Working");
    // alert("hi");
    //console.log(data);
    if (data["unique-id"] && data["unique-id"] != "") {

        $(".exportReport").attr("data-identity", data["unique-id"]);
    }
    if (data["ReportData"]) {
        data = data["ReportData"];
    }

    if (data["EnquiryInput"] && typeof (data["EnquiryInput"]) != null) {
        data["enquiryDate"] = data["EnquiryInput"]["EnquiryDate"];
        data["enquiryType"] = data["EnquiryInput"]["EnquiryType"];
        data["enquirySubscriberName"] = data["EnquiryInput"]["SubscriberName"];
        data["enquirySubscriberUsername"] = data["EnquiryInput"]["SubscriberUsername"];
        data["enquiryReason"] = data["EnquiryInput"]["EnquiryReason"];
        data["Input"] = data["EnquiryInput"]["Input"];
        data["MatchRate"] = data["EnquiryInput"]["MatchRate"];
    }

    if (data["MatchRate"]) {
        $("#matching-rate").html(data["MatchRate"]);
    }
    if (data["Input"]) {
        $("#enquiry-input").html(data["Input"]);
    }
    //console.log(" : searchDate : " + data["enquiryDate"]);


    if (data["enquiryDate"]) {
        //var reportDate = new Date();
        //var AMPM = "";
        //var reportHour = reportDate.getHours() < 10 ? "0" + reportDate.getHours() : reportDate.getHours();
        //var reportMinute = reportDate.getMinutes() < 10 ? "0" + reportDate.getMinutes() : reportDate.getMinutes();
        //AMPM = reportHour >= 12 ? "PM" : "AM";
        //reportHour = ((reportHour + 11) % 12 + 1);
        //reportDate = reportDate.getDate() + "/" + (reportDate.getMonth() + 1) + "/" + reportDate.getFullYear() + " " + reportHour + ":" + reportMinute + " " + AMPM;

        if (data["reportOpenDate"]) {
            var nullReportOpenDate = data["reportOpenDate"];
            data["enquiryDate"] = nullReportOpenDate;
        }
        $("#extractedOn").html("Report&nbsp;Extracted&nbsp;on:&nbsp;" + data["enquiryDate"]);
        $("#enquiry-date").html(data["enquiryDate"]);
    }
    if (data["enquiryType"]) {
        //$("#enquiry-type").html(data["enquiryType"]);
        nullReportType = data["enquiryType"];
    }
    if (typeof (data["EnquiryDetails"]) != "undefined") {
        if (typeof (data["EnquiryDetails"]["ProductID"]) != "undefined") {

            nullReportType = data["EnquiryDetails"]["ProductID"];

        }
        if (data["EnquiryDetails"]["MatchingRate"]) {

            var matchRateNull = data["EnquiryDetails"]["MatchingRate"];
            $("#matching-rate").html(matchRateNull + "%");
        }
    }
    if (nullReportType == "" && data["productid"] && data["productid"] != "") {
        nullReportType = data["productid"];
    }

    // Override if page explicitly requested Prime
    if (typeof b2cProductID !== 'undefined' && b2cProductID == '70') {
        console.log("Overriding nullReportType to 70 based on b2cProductID");
        nullReportType = "70";
    }
    //	console.log("Product " + nullReportType);
    if (nullReportType == "Commercial Detailed Credit" || nullReportType == "47") {
        $('#AddressHistory').html("Additional Address History");
        $('#AddressHistory_Type').html("Address Type");

        $('#facilityCreditSummary').html("Credit&nbsp;Account&nbsp;Summary");
        $('#facilityCreditSummaryDescription').html("This section includes a summary of all aggregated credit and loan informations.");

    }
    else if (nullReportType == "Commercial Basic Credit" || nullReportType == "46") {
        $('#AddressHistory').html("Additional Address History");
        $('#AddressHistory_Type').html("Address Type");

        $('#facilityCreditSummary').html("Facility&nbsp;Performance&nbsp;Summary");
        $('#facilityCreditSummaryDescription').html("This section includes a summary of all facilities taken and rating information");
    }
    if (nullReportType == "Commercial Detailed Credit" || nullReportType == "47") {

        $('#personalDetailsHeader').html("Detail Business Data");
    }
    else if (nullReportType == "Commercial Basic Credit" || nullReportType == "46") {
        $('#personalDetailsHeader').html("Business Data");
    }

    if (nullReportType != "") {
        //	console.log("Report type: " + nullReportType);
        // display:table-cell;
        if (nullReportType == "X-SCore Consumer Detailed Credit" || nullReportType == "50") {
            //    alert("Enabling...");
            /*
            $('[data-xscoreconsumerdetailedcredit="1"]').addClass("showC");
            $('[data-xscoreconsumerdetailedcredit="1"]').removeClass("hiddenC");
            */
            toggle('data-xscoreconsumerdetailedcredit="1"', "showC", "hiddenC");
            //data-value="foo"
            $("#bindReportTitle").html("X-SCore Consumer Detailed Credit<br />Profile Report");
        }
        else if (nullReportType == "X-Score Consumer Prime" || nullReportType == "70") {
            console.log("Detected Prime Report (70). Toggling classes.");
            toggle('data-xscoreconsumerprime="1"', "showC", "hiddenC");
            $("#bindReportTitle").html("X-Score Consumer Prime<br />Profile Report");
        }
        else if (nullReportType == "Director Basic Credit" || nullReportType == "57") {
            //   alert("Enabling...");
            toggle('data-directorbasiccredit="1"', "showC", "hiddenC");
            /*
             * $('[data-consumerdetailedcredit="1"]').addClass("showC");
            $('[data-consumerdetailedcredit="1"]').removeClass("hiddenC");
            */
            $("#bindReportTitle").html("Director Credit Report - Basic");
            //data-value="foo"
        }
        else if (nullReportType == "Director Detailed Credit" || nullReportType == "56") {
            //   alert("Enabling...");
            toggle('data-directordetailedcredit="1"', "showC", "hiddenC");
            /*
             * $('[data-consumerdetailedcredit="1"]').addClass("showC");
            $('[data-consumerdetailedcredit="1"]').removeClass("hiddenC");
            */
            $("#bindReportTitle").html("Director Credit Report - Detailed");
            //data-value="foo"
        }
        else if (nullReportType == "Consumer Detailed Credit" || nullReportType == "45") {
            //   alert("Enabling...");
            toggle('data-consumerdetailedcredit="1"', "showC", "hiddenC");
            /*
             * $('[data-consumerdetailedcredit="1"]').addClass("showC");
            $('[data-consumerdetailedcredit="1"]').removeClass("hiddenC");
            */
            $("#bindReportTitle").html("Detailed Credit Profile Report");
            //data-value="foo"
            //$("#enquiry-type").html("Detailed Credit Profile Report");
        }
        else if (nullReportType == "Consumer Basic Credit" || nullReportType == "44") {
            // alert("Enabling...");
            toggle('data-consumerbasiccredit="1"', "showC", "hiddenC");
            /*
            $('[data-consumerbasiccredit="1"]').addClass("showC");
            $('[data-consumerbasiccredit="1"]').removeClass("hiddenC");
            */
            $("#bindReportTitle").html("Consumer Basic Credit Report");
            //data-value="foo"
        }
        else if (nullReportType == "Consumer Basic Trace" || nullReportType == "43") {
            // alert("Enabling...");
            toggle('data-consumerbasictrace="1"', "showC", "hiddenC");
            /*
            $('[data-consumerbasictrace="1"]').addClass("showC");
            $('[data-consumerbasictrace="1"]').removeClass("hiddenC");
            */
            $("#bindReportTitle").html("Consumer Basic Trace Report");
            //data-value="foo"
        }
        else if (nullReportType == "Consumer Snap Check" || nullReportType == "42") {
            //alert("Enabling...");
            toggle('data-consumersnapcheck="1"', "showC", "hiddenC");
            /*
            $('[data-consumersnapcheck="1"]').addClass("showC");
            $('[data-consumersnapcheck="1"]').removeClass("hiddenC");
            */
            $("#bindReportTitle").html("Consumer Snap Check Report");

            //data-value="foo"
        }
        else if (nullReportType == "Commercial Detailed Credit" || nullReportType == "47") {
            //alert("Enabling...");
            /*
            $('[data-commercialdetailedcredit="1"]').addClass("showC");
            $('[data-commercialdetailedcredit="1"]').removeClass("hiddenC");
            */
            toggle('data-commercialdetailedcredit="1"', "showC", "hiddenC");

            $("#bindReportTitle").html("Detailed Business Enquiry Report");
            //data-value="foo"
        }
        else if (nullReportType == "Commercial Basic Credit" || nullReportType == "46") {
            //alert("Enabling...");
            /*
            $('[data-commercialbasicdcredit="1"]').addClass("showC");
            $('[data-commercialbasicdcredit="1"]').removeClass("hiddenC");
            */
            toggle('data-commercialbasicdcredit="1"', "showC", "hiddenC");

            $("#bindReportTitle").html("Business Enquiry - Synopsis");
            //data-value="foo"
        }
    }



    if (data["enquiryType"]) {
        $("#enquiry-type").html(getProductName(data["enquiryType"]));
    }
    if (data["enquiryReason"]) {
        $("#enquiry-reason").html(data["enquiryReason"]);
    }
    if (data["enquirySubscriberName"]) {
        $("#enquiry-subscriber-name").html(data["enquirySubscriberName"]);
    }

    if (data["enquirySubscriberUsername"]) {
        $("#enquiry-subscriber-username").html(data["enquirySubscriberUsername"]);
    }
    if (typeof (data["keyID"]) != "undefined") {
        //	console.log("Terminating");
        if (data["keyID"] == "0" || data["keyID"] == 0 || data["keyID"] == "0%") {
            //	console.log("No hit");
            processNoHit(data);
            return;

        }
    }


    if (data["MatchRate"]) {

        if (data["MatchRate"] == "0" || data["MatchRate"] == "0%") {
            processNoHit(data);
            return;

        }
    }


    if (typeof (data["Score"]) != "undefined" && typeof (data["Score"][0]) != "undefined" && (data["Score"][0]["ConsumerID"] && data["Score"][0]["ConsumerID"] == "0" || data["Score"][0]["ConsumerID"] == 0)) {
        processNoHit(data);
        return;
    }


    if (data["DirectorInformation"]) {
        var frd = data["DirectorInformation"];
        rCommercialDirectorInfoHandler(frd);
    }

    if (data["Consumer_IdentificationHistoryTop"]) {
        var frd = data["Consumer_IdentificationHistoryTop"];
        rConsumerIdentificationHandler(frd);
    }

    if (data["Reports_Consumer_IdentificationHistoryTop"]) {
        var frd = data["Reports_Consumer_IdentificationHistoryTop"];
        rConsumerIdentificationHandler(frd);
    }
    if (data["IdentificationHistory"]) {
        var frd = data["IdentificationHistory"];
        rConsumerIdentificationHandler(frd);
    }




    if (data["EnquiryHistory"]) {
        var EnquiryHistoryTop = data["EnquiryHistory"];
        rConsumerEnqHistoryHandler(EnquiryHistoryTop);
    }
    if (data["EnquiryHistoryTop"]) {
        var EnquiryHistoryTop = data["EnquiryHistoryTop"];
        rConsumerEnqHistoryHandler(EnquiryHistoryTop);
    }
    if (data["Reports_Consumer_EnquiryHistoryTop"]) {
        var EnquiryHistoryTop = data["Reports_Consumer_EnquiryHistoryTop"];
        rConsumerEnqHistoryHandler(EnquiryHistoryTop);
    }

    if (typeof (reportingEntity) != "undefined") {
        //	$("#delinquentSubscriberName").html(reportingEntity);
    }

    if (data["DeliquencyInformation"]) {
        var feed = data["DeliquencyInformation"];

        rConsumerDelinquencyHandler(feed);
    }
    if (data["Director_PersonalDetailsSummary"]) {
        var feed = data["Director_PersonalDetailsSummary"];

        var reportingName = "";
        if (data["Director_PersonalDetailsSummary"]["Surname"]) {
            reportingName = data["Director_PersonalDetailsSummary"]["Surname"];
        }
        if (data["Director_PersonalDetailsSummary"]["FirstName"]) {
            reportingName += " " + data["Director_PersonalDetailsSummary"]["FirstName"];
        }
        if (reportingName != "") {
            $(".exportReport").attr('data-report', reportingName);
        }

        rDirectorBasicPSummaryHandler(feed);
    }
    if (data["Reports_Director_PersonalDetailsSummary"]) {
        var feed = data["Reports_Director_PersonalDetailsSummary"];
        rDirectorBasicPSummaryHandler(feed);
    }

    if (data["Director_DirectorshipDetails"]) {
        var feed = data["Director_DirectorshipDetails"];
        rDirectorshipBreakdown(feed);
    }
    if (data["Reports_Director_DirectorshipDetails"]) {
        var feed = data["Reports_Director_DirectorshipDetails"];
        rDirectorshipBreakdown(feed);
    }

    if (data["Director_CompanyHighestRepaymentDefault"]) {
        var feed = data["Director_CompanyHighestRepaymentDefault"];
        rCHR(feed);
    }
    if (data["Reports_Director_CompanyHighestRepaymentDefault"]) {
        var feed = data["Reports_Director_CompanyHighestRepaymentDefault"];
        rCHR(feed);
    }

    if (data["Director_NoofDirectorshipsheld"]) {
        var feed = data["Director_NoofDirectorshipsheld"];
        rBasicDirectorshipsheldHandler(feed);
    }
    if (data["Reports_Director_NoofDirectorshipsheld"]) {
        var feed = data["Reports_Director_NoofDirectorshipsheld"];
        rBasicDirectorshipsheldHandler(feed);
    }

    else if (data["Reports_Consumer_Score"]) {
        var Score = data["Reports_Consumer_Score"];
        rxscoreUpperReport(Score, nullReportType);
    }
    else if (data["Scoring"]) {
        var Score = data["Scoring"];
        rxscoreUpperReport(Score, nullReportType);
    }
    else if (data["EnquiryHistoryTop"]) {
        var EnquiryHistoryTop = data["EnquiryHistoryTop"];
        rConsumerEnqHistoryHandler(EnquiryHistoryTop);
    }

    if (data["Reports_Commercial_CreditAccountSummary"]) {
        var SubjectsList = data["Reports_Commercial_CreditAccountSummary"];
        rConsumerSubListHandler(SubjectsList);
    }
    if (data["Reports_Consumer_SubjectsList"]) {
        var SubjectsList = data["Reports_Consumer_SubjectsList"];
        rConsumerSubListHandler(SubjectsList);
    }
    else if (data["SubjectList"]) {
        var SubjectsList = data["SubjectList"];
        rConsumerSubListHandler(SubjectsList);
    }
    else if (data["SubjectsList"]) {
        var SubjectsList = data["SubjectsList"];
        rConsumerSubListHandler(SubjectsList);
    }
    else if (data["Reports_Commercial_SubjectsList"]) {
        var SubjectsList = data["Reports_Commercial_SubjectsList"];
        rConsumerSubListHandler(SubjectsList);
    }

    if (data["Reports_Consumer_CreditAgreementSummary"]) {
        var CreditAgreementSummary = data["Reports_Consumer_CreditAgreementSummary"];
        rConsumerCreditAgreementS(CreditAgreementSummary);
    }

    if (data["Reports_Commercial_CreditAgreementSummary"]) {
        var CreditAgreementSummary = data["Reports_Commercial_CreditAgreementSummary"];
        rConsumerCreditAgreementS(CreditAgreementSummary);
    }

    if (data["CreditAgreementSummary"]) {
        var CreditAgreementSummary = data["CreditAgreementSummary"];
        rConsumerCreditAgreementS(CreditAgreementSummary);
    }

    if (data["AccountMonthlyPaymentHistory"]) {
        var AccountMonthlyPaymentHistory = data["AccountMonthlyPaymentHistory"];
        rConsumerCreditAgreement(AccountMonthlyPaymentHistory);
    } else if (data["Reports_Consumer_AccountMonthlyPaymentHistory"]) {
        var AccountMonthlyPaymentHistory = data["Reports_Consumer_AccountMonthlyPaymentHistory"];
        rConsumerCreditAgreement(AccountMonthlyPaymentHistory);
    } else if (data["Reports_Commercial_AccountMonthlyPaymentHistory"]) {
        var AccountMonthlyPaymentHistory = data["Reports_Commercial_AccountMonthlyPaymentHistory"];
        rConsumerCreditAgreement(AccountMonthlyPaymentHistory);
    }
    else {
        //console.log("Cool");
        //	rConsumerCreditAgreement(nullCreditData);
    }


    if (data["Reports_Consumer_GuarantorCount"]) {
        var GuarantorCount = data["Reports_Consumer_GuarantorCount"];
        rGuartCount(GuarantorCount);
    }


    if (data["GuarantorCount"]) {
        var GuarantorCount = data["GuarantorCount"];
        rGuartCount(GuarantorCount);
    }

    if (data["Reports_Commercial_CollateralInformation"]) {
        var collateralInformation = data["Reports_Commercial_CollateralInformation"];
        rCollateralInformation(collateralInformation);
    }
    if (data["CollateralInformation"]) {
        var collateralInformation = data["CollateralInformation"];
        rCollateralInformation(collateralInformation);
    }


    if (data["AccountMonthlyPaymentDefinition"]) {
        var feed = data["AccountMonthlyPaymentDefinition"];
        rConsmerAccMPayDef(feed);

    }
    if (data["AccountMonthlyPaymentDefinition"]) {
        var feed = data["AccountMonthlyPaymentDefinition"];
        rConsmerAccMPayDef(feed);

    }


    if (data["PersonalDetailsSummary"]) {
        var feed = data["PersonalDetailsSummary"];
        var reportingName = "";

        if (data["PersonalDetailsSummary"]["Surname"]) {
            reportingName += data["PersonalDetailsSummary"]["Surname"];
        }
        if (data["PersonalDetailsSummary"]["FirstName"]) {
            reportingName += " " + data["PersonalDetailsSummary"]["FirstName"];
        }
        if (data["PersonalDetailsSummary"]["OtherNames"]) {
            reportingName += " " + data["PersonalDetailsSummary"]["OtherNames"];
        }
        if (reportingName != "") {
            $(".exportReport").attr('data-report', reportingName);
        }


        rConsumerPerDetails(feed);
    }
    if (data["Reports_Consumer_PersonalDetailsSummary"]) {
        var feed = data["Reports_Consumer_PersonalDetailsSummary"];
        rConsumerPerDetails(feed);
    }

    if (data["DetailedBusinessData"]) {
        var feed = data["DetailedBusinessData"];
        rCommercialDetails(feed, nullReportType);
    }

    if (data["BusinessData"]) {
        var feed = data["BusinessData"];
        var reportingName = "";
        if (data["BusinessData"]["BusinessName"]) {
            reportingName = data["BusinessData"]["BusinessName"];
        }
        if (reportingName != "") {
            $(".exportReport").attr('data-report', reportingName);
        }


        rCommercialDetails(feed, nullReportType);
    }

    if (data["Reports_Commercial_DetailedBusinessData"]) {
        var feed = data["Reports_Commercial_DetailedBusinessData"];
        rCommercialDetails(feed, nullReportType);
    }

    if (data["CreditAccountSummary"]) {
        var feed = data["CreditAccountSummary"];
        rConsumerCreAccSummary(feed, nullReportType);
    }

    if (data["FacilityPerformanceSummary"]) {
        var feed = data["FacilityPerformanceSummary"];
        rConsumerCreAccSummary(feed, nullReportType);
    }
    if (data["Reports_Consumer_CreditAccountSummary"]) {
        var feed = data["Reports_Consumer_CreditAccountSummary"];
        rConsumerCreAccSummary(feed, nullReportType);
    }

    if (data["SnapCheckCreditAccountSummary"]) {
        var feed = data["SnapCheckCreditAccountSummary"];
        rConsumerCreAccSummary(feed, nullReportType);
    }

    if (data["AccountSummary_toJson"]) {
        var feed = data["AccountSummary_toJson"];
        rConsumerCreAccSummary(feed, nullReportType);
    }



    if (data["CreditAccountSummary"]) {
        var feed = data["CreditAccountSummary"];
        rConsumerCreAccSummary(feed, nullReportType);
    }


    if (data["AccountRating"]) {
        var feed = data["AccountRating"];
        rConsumerAccRating(feed);
    }
    if (data["Reports_Consumer_AccountRating"]) {
        var feed = data["Reports_Consumer_AccountRating"];
        rConsumerAccRating(feed);
    }
    //console.log(data["enquiryType"]);
    if ((data["enquiryType"] == "Consumer Basic Trace" || data["enquiryType"] == "43") || (data["enquiryType"] == "Consumer Detailed Credit" || data["enquiryType"] == "45") || (data["enquiryType"] == "X-SCore Consumer Detailed Credit" || data["enquiryType"] == "50") || (data["enquiryType"] == "X-Score Consumer Prime" || data["enquiryType"] == "70")) {
        if (data["Reports_Consumer_GuarantorDetailsTop"]) {
            var feed = data["Reports_Consumer_GuarantorDetailsTop"];
            rConsumerGurDetailsTop(feed);
        }

        if (data["Reports_Consumer_GuarantorDetailsTop"]) {
            var feed = data["Reports_Consumer_GuarantorDetailsTop"];
            rConsumerGurDetailsTop(feed);
        }

        if (data["GuarantorDetails"]) {
            var feed = data["GuarantorDetails"];
            rConsumerGurDetailsTop(feed);
        }
        else {
            var feed = "";
            rConsumerGurDetailsTop(feed);
        }

        if (data["GuarantorDetails"]) {
            var feed = data["GuarantorDetails"];
            rConsumerGurDetailsTop(feed);
        }
        else {
            var feed = "";
            rConsumerGurDetailsTop(feed);
        }
    }

    if (data["EmploymentHistory"]) {
        var feed = data["EmploymentHistory"];
        rConsumerEmHistory(feed);
    }
    if (data["EmploymentHistoryTop"]) {
        var feed = data["EmploymentHistoryTop"];
        rConsumerEmHistory(feed);
    }
    if (data["EmploymentHistoryTop"]) {
        var feed = data["EmploymentHistoryTop"];
        rConsumerEmHistory(feed);
    }

    if (data["TelephoneHistory"]) {
        var feed = data["TelephoneHistory"];
        rConsumerTelHistory(feed);
    }
    if (data["TelephoneHistoryTop"]) {
        var feed = data["TelephoneHistoryTop"];
        rConsumerTelHistory(feed);
    }
    if (data["Reports_Consumer_TelephoneHistoryTop"]) {
        var feed = data["Reports_Consumer_TelephoneHistoryTop"];
        rConsumerTelHistory(feed);
    }
    /*
    if (data["Reports_Commercial_AddressHistory"]) {
        var feed = data["Reports_Commercial_AddressHistory"];
        rConsumerAddHistory(feed, nullReportType);
    }
    */
    if (data["AdditionalContactHistory"]) {
        var feed = data["AdditionalContactHistory"];
        rAdditionContactHistory(feed, nullReportType);
    }
    if (data["AddressHistory"]) {
        var feed = data["AddressHistory"];
        rConsumerAddHistory(feed, nullReportType);
    }
    if (data["AddressHistoryTop"]) {
        var feed = data["AddressHistoryTop"];
        rConsumerAddHistory(feed, nullReportType);
    }
    if (data["Reports_Consumer_AddressHistoryTop"]) {
        var feed = data["Reports_Consumer_AddressHistoryTop"];
        rConsumerAddHistory(feed, nullReportType);
    }


    //  $("body").html()
    // alert("Report is " + nullReportType);
    $("#report-container").addClass("forceShow");
    $("#report-container").remove("portalHide");

    $(".DXRResetStyle td").filter(function () {
        return $(this).text() === "undefined";
    }).html("");
    if (typeof (printReport) != "undefined") {
        console.log("Print found");
        printReport();
    } else { console.log("No print found"); }

    // Call Prime handler at the end of original handler
    var isPrime = (nullReportType == "X-Score Consumer Prime" || nullReportType == "70" || (typeof b2cProductID !== 'undefined' && b2cProductID == '70'));
    console.log("Checking for Prime Handler call. nullReportType: " + nullReportType + ", b2cProductID: " + (typeof b2cProductID !== 'undefined' ? b2cProductID : 'N/A') + ", isPrime: " + isPrime);
    if (isPrime) {
        rPrimeReportHandler(data);
    }
}
function rPrimeReportHandler(data) {
    console.log("rPrimeReportHandler entered. Data keys:", Object.keys(data));
    console.log("rPrimeReportHandler entered. Data:", data);
    console.log("Checking for Prime template elements in DOM...");
    var testElement = $("#prime_enqDate");
    console.log("Found #prime_enqDate: " + testElement.length);

    if (nullReportType == "X-Score Consumer Prime" || nullReportType == "70") {
        console.log("Binding Prime Report Data...");

        // Enquiry Input Details
        $("#prime_enqDate").html(data["enquiryDate"]);
        $("#prime_enqType").html(getProductName(data["enquiryType"]) || data["enquiryType"]);
        $("#prime_subName").html(data["enquirySubscriberName"]);
        $("#prime_subUserName").html(data["enquirySubscriberUsername"]);
        $("#prime_enqInput").html(data["Input"]);
        $("#prime_enqReason").html(data["enquiryReason"]);
        $("#prime_matchingRate").html(data["MatchRate"] + "%");

        // Personal Details
        if (data["PersonalDetailsSummary"]) {
            var ps = data["PersonalDetailsSummary"];
            if (Array.isArray(ps)) ps = ps[0];
            $("#prime_psDetailsSummaryTitle").html("PERSONAL DETAILS SUMMARY: " + (ps["Surname"] || "") + " " + (ps["FirstName"] || "") + " " + (ps["OtherNames"] || ""));
            $("#prime_psFixed_RefNo").html(ps["ConsumerID"] || ps["FirstCentralReferenceNumber"] || ps["ReferenceNumber"]);
            $("#prime_psFixed_TrackingNo").html(ps["UniqueTrackingNumber"] || "");
            $("#prime_psFixed_Surname").html(ps["Surname"]);
            $("#prime_psFixed_OtherNames").html(ps["OtherNames"]);
            $("#prime_psFixed_FirstName").html(ps["FirstName"]);
            $("#prime_psFixed_BVN").html(ps["BankVerificationNo"] || ps["BankVerificationNumber"] || ps["BVN"]);
            $("#prime_psFixed_DOB").html(ps["BirthDate"] || ps["DateOfBirth"]);
            $("#prime_psFixed_Gender").html(ps["Gender"]);
            $("#prime_psFixed_MaritalStatus").html(ps["MaritalStatus"]);
            $("#prime_psFixed_Dependants").html(ps["Dependants"] || ps["NoOfDependants"]);
            $("#prime_psFixed_NationalID").html(ps["NationalIDNo"] || ps["NationalIDNumber"]);
            $("#prime_psFixed_PencomID").html(ps["PencomIDNo"] || ps["PencomID"]);
            $("#prime_psFixed_DriversLicense").html(ps["DriversLicenseNo"] || ps["DriversLicenseNumber"]);
            $("#prime_psFixed_PassportNo").html(ps["PassportNo"] || ps["PassportNumber"]);
            $("#prime_psFixed_OtherID").html(ps["otheridNo"] || ps["OtherIDNumber"]);
            $("#prime_psFixed_Nationality").html(ps["Nationality"]);

            var resAddress = (ps["ResidentialAddress1"] || "") + " " + (ps["ResidentialAddress2"] || "") + " " + (ps["ResidentialAddress3"] || "") + " " + (ps["ResidentialAddress4"] || "");
            $("#prime_psFixed_ResidentialAddress").html(resAddress.trim());

            var posAddress = (ps["PostalAddress1"] || "") + " " + (ps["PostalAddress2"] || "") + " " + (ps["PostalAddress3"] || "") + " " + (ps["PostalAddress4"] || "");
            $("#prime_psFixed_PostalAddress").html(posAddress.trim());

            $("#prime_psFixed_HomeTel").html(ps["HomeTelephoneNo"] || ps["HomeTelephone"]);
            $("#prime_psFixed_WorkTel").html(ps["WorkTelephoneNo"] || ps["WorkTelephone"]);
            $("#prime_psFixed_Employer").html(ps["EmployerDetail"] || ps["CurrentEmployer"]);
            $("#prime_psFixed_PropertyType").html(ps["PropertyOwnedType"] || ps["PropertyOwnershipType"]);
            $("#prime_psFixed_Email").html(ps["EmailAddress"]);
            $("#prime_psFixed_MobileNo").html(ps["CellularNo"] || ps["HomeTelephoneNo"] || ps["MobileNumber"]);
        }

        // Score Section
        var score = data["Scoring"] || data["Reports_Consumer_Score"] || data["Reports_Consumer_Scoring"] || data["ConsumerScore"] || data["Consumer_Score"];

        // Try to find any key that looks like scoring if not found
        if (!score) {
            for (var key in data) {
                if (key.toLowerCase().indexOf("scor") !== -1) {
                    score = data[key];
                    console.log("Found score data under key:", key);
                    break;
                }
            }
        }

        if (score) {
            if (Array.isArray(score)) score = score[0];
            console.log("Prime Score Object found:", score);

            var metrics = [
                { id: "#prime_scoreSummary_RepaymentHistory", key: "RepaymentHistoryScore", val: score["RepaymentHistoryScore"] || "0" },
                { id: "#prime_scoreSummary_LengthOfCreditHistory", key: "LengthOfCreditHistoryScore", val: score["LengthOfCreditHistoryScore"] || score["LengthOfCreditScore"] || "0" },
                { id: "#prime_scoreSummary_TotalAmountOwed", key: "TotalAmountOwedScore", val: score["TotalAmountOwedScore"] || score["TotalAmtOwedScore"] || "0" },
                { id: "#prime_scoreSummary_NumberOfCredits", key: "NoOfAcctScore", val: score["NoOfAcctScore"] || score["NumberOfCreditsScore"] || "0" },
                { id: "#prime_scoreSummary_TypesOfCredit", key: "TypesOfCreditScore", val: score["TypesOfCreditScore"] || "0" }
            ];

            metrics.forEach(function (m) {
                var el = $(m.id);
                console.log("Binding " + m.id + " (len: " + el.length + ") with value: " + m.val);
                el.html(m.val);
            });

            var sDate = score["ScoreDate"] || score["Scoredate"] || "";
            var sValue = score["TotalConsumerScore"] || score["ScoreValue"] || score["Scorevalue"] || "";
            var sDesc = score["Description"] || score["ScoreClass"] || score["Scoreclass"] || "";

            console.log("Scoring Table Values - Date: " + sDate + ", Value: " + sValue + ", Desc: " + sDesc);

            var tableContainer = $("#prime_scoreTableData");
            console.log("#prime_scoreTableData length: " + tableContainer.length);

            var tableRow = '<div class="_firstCentralconsumerscoretableRow_1a695_975">' +
                '<div class="_firstCentralconsumerscoretableCol_1a695_1007"><p class="_firstCentralconsumerscoretableCell_1a695_1029">' + sDate + '</p></div>' +
                '<div class="_firstCentralconsumerscoretableCol_1a695_1007"><p class="_firstCentralconsumerscoretableCell_1a695_1029">' + sValue + '</p></div>' +
                '<div class="_firstCentralconsumerscoretableCol_1a695_1007" style="color: green;"><p class="_firstCentralconsumerscoretableCelldescription_1a695_1029">' + sDesc + '</p></div>' +
                '</div>';
            tableContainer.html(tableRow);
        } else {
            console.log("Could not find scoring data in response.");
        }

        // Subject List
        if (data["SubjectList"] || data["SubjectsList"] || data["Reports_Consumer_SubjectsList"]) {
            var subList = data["SubjectList"] || data["SubjectsList"] || data["Reports_Consumer_SubjectsList"];
            if (!Array.isArray(subList)) subList = [subList];
            var subHolder = "";
            for (var i = 0; i < subList.length; i++) {
                var s = subList[i];
                subHolder += '<div class="_tableHeader_1a695_573">' +
                    '<p class="_tableHeaderCellvalue_1a695_627">' + (s["Reference"] || s["FirstCentralRefNo"] || s["FirstCentralReferenceNumber"] || "") + '</p>' +
                    '<p class="_tableHeaderCellvalue2_1a695_647">' + (s["SearchOutput"] || s["SubjectDetails"] || "") + '</p>' +
                    '</div>';
            }
            $("#prime_subjectListData").html(subHolder);
        }

        // Summaries
        if (data["CreditAccountSummary"] || data["Reports_Consumer_CreditAccountSummary"]) {
            var cas = data["CreditAccountSummary"] || data["Reports_Consumer_CreditAccountSummary"];
            if (Array.isArray(cas)) cas = cas[0];
            $("#prime_summary_totalAccounts").html(cas["TotalAccounts"] || cas["TotalNumberOfAccountsReported"] || cas["TotalNumberofAccountsReported"] || "");
            $("#prime_summary_goodStanding").html(cas["TotalaccountinGodcondition"] || cas["NumberOfAccountsInGoodStanding"] || cas["NumberofAccountsinGoodStanding"] || "");
            $("#prime_summary_badStanding").html(cas["TotalAccountarrear"] || cas["NumberOfAccountsInBadStanding"] || cas["NumberofAccountsinBadStanding"] || "");
        }

        // Performance
        if (data["AccountRating"] || data["Reports_Consumer_AccountRating"]) {
            var ar = data["AccountRating"] || data["Reports_Consumer_AccountRating"];
            if (Array.isArray(ar)) ar = ar[0];

            // Map common keys if specific prime ones aren't available
            var perf = ar["NumberOfLoansPerforming"] || ar["NumberofLoansPerforming"] || ar["NoOfHomeLoanAccountsGood"] || "";
            var substandard = ar["NumberOfSubstandardLoans"] || ar["NumberofSubstandardLoans"] || "";
            var doubtful = ar["NumberOfDoubtfulLoans"] || ar["NumberofDoubtfulLoans"] || "";
            var lost = ar["NumberOfLostLoans"] || ar["NumberofLostLoans"] || "";

            $("#prime_performance_performing").html(perf);
            $("#prime_performance_substandard").html(substandard);
            $("#prime_performance_doubtful").html(doubtful);
            $("#prime_performance_lost").html(lost);
        }

        $("#prime_extractionDate").html("Report Extracted on: " + data["enquiryDate"]);
    }
}
function toggle(data, add, remove) {



    $('[' + data + ']').addClass(add);

    $('[' + data + ']').removeClass(remove);

    $('.isCell[' + data + ']').addClass("ShowCell");
    $('.isCell[' + data + ']').removeClass(add);

}

function rConsumerEnqHistoryHandler(EnquiryHistoryTop) {

    if (typeof (EnquiryHistoryTop.length) == "undefined") {
        EnquiryHistoryTop = dataToArray(EnquiryHistoryTop);
    }
    if (EnquiryHistoryTop != "" && EnquiryHistoryTop.length > 0) {
        //  alert("Starting"); alert("YES");
        var historyHolder = "";

        for (var i = 0; i < EnquiryHistoryTop.length; i++) {
            var thisHistory = EnquiryHistoryTop[i];
            historyHolder = historyHolder + '<tr class="tableFix" style="vertical-align:top;"><td style="height:32px;"></td><td></td><td></td><td></td><td class="csC7660F54" colspan="8" style="width:149px;height:27px;text-align:center;vertical-align:middle;">' + thisHistory["DateRequested"] + '</td><td class="cs4518298A" colspan="23" style="width:189px;height:27px;text-align:left;vertical-align:middle;">' + thisHistory["SubscriberName"] + '</td><td class="csA57AAB6A" colspan="17" style="width:130px;height:27px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csD7D31364" colspan="34" style="width:265px;height:27px;text-align:left;vertical-align:middle;">' + thisHistory["EnquiryReason"] + '</td><td></td><td></td><td></td><td></td></tr>';
        }

        $('#enquiryHistoryData').replaceWith(historyHolder);


    }


}
function rConsumerDelinquencyHandler(data) {

    var Holder = "";

    //for (var i = 0; i < data.length; i++) {

    if (data["SubscriberName"]) {
        $("#delinquentSubscriberName").html(data["SubscriberName"]);
    }

    if (data["AccountNo"]) {
        $("#delinquentAcctNo").html(data["AccountNo"]);
    }

    if (data["PeriodNum"]) {
        $("#delinquentYearMonth").html(data["PeriodNum"]);
    }

    if (data["MonthsinArrears"]) {
        $("#delinquentDaysArrears").html(data["MonthsinArrears"]);
    }
    //}
}
function rBasicDirectorshipsheldHandler(data) {
    var thisItem = "";
    if (data.length != "undefined") {
        thisItem = data;
    }
    else {
        for (var i = 0; i < data.length; i++) {
            thisItem = data[i];
        }
    }
    {
        //		alert("Held " + thisItem["NoofDirectorships"]);

        $("#directorshipsheld").html(thisItem["NoofDirectorships"]);

    }


}

function rDirectorshipBreakdown(data) {
    var Holder = "";

    if (data.length != "undefined") {
        thisItem = data;
    }
    else {
        for (var i = 0; i < data.length; i++) {
            thisItem = data[i];
        }
    }

    {

        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:19px;"></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td class="csC7660F54" colspan="2" style="width:108px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["UpdatedonDate"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="30" style="width:323px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["BusinessName"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="40" style="width:173px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["BusinessRegistrationNumber"] + '</td>';
        Holder = Holder + '<td class="cs4518298A" colspan="40" style="width:135px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["Appointmentdate"] + '</td>';
        Holder = Holder + '</tr>';
    }
    $("#directorshipBreakdown").replaceWith(Holder);
}
function rCHR(data) {
    var Holder = "";

    //	console.log("Data is");
    //	console.log(data);
    if (data.length != "undefined") {
        thisItem = data;
    }
    else {
        for (var i = 0; i < data.length; i++) {
            thisItem = data[i];
        }
    }

    if (typeof (thisItem) != "undefined") {

        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="width:0px;height:19px;"></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td class="csDD585E4E" colspan="50" style="width:372px;height:17px;text-align:left;vertical-align:middle;">' + thisItem["BusinessName"] + '</td>';
        Holder = Holder + '<td class="csB96703C9" colspan="50" style="width:374px;height:17px;text-align:center;vertical-align:middle;">' + thisItem["HighestMonthlyDefault"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
    }
    if (nullReportType == "Director Detailed Credit" || nullReportType == "56") {
        $("#cRepaymentHistory").replaceWith(Holder);
    }
    //$("#cRepaymentHistory").replaceWith(Holder);
}
function rDirectorBasicPSummaryHandler(data) {
    //alert(1);
    var Holder = "";
    var count = 0;
    var thisItem = "";
    if (data.length != "undefined") {
        thisItem = data;
    }
    else {
        for (var i = 0; i < data.length; i++) {
            thisItem = data[i];
        }
    }

    {

        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:20px;"></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td class="cs35889067" colspan="100" style="width:750px;height:16px;text-align:left;vertical-align:top;">' + thisItem["Header"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:2px;"></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:21px;"></td>';
        Holder = Holder + '<td class="csF5CAD6F" colspan="20" style="width:197px;height:15px;text-align:left;vertical-align:middle;">FirstCentral&nbsp;Reference&nbsp;Number</td>';
        Holder = Holder + '<td class="cs8C8639D0" colspan="30" style="width:164px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["DirectorID"] + '</td>';
        Holder = Holder + '<td class="csF5CAD6F" colspan="20" style="width:153px;height:15px;text-align:left;vertical-align:middle;">Unique&nbsp;Tracking&nbsp;Number</td>';
        Holder = Holder + '<td class="cs921B6012" colspan="30" style="width:207px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["ReferenceNo"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:20px;"></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:197px;height:15px;text-align:left;vertical-align:middle;">Surname</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:164px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["Surname"] + '</td>';
        Holder = Holder + '<td class="csB553C14B" colspan="20" style="width:153px;height:16px;text-align:left;vertical-align:middle;">Other&nbsp;Names</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:208px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["OtherNames"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:20px;"></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:197px;height:15px;text-align:left;vertical-align:middle;">First&nbsp;Name</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:164px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["FirstName"] + '</td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:153px;height:15px;text-align:left;vertical-align:middle;">Bank&nbsp;Verification&nbsp;Number</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:208px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["BankVerificationNo"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:21px;"></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:197px;height:16px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Birth</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:164px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["BirthDate"] + '</td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:153px;height:16px;text-align:left;vertical-align:middle;">Driver&#8217;s&nbsp;License&nbsp;Number</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:208px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["DriversLicenseNo"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:20px;"></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:197px;height:15px;text-align:left;vertical-align:middle;">National&nbsp;ID&nbsp;Number</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:164px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["NationalIDNo"] + '</td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:153px;height:15px;text-align:left;vertical-align:middle;">Pencom&nbsp;ID&nbsp;Number</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:208px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["PencomIDNo"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:20px;"></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:197px;height:15px;text-align:left;vertical-align:middle;">Other&nbsp;ID&nbsp;Number</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:164px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["otheridNo"] + '</td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:153px;height:15px;text-align:left;vertical-align:middle;">Passport&nbsp;Number</td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:208px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["PassportNo"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';

        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:19px;"></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:197px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:164px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:153px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:208px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:19px;"></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:197px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:164px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:153px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td class="csEB7977EA" colspan="30" style="width:208px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
    }
    $('#psDetails').replaceWith(Holder);
}

function rConsumerIdentificationHandler(data) {
    var Holder = "";
    for (var i = 0; i < data.length; i++) {
        var thisItem = data[i];
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:19px;"></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td class="csC7660F54" colspan="20" style="width:244px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["UpDateOnDate"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="31" style="width:245px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["IdentificationType"] + '</td>';
        Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:246px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["IdentificationNumber"] + '</td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '<td></td>';
        Holder = Holder + '</tr>';
    }
    $("#idHistory").replaceWith(Holder);
}

function rCommercialDirectorInfoHandler(data) {

    var Holder = "";
    var count = 0;
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    for (var i = 0; i < data.length; i++) {
        var thisItem = data[i];
        Holder = Holder + '<tr style="vertical-align:top;">';
        Holder = Holder + '<td style="height:20px;"></td>';
        Holder = Holder + '<td class="csC7660F54" colspan="5" style="width:58px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Directorid"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="11" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Identificationnumber"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="10" style="width:91px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["firstName"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="12" style="width:88px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["othernames"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="15" style="width:94px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["surname"] + '</td>';
        Holder = Holder + '<td class="csC7660F54" colspan="15" style="width:124px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["DateofBirth"].split("T")[0] + '</td>';
        Holder = Holder + '<td class="cs4518298A" colspan="20" style="width:147px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["DirectorAppointmentdate"] + '</td>';
        Holder = Holder + '</tr>';

        count++;
    }

    $(".totalDirectorInfo").html(count);
    if (nullReportType == "46" || nullReportType.toLowerCase() == "commercial basic credit") {
        $("#directorInfo").replaceWith(Holder);
    }
    else {
        $("#directorInfo1").replaceWith(Holder);
    }

}

function rConsumerSubListHandler(SubjectsList) {
    var thisItem = "";
    if (typeof (SubjectsList.length) == "undefined") {
        SubjectsList = dataToArray(SubjectsList);
    }
    if (SubjectsList != "" && SubjectsList.length > 0) {

        var Holder = "";
        // console.log("Subject");
        // console.log(SubjectsList.length);
        if (typeof (SubjectsList.length) == "undefined") {
            thisItem = SubjectsList;
            Holder = Holder + '	<tr style="vertical-align:top;"><td style="height:19px;"></td><td></td><td></td><td></td><td class="csC7660F54" colspan="17" style="width:204px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["Reference"] + '</td><td class="cs4518298A" colspan="62" style="width:534px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["SearchOutput"] + '</td><td></td>		<td></td>		<td></td>		td></td><td></td><td></td><td></td></tr>';
        }
        else {
            for (var i = 0; i < SubjectsList.length; i++) {
                thisItem = SubjectsList[i];
                Holder = Holder + '	<tr style="vertical-align:top;"><td style="height:19px;"></td><td></td><td></td><td></td><td class="csC7660F54" colspan="17" style="width:204px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["Reference"] + '</td><td class="cs4518298A" colspan="62" style="width:534px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["SearchOutput"] + '</td><td></td>		<td></td>		<td></td>		td></td><td></td><td></td><td></td></tr>';
            }
        }




        if ((nullReportType != "Director Detailed Credit" && nullReportType != "56") && (nullReportType != "Director Basic Credit" && nullReportType != "57")) {
            $('#subjectList').replaceWith(Holder);
        }
        if (Holder == "") {
            $("#subjectListHeader").addClass("toggleContent");
        }
        else {
            $("#subjectListHeader").removeClass("toggleContent");
        }
        //personalDetailsHeader
    }

}

function rConsumerCreditAgreement(ConsumerCreditAgreementS) {
    if (typeof (ConsumerCreditAgreementS.length) == "undefined") {
        ConsumerCreditAgreementS = dataToArray(ConsumerCreditAgreementS);
    }
    if (ConsumerCreditAgreementS != "" && ConsumerCreditAgreementS.length > 0) {
        var Holder = "";
        //console.log(ConsumerCreditAgreementS.length);
        //console.log(ConsumerCreditAgreementS);
        //return;
        //console.log(ConsumerCreditAgreementS.length);
        for (var i = 0; i < ConsumerCreditAgreementS.length; i++) {

            var Holder1 = "";
            var thisItem = ConsumerCreditAgreementS[i];
            var subInd = thisItem["SubscriberTypeInd"];
            Holder = Holder + '<tr class="tableFix" style="vertical-align:top;">		<td style="height:42px;"></td><td></td>		<td></td>		<td class="cs7E99145E" colspan="80" style="width:741px;height:37px;text-align:left;vertical-align:middle;">' + thisItem["Header"] + '</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr class="tableFix" style="vertical-align:top;"><td style="height:19px;"></td><td></td><td></td>		<td class="csB2812B5" colspan="68" style="width:588px;height:15px;text-align:left;vertical-align:middle;">Acccount&nbsp;Information</td><td class="cs3048440D" colspan="12" style="width:145px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["SubscriberTypeInd"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:22px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:16px;text-align:left;vertical-align:middle;">Subscriber&nbsp;Name</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:17px;text-align:left;vertical-align:middle;">' + thisItem["SubscriberName"] + '</td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:16px;text-align:left;vertical-align:middle;">Account&nbsp;Number</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:17px;text-align:left;vertical-align:middle;">' + thisItem["AccountNo"] + '</td><td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td><td></td>	</tr><tr class="tableFix" style="vertical-align:top;">		<td style="height:21px;"></td><td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:15px;text-align:left;vertical-align:middle;">Effective&nbsp;Date</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["DateAccountOpened"] + '</td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:15px;text-align:left;vertical-align:middle;">Bureau&nbsp;Updated&nbsp;Date</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["LastUpdatedDate"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:15px;text-align:left;vertical-align:middle;">Type&nbsp;of&nbsp;Credit&nbsp;Facility</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["IndicatorDescription"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:15px;text-align:left;vertical-align:middle;">Currency</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["Currency"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:15px;text-align:left;vertical-align:middle;">Credit&nbsp;/&nbsp;Debit</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["CurrentBalanceDebitInd"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:15px;text-align:left;vertical-align:middle;">Loan&nbsp;Amount/Credit&nbsp;Limit</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["OpeningBalanceAmt"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:15px;text-align:left;vertical-align:middle;">Current&nbsp;Balance</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["CurrentBalanceAmt"] + '</td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:15px;text-align:left;vertical-align:middle;">Instalment&nbsp;Amount</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["MonthlyInstalmentAmt"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:22px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:16px;text-align:left;vertical-align:middle;">Arrear&nbsp;Amount</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:17px;text-align:left;vertical-align:middle;">' + thisItem["AmountOverdue"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:16px;text-align:left;vertical-align:middle;">Expiry&nbsp;Date</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:17px;text-align:left;vertical-align:middle;">' + thisItem["ClosedDate"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:15px;text-align:left;vertical-align:middle;">Facility&nbsp;Classification</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["PerformanceStatus"] + '</td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:15px;text-align:left;vertical-align:middle;">Last&nbsp;Payment&nbsp;Date</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["LastPaymentDate"] + '</td><td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="5" style="width:114px;height:15px;text-align:left;vertical-align:middle;">Account&nbsp;Status</td>		<td class="csEB7977EA" colspan="41" style="width:320px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["AccountStatus"] + '</td>		<td class="csF5CAD6F" colspan="23" style="width:135px;height:15px;text-align:left;vertical-align:middle;">Loan&nbsp;Duration</td>		<td class="csEB7977EA" colspan="11" style="width:144px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["LoanDuration"] + '</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr class="tableFix" style="vertical-align:top;"><td style="height:34px;"></td><td></td><td></td><td class="csF5CAD6F" colspan="5" style="width:114px;height:28px;text-align:left;vertical-align:middle;">Repayment<br>Frequency</td><td class="csEB7977EA" colspan="41" style="width:320px;height:29px;text-align:left;vertical-align:middle;">' + thisItem["RepaymentFrequencyCode"] + '</td><td class="csF5CAD6F" colspan="23" style="width:135px;height:28px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td><td class="csEB7977EA" colspan="11" style="width:144px;height:29px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td><td></td><td></td><td></td>	<td></td><td></td><td></td><td></td></tr>';

            Holder1 = Holder1 + '<tr class="tableFix" style="vertical-align: top;" >';

            Holder1 = Holder1 + '<td style="height: 19px;"></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td class="csB2812B5" colspan="80" style="width: 741px; height: 15px; text-align: left; vertical-align: middle;">24&nbsp;Months&nbsp;Payment&nbsp;History</td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" style="vertical-align: top;">';
            Holder1 = Holder1 + '<td style="height: 6px;"></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" style="vertical-align: top;" >';
            Holder1 = Holder1 + '<td colspan="100" style="width:100%;"><table style="width:100%;"><tbody><tr><td style="height: 25px; width:5px;">&nbsp;</td>';
            Holder1 = Holder1 + '<td class="cs8D37CC7" colspan="7" style="width: 57px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(1) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(2) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 59px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(3) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(4) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(5) + '</td>';
            Holder1 = Holder1 + '<td class="cs993DC78C" colspan="7" style="width: 60px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(6) + '</td>';
            Holder1 = Holder1 + '<td class="cs993DC78C" colspan="7" style="width: 60px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(7) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 59px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(8) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(9) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(10) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(11) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphDate(12) + '</td>';
            //  Holder1 = Holder1 + '<td></td>';
            // Holder1 = Holder1 + '<td></td>';
            //Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '	</tr></tbody></table></td>		</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" id="24months1" style="vertical-align: top;"  >';
            Holder1 = Holder1 + '<td colspan="100" style="width:100%;"><table style="width:100%;"><tbody><tr><td style="height: 25px; width:5px;">&nbsp;</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M01"], 1, subInd) + '" colspan="7" style="width: 57px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M01"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M02"], 1, subInd) + '" colspan="7" style="width: 58px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M02"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M03"], 1, subInd) + '" colspan="7" style="width: 59px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M03"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M04"], 1, subInd) + '" colspan="7" style="width: 58px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M04"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M05"], 1, subInd) + '" colspan="7" style="width: 58px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M05"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M06"], 1, subInd) + '" colspan="7" style="width: 60px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M06"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M07"], 1, subInd) + '" colspan="7" style="width: 60px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M07"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M08"], 1, subInd) + '" colspan="7" style="width: 59px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M08"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M09"], 1, subInd) + '" colspan="7" style="width: 58px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M09"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M10"], 1, subInd) + '" colspan="7" style="width: 58px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M10"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M11"], 1, subInd) + '" colspan="7" style="width: 58px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M11"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M12"], 1, subInd) + '" colspan="7" style="width: 58px; height: 21px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M12"]) + '</td>';
            // Holder1 = Holder1 + '<td></td>';
            // Holder1 = Holder1 + '<td></td>';
            // Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '	</tr></tbody></table></td>		</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" style="vertical-align: top;">';
            Holder1 = Holder1 + '<td style="height: 8px;"></td>';
            Holder1 = Holder1 + '<td class="csB499BE97" colspan="86" style="width: 750px; height: 3px;"></td > ';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" style="vertical-align: top;">';
            Holder1 = Holder1 + '<td style="height: 2px;"></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" style="vertical-align: top;" >';
            Holder1 = Holder1 + '<td colspan="100" style="width:100%;"><table style="width:100%;"><tbody><tr><td style="height: 25px; width:5px;">&nbsp;</td>';
            Holder1 = Holder1 + '<td class="cs8D37CC7" colspan="7" style="width: 57px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(13) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(14) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(15) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(16) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 59px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(17) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(18) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(19) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(20) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(21) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 59px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(22) + '</td>';
            Holder1 = Holder1 + '<td class="cs7981277E" colspan="7" style="width: 58px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(23) + '</td>';
            Holder1 = Holder1 + '<td class="cs993DC78C" colspan="7" style="width: 60px; height: 23px; text-align: center; vertical-align: middle;">' + mphDate(24) + '</td>';
            // Holder1 = Holder1 + '<td></td>';
            //Holder1 = Holder1 + '<td></td>';
            //Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '	</tr></tbody></table></td>	</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" id="24months2" style="vertical-align: top;" >';
            Holder1 = Holder1 + '<td colspan="100" style="width:100%;"><table style="width:100%;"><tbody><tr><td style="height: 25px; width:5px;">&nbsp;</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M13"], 1, subInd) + '" colspan="8" style="width: 57px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M13"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M14"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M14"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M15"], 1, subInd) + '" colspan="8" style="width: 59px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M15"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M16"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M16"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M17"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M17"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M18"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M18"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M19"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M19"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M20"], 1, subInd) + '" colspan="8" style="width: 59px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M20"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M21"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M21"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M22"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M22"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M23"], 1, subInd) + '" colspan="8" style="width: 58px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M23"]) + '</td>';
            Holder1 = Holder1 + '<td class="' + mphHandler(thisItem["M24"], 1, subInd) + '" colspan="8" style="width: 60px; height: 22px; text-align: center; vertical-align: middle;">' + mphHandler(thisItem["M24"]) + '</td>';
            // Holder1 = Holder1 + '<td></td>';
            // Holder1 = Holder1 + '<td></td>';
            //Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '	</tr></tbody></table></td>		</tr>';
            Holder1 = Holder1 + '<tr class="tableFix" style="vertical-align: top;">';
            Holder1 = Holder1 + '<td style="height: 8px;"></td>';
            Holder1 = Holder1 + '<td class="csB499BE97" colspan="86" style="width: 750px; height: 3px;"></td > ';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '<td></td>';
            Holder1 = Holder1 + '</tr>';
            Holder = Holder + Holder1;
            //$('#detailsOfCreditAgreement').append(Holder1);
        }
        //	console.log("Hello :");
        //	console.log(Holder.length);
        //$('body').replaceWith(Holder);
        //	Holder = "<table style='width: 100%; max-width: 772px !important; margin: 0 auto;'><tbody>" + Holder+"</tbody></table>";
        //$('#detailsOfCreditAgreement').html("&nbsp;");
        $('#detailsOfCreditAgreement').replaceWith(Holder);
    }

}

function mphDate(data) {
    data = data - 1;
    var monthName = new Array("JAN", "FEB", "MAR", "APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC");
    var d = new Date();
    d.setDate(1);
    d.setMonth(d.getMonth() - data);
    return (monthName[d.getMonth()] + ' ' + d.getFullYear());
}
function mphHandler(data, type, subInd) {

    if (typeof (subInd) != "undefined") {
        //	console.log("tyepe: " + type + " subInd: " + subInd);
        if (subInd == "M") {


            if (typeof (data) != "undefined") {
                if (data == 0) {
                    return 'csAE93D1CA';
                }
                else if (data < 31) {
                    return 'csAE93D1CA';
                }
                else if (data >= 30 && data <= 60) {
                    return 'csD520B4F2';
                }
                else if (data >= 60 && data <= 90) {
                    return 'cs5F6B94B';
                }
                else if (data >= 91) {
                    return 'csDB48B073';
                }
                else if (data == "#") {
                    return 'cs5714E340';
                }
                return;
            }
        }
        else {

            if (typeof (data) != "undefined") {
                if (data == 0) {
                    return 'csAE93D1CA';
                }
                else if (data < 91) {
                    return 'csAE93D1CA';
                }
                else if (data >= 91 && data <= 180) {
                    return 'csD520B4F2';
                }
                else if (data >= 181 && data <= 365) {
                    return 'cs5F6B94B';
                }
                else if (data >= 365) {
                    return 'csDB48B073';
                }
                else if (data == "#") {
                    return 'cs5714E340';
                }
                return;
            }
        }
        return;
    }
    if (data == '#') {
        return 'ND';
    }
    else if (data == '0') {
        return 'OK';
    }
    return data;
}


function rConsumerCreditAgreementS(ConsumerCreditAgreementS) {
    // $("body").html("Works works " + JSON.stringify(ConsumerCreditAgreementS));
    if (typeof (ConsumerCreditAgreementS.length) == "undefined") {
        ConsumerCreditAgreementS = dataToArray(ConsumerCreditAgreementS);
    }
    //console.log(ConsumerCreditAgreementS);
    if (ConsumerCreditAgreementS != "" && ConsumerCreditAgreementS.length > 0) {
        var Holder = "";
        //console.log("Yes");
        //console.log(ConsumerCreditAgreementS.length);
        for (var i = 0; i < ConsumerCreditAgreementS.length; i++) {
            var thisItem = ConsumerCreditAgreementS[i];
            Holder += '<tr class="tableFix" style="vertical-align:top;">		<td style="height:44px;"></td>		<td></td>		<td></td>	<td class="csC7660F54" colspan="3" style="width:72px;height:39px;text-align:center;vertical-align:middle;">' + thisItem["SubscriberName"] + '</td>		<td class="cs4518298A" colspan="11" style="width:109px;height:39px;text-align:center;vertical-align:middle;word-break: break-all;">' + thisItem["AccountNo"] + '</td>		<td class="csA57AAB6A" colspan="5" style="width:53px;height:39px;text-align:center;vertical-align:middle;">' + thisItem["Currency"] + '</td>		<td class="csC7660F54" colspan="12" style="width:93px;height:39px;text-align:center;vertical-align:middle;">' + thisItem["OpeningBalanceAmt"] + '</td>		<td class="csC7660F54" colspan="12" style="width:81px;height:39px;text-align:right;vertical-align:middle;">' + thisItem["CurrentBalanceAmt"] + '</td>		<td class="csC7660F54" colspan="13" style="width:88px;height:39px;text-align:right;vertical-align:middle;">' + thisItem["InstalmentAmount"] + '</td>		<td class="csC7660F54" colspan="13" style="width:66px;height:39px;text-align:center;vertical-align:middle;">' + thisItem["AmountOverdue"] + '</td>		<td class="cs699671A" colspan="6" style="width:78px;height:39px;text-align:center;vertical-align:middle;">' + thisItem["PerformanceStatus"] + '</td><td class="cs699671A" colspan="5" style="width:64px;height:39px;text-align:center;vertical-align:middle;">' + thisItem["AccountStatus"] + '</td><td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td><td></td></tr>';
        }
        $('#detailsOfCreditAgreementSummary').replaceWith(Holder);

    }
    else {
        // $("body").html("Error");
    }

}
function rCollateralInformation(data) {
    var useData = data;

    if (typeof (data.length) == "undefined") {
        useData = dataToArray(data);
        //useData =   {};
        //useData[0] =   data;
    }

    var collateralHolder = "";
    for (var i = 0; i < useData.length; i++) {
        var dconsentStatus = dloanSecurityStatus = dcollateralDetails = dcollateralType = "&nbsp;";

        if (typeof (useData[i].CONSENTSTATUS) != "undefined") {
            dconsentStatus = useData[i].CONSENTSTATUS;
        }
        if (typeof (useData[i].LOANSECURITYSTATUS) != "undefined") {
            dloanSecurityStatus = useData[i].LOANSECURITYSTATUS;
        }
        if (typeof (useData[i].COLLATERALDETAILS) != "undefined") {
            dcollateralDetails = useData[i].COLLATERALDETAILS;
        }

        if (typeof (useData[i].COLLATERALTYPE) != "undefined") {
            dcollateralType = useData[i].COLLATERALTYPE;
        }

        collateralHolder += ' <tr style="max-width: 772px !important;vertical-align: top;">' +
            '   <td style="height: 21px;"></td>' +
            '<td></td>' +
            '<td></td>' +
            '<td class="csA57AAB6A" colspan="11" style="width: 180px; height: 15px; text-align: center; vertical-align: middle;">' + dconsentStatus + '</td>' +
            '<td class="csC7660F54" colspan="24" style="width: 182px; height: 15px; text-align: center; vertical-align: middle;">' + dloanSecurityStatus + '</td>' +
            '<td class="csC7660F54" colspan="26" style="width: 183px; height: 15px; text-align: center; vertical-align: middle;">' + dcollateralType + '</td>' +
            '<td class="csC7660F54" colspan="20" style="width: 187px; height: 15px; text-align: center; vertical-align: middle; word-break: break-all;">' + dcollateralDetails + '</td>' +
            '<td></td>' +
            '<td></td>' +
            ' <td></td>' +
            '  <td></td>' +
            '   <td></td>' +
            '    <td></td>' +
            '</tr>'

        /*
        collateralHolder += '<tr>  '+                   
        '<td class="csA57AAB6A" style="width: 25%; height: 15px; text-align: center; vertical-align: middle;">'+dconsentStatus+'</td>'+
        '<td class="csC7660F54" style="width: 25%; height: 15px; text-align: center; vertical-align: middle;">'+dloanSecurityStatus+' </td>'+
        '<td class="csC7660F54" style="width: 20%; height: 15px; text-align: center; vertical-align: middle;">'+dcollateralType+'</td>'+
        '<td class="csC7660F54" style="width: 20%; height: 15px; text-align: center; vertical-align: middle;">'+dcollateralDetails+'</td>'+
       '</tr>';
        */
        /*
             collateralHolder += `<tr>
        <td class="csA57AAB6A" style="width: 25%; height: 15px; text-align: center; vertical-align: middle;">${dconsentStatus}</td>
        <td class="csC7660F54" style="width: 25%; height: 15px; text-align: center; vertical-align: middle;">${dloanSecurityStatus} </td>
        <td class="csC7660F54" style="width: 20%; height: 15px; text-align: center; vertical-align: middle;">${dcollateralType}</td>
        <td class="csC7660F54" style="width: 20%; height: 15px; text-align: center; vertical-align: middle;">${dcollateralDetails}</td>
       </tr>`;
        */

    }

    $("#collateralInformation").replaceWith(collateralHolder);
}
function rGuartCount(data) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";

        //GuarantorsSecured
        //Accounts

        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];
            $('#nGuarantorCount').html(thisItem["GuarantorsSecured"]);
            $('#nGuarantorRquired').html(thisItem["Accounts"]);
        }


    }

}


function rConsmerAccMPayDef(data) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";

        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];

        }

        //
    }

}







function rConsumerPerDetails(data) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";

        //console.log(ConsumerCreditAgreementS.length);
        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];
            $('#perDetailsTitle').html(thisItem["Header"]);
            Holder = Holder + '	<tr style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">FirstCentral&nbsp;Reference&nbsp;Number</td>		<td class="cs8C8639D0" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["ConsumerID"] + '</td>		<td class="csF5CAD6F" colspan="22" style="width:163px;height:15px;text-align:left;vertical-align:middle;">Unique&nbsp;Tracking&nbsp;Number</td>		<td class="cs921B6012" colspan="22" style="width:193px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Surname</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["Surname"] + '</td>		<td class="csB553C14B" colspan="23" style="width:164px;height:16px;text-align:left;vertical-align:middle;">Other&nbsp;Names</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["OtherNames"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:16px;text-align:left;vertical-align:middle;">First&nbsp;Name</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["FirstName"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:16px;text-align:left;vertical-align:middle;">Bank&nbsp;Verification&nbsp;Number(BVN)</td>		    <td class="csEB7977EA" colspan="21" style="width:193px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["BankVerificationNo"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Birth</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["BirthDate"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">Gender</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["Gender"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Marital&nbsp;Status</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">No.&nbsp;of&nbsp;Dependants</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["Dependants"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">National&nbsp;ID&nbsp;Number</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["NationalIDNo"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">PENCOM&nbsp;ID</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["PencomIDNo"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Driver\'s&nbsp;License&nbsp;Number</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["DriversLicenseNo"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">Passport&nbsp;Number</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["PassportNo"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:16px;text-align:left;vertical-align:middle;">Other&nbsp;ID&nbsp;Number</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["otheridNo"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:16px;text-align:left;vertical-align:middle;">Nationality</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["Nationality"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:19px;"></td>		<td></td>		<td></td>		<td class="csB553C14B" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:top;">Latest&nbsp;Residential&nbsp;Address</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:14px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["ResidentialAddress1"]) + '</td>		<td class="csB553C14B" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">Latest&nbsp;Postal&nbsp;Address</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:14px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["PostalAddress1"]) + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:19px;"></td>		<td></td>		<td></td>		<td class="csB553C14B" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:14px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["ResidentialAddress2"]) + '</td>		<td class="csB553C14B" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["PostalAddress2"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:19px;"></td>		<td></td>		<td></td>		<td class="csB553C14B" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:14px;text-align:left;vertical-align:middle;"> ' + checkUndefined(thisItem["ResidentialAddress3"]) + '<div class="cs761F1CA4"></div><![endif]--></td>		<td class="csB553C14B" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:14px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["PostalAddress3"]) + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + ((typeof (thisItem["ResidentialAddress4"]) == "object") ? '' : thisItem["ResidentialAddress4"]) + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + ((typeof (thisItem["PostalAddress4"]) == "object") ? '' : thisItem["PostalAddress4"]) + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Home&nbsp;Telephone</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["HomeTelephoneNo"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">Work&nbsp;Telephone</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["WorkTelephoneNo"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Current&nbsp;Employer</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["EmployerDetail"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">Property&nbsp;Ownership&nbsp;Type</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["PropertyOwnedType"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:19px;"></td>		<td></td>		<td></td>		<td class="cs599CEB2B" colspan="16" style="width:197px;height:15px;text-align:left;vertical-align:middle;">Email&nbsp;Address</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["EmailAddress"] + '</td>		<td class="cs599CEB2B" colspan="23" style="width:166px;height:15px;text-align:left;vertical-align:middle;">Mobile&nbsp;Number</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:14px;text-align:left;vertical-align:middle;">' + ((thisItem["CellularNo"] == null) ? thisItem["HomeTelephoneNo"] : thisItem["CellularNo"]) + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
        }


        $('#psDetails').replaceWith(Holder);

        if (Holder == "") {
            $("#personalDetailsHeader").addClass("toggleContent");
        }
        else {
            $("#personalDetailsHeader").removeClass("toggleContent");
        }
        //personalDetailsHeader
    }
}


function rCommercialDetails(data, reportType) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";

        //console.log(ConsumerCreditAgreementS.length);
        if (reportType == "Commercial Basic Credit" || reportType == "46") {
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];
                $('#perDetailsTitle').html(thisItem["Header"]);

                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:22px;"></td>';
                Holder = Holder + '	<td class="csF5CAD6F" colspan="20" style="width:182px;height:16px;text-align:left;vertical-align:middle;">FirstCentral&nbsp;Reference&nbsp;Number</td>';
                Holder = Holder + '	<td class="cs6CC62E04" colspan="80" style="width:562px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["CommercialID"] + '</td>';
                Holder = Holder + '	</tr>';
                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs3EA392EE" colspan="20" style="width:186px;height:15px;text-align:left;vertical-align:middle;">Unique&nbsp;Tracking&nbsp;Number</td>';
                Holder = Holder + '	<td class="csD7D31364" colspan="80" style="width:561px;height:15px;text-align:left;vertical-align:middle;"></td>';
                Holder = Holder + '	</tr>';
                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Trading&nbsp;Name</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["TradingName"] + '</td>';
                Holder = Holder + '	</tr>';
                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Business&nbsp;Name</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["BusinessName"] + '</td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Registration&nbsp;Number</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["BusinessRegistrationNumber"] + '</td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:21px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:16px;text-align:left;vertical-align:middle;">Tax&nbsp;Identification&nbsp;Number</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["TaxIdentificationNumber"] + '</td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Commencement</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["DateOfCommencement"] + '</td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="csB553C14B" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Physical&nbsp;Address</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["CommercialAddress1"] + '</td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="csB553C14B" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["CommercialAddress2"] + '</td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="csB553C14B" colspan="20" style="width:182px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["CommercialAddress3"] + '</td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["CommercialAddress4"] + '</td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="csB553C14B" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Postal&nbsp;Address</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["postalAddress1"] + '</td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="csB553C14B" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["postalAddress2"] + '</td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="csB553C14B" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:14px;text-align:left;vertical-align:middle;">' + thisItem["postalAddress3"] + '</td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + ((typeof (thisItem["PostalAddress4"]) == "object") ? '' : thisItem["PostalAddress4"]) + '</td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Telephone&nbsp;Number&nbsp;1</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["Telephone1"] + '</td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Telephone&nbsp;Number&nbsp;2</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["Telephone2"] + '</td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Telephone&nbsp;Number&nbsp;3</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["Telephone3"] + '</td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:21px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:16px;text-align:left;vertical-align:middle;">Website&nbsp;Address</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["Webaddress"] + '</td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="20" style="width:182px;height:15px;text-align:left;vertical-align:middle;">Company&nbsp;E-Mail&nbsp;Address</td>';
                Holder = Holder + '	<td class="cs4518298A" colspan="80" style="width:562px;height:15px;text-align:left;vertical-align:middle;">' + ((typeof (thisItem["CommercialEmail1"]) == "undefined") ? '' : thisItem["CommercialEmail1"]) + '</td>';
                Holder = Holder + '	</tr>';



            }
        }
        else {
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];
                $('#perDetailsTitle').html(thisItem["Header"]);
                if (!thisItem["postalAddress2"]) {
                    thisItem["postalAddress2"] = "";
                }

                if (!thisItem["postalAddress3"]) {
                    thisItem["postalAddress3"] = "";
                }

                Holder = Holder + '	<tr style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="csF5CAD6F" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">FirstCentral&nbsp;Reference&nbsp;Number</td>		<td class="cs8C8639D0" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["CommercialID"] + '</td>		<td class="csF5CAD6F" colspan="22" style="width:163px;height:15px;text-align:left;vertical-align:middle;">Unique&nbsp;Tracking&nbsp;Number</td>		<td class="cs921B6012" colspan="22" style="width:193px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Business Name</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["BusinessName"] + '</td>		<td class="csB553C14B" colspan="23" style="width:164px;height:16px;text-align:left;vertical-align:middle;">Registration Number</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["BusinessRegistrationNumber"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:16px;text-align:left;vertical-align:middle;">Trading Name</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["TradingName"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:16px;text-align:left;vertical-align:middle;">Previous Registration Number</td>		    <td class="csEB7977EA" colspan="21" style="width:193px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["PreviousRegistrationNumber"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Previous Business Name</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["PreviousBusinessName"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">Tax Identification Number</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["TaxIdentificationNumber"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Business Type</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["BusinessType"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">VAT Number</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["VatNumber"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Date of Incorporation</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["DateOfIncorporation"] + '</td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">Date of Commencement</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["DateOfCommencement"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:15px;text-align:left;vertical-align:middle;">Property Ownership Type</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:15px;text-align:left;vertical-align:middle;"></td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:15px;text-align:left;vertical-align:middle;">&nbsp;</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:15px;text-align:left;vertical-align:middle;">&nbsp;</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="16" style="width:195px;height:16px;text-align:left;vertical-align:top;">Business Location Address</td>		<td class="csEB7977EA" colspan="20" style="width:161px;height:16px;text-align:left;vertical-align:middle;"><div>' + ((typeof (thisItem["CommercialAddress1"]) == "undefined") ? '' : thisItem["CommercialAddress1"]) + '</div><div>' + ((typeof (thisItem["CommercialAddress2"]) == "undefined") ? '' : thisItem["CommercialAddress2"]) + '</div><div>' + ((typeof (thisItem["CommercialAddress3"]) == "undefined") ? '' : thisItem["CommercialAddress3"]) + '</div><div>' + ((typeof (thisItem["CommercialAddress4"]) == "undefined") ? '' : thisItem["CommercialAddress4"]) + '</div></td>		<td class="cs22E3E2B2" colspan="23" style="width:164px;height:16px;text-align:left;vertical-align:top;">Latest Postal Address</td>		<td class="csEB7977EA" colspan="21" style="width:193px;height:16px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["postalAddress1"]) + '<div>' + checkUndefined(thisItem["postalAddress2"]) + '</div><div>' + checkUndefined(thisItem["postalAddress3"]) + '</div><div>' + checkUndefined(thisItem["postalAddress4"]) + '</div></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr style="vertical-align: top;"> <td style="height: 19px;"></td><td></td><td></td><td class="cs22E3E2B2" colspan="16" style="width: 195px; height: 15px; text-align: left; vertical-align: middle;">Website Address</td><td class="csEB7977EA" colspan="20" style="width: 161px; height: 14px; text-align: left; vertical-align: middle;">' + thisItem["Webaddress"] + '</td><td class="cs22E3E2B2" colspan="23" style="width: 164px; height: 15px; text-align: left; vertical-align: middle;">Company E-Mail Address</td><td class="csEB7977EA" colspan="21" style="width: 193px; height: 14px; text-align: left; vertical-align: middle;">' + ((typeof (thisItem["CommercialEmail1"]) == "undefined") ? '' : thisItem["CommercialEmail1"]) + ' <div>' + ((typeof (thisItem["CommercialEmail2"]) == "undefined") ? '' : thisItem["CommercialEmail2"]) + '</div><div>' + ((typeof (thisItem["CommercialEmail3"]) == "undefined") ? '' : thisItem["CommercialEmail3"]) + '</div><div>' + ((typeof (thisItem["CommercialEmail4"]) == "undefined") ? '' : thisItem["CommercialEmail4"]) + '</div></td><td></td><td></td><td></td></tr><tr style="vertical-align: top;"> <td style="height: 20px;"></td><td></td><td></td><td class="cs22E3E2B2" colspan="16" style="width: 195px; height: 15px; text-align: left; vertical-align: top;">Telephone Number 1</td><td class="csEB7977EA" colspan="20" style="width: 161px; height: 15px; text-align: left; vertical-align: top;">' + thisItem["Telephone1"] + '</td><td class="cs22E3E2B2" colspan="23" style="width: 164px; height: 15px; text-align: left; vertical-align: top;">Telephone Number 2</td><td class="csEB7977EA" colspan="21" style="width: 193px; height: 15px; text-align: left; vertical-align: top;">' + checkUndefined(thisItem["Telephone2"]) + '</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr style="vertical-align: top;"> <td style="height: 20px;"></td><td></td><td></td><td class="cs22E3E2B2" colspan="16" style="width: 195px; height: 15px; text-align: left; vertical-align: middle;">Office Fax 1</td><td class="csEB7977EA" colspan="20" style="width: 161px; height: 15px; text-align: left; vertical-align: middle;">' + thisItem["Fax1"] + '</td><td class="cs22E3E2B2" colspan="23" style="width: 164px; height: 15px; text-align: left; vertical-align: middle;">Office Fax 2</td><td class="csEB7977EA" colspan="21" style="width: 193px; height: 15px; text-align: left; vertical-align: middle;">&nbsp;</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr>';

            }
        }

        $('#psDetails').replaceWith(Holder);



        if (Holder == "") {
            $("#personalDetailsHeader").addClass("toggleContent");
        }
        else {
            $("#personalDetailsHeader").removeClass("toggleContent");
        }
        //personalDetailsHeader
    }
}



function rConsumerCreAccSummary(data, reportType) {
    //console.log("reportType : " + reportType);
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";



        if (reportType == "X-SCore Consumer Detailed Credit" || reportType == "50" || reportType == "X-Score Consumer Prime" || reportType == "70") {
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                if (thisItem["LastJudgementDate"] == null || thisItem["LastJudgementDate"] == "") {
                    thisItem["LastJudgementDate"] = "0";
                }

                if (thisItem["LastJudgementDate1"] == null || thisItem["LastJudgementDate1"] == "") {
                    thisItem["LastJudgementDate1"] = "0";
                }

                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Arrears</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Arrear&nbsp;Amount</td>		<td class="cs1B149751" colspan="8" style="width:40px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="5" style="width:39px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Good&nbsp;Standing</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;Taken</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts1"] + '</td>		<td class="cs4F9A66AC" colspan="21" style="width:121px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="13" style="width:148px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Judgements</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Judgement&nbsp;Amount</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Judgement</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:18px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Bounced&nbsp;Cheque</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="csCA5E5C51" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="21" style="width:122px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="13" style="width:149px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Utilities</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Utilities</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Utility</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
            }
        }
        else if (reportType == "Consumer Detailed Credit" || reportType == "45") {
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                if (thisItem["LastJudgementDate"] == null || thisItem["LastJudgementDate"] == "") {
                    thisItem["LastJudgementDate"] = "0";
                }

                if (thisItem["LastJudgementDate1"] == null || thisItem["LastJudgementDate1"] == "") {
                    thisItem["LastJudgementDate1"] = "0";
                }

                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Arrears</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Arrear&nbsp;Amount</td>		<td class="cs1B149751" colspan="8" style="width:40px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="5" style="width:39px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Good&nbsp;Standing</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;Taken</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts1"] + '</td>		<td class="cs4F9A66AC" colspan="21" style="width:121px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="13" style="width:148px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Judgements</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Judgement&nbsp;Amount</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Judgement</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:18px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Bounced&nbsp;Cheque</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="csCA5E5C51" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="21" style="width:122px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="13" style="width:149px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Utilities</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Utilities</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Utility</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
            }
        }
        else if (reportType == "Consumer Basic Credit" || reportType == "44") {

            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];
                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:21px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Arrears</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Arrear&nbsp;Amount</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Good&nbsp;Standing</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="cs5E1AB21D" colspan="45" style="width:364px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:21px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Judgements</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Judgement&nbsp;Amount</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Judgement</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';


                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:19px;"></td>';
                Holder = Holder + '	<td class="cs5E1AB21D" colspan="45" style="width:364px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:21px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';

                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '	<td class="cs22E3E2B2" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Bounced&nbsp;Cheque</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate"] + '</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="20" style="width:184px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate1"] + '</td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';



                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:21px;"></td>';
                Holder = Holder + '	<td class="csF5CAD6F" colspan="45" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Highest&nbsp;Delinquency&nbsp;Rating&nbsp;(Last&nbsp;24&nbsp;Months)</td>';
                Holder = Holder + '	<td class="csEB7977EA" colspan="13" style="width:376px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '	<td></td>';
                Holder = Holder + '	</tr>';

            }






        }
        else if (reportType == "Consumer Basic Trace" || reportType == "43") {

            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                if (thisItem["LastJudgementDate"] == null || thisItem["LastJudgementDate"] == "") {
                    thisItem["LastJudgementDate"] = "0";
                }

                if (thisItem["LastJudgementDate1"] == null || thisItem["LastJudgementDate1"] == "") {
                    thisItem["LastJudgementDate1"] = "0";
                }
                console.log("Are you there? : " + thisItem["TotalOutstandingdebt"]);

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="csF5CAD6F" colspan="20" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="10" style="width:71px;height:16px;text-align:left;vertical-align:middle;"></td>';
                Holder = Holder + '<td class="cs4518298A" colspan="7" style="width:56px;height:16px;text-align:center;vertical-align:middle;">(=N=)</td>';
                Holder = Holder + '<td class="csF5CAD6F" colspan="35" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="5" style="width:72px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["TotalOutstandingdebt"] + '</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="14" style="width:55px;height:16px;text-align:center;vertical-align:middle;">(=N=)</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';



                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="10" style="width:71px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="7" style="width:56px;height:15px;text-align:center;vertical-align:middle;">(US$)</td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="35" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="5" style="width:72px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="14" style="width:55px;height:15px;text-align:center;vertical-align:middle;">(US$)</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';



                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Home&nbsp;Loans/Facilities</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td class="csD2E3B1EF" colspan="33" style="width:231px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Auto&nbsp;Loans/Facilities</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';


                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:230px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Study&nbsp;Loans/Facilities</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:16px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td class="csD2E3B1EF" colspan="33" style="width:231px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Personal&nbsp;Loans/Facilities</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:16px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';


                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Credit&nbsp;Cards</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td class="csD2E3B1EF" colspan="33" style="width:231px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Telecom&nbsp;Facilities</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';



                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Retail&nbsp;Credit&nbsp;Facilities</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td class="cs136DC268" colspan="33" style="width:231px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Joint&nbsp;Loans/Facilities</td>';
                Holder = Holder + '<td class="cs6DB447C" colspan="19" style="width:131px;height:16px;text-align:left;vertical-align:middle;">&nbsp;0</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="20" style="width:230px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Overdraft/Other&nbsp;Loans</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="19" style="width:131px;height:15px;text-align:left;vertical-align:middle;">0</td>';
                Holder = Holder + '<td class="cs21A12D8F" colspan="33" style="width:235px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td class="cs4518298A" colspan="19" style="width:135px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';



            }
        }
        else if (reportType == "Consumer Snap Check" || reportType == "42") {

            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                if (thisItem["LastJudgementDate"] == null || thisItem["LastJudgementDate"] == "") {
                    thisItem["LastJudgementDate"] = "0";
                }

                if (thisItem["LastJudgementDate1"] == null || thisItem["LastJudgementDate1"] == "") {
                    thisItem["LastJudgementDate1"] = "0";
                }

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="csF5CAD6F" colspan="40" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Has&nbsp;No&nbsp;Outstanding&nbsp;Loan</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="40" style="width:376px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["HasNoOutStandingLoan"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="40" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Has&nbsp;Current&nbsp;Running&nbsp;Loan&nbsp;And&nbsp;Not&nbsp;Defaulting</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="40" style="width:376px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["HasCurrentRunningLoanAndNotDefaulting"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '	<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="40" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Has&nbsp;Defaulted&nbsp;In&nbsp;Any&nbsp;Loan</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="40" style="width:376px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["HasDefaultedinAnyLoan"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';


                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="40" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Loans</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="40" style="width:376px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNoOfLoans"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="40" style="width:364px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Performing&nbsp;Loans</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="40" style="width:376px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNoOfPerformingLoans"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';


                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="40" style="width:364px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Defaulting&nbsp;Loans</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="40" style="width:376px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNoOfDefaultingLoans"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
            }

        }

        else if (reportType == "Commercial Basic Credit" || reportType == "46") {
            //console.log("top tea");
            var Holder = "";
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];
                if (thisItem["LastJudgementDate"] == null || thisItem["LastJudgementDate"] == "") {
                    thisItem["LastJudgementDate"] = "0";
                }

                if (thisItem["LastJudgementDate1"] == null || thisItem["LastJudgementDate1"] == "") {
                    thisItem["LastJudgementDate1"] = "0";
                }

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="csF5CAD6F" colspan="30" style="width:278px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Facilities&nbsp;Taken</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofAccounts"] + '</td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="30" style="width:278px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Facilities&nbsp;in&nbsp;Good&nbsp;Standing</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGoodcondition"] + '</td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:19px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="30" style="width:278px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '</tr>';


                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="30" style="width:278px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Judgements&nbsp;Against</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement"] + '</td>';
                Holder = Holder + '</tr>';


                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="30" style="width:278px;height:16px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Judgement</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate"] + '</td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:19px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="30" style="width:278px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '</tr>';



                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="30" style="width:278px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured"] + '</td>';
                Holder = Holder + '</tr>';

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs22E3E2B2" colspan="30" style="width:278px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Dishonoured&nbsp;Cheque</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastDishonouredChequeDate"] + '</td>';
                Holder = Holder + '</tr>';




                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="csF5CAD6F" colspan="30" style="width:278px;height:15px;text-align:left;vertical-align:middle;">Highest&nbsp;Delinquency&nbsp;Rating</td>';
                Holder = Holder + '<td class="csEB7977EA" colspan="70" style="width:462px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["Rating"] + '</td>';
                Holder = Holder + '</tr>';


            }
        }
        else if (reportType == "Commercial Detailed Credit" || reportType == "47") {
            var Holder = "";
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                //if (thisItem["LastJudgementDate"] == null || thisItem["LastJudgementDate"] == "") {
                //	thisItem["LastJudgementDate"] = "0";
                //}

                //if (thisItem["LastJudgementDate1"] == null || thisItem["LastJudgementDate1"] == "") {
                //	thisItem["LastJudgementDate1"] = "0";
                //}

                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:19px;"></td>';
                Holder = Holder + '<td class="csDE539E45" colspan="33" style="width:370px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:14px;text-align:center;vertical-align:middle;">(=N=)</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:14px;text-align:center;vertical-align:middle;">(US$)</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments&nbsp;Amount</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment"] + '</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment1"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt"] + '</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt1"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Arrear&nbsp;Amount</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear"] + '</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear1"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;Taken</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts"] + '</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts1"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Judgement&nbsp;Amount</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount"] + '</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount1"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:21px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:16px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Judgement</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate1"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount"] + '</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount1"] + '</td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
                Holder = Holder + '<tr class="tableFix"  style="vertical-align:top;">';
                Holder = Holder + '<td style="height:20px;"></td>';
                Holder = Holder + '<td class="cs3EA392EE" colspan="33" style="width:368px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Bounced&nbsp;Cheque</td>';
                Holder = Holder + '<td class="cs4518298A" colspan="25" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td class="cs4518298A" colspan="30" style="width:188px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate1"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '<td></td>';
                Holder = Holder + '</tr>';
            }
        }

        else {
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                if (thisItem["LastJudgementDate"] == null || thisItem["LastJudgementDate"] == "") {
                    thisItem["LastJudgementDate"] = "0";
                }

                if (thisItem["LastJudgementDate1"] == null || thisItem["LastJudgementDate1"] == "") {
                    thisItem["LastJudgementDate1"] = "0";
                }

                Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Arrears</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Arrear&nbsp;Amount</td>		<td class="cs1B149751" colspan="8" style="width:40px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="5" style="width:39px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Good&nbsp;Standing</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;Taken</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts1"] + '</td>		<td class="cs4F9A66AC" colspan="21" style="width:121px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="13" style="width:148px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Judgements</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Judgement&nbsp;Amount</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Judgement</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:18px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Bounced&nbsp;Cheque</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="csCA5E5C51" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="21" style="width:122px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="13" style="width:149px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Utilities</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Utilities</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Utility</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
            }
        }

        /*
        //console.log(ConsumerCreditAgreementS.length);
        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];

            Holder = Holder + '	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Monthly&nbsp;Installments</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalMonthlyInstalment1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Outstanding&nbsp;Debt</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalOutstandingdebt1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Arrears</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccountarrear1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Arrear&nbsp;Amount</td>		<td class="cs1B149751" colspan="8" style="width:40px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="5" style="width:39px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["Amountarrear1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;in&nbsp;Good&nbsp;Standing</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalaccountinGodcondition1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Accounts&nbsp;Taken</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalAccounts1"] + '</td>		<td class="cs4F9A66AC" colspan="21" style="width:121px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="13" style="width:148px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Judgements</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofJudgement1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Judgement&nbsp;Amount</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalJudgementAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Judgement</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastJudgementDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:18px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:13px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:13px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:21px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["TotalNumberofDishonoured1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:16px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Dishonoured&nbsp;Cheques</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount"] + '</td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["TotalDishonouredAmount1"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:20px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:15px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Bounced&nbsp;Cheque</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate"] + '</td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["LastBouncedChequesDate1"] + '</td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:15px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="csCA5E5C51" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="21" style="width:122px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs1B149751" colspan="13" style="width:149px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Utilities</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Total&nbsp;Amount&nbsp;of&nbsp;Utilities</td>		<td class="csC0623B71" colspan="13" style="width:87px;height:14px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix"  style="vertical-align:top;">		<td style="height:19px;"></td>		<td class="cs22E3E2B2" colspan="36" style="width:362px;height:14px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Last&nbsp;Utility</td>		<td class="cs4F9A66AC" colspan="8" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4F9A66AC" colspan="5" style="width:39px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="21" style="width:122px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="csEB7977EA" colspan="13" style="width:149px;height:14px;text-align:center;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
        }
        */

        //console.log("Summary: " + Holder);
        $('#creditAccountSummary').replaceWith(Holder);
    }

}

function rConsumerAccRating(data) {
    //console.log("Account rating called");
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";
        //   data
        //console.log(ConsumerCreditAgreementS.length);
        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];

            Holder = Holder + '	<tr class="tableFix" style="vertical-align:top;"><td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Home&nbsp;Loans/Building/Mortgage&nbsp;Facilities</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfHomeLoanAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfHomeLoanAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Auto&nbsp;Loans/Facilities</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfAutoLoanccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfAutoLoanAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Study(Student)&nbsp;Loans/Facilities</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfStudyLoanAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfStudyLoanAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Personal&nbsp;Loans/Facilities</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfPersonalLoanAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfPersonalLoanAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:16px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Credit&nbsp;Cards</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["NoOfCreditCardAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:16px;text-align:center;vertical-align:middle;">' + thisItem["NoOfCreditCardAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td></tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Retail&nbsp;Credit&nbsp;Facilities</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfRetailAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfRetailAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Joint&nbsp;Loans/Facilities</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfJointLoanAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfJointLoanAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Telecom&nbsp;Facilities</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfTelecomAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfTelecomAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr class="tableFix" style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs22E3E2B2" colspan="34" style="width:360px;height:15px;text-align:left;vertical-align:middle;">Total&nbsp;Number&nbsp;of&nbsp;Overdraft/Other&nbsp;Loans</td>		<td class="csE0A5B7D7" colspan="26" style="width:181px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfOtherAccountsGood"] + '</td>		<td class="cs9D5CC85F" colspan="20" style="width:182px;height:15px;text-align:center;vertical-align:middle;">' + thisItem["NoOfOtherAccountsBad"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
        }

        $('#consumerAccRating').replaceWith(Holder);
    }

}


function rConsumerGurDetailsTop(data) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }

    //console.log("data length : " + data.length + " : data : " + data);
    console.log("$('#consumerGurDetails').length " + $('#consumerGurDetails').length + " $('#consumerGurDetails') " + $('#consumerGurDetails').value)
    if (data != "" && data.length > 0) {
        //console.log("reasons");
        var Holder = "";

        //console.log(ConsumerCreditAgreementS.length);
        //console.log(rConsumerGurDetailsTop.length);
        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];


            var layoutData = gurDetailedTopLayout(thisItem);
            Holder = Holder + layoutData;

        }

        //console.log("table " + Holder);
        $('#consumerGurDetails').replaceWith(Holder);
    }
    else if (data == "" && $('#consumerGurDetails').length > 0) {
        data = {
            GuarantorFirstName: "",
            GuarantorOtherName: "",
            GuarantorNationalIDNo: "",
            GuarantorPENCOMIDNo: "",
            GuarantorDriverLicenceNo: "",
            GuarantorPassport: "",
            GuarantorDateOfBirth: "",
            GuarantorHomeTelephone: "",
            GuarantorworkTelephone: "",
            GuarantorMobileTelephone: "",
        };
        var layoutData = gurDetailedTopLayout(data);
        Holder = Holder + layoutData;

        $('#consumerGurDetails').replaceWith(Holder);
    }

}

function gurDetailedTopLayout(thisItem) {
    return '<tr style="vertical-align:top;"><td style="height:29px;"></td><td></td><td></td><td class="cs77B7E34" colspan="24" style="width:264px;height:24px;text-align:left;vertical-align:middle;">Latest&nbsp;Guarantor&nbsp;Details</td><td class="csB2A4594E" colspan="56" style="width:468px;height:24px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr  style="vertical-align:top;"><td style="height:19px;"></td><td></td><td></td><td class="csB2812B5" colspan="80" style="width:741px;height:15px;text-align:left;vertical-align:middle;">This&nbsp;section&nbsp;includes&nbsp;the&nbsp;details&nbsp;of&nbsp;the&nbsp;latest&nbsp;Guarantor&nbsp;used&nbsp;on&nbsp;Credit/Loan&nbsp;application.</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr  style="vertical-align:top;"><td style="height:7px;"></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr><tr  style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="cs6C26960F" colspan="10" style="width:155px;height:15px;text-align:left;vertical-align:middle;">Surname</td>		<td class="cs585E2EEA" colspan="26" style="width:208px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorFirstName"] + '</td><td class="cs1FF1C6CE" colspan="21" style="width:157px;height:15px;text-align:left;vertical-align:middle;">Other&nbsp;Names</td>		<td class="cs585E2EEA" colspan="23" style="width:208px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorOtherName"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>             <tr  style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs3EA392EE" colspan="10" style="width:155px;height:15px;text-align:left;vertical-align:middle;">National&nbsp;ID&nbsp;Number</td>		<td class="cs4518298A" colspan="26" style="width:209px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorNationalIDNo"] + '</td>		<td class="cs3EA392EE" colspan="21" style="width:156px;height:15px;text-align:left;vertical-align:middle;">PENCOM&nbsp;ID</td>		<td class="cs4518298A" colspan="23" style="width:209px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorPENCOMIDNo"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>    <tr   style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs3EA392EE" colspan="10" style="width:155px;height:15px;text-align:left;vertical-align:middle;">Driver\'s&nbsp;License&nbsp;Number</td>		<td class="cs4518298A" colspan="26" style="width:209px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorDriverLicenceNo"] + '</td>		<td class="cs3EA392EE" colspan="21" style="width:156px;height:15px;text-align:left;vertical-align:middle;">Passport&nbsp;Number</td>		<td class="cs4518298A" colspan="23" style="width:209px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorPassport"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr  style="vertical-align:top;">		<td style="height:21px;"></td>		<td></td>		<td></td>		<td class="cs3EA392EE" colspan="10" style="width:155px;height:16px;text-align:left;vertical-align:middle;">Other&nbsp;ID&nbsp;Number</td>		<td class="cs4518298A" colspan="26" style="width:209px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorNationalIDNo"] + '</td>		<td class="cs3EA392EE" colspan="21" style="width:156px;height:16px;text-align:left;vertical-align:middle;">Date&nbsp;of&nbsp;Birth</td>		<td class="cs4518298A" colspan="23" style="width:209px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorDateOfBirth"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr  style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs3EA392EE" colspan="10" style="width:155px;height:15px;text-align:left;vertical-align:middle;">Home&nbsp;Telephone</td>		<td class="cs4518298A" colspan="26" style="width:209px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorHomeTelephone"] + '</td>		<td class="cs3EA392EE" colspan="21" style="width:156px;height:15px;text-align:left;vertical-align:middle;">Work&nbsp;Telephone</td>		<td class="cs4518298A" colspan="23" style="width:209px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorworkTelephone"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>	<tr  style="vertical-align:top;">		<td style="height:20px;"></td>		<td></td>		<td></td>		<td class="cs3EA392EE" colspan="10" style="width:155px;height:15px;text-align:left;vertical-align:middle;">Mobile&nbsp;Number</td>		<td class="cs4518298A" colspan="26" style="width:209px;height:15px;text-align:left;vertical-align:middle;">' + thisItem["GuarantorMobileTelephone"] + '</td>		<td class="cs3EA392EE" colspan="21" style="width:156px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td class="cs4518298A" colspan="23" style="width:209px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';

}

function rConsumerEmHistory(data) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";

        //console.log(ConsumerCreditAgreementS.length);
        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];

            Holder = Holder + '	<tr style="vertical-align:top;">		<td style="height:19px;"></td>		<td></td>		<td></td>		<td class="csC7660F54" colspan="10" style="width:156px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["UpDateDate"] + '</td>		<td class="csC7660F54" colspan="40" style="width:333px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["EmployerDetail"] + '</td>		<td class="cs4518298A" colspan="30" style="width:246px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["Occupation"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
        }

        // console.log("table " + Holder);
        $('#consumerEmHistory').replaceWith(Holder);
    }

}

function rConsumerTelHistory(data) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";

        //console.log(ConsumerCreditAgreementS.length);
        for (var i = 0; i < data.length; i++) {
            var thisItem = data[i];

            Holder = Holder + '<tr style="vertical-align:top;">		<td style="height:19px;"></td>		<td></td>		<td></td>		<td class="csC7660F54" colspan="6" style="width:120px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["HomeNoUpdatedonDate"] + '</td>		<td class="csC7660F54" colspan="13" style="width:119px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["HomeTelephoneNumber"] + '</td>		<td class="csC7660F54" colspan="17" style="width:120px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["WorkNoUpdatedonDate"] + '</td>		<td class="csC7660F54" colspan="14" style="width:120px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["WorkTelephoneNumber"] + '</td>		<td class="csC7660F54" colspan="22" style="width:120px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["MobileNoUpdatedonDate"] + '</td>		<td class="cs4518298A" colspan="8" style="width:121px;height:14px;text-align:center;vertical-align:middle;">' + thisItem["MobileTelephoneNumber"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
        }

        // console.log("table " + Holder);
        $('#consumerTelHistory').replaceWith(Holder);
    }

}
function checkUndefined(data) {
    if (typeof (data) == "undefined") {
        return "";
    }
    return data;
}
//
function rAdditionContactHistory(data, reportType) {
    console.log("Started");
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";
        //if (data[0]["CommercialAddressType"]) {
        for (var i = 0; i < data.length; i++) {
            console.log("In");
            var thisItem = data[i];

            Holder = Holder + '<tr style="vertical-align:top;">		<td style="height:12px;"></td>		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 	</tr><tr style="vertical-align:top;"> 		<td style="height:21px;"></td> 		<td class="cs6C26960F" colspan="14" style="width:184px;height:15px;text-align:left;vertical-align:middle;">Telephone&nbsp;Number&nbsp;3</td> 		<td class="cs4518298A" colspan="20" style="width:185px;height:16px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["Telephone3"]) + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="cs6C26960F" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;">Bureau&nbsp;Update&nbsp;Date</td> 		<td class="cs585E2EEA" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["UpdatedOn"]) + '</td> 		<td></td> 		<td></td> 		<td></td> 	</tr><tr style="vertical-align:top;"> 		<td style="height:20px;"></td> 		<td class="cs3EA392EE" colspan="14" style="width:184px;height:15px;text-align:left;vertical-align:middle;">Telephone&nbsp;Number&nbsp;4</td> 		<td class="cs4518298A" colspan="20" style="width:185px;height:15px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["Telephone4"]) + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="cs3EA392EE" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="csC7660F54" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td></td> 		<td></td> 		<td></td> 	</tr><tr style="vertical-align:top;"> 		<td style="height:20px;"></td> 		<td class="cs3EA392EE" colspan="14" style="width:184px;height:15px;text-align:left;vertical-align:middle;">Office&nbsp;Fax&nbsp;2</td> 		<td class="cs4518298A" colspan="20" style="width:185px;height:15px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["Fax2"]) + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="cs3EA392EE" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="csC7660F54" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td></td> 		<td></td> 		<td></td> 	</tr><tr style="vertical-align:top;"> 		<td style="height:21px;"></td> 		<td class="cs3EA392EE" colspan="14" style="width:184px;height:16px;text-align:left;vertical-align:middle;">Previous&nbsp;Business&nbsp;Name</td> 		<td class="cs4518298A" colspan="20" style="width:185px;height:16px;text-align:left;vertical-align:middle;">' + thisItem["PreviousBusinessName"] + '<!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="cs3EA392EE" colspan="25" style="width:184px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="csC7660F54" colspan="25" style="width:184px;height:16px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td></td> 		<td></td> 		<td></td> 	</tr><tr style="vertical-align:top;"> 		<td style="height:20px;"></td> 		<td class="cs3EA392EE" colspan="14" style="width:184px;height:15px;text-align:left;vertical-align:middle;">E-Mail&nbsp;Address&nbsp;2</td> 		<td class="cs4518298A" colspan="20" style="width:185px;height:15px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["CommercialEmail2"]) + '<div class="cs761F1CA4"></div><![endif]--></td> 		<td class="cs3EA392EE" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="csC7660F54" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td></td> 		<td></td> 		<td></td> 	</tr><tr style="vertical-align:top;"> 		<td style="height:20px;"></td> 		<td class="cs3EA392EE" colspan="14" style="width:184px;height:15px;text-align:left;vertical-align:middle;">E-Mail&nbsp;Address&nbsp;3</td> 		<td class="cs4518298A" colspan="20" style="width:185px;height:15px;text-align:left;vertical-align:middle;">' + checkUndefined(thisItem["CommercialEmail3"]) + '<div class="cs761F1CA4"></div><![endif]--></td> 		<td class="cs3EA392EE" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td class="csC7660F54" colspan="25" style="width:184px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td> 		<td></td> 		<td></td> 		<td></td> 	</tr><tr style="vertical-align:top;"> 		<td style="height:10px;"></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 		<td></td> 	</tr>';
            //}
        }

        if (nullReportType == "Commercial Detailed Credit" || nullReportType == "47") {
            //		$('#CommercialAddHistory').replaceWith(Holder);
        }
        else {
            //	$('#consumerAddHistory').replaceWith(Holder);
        }
        $('#additionalContactHistory').replaceWith(Holder);
        // console.log("table " + Holder);


    }

}

function rConsumerAddHistory(data, reportType) {
    if (typeof (data.length) == "undefined") {
        data = dataToArray(data);
    }
    if (data != "" && data.length > 0) {
        var Holder = "";
        if (data[0]["CommercialAddressType"]) {
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                Holder = Holder + '	<tr style="vertical-align:top;">		<td style="height:31px;"></td>		<td></td>		<td></td>		<td class="csC7660F54" colspan="6" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["UpDateOnDate"] + '</td>		<td class="csC7660F54" colspan="13" style="width:119px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["CommercialAddressType"] + '</td>		<td class="csC7660F54" colspan="17" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["CommercialAddress1"] + '</td>		<td class="csC7660F54" colspan="14" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["CommercialAddress2"] + '</td>		<td class="csC7660F54" colspan="22" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["CommercialAddress3"] + '</td>		<td class="cs4518298A" colspan="8" style="width:121px;height:26px;text-align:center;vertical-align:middle;">' + ((typeof (thisItem["CommercialAddress4"]) == "object") ? '' : thisItem["CommercialAddress4"]) + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
            }
        }
        else {
            //console.log(ConsumerCreditAgreementS.length);
            for (var i = 0; i < data.length; i++) {
                var thisItem = data[i];

                Holder = Holder + '	<tr style="vertical-align:top;">		<td style="height:31px;"></td>		<td></td>		<td></td>		<td class="csC7660F54" colspan="6" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["UpDateDate"] + '</td>		<td class="csC7660F54" colspan="13" style="width:119px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["AddressTypeInd"] + '</td>		<td class="csC7660F54" colspan="17" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["Address1"] + '</td>		<td class="csC7660F54" colspan="14" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["Address2"] + '</td>		<td class="csC7660F54" colspan="22" style="width:120px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["Address3"] + '</td>		<td class="cs4518298A" colspan="8" style="width:121px;height:26px;text-align:center;vertical-align:middle;">' + thisItem["Address4"] + '</td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>		<td></td>	</tr>';
            }
        }
        if (nullReportType == "Commercial Detailed Credit" || nullReportType == "47") {
            $('#CommercialAddHistory').replaceWith(Holder);
        }
        else {
            $('#consumerAddHistory').replaceWith(Holder);
        }
        // console.log("table " + Holder);


    }

}

function rxscoreUpperReport(data, reportType) {

    //var thisItem = "";

    if (reportType == "X-SCore Consumer Detailed Credit" || reportType == "50" || reportType == "X-Score Consumer Prime" || reportType == "70") {

        // for (var thisDataItem in data) {
        {
            //for (var i = 0; i < data.length; i++) {
            //var thisDataItem = data[i];
            thisDataItem = data;
            var lowRiskDesimg = "&nbsp;";
            var highRiskDesimg = "&nbsp;";
            var fairRiskDesimg = "&nbsp;";
            var mediumRiskDesimg = "&nbsp;";

            var riskDescription = thisDataItem["Description"];

            //riskDescription = "HIGH RISK";
            if (riskDescription == "LOW RISK") {
                lowRiskDesimg = '<div style="overflow:hidden;height:22px;"><img alt="" src="assets/images/home.aspx_x-green.png" style="height:22px;"></div>';
            }
            else if (riskDescription == "HIGH RISK") {
                highRiskDesimg = '<div style="overflow:hidden;height:22px;"><img alt="" src="assets/images/home.aspx_HighRisk.png" style="height:22px;"></div>';
            }
            else if (riskDescription == "FAIR RISK") {
                fairRiskDesimg = '<div style="overflow:hidden;height:22px;"><img alt="" src="assets/images/home.aspx_fairRisk.png" style="height:22px;"></div>';
            }
            else if (riskDescription == "MEDIUM RISK") {
                mediumRiskDesimg = '<div style="overflow:hidden;height:22px;"><img alt="" src="assets/images/home.aspx_MediumRisk.png" style="height:22px;"></div>';
            }


            thisItem = '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:29px; display:none;"></td>';
            thisItem = thisItem + '<td style="display:none;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs77B7E34" colspan="30" style="width:267px;height:24px;text-align:left;vertical-align:middle;">FirstCentral&nbsp;Consumer&nbsp;Score</td>';
            thisItem = thisItem + '<td class="csB2A4594E" colspan="35" style="width:233px;height:24px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td class="csE5C0112C" colspan="34" style="width:236px;height:24px;text-align:center;vertical-align:middle;">Consumer&nbsp;Image</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';



            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:19px; display:none;"></td>';
            thisItem = thisItem + '<td style="display:none;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="csB2812B5" colspan="50" style="width:371px;height:15px;text-align:left;vertical-align:middle;">This&nbsp;section&nbsp;contains&nbsp;the&nbsp;Customer&#x27;s&nbsp;FirstCentral&nbsp;Consumer&nbsp;Score.</td>';
            thisItem = thisItem + '<td class="csC2431606" colspan="50" style="width:375px;height:15px;text-align:left;vertical-align:middle;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';





            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:5px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';





            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:3px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs312477DB" colspan="23" rowspan="2" style="width:155px;height:22px;text-align:left;vertical-align:top;">Score&nbsp;Summary&nbsp;Breakdown</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:19px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="csC2DF9DD1" colspan="13" rowspan="17" style="width:138px;height:132px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';







            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:10px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs5B17C6DC" colspan="41" rowspan="3" style="width:267px;height:18px;text-align:left;vertical-align:top;">*&nbsp;The&nbsp;below&nbsp;Breakdown&nbsp;is&nbsp;the&nbsp;Score&nbsp;for&nbsp;each&nbsp;Category&nbsp;as&nbsp;Respresented</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';






            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:4px;"></td>';
            thisItem = thisItem + '<td class="csB529302C" colspan="6" rowspan="4" style="width:61px;height:25px;text-align:center;vertical-align:middle;">' + highRiskDesimg + '</td>';
            thisItem = thisItem + '<td class="csB529302C" colspan="9" rowspan="4" style="width:76px;height:25px;text-align:center;vertical-align:middle;">' + fairRiskDesimg + '</td>';
            thisItem = thisItem + '<td class="csB529302C" colspan="12" rowspan="4" style="width:64px;height:25px;text-align:center;vertical-align:middle;">' + mediumRiskDesimg + '</td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="3" style="width:29px;height:4px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="4" style="width:22px;height:4px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="4" style="width:25px;height:4px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';







            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:4px;"></td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="3" rowspan="2" style="width:29px;height:22px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td class="csB1AD5BFC" colspan="4" rowspan="2" style="width:22px;height:22px;text-align:left;vertical-align:top;">';
            thisItem = thisItem + lowRiskDesimg;
            thisItem = thisItem + '</td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="4" rowspan="2" style="width:25px;height:22px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';






            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:18px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="csAD21476E" colspan="15" rowspan="3" style="width:100px;height:22px;text-align:left;vertical-align:top;">Repayment&nbsp;History:</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs87FB26DC" colspan="6" rowspan="3" style="width:42px;height:22px;text-align:left;vertical-align:top;">' + thisDataItem["RepaymentHistoryScore"] + '</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="csAD21476E" colspan="14" rowspan="3" style="width:103px;height:22px;text-align:left;vertical-align:top;">Length&nbsp;of&nbsp;Credit&nbsp;History:</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs87FB26DC" colspan="6" rowspan="3" style="width:42px;height:22px;text-align:left;vertical-align:top;">' + thisDataItem["LengthOfCreditHistoryScore"] + '</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';



            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:3px;"></td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="3" style="width:29px;height:3px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="4" style="width:22px;height:3px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td class="csAA33C69B" colspan="4" style="width:25px;height:3px;"><!--[if lte IE 7]><div class="cs761F1CA4"></div><![endif]--></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';



            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:1px;"></td>';
            thisItem = thisItem + '<td class="csB1EC8895" colspan="7" rowspan="5" style="width:55px;height:19px;text-align:center;vertical-align:middle;">HIGH&nbsp;RISK</td>';
            thisItem = thisItem + '<td class="cs4335BCA" colspan="7" rowspan="5" style="width:73px;height:19px;text-align:center;vertical-align:middle;">FAIR&nbsp;RISK</td>';
            thisItem = thisItem + '<td class="csC791ED8A" colspan="12" rowspan="5" style="width:61px;height:19px;text-align:center;vertical-align:middle;">MEDIUM&nbsp;RISK</td>';
            thisItem = thisItem + '<td class="cs9AFBD70A" colspan="11" rowspan="5" style="width:69px;height:19px;text-align:center;vertical-align:middle;">LOW&nbsp;RISK</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';


            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:2px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:22px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="csAD21476E" colspan="15" style="width:100px;height:22px;text-align:left;vertical-align:top;">Total&nbsp;Amount&nbsp;Owed:</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs87FB26DC" colspan="7" style="width:42px;height:22px;text-align:left;vertical-align:top;">' + thisDataItem["TotalAmountOwedScore"] + '</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="csAD21476E" colspan="14" style="width:103px;height:22px;text-align:left;vertical-align:top;">Number&nbsp;of&nbsp;Credits:</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs87FB26DC" colspan="6" style="width:42px;height:22px;text-align:left;vertical-align:top;">' + thisDataItem["NoOfAcctScore"] + '</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';



            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:2px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:2px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="csAD21476E" colspan="15" rowspan="3" style="width:100px;height:22px;text-align:left;vertical-align:top;">Types&nbsp;of&nbsp;Credit(s)&nbsp;in&nbsp;Use:</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs87FB26DC" colspan="7" rowspan="3" style="width:42px;height:22px;text-align:left;vertical-align:top;">' + thisDataItem["TypesOfCreditScore"] + '</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:1px;"></td>';
            thisItem = thisItem + '<td class="csF5B941E0" colspan="6" rowspan="3" style="width:61px;height:22px;text-align:center;vertical-align:top;">300-629</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs3215B0B8" colspan="7" rowspan="3" style="width:75px;height:22px;text-align:center;vertical-align:top;">630-689</td>';
            thisItem = thisItem + '<td class="csF3CAA6EB" colspan="8" rowspan="3" style="width:64px;height:22px;text-align:center;vertical-align:top;">690-719</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:19px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs5BF2D7DC" colspan="13" rowspan="3" style="width:71px;height:22px;text-align:center;vertical-align:top;">720&nbsp;and&nbsp;Above</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:2px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:1px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';



            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:20px;"></td>';
            thisItem = thisItem + '<td class="cs7A8AF0C6" colspan="11" style="width:116px;height:16px;text-align:center;vertical-align:middle;">SCORE&nbsp;DATE</td>';
            thisItem = thisItem + '<td class="cs3CE05169" colspan="18" style="width:115px;height:16px;text-align:center;vertical-align:middle;">SCORE</td>';
            thisItem = thisItem + '<td class="cs3CE05169" colspan="20" style="width:127px;height:16px;text-align:center;vertical-align:middle;">CREDIT&nbsp;SCORE&nbsp;CLASS</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';


            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:4px;"></td>';
            thisItem = thisItem + '<td class="cs6F133167" colspan="11" rowspan="3" style="width:115px;height:15px;text-align:center;vertical-align:middle;">' + thisDataItem["ScoreDate"] + '</td>';
            thisItem = thisItem + '<td class="cs6F133167" colspan="18" rowspan="3" style="width:115px;height:15px;text-align:center;vertical-align:middle;">' + thisDataItem["TotalConsumerScore"] + '</td>';
            thisItem = thisItem + '<td class="cs95510F7F" colspan="20" rowspan="3" style="width:126px;height:15px;text-align:center;vertical-align:middle;">' + thisDataItem["Description"] + '</td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';

            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:1px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';


            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:1px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';

            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:15px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td class="cs3CE2B4EE" colspan="9" rowspan="2" style="width:108px;height:22px;text-align:left;vertical-align:top;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';




            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:7px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';
            thisItem = thisItem + '<tr style="vertical-align:top;">';
            thisItem = thisItem + '<td style="height:4px;"></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '<td></td>';
            thisItem = thisItem + '</tr>';

        }
        $("#xscoreUpperReport").html(thisItem);
        $("#xscoreUpperReportWrapper").show();
    }


}

//end of report
function dataToArray(dData) {
    return [dData];
}

//
if (typeof (reportMode) != "undefined") {
}
else {
}

$(document).ready(function () {

    if (typeof (reportMode) != "undefined") {

        var dataToMask = "";
        if (typeof (reportAdditionalData) != "undefined") {

            dataToMask = reportAdditionalData;
            //  $("body").html("masking mode");
        }

        if (typeof (receivedReportData) != "undefined") {

            if (typeof reporthandler == 'function') {
                reporthandler(receivedReportData, dataToMask);
            }

            // document.getElementById("report-container").innerHTML = JSON.stringify(receivedReportData);
        }
    }
    else {
        // $('#report-container').html("Hello");
    }
});


//start 2
//			 completeMerge  data-id
//
$("body").on("click", "#report-paging .paging-next-prev", function () {
    var action = $(this).attr("data-type");
    if (action == "next") {
        action = 0;
        var startPoint = $(".report-paging").last().attr("data-id");
    }
    else if (action == "previous") {
        action = 1;
        var startPoint = $(".report-paging").first().attr("data-id");
    }
    var pagingSummary = $("#report-paging .total-pages");
    var nullTotalCount = pagingSummary.html();
    var flyKeyType = pagingSummary.attr("data-key_type");
    var flyEnquiryId = pagingSummary.attr("data-enquiry_id");
    var searchRecordCount = pagingSummary.attr("data-record_count");



    startPoint = parseInt(startPoint);
    nullTotalCount = parseInt(nullTotalCount);
    flyEnquiryId = parseInt(flyEnquiryId);


    // console.log("start: " + startPoint + ", Total: " + nullTotalCount + ", type: "+flyKeyType+ ", Id: "+flyEnquiryId + ", action: "+action);
    var newPaging = reportPagingHandler(startPoint, nullTotalCount, flyKeyType, flyEnquiryId, action);
    if (newPaging != "") {
        $("#report-paging").html("<div class='paging-summary'>Page</div><div class='current-page paging-summary'>1</div><div class='paging-summary'>of</div><div class='total-pages paging-summary' data-key_type='" + flyKeyType + "' data-enquiry_id='" + flyEnquiryId + "' data-record_count='" + searchRecordCount + "'>" + nullTotalCount + "</div><div class='total-items paging-summary'> (" + searchRecordCount + " items)</div><div class='paging-summary paging-next-prev' data-type='previous'><<</div>" + newPaging + "<div class='paging-summary paging-next-prev' data-type='next'>>></div>");
    }

});


function reportPagingHandler(startPoint, nullTotalCount, flyKeyType, flyEnquiryId, pagingType) {
    var newPaging = "";
    var count = 0;

    if (pagingType == "0") {
        for (var j = startPoint; j < nullTotalCount && count < 10; j++) {
            var isActive = startBracket = endBracket = "";
            if (j == startPoint) {
                isActive = "active"
                startBracket = "[";
                endBracket = "]";
            }

            newPaging += "<div class='report-paging " + isActive + "' data-key_type='" + flyKeyType + "' data-id='" + (j + 1) + "' data-enquiryid='" + flyEnquiryId + "'>" + startBracket + +(j + 1) + endBracket + "</div>";
            count++;
        }
    }
    else if (pagingType == 1) {
        //do go back
        startPoint--;
        for (var j = (startPoint - 10); j < nullTotalCount && count < 10 && j > -1; j++) {
            var isActive = startBracket = endBracket = "";
            if (j == startPoint) {
                isActive = "active"
                startBracket = "[";
                endBracket = "]";
            }

            newPaging += "<div class='report-paging " + isActive + "' data-key_type='" + flyKeyType + "' data-id='" + (j + 1) + "' data-enquiryid='" + flyEnquiryId + "'>" + startBracket + +(j + 1) + endBracket + "</div>";
            count++;
        }
    }
    return newPaging;
}

$("body").on("click", '.mergedList', function () {
    var dataAttr = $(this).data();

    var itemKey = $(this).attr("data-key");
    if ($(this).is(':checked')) {
        retainMergedList["@" + itemKey] = JSON.stringify(dataAttr);
    }
    else {
        retainMergedList["@" + itemKey] = "";
    }

});

function clearMergeList() {
    retainMergedList = {};
}
downloadRequests();
function downloadRequests() {

    $("#recentDownloadRequests").html("<tr><td colspan='6' style='text-align: center;'><img src='assets/images/loader.gif' /></td></tr>");

    var postData = {
        type: "downloadRequests",
        downloadRequest: 1
    };

    $.ajax({
        async: true,
        traditional: true,
        type: "POST",
        url: "search.aspx",
        data: postData,
        //contentType: "application/json; charset=utf-8",
        // dataType: "json",
        success: function (data) {
            //start mg
            data = JSON.parse(data);
            if (data["status"] && data["status"] == "0") {
                $("#recentDownloadRequests").html("");
                $("#recentDownloadRequests").html('<tr class="table-info"><td colspan="7"><div class="alert alert-warning">No recent download requests</div></td></tr>');
            }
            else if (data.length > 0) {
                //[{"reportName":"detailed-report","reportType":"pdf","reportIdentifier":"VUEH8OG6U9JLRAKE2D8HMXAAML9OTJEHDWWKJMK9SO431B7PDMUDUTO8TE4XO2ML4CI5NA5Q29Y83HIL","reportStatus":"pending","requestDate":"1/24/2022 11:43:05 AM"},{"reportName":"detailed-report","reportType":"pdf","reportIdentifier":"VUEH8OG6U9JLRAKE2D8HMXAAML9OTJEHDWWKJMK9SO431B7PDMUDUTO8TE4XO2ML4CI5NA5Q29Y83HIL","reportStatus":"pending","requestDate":"1/1/1900 12:00:06 AM"}]
                $("#recentDownloadRequests").html("");
                var rowId = 0;
                for (var i = 0; i < data.length; i++) {
                    rowId++;
                    var thisDownload = data[i];

                    var thisReportName = thisDownload["reportName"];
                    var reportType = thisDownload["reportType"];
                    var reportIdentifier = thisDownload["reportIdentifier"];
                    var reportStatus = thisDownload["reportStatus"];
                    var requestDate = thisDownload["requestDate"];
                    var disableDownload = "disabled";

                    if (reportStatus == 'completed') {
                        disableDownload = "";
                    }
                    $("#recentDownloadRequests").append('<tr class="table-info">' +
                        ' <th scope="row">' + rowId + '</th>' +
                        '<td>' + thisReportName + '</td>' +
                        '<td>' + reportType + '</td>' +
                        '<td>' + reportStatus + '</td>' +
                        ' <td>' + requestDate + '</td>' +
                        ' <td><a class="btn btn-dark" target="_blank" ' + disableDownload + ' href="?dl=' + reportIdentifier + '&type=' + reportType + '&name=' + encodeURI(thisReportName) + '">Download</a></td>' +
                        '<td>&nbsp;</td></tr>');
                }
            }

            //end mg
        }
    });


}

$("body").on("click", ".report-paging", function () {
    // $("#report-paging").find(".active").removeClass("active");
    var currentPage = $("#report-paging").find(".active");
    currentPage.html(currentPage.attr("data-id"));
    currentPage.removeClass("active");

    $(this).addClass("active");
    $(this).html("[" + $(this).attr("data-id") + "]");
    $("#report-paging").find(".current-page").html($(this).attr("data-id"));
    var receivedIndex = $(this).attr("data-id");
    var receivedEnquiryId = $(this).attr("data-enquiryid");
    var key_type = $(this).attr("data-key_type");

    var postData = {
        type: "paging",
        index: receivedIndex,
        enquiry_id: receivedEnquiryId,
        key_type: key_type
    };

    //   $.post("search.aspx", postData, function (result) {

    //       feedbackProcessor(result);
    //});

    $.ajax({
        async: true,
        traditional: true,
        type: "POST",
        url: "search.aspx",
        data: postData,
        //contentType: "application/json; charset=utf-8",
        // dataType: "json",
        success: function (result) {
            //start mg
            feedbackProcessor(result);
            //end mg
        }
    });


    //postRequest(postData);
});

function postRequest(postData) {


    $.ajax({
        async: true,
        traditional: true,
        type: "POST",
        url: "search.aspx",
        data: postData,
        //contentType: "application/json; charset=utf-8",
        // dataType: "json",
        success: function (data) {
            //start mg

            //alert("Back");

            //console.log(data);
            $('#report-container').hide();
            data = data.replace(/null/g, '""');
            data = JSON.parse(data);
            if (data["ReportData"]) {
                //	alert("Yes");
            }
            else {
                //	alert("No");
            }
            if (data["reauthenticate"] && data["reauthenticate"] == 1) {
                window.location.href = "Default.aspx?errror=Please+sign+in+to+continue";
            }
            else if (data["error"] && data["error"] == 1) {
                alert(data["message"]);
            }
            else {//if (data["success"] && data["success"] == 1)
                $('#reportLoading').hide();
                $('#report-container').show();
                $('#report-panel-tab').click();
                /*
                $([document.documentElement, document.body]).animate({
                    scrollTop: $("#report-container").offset().top
                }, 2000);
                */
                if (data["ReportData"]) {
                    var reportIdentity = "";
                    var reportOpenDate = "";
                    if (data["unique-id"]) {
                        reportIdentity = data["unique-id"];
                    }
                    if (data["reportOpenDate"]) {
                        reportOpenDate = data["reportOpenDate"];
                    }

                    // console.log("binding ConsumerFullCredit");
                    data = data["ReportData"];
                    if (reportIdentity != "") {
                        data["unique-id"] = reportIdentity;
                    }
                    if (reportOpenDate != "") {
                        data["reportOpenDate"] = reportOpenDate;
                    }

                }

                reporthandler(data);


            }

            //end mg
        }
    });

}

function processReport(keyIn, product, type, data_reference, data_sEnquiryId, rate, mergeList, data_sEnquiryEngId) {
    console.log("Processing");
    $("#report-panel-tab").click();
    $("document").ready(function () {

        var postData = {
            keyin: keyIn,
            product: product,
            type: type,
            mergeList: mergeList,
            sReference: data_reference,
            sEnID: data_sEnquiryId,
            sEnEngID: data_sEnquiryEngId,
            sRate: rate
        };
        postRequest(postData);

    });

}


//  end 2

function processNoHit(data) {
    var noHitInfo = "";
    var nullReportingName = "";
    if (data["Reports_Consumer_NoDataFound"]) {
        noHitInfo = data["Reports_Consumer_NoDataFound"];
    }
    else if (data["Reports_Commercial_NoDataFound"]) {
        noHitInfo = data["Reports_Commercial_NoDataFound"];
    }
    else if (data["Reports_Director_NoDataFound"]) {
        noHitInfo = data["Reports_Director_NoDataFound"];
    }
    if (noHitInfo != "") {
        var searchInput = noHitInfo["SearchInput"];
        var searchIdentity = noHitInfo["SearchIdentity"];
        var birthDate = noHitInfo["birthDate"];
        nullReportingName = searchInput;

        if (nullReportingName == null || nullReportingName == "") {
            nullReportingName = searchIdentity;
        }

        if (nullReportingName != "") {
            $(".exportReport").attr('data-report', nullReportingName);
        }

        $("#noHit_Name").html(searchInput);
        $("#noHit_IDNumber").html(searchIdentity);
        $("#noHit_DOB").html(birthDate);

    }
    $('[data-nosubject], [data-xscoreconsumerdetailedcredit],[data-consumerdetailedcredit], [data-consumerbasiccredit], [data-consumerbasictrace], [data-consumersnapcheck],  [data-commercialdetailedcredit], [data-commercialbasicdcredit], [data-directorbasiccredit], [data-directordetailedcredi], [data-xscoreconsumerprime]').removeClass("showC");
    $('[data-nosubject], [data-xscoreconsumerdetailedcredit],[data-consumerdetailedcredit], [data-consumerbasiccredit], [data-consumerbasictrace], [data-consumersnapcheck],  [data-commercialdetailedcredit], [data-commercialbasicdcredit], [data-directorbasiccredit], [data-directordetailedcredi], [data-xscoreconsumerprime]').addClass("hiddenC");

    $('[data-noHit="1"]').addClass("showC");
    $('[data-noHit="1"]').removeClass("hiddenC");
}