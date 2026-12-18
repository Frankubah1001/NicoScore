<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Reporting.aspx.cs"
    Inherits="Reporting" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <link type="text/css" rel="stylesheet" href="<%=dis_enquiryURL%>css/report.css" />
        <link type="text/css" rel="stylesheet"
            href="https://online.firstcentralcreditbureau.com/portalv3/assets/index-htSDZpXt.css" />


        <style>
            .print_report {
                width: 100px;
            }

            #report-nav {
                display: none;
            }

            #ReportASPxCallbackPanel_ReportViewer1_Div {
                width: 772px !important;
                max-width: 772px !important;
                margin: 0 auto;
            }

            #ReportASPxCallbackPanel_ReportViewer1_Div table {
                width: 772px !important;
                max-width: 772px !important;
            }

            table {
                table-layout: fixed !important;
            }

            .font-wh {
                color: #ffffff;
            }

            .noImage2 {
                display: none !important;
            }

            @media print {
                .print_report {
                    display: none;
                }

                .bg-gray-200 {
                    background-color: #fff !important;
                }

                @page {
                    size: A4;
                    margin: 0;
                }

                .sidenav,
                .navbar,
                #report-nav {
                    display: none !important;
                }

                .main-content {
                    margin-left: 0 !important;
                    max-height: unset !important;
                }

                html,
                body,
                detailed-report,
                .container-fluid.py-4,
                #report-container,
                #ReportASPxCallbackPanel_ReportViewer1_Div {
                    margin: 0 !important;
                    padding: 0 !important;
                }

                #noHitReportContainer {
                    margin: 0 !important;
                    padding: 10px !important;
                }
            }

            .print_report {
                position: fixed;
                bottom: 20px;
                right: 30px;
                z-index: 99;
                font-size: 18px;
                border: none;
                outline: none;
                background-color: red;
                color: white;
                cursor: pointer;
                padding: 15px;
                border-radius: 4px;
            }

            /* ====== No Hit Report Styles ====== */
            #noHitReportContainer {
                color: #333;
                margin: 0 auto;
                max-width: 900px;
                font-family: Arial, sans-serif;
                background: #fff;
                padding: 20px;
            }

            #noHitReportContainer .nhr-header {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                margin-bottom: 20px;
                padding-bottom: 10px;
                border-bottom: 2px solid #e0e0e0;
            }

            #noHitReportContainer .nhr-logo {
                display: block;
                margin-bottom: 10px;
            }

            #noHitReportContainer .nhr-logo img {
                width: 220px;
                height: auto;
            }

            #noHitReportContainer .nhr-title-area {
                text-align: right;
            }

            #noHitReportContainer .nhr-title-area h2 {
                font-size: 22px;
                color: #003366;
                margin: 0;
                font-weight: bold;
            }

            #noHitReportContainer .nhr-title-area .nhr-address {
                font-size: 11px;
                color: #555;
                margin-top: 5px;
                line-height: 1.6;
            }

            #noHitReportContainer .nhr-section {
                margin-bottom: 16px;
                margin-bottom: 16px;
                border-color: silver;
                border-style: inherit;
                border-width: thin;
            }

            #noHitReportContainer .nhr-section-header {
                padding: 6px 10px;
                border-bottom: 1px solid #ccc;
            }

            #noHitReportContainer .nhr-section-header h4 {
                margin: 0;
                font-size: 14px;
                color: #E67E22;
            }

            #noHitReportContainer .nhr-section-header p {
                margin: 2px 0 0 0;
                font-size: 11px;
                color: #E67E22;
                font-style: italic;
            }

            #noHitReportContainer .nhr-content-wrap {
                display: flex;
            }

            #noHitReportContainer .nhr-data-table {
                flex: 1;
            }

            #noHitReportContainer .nhr-data-table table {
                width: 100%;
                border-collapse: collapse;
                font-size: 12px;
            }

            #noHitReportContainer .nhr-data-table table tr td {
                padding: 6px 10px;
                border-bottom: 1px solid #eee;
                vertical-align: top;
            }

            #noHitReportContainer .nhr-data-table table tr td:first-child {
                background: #f5f5f5;
                width: 200px;
                font-weight: 600;
                color: #333;
            }

            #noHitReportContainer .nhr-data-table table tr td:last-child {
                background: #fff;
                color: #555;
            }

            #noHitReportContainer .nhr-image-box {
                width: 160px;
                border-left: 1px solid #ccc;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: flex-start;
                padding: 10px;
            }

            #noHitReportContainer .nhr-image-box span {
                font-size: 11px;
                color: #999;
                margin-top: 8px;
            }

            #noHitReportContainer .nhr-image-placeholder {
                width: 120px;
                height: 140px;
                border: 1px solid #ccc;
                background: #f9f9f9;
            }

            #noHitReportContainer .nhr-disclaimer {
                font-size: 10px;
                color: #555;
                margin-top: 20px;
                border-top: 1px solid #ddd;
                padding-top: 10px;
            }

            #noHitReportContainer .nhr-disclaimer strong {
                display: block;
                margin-bottom: 4px;
            }
        </style>
    </asp:Content>
    <asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" runat="Server">
        <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
            <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
            <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Generate Report</li>
        </ol>
    </asp:Content>
    <asp:Content ID="Content3" ContentPlaceHolderID="body" Runat="Server">
        <asp:Panel ID="pnl_Report" runat="server">
            <div class="loader">
                <div class="loading" style="margin-left: 335px;"></div>
            </div>
            <div id="holder_portal_report" style="display: none;"></div>
        </asp:Panel>
        <input type="hidden" value="" id="hiddenFilter" runat="server" />
        <div class="row mb-4" runat="server" id="generateCard">
            <div class="col-lg-8 col-md-6 mb-md-0 mb-4" style="margin: 0 auto;">
                <div class="card" style="background-color: #fff; text-align: center;">
                    <div class="card-body px-0 pb-2">
                        <h3>Generate Report</h3>
                        <p>Click the button below to instantly generate an up to date report.</p>
                        <asp:Button ID="btnGenerate" CssClass="btn btn-success" runat="server" Text="Generate Report"
                            OnClick="btnGenerate_Click" />
                    </div>
                </div>
            </div>
        </div>

        <button class="btn btn-success print_report" style="display:none;"
            onclick="window.print();return false;">Print</button>

        <%-- No Hit Report Template --%>
            <div id="noHitReportContainer" style="display:none;">
                <div class="nhr-header">
                    <div class="nhr-logo">
                        <img src="images/home.aspx.png" alt="FirstCentral Logo" />
                    </div>
                    <div class="nhr-title-area">
                        <h2>Detailed Credit Profile Report</h2>
                        <div class="nhr-address">
                            No 37/37A Raymond Njoku Street, Ikoyi, Lagos, Nigeria<br />
                            Tel No:+234 (1) 453 4908, +234 (909) 114 1981<br />
                            website: www.firstcentralcreditbureau.com<br />
                            Email : info@firstcentralcreditbureau.com
                        </div>
                    </div>
                </div>
                <div class="nhr-section">
                    <div class="nhr-section-header">
                        <h4>Enquiry Input Details</h4>
                        <p>This section includes the user&#39;s search input details and matching rate.</p>
                    </div>
                    <div class="nhr-content-wrap">
                        <div class="nhr-data-table">
                            <table>
                                <tr>
                                    <td>Enquiry Date</td>
                                    <td id="nhr_enquiryDate"></td>
                                </tr>
                                <tr>
                                    <td>Enquiry Type</td>
                                    <td id="nhr_enquiryType"></td>
                                </tr>
                                <tr>
                                    <td>Subscriber Name</td>
                                    <td id="nhr_subscriberName"></td>
                                </tr>
                                <tr>
                                    <td>Subscriber User Name</td>
                                    <td id="nhr_subscriberUserName"></td>
                                </tr>
                                <tr>
                                    <td>Enquiry Input</td>
                                    <td id="nhr_enquiryInput"></td>
                                </tr>
                                <tr>
                                    <td>Enquiry Reason</td>
                                    <td id="nhr_enquiryReason"></td>
                                </tr>
                                <tr>
                                    <td>Matching Rate</td>
                                    <td>0%</td>
                                </tr>
                            </table>
                        </div>
                        <div class="nhr-image-box">
                            <div class="nhr-image-placeholder"></div>
                            <span>Image Not Available</span>
                        </div>
                    </div>
                </div>
                <div class="nhr-section">
                    <div class="nhr-section-header">
                        <h4>No Data Found</h4>
                        <p>This section includes the consumer&#39;s demographic information.</p>
                    </div>
                    <div class="nhr-data-table">
                        <table>
                            <tr>
                                <td>Consumer Name</td>
                                <td id="nhr_consumerName"></td>
                            </tr>
                            <tr>
                                <td>ID Type Number</td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Date Of Birth</td>
                                <td></td>
                            </tr>
                        </table>
                    </div>
                </div>
                <div class="nhr-disclaimer">
                    <div class="nhr-footer" style="font-size:10px; color:#999; margin-top:8px; text-align:right;">
                        Report generated: <span id="nhr_footerDate"></span>
                    </div>
                    <strong>Disclaimer:</strong>
                    This information contained in this report has been compiled on the data provided by the subscribers
                    of FirstCentral or
                    other authorized sources and may not have been independently verified by FirstCentral. It does not
                    represent the opinion
                    of FirstCentral Nigeria on the creditworthiness or appropriateness of the subject(s) for any credit
                    facility.
                </div>
            </div>

            <div class="row mb-4 report-block" runat="server" id="Div1">
                <div class="col-lg-12 col-md-6 mb-md-0 mb-4" style="margin: 0 auto;">
                    <div class="card" style="background-color: #fff;">
                        <div class="card-header module-head">
                            <h4>Report</h4>
                        </div>
                        <div class="card-body px-0 pb-2" style="text-align: center;">
                            <div class="col-6" runat="server" id="reportAlert" visible="false"
                                style="display:inline-block;">
                                <div class="alert alert-warning font-wh" role="alert">
                                    <h4 class="alert-heading">!!! Important !!!</h4>
                                    <p>
                                        <asp:Label runat="server" ID="lbl_reportMessage"></asp:Label>
                                    </p>
                                    <hr>
                                    <p class="mb-0">
                                        <asp:Label runat="server" ID="lbl_moreMsg"></asp:Label>
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
    </asp:Content>
    <asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="Server">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.2.61/jspdf.min.js"></script>
        <script src="assets/js/enquiry-bound.js"></script>
        <%-- <script src="<%=dis_enquiryURL%>assets/js/enquiry-bound.js"></script>
            --%>
            <script>
                var b2cCustomerName = '<%=sess_customerName%>';
                var b2cEnquiryType = '<%=sess_AccountType == "commercial" ? "Commercial Detailed Credit" : "Consumer Detailed Credit"%>';
                var b2cSubscriberName = 'FirstCentral Data';
                var b2cProductID = '<%=enquiryProductID%>';

                function showNoHitReport(feedback) {
                    var now = new Date();

                    // Enquiry Date format: MM/DD/YYYY HH:MM AM/PM  e.g. 04/03/2026 05:19 PM
                    var hours = now.getHours();
                    var ampm = hours >= 12 ? 'PM' : 'AM';
                    var hours12 = (hours % 12) || 12;
                    var minutes = now.getMinutes().toString().padStart(2, '0');
                    var enquiryDate =
                        (now.getMonth() + 1).toString().padStart(2, '0') + '/' +
                        now.getDate().toString().padStart(2, '0') + '/' +
                        now.getFullYear() + ' ' +
                        hours12.toString().padStart(2, '0') + ':' + minutes + ' ' + ampm;

                    // Footer date format: DD-MM-YYYY HH:MM:SS  e.g. 04-03-2026 17:19:52
                    var seconds = now.getSeconds().toString().padStart(2, '0');
                    var footerDate =
                        now.getDate().toString().padStart(2, '0') + '-' +
                        (now.getMonth() + 1).toString().padStart(2, '0') + '-' +
                        now.getFullYear() + ' ' +
                        hours.toString().padStart(2, '0') + ':' + minutes + ':' + seconds;

                    // Defaults
                    var subscriberName = b2cSubscriberName;
                    var subscriberUser = b2cCustomerName;
                    var enquiryInput = b2cCustomerName;
                    var enquiryReason = 'Test.';
                    var consumerName = b2cCustomerName;

                    // Try to pull from API feedback object
                    if (feedback && typeof feedback === 'object') {
                        if (feedback['SubscriberName']) subscriberName = feedback['SubscriberName'];
                        if (feedback['SubscriberUserName']) subscriberUser = feedback['SubscriberUserName'];
                        if (feedback['EnquiryInput']) enquiryInput = feedback['EnquiryInput'];
                        if (feedback['EnquiryReason']) enquiryReason = feedback['EnquiryReason'];
                        if (feedback['ConsumerName']) consumerName = feedback['ConsumerName'];

                        // Some responses nest these under EnquiryDetails
                        var ed = feedback['EnquiryDetails'] || feedback['enquiryDetails'] || null;
                        if (ed) {
                            if (ed['SubscriberName']) subscriberName = ed['SubscriberName'];
                            if (ed['SubscriberUserName']) subscriberUser = ed['SubscriberUserName'];
                            if (ed['EnquiryInput']) enquiryInput = ed['EnquiryInput'];
                            if (ed['EnquiryReason']) enquiryReason = ed['EnquiryReason'];
                            if (ed['ConsumerName']) consumerName = ed['ConsumerName'];
                        }
                    }

                    // Populate fields
                    document.getElementById('nhr_enquiryDate').textContent = enquiryDate;
                    document.getElementById('nhr_enquiryType').textContent = b2cEnquiryType;
                    document.getElementById('nhr_subscriberName').textContent = subscriberName;
                    document.getElementById('nhr_subscriberUserName').textContent = subscriberUser;
                    document.getElementById('nhr_enquiryInput').textContent = enquiryInput;
                    document.getElementById('nhr_enquiryReason').textContent = enquiryReason;
                    document.getElementById('nhr_consumerName').textContent = consumerName;
                    document.getElementById('nhr_footerDate').textContent = footerDate;

                    // Show the no-hit container, hide everything else
                    document.getElementById('noHitReportContainer').style.display = 'block';
                    var printBtn = document.querySelector('.print_report');
                    if (printBtn) printBtn.style.display = 'block';
                    var genCard = document.getElementById('generateCard');
                    if (genCard) genCard.style.display = 'none';
                    document.querySelectorAll('.report-block').forEach(function (el) {
                        el.style.display = 'none';
                    });
                }

                function ini_report() {
                    if (typeof b2cReportHandler !== "undefined" && b2cReportHandler !== null) {
                        console.log("Initializing report...");
                        var feedback = b2cReportHandler;
                        feedback = feedback.replace(/\r\n/g, "");
                        feedback = feedback.replace(/\r\n\r\n/g, "&nbsp;&nbsp;");
                        feedback = feedback.replace(/\r/g, "");
                        feedback = feedback.replace(/\n/g, "");
                        feedback = JSON.parse(feedback);
                        console.log("Parsed Feedback Object:", feedback);

                        var maskData = [];
                        if (feedback["maskData"]) { maskData = feedback["maskData"]; }

                        var consumerData = feedback["ConsumerFullCredit"];
                        var commercialData = feedback["CommercialFullCredit"];
                        console.log("Consumer Data Found:", !!consumerData);
                        console.log("Commercial Data Found:", !!commercialData);

                        var consumerMatchingRate = consumerData && consumerData["EnquiryDetails"]
                            ? consumerData["EnquiryDetails"]["MatchingRate"]
                            : null;
                        console.log("Consumer Matching Rate:", consumerMatchingRate);

                        var commercialMatchingRate = commercialData && commercialData["EnquiryDetails"]
                            ? commercialData["EnquiryDetails"]["MatchingRate"]
                            : null;
                        console.log("Commercial Matching Rate:", commercialMatchingRate);

                        var isConsumerNoHit = !consumerData || (consumerMatchingRate !== null && consumerMatchingRate === "0");
                        var isCommercialNoHit = !commercialData || (commercialMatchingRate !== null && commercialMatchingRate === "0");

                        if (consumerData && consumerMatchingRate !== "0") {
                            $(document).ready(function () {
                                reporthandler(consumerData, maskData);
                                $("#holder_portal_report").show();
                                $(".print_report").show();
                                $(".report-block").hide();
                            });
                            console.log("End");
                        }
                        else if (commercialData && commercialMatchingRate !== "0") {
                            $(document).ready(function () {
                                reporthandler(commercialData, maskData);
                                $("#holder_portal_report").show();
                                $(".print_report").show();
                                $(".report-block").hide();
                            });
                            console.log("End");
                        }
                        else {
                            // No credit data, or MatchingRate is 0 for whichever key exists
                            console.log("No hit - displaying No Data Found report.");
                            $(document).ready(function () {
                                showNoHitReport(feedback);
                            });
                        }
                    }
                    else { }
                }
            </script>
            <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.1.1/jspdf.umd.min.js"></script>
            <script>
                function loadReporTemplate() {
                    console.log("report file");
                    $("#portal_report").html(localStorage.getItem("reportFile"));
                }
            </script>
            <script src="<%=dis_enquiryURL%>assets/js/include.js"></script>
            <script src="<%=dis_enquiryURL%>assets/js/html2canvas.js"></script>
            <script>
                function includeHTML(url, elementId, callback) {
                    fetch(url)
                        .then(function (response) {
                            if (!response.ok) throw new Error("Failed to load template: " + url + " (" + response.status + ")");
                            return response.text();
                        })
                        .then(function (html) {
                            document.getElementById(elementId).innerHTML = html;
                            console.log("Report template loaded successfully.");
                            if (typeof callback === "function") callback();
                        })
                        .catch(function (err) { console.error(err.message); });
                }
                window.addEventListener('load', function () {
                    // var templateUrl = '<%=dis_enquiryURL%>reports/report.txt';
                    var templateUrl = (b2cProductID == '70') ? '/NICO/reports/report_prime.txt' : '/NICO/reports/report.txt';
                    console.log("Loading template from: " + templateUrl);
                    includeHTML(templateUrl, "holder_portal_report", function () {
                        // ini_report() will be called by RegisterStartupScript if b2cReportHandler is already set
                        if (typeof b2cReportHandler !== "undefined" && b2cReportHandler !== null) {
                            ini_report();
                        }
                    });
                });
            </script>
            <script>
                //includeHTML('<%=dis_reportWS%>/reports/report-handler.aspx', "b2c_report"); 
                document.getElementById("<%= btnGenerate.ClientID %>").addEventListener("click", myFunction);
                function myFunction() {
                    document.getElementsByClassName("loader")[0].style.display = "content";
                }
            </script>

    </asp:Content>