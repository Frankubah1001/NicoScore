<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="subscriptionPage.aspx.cs" Inherits="subscriptionPage" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
        <link href="assets/homeSource/subscriptionStyle.css" rel="stylesheet" type="text/css" />
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
        <link rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@5.15.4/css/fontawesome.min.css"
            crossorigin="anonymous">
        <style>
            .already-subscribed-modal {
                display: none;
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-color: rgba(0, 0, 0, 0.5);
                z-index: 1000;
                justify-content: center;
                align-items: center;
            }

            .already-subscribed-modal-content {
                background-color: white;
                padding: 30px;
                border-radius: 10px;
                text-align: center;
                width: 450px;
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            }

            .already-subscribed-modal-content h4 {
                margin-bottom: 20px;
                color: #1a73e8;
                font-size: 24px;
                font-weight: 600;
            }

            .already-subscribed-modal-content p {
                margin-bottom: 25px;
                color: #555;
                font-size: 16px;
                line-height: 1.5;
            }

            .already-subscribed-modal-content button {
                background-color: #1a73e8;
                color: white;
                border: none;
                padding: 12px 30px;
                border-radius: 5px;
                cursor: pointer;
                font-size: 16px;
                font-weight: 500;
                transition: background-color 0.3s;
            }

            .already-subscribed-modal-content button:hover {
                background-color: #1557b0;
            }

            .already-subscribed-modal-content button:focus {
                outline: none;
            }
        </style>
    </asp:Content>
    <asp:Content ID="Content2" ContentPlaceHolderID="breadcrumb" runat="Server">
        <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
            <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
            <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Subscribe</li>
        </ol>
        <h6 class="font-weight-bolder mb-0">Subscribe</h6>
    </asp:Content>
    <asp:Content ID="Content3" ContentPlaceHolderID="body" runat="Server">
        <div class="row">
            <div class="col-lg-8 col-md-12 col-sm-12 p-2 centerDiv">
                <asp:HiddenField ID="hdnHasActiveSubscription" runat="server" Value="false" />
                <div class="card p-5" style="background-color: white; margin-top: 0px; display: none;" id="upgradePlan">
                    <div class="card-header">
                        <h4 class="heading">Change your plan</h4>
                    </div>
                    <div class="card-body">
                        <p class="text-center text-dark">Thank you for choosing our product. We have a wide range of
                            packages you can choose from to suite your convenience. Please select your preferred package
                            to continue.</p>
                    </div>
                    <div class="card-footer">
                        <div style="display:inline;"><input type="button" class="btn bg-gradient-warning"
                                value="One Off Billing" id="OneOffBilling" name="example1" /></div>
                        <div style="display:inline; float: right;"><input type="button"
                                class="btn gradientBlue text-white" value="Subscription Plan" id="SubscriptionPlan"
                                name="example1" /></div>
                    </div>
                </div>
                <div id="subscriptionInfo" runat="server" class="product-details">
                    <div class="pricing6 py-5 bg-light">
                        <div class="card card-shadow border-0 mb-4" style="width: 100%!important;">
                            <div class="card-header p-4">
                                <div class="">
                                    <div style="display: inline;">
                                        <h6 style="font-size: xx-large; font-weight: 800;">Summary</h6>
                                    </div>
                                    <div style="display: inline; float: right;">
                                        <span class="btn btn-warning font-weight-normal p-2">
                                            <asp:Label Style="font-size: small; font-weight: 400;" ID="lblPackageName"
                                                runat="server" Text="Label"></asp:Label>
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="card-body p-4">
                                <div class="row">
                                    <div class="col-lg-5 text-center">
                                        <div class="price-box my-3">
                                            <sup></sup><span class="text-dark display-5">
                                                <asp:Label Style="font-weight: 400;" ID="lblPackagePrice" runat="server"
                                                    Text="Label"></asp:Label>
                                            </span>
                                            <br />
                                            <asp:Button class="btn btn-info font-14 border-0 text-white btn-block mt-3"
                                                ID="lnkPay" OnClick="lnkPay_Click" Style="width: 120px;" runat="server"
                                                Text="Pay Now" />
                                            <br /><br />
                                            <asp:CheckBox ID="freeTrialCheckbox" runat="server" Visible="false"
                                                Text="" /><i class="" style="margin-right: 5px; color: black;"></i><span
                                                runat="server" Visible="false" ID="freeTrialText">Start your seven days
                                                trial</span>
                                        </div>
                                    </div>
                                    <div class="col-lg-7 align-self-center">
                                        <ul class="list-inline pl-3 font-14 font-weight-medium text-dark"
                                            style="padding: unset!important;">
                                            <li class="py-2"><i class="fas fa-check-square text-info"
                                                    style="margin-right: 7px"></i><span>View Credit Report </span></li>
                                            <li class="py-2"><i class="fas fa-check-square text-info"
                                                    style="margin-right: 7px"></i><span>Download Credit Report</span>
                                            </li>
                                            <li class="py-2"><i class="fas fa-check-square text-info"
                                                    style="margin-right: 7px"></i><span>Duration:</span>
                                                <p style="display: inline; font-size: smaller; font-weight: 900;"
                                                    runat="server" id="getloadDuration"></p>
                                            </li>
                                            <li class="py-2"><i class="fas fa-check-square text-info"
                                                    style="margin-right: 7px"></i><span>Number of Reports: </span>
                                                <p style="display: inline; font-size: smaller; font-weight: 900;"
                                                    runat="server" id="getloadNumberofReport"></p>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="card-footer p-4">
                                <input id="btnChangePlan" type="button" class="btn btn-primary" style="float: right;"
                                    value="Change Plan" />
                            </div>
                        </div>
                    </div>
                </div>
                <div runat="server" id="SubscriptionOn" visible="true"></div>
                <div runat="server" id="SubscriptionOff">
                    <div id="panelOneOff" runat="server" style="display: none;">
                        <main style="margin-left: 15px; margin-bottom: 10px;">
                            <div class="card">
                                <div class="card-header">
                                    <div class="icon" style="display: inline;">
                                        <a href="subscriptionPage.aspx"><i
                                                style="font-size: xx-large; color: darkorange;"
                                                class="fa fa-arrow-left"></i></a>
                                        <h3 style="display: inline; margin-left: 10px;">New products</h3>
                                    </div>
                                </div>
                                <div class="card-body">
                                    <h1>Instant Credit Report</h1>
                                    <br />
                                    <p class="text-bolder text-6xl text-dark">
                                        ?<asp:Label ID="lblPrice" runat="server" Text="Label"></asp:Label>
                                    </p>
                                    <div class="text-center text-dark">
                                        <p>A credit report is a detailed breakdown of an individual's credit history
                                            prepared by a credit bureau. Credit bureaus collect financial information
                                            about individuals and create credit reports based on that information.</p>
                                    </div>
                                    <div class="reviews">
                                        <ul class="stars">
                                            <li style="display: inline; color: darkorange;"><i class="fa fa-star"></i>
                                            </li>
                                            <li style="display: inline; color: darkorange;"><i class="fa fa-star"></i>
                                            </li>
                                            <li style="display: inline; color: darkorange;"><i class="fa fa-star"></i>
                                            </li>
                                            <li style="display: inline; color: darkorange;"><i class="fa fa-star"></i>
                                            </li>
                                            <li style="display: inline;"><i style="color: darkorange;"
                                                    class="fa fa-star-o"></i></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="card-footer">
                                    <div class="action">
                                        <asp:Button class="btn gradientBlue float-end text-white" ID="lnkSubscribe"
                                            OnClick="lnkSubscribe_Click" runat="server" Text="Pay Now" />
                                    </div>
                                </div>
                            </div>
                        </main>
                    </div>
                    <div id="panelSubscriptionPlan" runat="server" style="display: none;">
                        <div class="card">
                            <div class="card-header">
                                <button type="button" id="btnGoBackSubPay" style="margin-bottom: 20px;"
                                    class="btn btn-warning">Back</button>
                                <input type="hidden" runat="server" ID="personalOrCorporate" value="" />
                            </div>
                            <div class="card-body">
                                <asp:Label ID="Label1" runat="server" Visible="false" Text="Label"></asp:Label>
                                <div class="table-responsive">
                                    <asp:DataList ID="dlSubscribersPlan" runat="server" RepeatColumns="3" class="m-3"
                                        CellSpacing="1" OnItemCommand="dlSubscribersPlan_ItemCommand"
                                        RepeatDirection="Horizontal">
                                        <ItemTemplate>
                                            <table
                                                class='price <%# (int)Eval("accountType") == 1 ? "personalclass" : "corporateclass" %>'
                                                style="max-height: 100%; border-collapse: separate; border-spacing: 10px 0; width: 100%;">
                                                <tr>
                                                    <th class="header"
                                                        style="color: white!important; justify-content: center!important; text-align: center!important;">
                                                        <b
                                                            style="color: white!important; justify-content: center!important;">
                                                            <%# Eval("packageName") %>
                                                        </b>
                                                    </th>
                                                </tr>
                                                <tr class="header">
                                                    <asp:Label ID="lblPackageName" Visible="false" runat="server"
                                                        Text='<%# Eval("packageName") %>' />
                                                </tr>
                                                <tr style="color: black !important;" class="grey">
                                                    <td>
                                                        <%# Eval("Duration").ToString() + " Months" %>
                                                    </td>
                                                </tr>
                                                <tr style="color: black !important;" class="grey">
                                                    <td>
                                                        <asp:Label ID="lblVisiblePrice" Visible="true" runat="server"
                                                            Text='<%# "?" + Eval("Price").ToString()%>' />
                                                    </td>
                                                </tr>
                                                <tr class="cosumerPlanFeats"
                                                    style="color:black !important; font-size: 14px; display: block;"
                                                    class="grey">
                                                    <td>
                                                        <%# (int)Eval("sevenDaysFree")==1
                                                            ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; 7 days free</div>"
                                                            : "" %>
                                                            <%# (int)Eval("snapCheck")==1
                                                                ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; Snap Check</div>"
                                                                : "" %>
                                                                <%# (int)Eval("consumerDetailedRepor")==1
                                                                    ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; Consumer Detailed Report</div>"
                                                                    : "" %>
                                                                    <%# (int)Eval("xScoreDeailedReport")==1
                                                                        ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; XScore Detailed Report</div>"
                                                                        : "" %>
                                                    </td>
                                                </tr>
                                                <tr class="commercialPlanFeats"
                                                    style="color:black !important; font-size: 14px; display: block;"
                                                    class="grey">
                                                    <td>
                                                        <%# (int)Eval("sevenDaysFree")==1
                                                            ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; 7 days free</div>"
                                                            : "" %>
                                                            <%# (int)Eval("commercialDetailedReport")==1
                                                                ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; Commercial Detailed Report</div>"
                                                                : "" %>
                                                                <%# (int)Eval("directorshipBasicReport")==1
                                                                    ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; Directorship Basic Report</div>"
                                                                    : "" %>
                                                                    <%# (int)Eval("directorShipDetailedReport")==1
                                                                        ? "<div><i style='color: green; float: left;' class='fa fa-check-circle'></i> &nbsp; Directorship Detailed Report</div>"
                                                                        : "" %>
                                                    </td>
                                                </tr>
                                                <asp:Label ID="lblPrice" Visible="False" runat="server"
                                                    Text='<%# Eval("Price").ToString()%>' />
                                                <asp:Label ID="lblReportVolume" Visible="False" runat="server"
                                                    Text='<%# Eval("reportVolume").ToString()%>' />
                                                <asp:Label ID="lblDuration" Visible="False" runat="server"
                                                    Text='<%# Eval("Duration").ToString()%>' />
                                                <tr style="color: black !important;" class="grey">
                                                    <td>
                                                        <asp:Button ID="btnPreview" runat="server"
                                                            OnClick="btnPreview_Click" Text="Select"
                                                            CssClass="newbutton" CausesValidation="false" />
                                                    </td>
                                                </tr>
                                                <asp:Label ID="lblGetID" Visible="false" runat="server"
                                                    Text='<%# Eval("packageID") %>' />
                                            </table>
                                        </ItemTemplate>
                                    </asp:DataList>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Enhanced Already Subscribed Modal -->
                <div id="alreadySubscribedModal" class="already-subscribed-modal">
                    <div class="already-subscribed-modal-content">
                        <h4>Subscription Active</h4>
                        <p>You are already subscribed to the <strong>
                                <asp:Literal ID="litCurrentPlan" runat="server" Text="<%# Ais_currentPlanName %>" />
                            </strong> plan.
                            Please wait until your current subscription is exhausted before subscribing again.</p>
                        <button id="btnOkRedirect" type="button">OK</button>
                    </div>
                </div>
                <!-- End Already Subscribed Modal -->
                <div class="lightbox-blanket" id="myModal" runat="server" visible="false">
                    <div class="pop-up-container" style="margin-left:100px !important;">
                        <div class="pop-up-container-vertical">
                            <div class="pop-up-wrapper">
                                <div class="go-back" onclick="GoBack();"><i class="fa fa-arrow-left"></i></div>
                                <div class="product-details">
                                    <div class="pricing6 py-5 bg-light" style="padding:unset!important">
                                        <div class="container">
                                            <div class="row mt-4">
                                                <div class="col-md-6">
                                                    <div class="card card-shadow border-0 mb-4"
                                                        style="width:550px!important;">
                                                        <div class="card-body p-4">
                                                            <div class="d-flex align-items-center">
                                                                <h5 style="font-size:xx-large; font-weight:800;">Summary
                                                                </h5>
                                                                <div class="ml-auto"><span
                                                                        class="badge badge-danger font-weight-normal p-2">
                                                                        <asp:Label
                                                                            style="font-size:small; font-weight:400;"
                                                                            ID="lblProductTitle" runat="server"
                                                                            Text="Label"></asp:Label>
                                                                    </span></div>
                                                            </div>
                                                            <div class="row">
                                                                <div class="col-lg-5 text-center">
                                                                    <div class="price-box my-3">
                                                                        <sup></sup><span class="text-dark display-5">
                                                                            <asp:Label
                                                                                style="font-size:x-large;font-weight:500;"
                                                                                ID="lblModalPrice" runat="server"
                                                                                Text="Label"></asp:Label>
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                                <div class="col-lg-7 align-self-center">
                                                                    <ul class="list-inline pl-3 font-14 font-weight-medium text-dark"
                                                                        style="padding:unset!important;">
                                                                        <li class="py-2"><i
                                                                                class="fas fa-check-square text-info mr-2"></i><span>View
                                                                                Credit Report</span></li>
                                                                        <li class="py-2"><i
                                                                                class="icon-check text-info mr-2"></i><span>Download
                                                                                Credit Report</span></li>
                                                                        <li class="py-2"><i
                                                                                class="icon-check text-info mr-2"></i><span>Duration:</span>
                                                                            <p style="display:inline;font-size:smaller;font-weight:900;"
                                                                                runat="server" id="getDuration"></p>
                                                                        </li>
                                                                        <li class="py-2"><i
                                                                                class="icon-check text-info mr-2"></i><span>Number
                                                                                of Reports:</span>
                                                                            <p style="display:inline;font-size:smaller;font-weight:900;"
                                                                                runat="server" id="getNumberofReport">
                                                                            </p>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <a href="subscriptionPage.aspx" class="btn btn-primary"
                                            style="float: right;">Close</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div id="iniPayment" runat="server"></div>
    </asp:Content>

    <asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="Server">
        <script type="text/javascript">
            function successMe() {
                $('#myNewModal').show();
            }

            function showAlreadySubscribedModal() {
                $('#alreadySubscribedModal').css('display', 'flex');
            }

            function closeAlreadySubscribedModal() {
                $('#alreadySubscribedModal').css('display', 'none');
            }

            function redirectToDashboard() {
                window.location.href = 'dashboard.aspx';
            }

            $(document).ready(function () {
                // Add click event for OK button to redirect - PREVENT DEFAULT BEHAVIOR
                $('#btnOkRedirect').click(function (e) {
                    e.preventDefault();
                    e.stopPropagation();
                    closeAlreadySubscribedModal();
                    setTimeout(function () {
                        redirectToDashboard();
                    }, 100);
                    return false;
                });

                // Check subscription status on button clicks
                $('#<%= lnkSubscribe.ClientID %>').click(function (e) {
                    if ($('#<%= hdnHasActiveSubscription.ClientID %>').val() === 'true') {
                        e.preventDefault();
                        showAlreadySubscribedModal();
                        return false;
                    }
                });

                $('#<%= lnkPay.ClientID %>').click(function (e) {
                    if ($('#<%= hdnHasActiveSubscription.ClientID %>').val() === 'true') {
                        e.preventDefault();
                        showAlreadySubscribedModal();
                        return false;
                    }
                });

                $('.newbutton').click(function (e) {
                    if ($('#<%= hdnHasActiveSubscription.ClientID %>').val() === 'true') {
                        e.preventDefault();
                        showAlreadySubscribedModal();
                        return false;
                    }
                });

              

                // Rest of your existing code...
                if ($("#personalOrCorporate").val() == "consumer") {
                    $(".commercialPlanFeats").hide();
                    $(".corporateclass").css("display", "none");
                    $(".corporateclass").parents('td').css("display", "none");
                    $(".cosumerPlanFeats").show();
                    $(".personalclass").css("display", "block");
                    $(".personalclass").parents('td').css("display", "");
                }

                if ($("#personalOrCorporate").val() == "commercial") {
                    $(".cosumerPlanFeats").hide();
                    $(".personalclass").css("display", "none");
                    $(".personalclass").parents('td').css("display", "none");
                    $(".commercialPlanFeats").show();
                    $(".corporateclass").css("display", "block");
                    $(".corporateclass").parents('td').css("display", "");
                }

                $("#personalAccount").click(() => {
                    $(".commercialPlanFeats").hide();
                    $(".corporateclass").css("display", "none");
                    $(".corporateclass").parents('td').css("display", "none");
                    $(".cosumerPlanFeats").show();
                    $(".personalclass").css("display", "block");
                    $(".personalclass").parents('td').css("display", "");
                });

                $("#corporateAccount").click(() => {
                    $(".cosumerPlanFeats").hide();
                    $(".personalclass").css("display", "none");
                    $(".personalclass").parents('td').css("display", "none");
                    $(".commercialPlanFeats").show();
                    $(".corporateclass").css("display", "block");
                    $(".corporateclass").parents('td').css("display", "");
                });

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

            function OpenProduct(i) {
                var i = $('.product-image[item-data="' + i + '"] img');
                var lbi = $('.lightbox-blanket .product-image img');
                console.log($(i).attr("src"));
                $(lbi).attr("src", $(i).attr("src"));
                $(".lightbox-blanket").toggle();
                $("#product-quantity-input").val("0");
                CalcPrice(0);
            }

            function GoBack() {
                $(".lightbox-blanket").toggle();
                window.location.href = "subscriptionPage.aspx";
            }

            function CalcPrice(qty) {
                var price = $(".product-price").attr("price-data");
                var total = parseFloat((price * qty)).toFixed(2);
                $(".product-checkout-total-amount").text(total);
            }

            $(document).on("click", ".product-quantity-subtract", function (e) {
                var value = $("#product-quantity-input").val();
                var newValue = parseInt(value) - 1;
                if (newValue < 0) newValue = 0;
                $("#product-quantity-input").val(newValue);
                CalcPrice(newValue);
            });

            $(document).on("click", ".product-quantity-add", function (e) {
                var value = $("#product-quantity-input").val();
                var newValue = parseInt(value) + 1;
                $("#product-quantity-input").val(newValue);
                CalcPrice(newValue);
            });

            $(document).on("blur", "#product-quantity-input", function (e) {
                var value = $("#product-quantity-input").val();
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