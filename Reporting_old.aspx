<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage_old.master" AutoEventWireup="true" CodeFile="Reporting.aspx.cs" Inherits="Reporting" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
<link type="text/css" href="assets/css/report.css" rel="stylesheet"/>
<link type="text/css" rel="stylesheet" href="<%=dis_enquiryURL%>css/report.css" />
    <style>
        #ReportASPxCallbackPanel_ReportViewer1_Div {
            width: 772px !important;
            max-width: 772px !important;
        }

            #ReportASPxCallbackPanel_ReportViewer1_Div table {
                width: 772px !important;
                max-width: 772px !important;
            }

        table {
            table-layout: fixed !important;
        }

        .module {
            margin-left: -27px;
            display: table;
            min-width: 700px;
        }

        #ReportASPxCallbackPanel_ReportViewer1_Div {
            height: auto !important;
        }

        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
        }

        /* Float four columns side by side */
        .cardColumn {
            float: left;
            width: 90%;
            padding: 0 10px;
        }

        /* Remove extra left and right margins, due to padding */
        .cardRow {
            margin: 0 auto;
            padding: 50px;
        }

            /* Clear floats after the columns */
            .cardRow:after {
                content: "";
                display: table;
                clear: both;
            }

        /* Responsive columns */
        @media screen and (max-width: 600px) {
            .cardColumn {
                width: 100%;
                display: block;
                margin-bottom: 20px;
            }
        }

        /* Style the counter cards */
        .card {
            box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2);
            padding: 16px;
            text-align: center;
            background-color: #f1f1f1;
        }

        .export {
            position: relative;
            float: right;
            margin-top: -15px;
        }

        .loader {
            display: none;
            top: 50%;
            left: 50%;
            position: absolute;
            transform: translate(-50%, -50%);
        }

        .loading {
            border: 2px solid #ccc;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            border-top-color: #1ecd97;
            border-left-color: #1ecd97;
            animation: spin 1s infinite ease-in;
        }

        @keyframes spin {
            0% {
                transform: rotate(0deg);
            }

            100% {
                transform: rotate(360deg);
            }
        }

        tr {
            display: inline-table;
        }

        .cs9361CB72 {
            width: 505px !important;
        }

        #report-nav tr {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2"  ContentPlaceHolderID="dashboard" runat="Server">
    <div class="cardRow" runat="server" id="generateCard">
        <div class="cardColumn">
            <div class="card">
                <h3>Generate Report</h3>
                <p>Click the button below to instantly generate an up to date report.</p>
                    <asp:Button ID="btnGenerate" CssClass="btn btn-success" runat="server" Text="Generate Report" OnClick="btnGenerate_Click" />
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ModuleTitle" runat="Server">

    <div class="module-head">
        <h3>Report</h3>
        <%-- <div class="export" >
            <div class="btn-group btn-group-toggle" style="display: inline-flex!important; margin-top: -10px!important;" data-toggle="buttons">
                <label class="">
                    <asp:Button ID="btnPDF" runat="server" CssClass="btn btn-sm btn-danger" Text="Export to PDF" OnClick="btnPDF_Click" />
                </label>
                <label class="">
                    <asp:Button ID="btnImage" runat="server" CssClass="btn btn-sm btn-primary" Text="Convert to Image" OnClick="btnImage_Click" />
                </label>
                <label class="">
                    <asp:Button ID="btnPrint" runat="server" CssClass="btn btn-sm btn-info" Text="Print" />
                </label>
            </div>
        </div>--%>
    </div>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
 
    <asp:Panel ID="pnl_Report" runat="server">
        <div class="loader">
            <div class="loading" style="margin-left: 335px;">
            </div>
        </div>
          <div id="holder_portal_report" style="display: none;"></div>
    </asp:Panel>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="Scripts" runat="Server">
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/1.2.61/jspdf.min.js"></script>
      <script src="<%=dis_enquiryURL%>assets/js/enquiry-bound.js"></script>
     <%--
    <script src="<%=dis_enquiryURL%>assets/js/enquiry-bound.js"></script>
    --%>
   <script>
     
        function ini_report() {
         
            if (typeof (b2cReportHandler) != "undefined") {
          
                var feedback = b2cReportHandler;
               
                feedback = feedback.replace(/\r\n/g, "");
                
                feedback = feedback.replace(/\r\n\r\n/g, "&nbsp;&nbsp;");
                feedback = feedback.replace(/\r/g, "");
                feedback = feedback.replace(/\n/g, "");

                //  feedback = feedback.replace(/\\/g, "");
                  //  feedback = feedback.replace(/null/g, '[]');
              //  feedback = feedback.replace(/null/g, '[]');

                
                //return;
                //  feedback = decodeURIComponent(feedback);
                console.log(feedback);
                feedback = JSON.parse(feedback);
                //console.log("Hi: " + feedback); return;
                var maskData = [];
                if (feedback["maskData"]) {
                    maskData = feedback["maskData"];
                }
                if (feedback["ConsumerFullCredit"]) {
                    //  console.log(feedback["data"]);

                    $(document).ready(function () {
                        //console.log("Cool");
                        console.log(feedback);
                        reporthandler(feedback["ConsumerFullCredit"], maskData);
                        $("#holder_portal_report").show();
                    });

                    console.log("End");
                }
                else {
                    console.log("Nope");
                }
                //     feedback = JSON.parse(feedback);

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
         includeHTML('<%=dis_enquiryURL%>/reports/report.txt', "holder_portal_report");
     </script>
    <script>
        //includeHTML('<%=dis_reportWS%>/reports/report-handler.aspx', "b2c_report"); 

        document.getElementById("btnGenerate").addEventListener("click", myFunction);

        function myFunction() {
            document.getElementsByClassName("loader")[0].style.display = "content";
            //document.getElementById("demo").innerHTML = "YOU CLICKED ME!";
        }
    </script>
    <script>
       /*
        $(window).on('load', function () {
            var doc = new jsPDF();
            var specialElementHandlers = {
                '#editor': function (element, renderer) {
                    return true;
                }
            };
          //  $('#pdfview').click(function () {
                doc.fromHTML($('body').html(), 15, 15, {
                    'width': 100,
                    'elementHandlers': specialElementHandlers
                },function(bla){doc.save('saveInCallback.pdf');},0
                );
                
         //   });
        });
       */
       
    </script>
</asp:Content>

