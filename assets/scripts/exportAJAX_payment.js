//post data to server side
const PostData = (info) => {
    info = JSON.stringify(info);
     $.ajax({
        type: "POST",
        url: "paymentHistory.aspx/exportData",
        data: info,
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            let feedback = response["d"];
            feedback = JSON.parse(feedback);
            if (feedback["error"] && feedback["error"] == 1) {

                var errorMessage = feedback["message"];
                if (errorMessage == "Session Timeout") {
                    window.location.href = "NICO_LoginPage.aspx?signout=1";
                }
            }
            //check if response has error
            if (feedback["error"] && feedback["error"] == 0) {
                //check if response has data
                if (feedback["tableData"] && feedback["tableData"] != "") {
                    //call table template for PDF formatting

                    //check if response contains export method
                    if (feedback["exportSource"] && feedback["exportSource"] != "") {
                        if (feedback["exportSource"] == "PDF") {
                            //call PDF function
                            exportToPDF(feedback["tableData"], feedback["fileName"])
                        }
                        else if (feedback["exportSource"] == "CSV") {
                            //call CSV function
                            exportToCSV(feedback["tableData"], feedback["fileName"])
                        }
                        else if (feedback["exportSource"] == "Excel") {
                            //call excel function
                            exportToExcel(feedback["tableData"], feedback["fileName"])
                        }
                    }
                    else {
                        alert("Bad Request.");
                        console.log("No such thing as source");
                    }
                }
            }
        },
         failure: function (response) {
             alert("Something went wrong while trying to export data. Please try again after a few minutes.");
            console.log(response.d);
        }
    });
}

//function to enable and disable loader
//receives string as parameter
const loaderFunction = (btn_view, btn_hide) => {
    $(btn_view).removeClass("hide");
    $(btn_hide).addClass("hide");
}

//on button click, retrieve data for server side
$(document).ready(function () {
    includeHTML();

    $("body").on("click", ".exportButton", function (e) {
        e.preventDefault();
        let exportType = this.dataset.item;
        //view loading button depending on 
        //export type selected
        if (exportType == "CSV") {
            loaderFunction("#btnCSV_Loading", "#btnCSV");
        }
        if (exportType == "PDF") {
            loaderFunction("#btnPDF_Loading", "#btnPDF");
        }
        if (exportType == "Excel") {
            loaderFunction("#btnExcel_Loading", "#btnExcel");
        }
  
        let isFilter = document.getElementById("hiddenFilter").value;
        let endDate = "0"; let startDate = "0";
        if (isFilter == "1") {
            endDate = document.getElementById("txtDateTo").value;
            startDate = document.getElementById("txtDateFrom").value;
        }
        else {
            isFilter = "0";
        }
       //assign data to object
        var metaInfo = { filterValue: isFilter, source: exportType, dateTo: endDate, dateFrom: startDate };

        //send data to AJAX function
        PostData(metaInfo);
    });
});

//function to export to PDF
//recieve 2 parameters. 'exportData' typically JSON 
//'fileName' is string
const exportToPDF = (exportData, fileName) => {

    var result = "<thead><tr><th>S/N</th><th>Amount</th><th>Payment Status</th><th>Subscription Type</th><th>Payment Date</th><th>Authorization</th></tr></thead>";

    //get records count
    let recordCount = exportData.length

    //separate date from filename
    let dateRequested = fileName.substring(fileName.lastIndexOf('_') + 1);

    //format date
    dateRequested = dateFormat(dateRequested, '####-##-##');

    //assign summary values
    document.getElementById("report-record-count").innerHTML = recordCount;
    document.getElementById("report-name").innerHTML = fileName;
    document.getElementById("report-request-date").innerHTML = dateRequested;

    //loop through records to populate table
    for (var i = 0; i < exportData.length; i++) {
        var thisRow = exportData[i];
        result = result + "<tbody><tr><td>" + thisRow["RowNumber"] + "</td><td>" + thisRow["amount"] + "</td><td>" + thisRow["paymentStatus"]
            + "</td><td>" + thisRow["subscriptiontype"] + "</td><td>" + thisRow["date"] + "</td><td>" + thisRow["authorization"] + "</td></tr></tbody>";
    }
    //append the records to html
    $(".invoice-body").find("table").html(result);

    //remove loading button
    loaderFunction("#btnPDF", "#btnPDF_Loading");

    //get pdf template
    var divContents = document.getElementById("pdf-document-print").innerHTML;

    //create new html page for preview and download
    var a = window.open('', '', 'height=500, width=500');
        a.document.write('<html>');
        a.document.write('<head>');
        a.document.write('<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">');
        a.document.write('<link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/2.3.0/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">');
        a.document.write('<style>.invoice-head td {padding: 0 8px;width: max-content;margin-bottom: 10px;}.container-pdf{padding-top: 30px;}.invoice-body{background-color: transparent;}.invoice-thank{margin-top: 60px;padding: 5px;}address {margin-top: 15px;}.row-pdf{margin-top: 40px;}.span8{width:750px!important;}.well{width: 390px;}');
        a.document.write('</style>');
        a.document.write('</head>');
        a.document.write('<body >');
        a.document.write(divContents);
        a.document.write('</body></html>');
        a.document.title = fileName;
        a.document.close();
        a.print();
}

//function to export to CSV
//recieve 2 parameters. 'exportData' typically JSON 
//'fileName' is string
const exportToCSV = (exportData, fileName) => {
    //remove loader button
    loaderFunction("#btnCSV", "#btnCSV_Loading");

    fileName = fileName + '.csv';
    var ws = XLSX.utils.json_to_sheet(exportData);
    var wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, "payment_history");
    XLSX.writeFile(wb, fileName);
}

//function to export to EXCEL
//recieve 2 parameters. 'exportData' typically JSON
//'fileName' is string
const exportToExcel = (exportData, fileName) => {
    //remove loader button
    loaderFunction("#btnExcel", "#btnExcel_Loading");

    fileName = fileName + '.xlsx';
    var ws = XLSX.utils.json_to_sheet(exportData);
    var wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, "payment_history");
    XLSX.writeFile(wb, fileName);
}

function dateFormat(value, pattern) {
    var i = 0,
        date = value.toString();
    return pattern.replace(/#/g, _ => date[i++]);
}