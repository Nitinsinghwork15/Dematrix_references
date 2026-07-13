<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmDPSummaryReport.aspx.cs" Inherits="eDPBOS.NSDL.frmDPSummaryReport" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="x-ua-compatible" content="IE=edge" />
    <title>DP Summary Report</title>

    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet" />
    <link href="css/menu.css" type="text/css" rel="stylesheet" />
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet" />
    <link href="../Core/css/morris.css" rel="stylesheet" />
    <link href="../Core/css/jquery-ui.min.css" rel="stylesheet" />

    <script src="../Core/Scripts/jquery-v1.9.0.min.js"></script>
    <script src="../Core/Scripts/jquery-ui.min.js"></script>
    <script src="../Core/Scripts/raphael-min.js"></script>
    <script src="../Core/Scripts/morris.js"></script>

    <script src="../Core/Scripts/json2.js"></script>
    <%--<script src="../Core/Scripts/jsPdf.js"></script>--%>

    <script src="../core/scripts/menu.js"></script>
    <script src="../core/scripts/util.js"></script>
    <script src="scripts/tabsheet.js"></script>    
    <script src="../Core/Scripts/maskcontrols.js"></script>

    <script type="text/javascript" language="javascript">
        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];

                if (e.name == "txtDateFrom"
                    || e.name == "txtDateTo"
                ) {
                    e.onkeydown = new Function("date_onkeydown();");
                }

            }
            return true;
        }
        function currentdate() {
            var d = new Date();
            return ((((d.getMonth() + 1) < 10 ? '0' : '') + (d.getMonth() + 1)) + ((d.getDate() < 10 ? '0' : '') + d.getDate()) + d.getFullYear() + d.getTime());
        }
        function datebefore(selectedDate) {
            var d = new Date(selectedDate);
            var today = new Date();
            d.setDate(d.getDate() - 6); // Add 6 days
            if (d > today)
                d = today;
            return ((((d.getMonth() + 1) < 10 ? '0' : '') + (d.getMonth() + 1)) + "-" + ((d.getDate() < 10 ? '0' : '') + d.getDate()) + "-" + d.getFullYear());
        }
      

        var resultArray;
        var jsontoExport;
        var DateF;
        var DateT;
        var fileName;
        var WeekNo = new Array();
        function SetDefaultDate() {

            var date = new Date();
            var firstDay = new Date();
            var lastDay = new Date(datebefore(firstDay));

            //$("#txtDateFrom").val(firstDay.getDate() + "/" + (firstDay.getMonth() + 1) + "/" + firstDay.getFullYear());
            //$("#txtDateTo").val(lastDay.getDate() + "/" + (lastDay.getMonth() + 1) + "/" + lastDay.getFullYear());
            $("#txtDateTo").val(("0" + firstDay.getDate()).slice(-2) + "/" + ("0" + (firstDay.getMonth() + 1)).slice(-2) + "/" + firstDay.getFullYear());
            $("#txtDateFrom").val(("0" + lastDay.getDate()).slice(-2) + "/" + ("0" + (lastDay.getMonth() + 1)).slice(-2) + "/" + lastDay.getFullYear());
        }
        function getDateDiff(fromdt, todt) {
            var d1 = fromdt.split("/");
            var d2 = todt.split("/");
            var from = new Date(d1[1] + "/" + d1[0] + "/" + d1[2]);
            var to = new Date(d2[1] + "/" + d2[0] + "/" + d2[2]);
            var DayDiff = 0;
            DayDiff = (to.getTime() - from.getTime()) / 1000 / 3600 / 24 + 1;

            //if (DayDiff > 30) {
            //    alert("Date difference can not be more than 30 days");
            //    return false;
            //}
            //return true;
            return DayDiff;
        }
        function CreateExcelandSave(DateFrom, DateTo) {
            var Request = {
                DateFrom: DateFrom,
                DateTo: DateTo,
                Filename: fileName
            }
            var CallReq = JSON.stringify(Request);
            var PostData = {
                data: CallReq,
                Mode: "EXPORTEXCEL"
            }
            $.ajax({
                url: "../NSDL/frmDPSummaryReport.aspx",
                async: false,
                data: PostData,
                method: "POST",
                success: function (response) {
                    return true;
                }
            });
        }
        function GetDataForDay(DateFrom, DateTo) {
            var Request = {
                DateFrom: DateFrom,
                DateTo: DateTo,
                BarType: false
            }
            var CallReq = JSON.stringify(Request);
            var PostData = {
                data: CallReq,
                Mode: "GETDATAFORDAY"
            }
            $.ajax({
                url: "../NSDL/frmDPSummaryReport.aspx",
                async: false,
                data: PostData,
                method: "POST",
                success: function (response) {
                    result = JSON.parse(response);
                    jsontoExport = result.data[1];
                    if (result != undefined || result != null) {
                        $("#gridDPsummaryReport").empty();
                        var table = $.makeTable(JSON.parse(result.data[1]));
                        $(table).appendTo("#gridDPsummaryReport");
                        $("#btnExportExcel").show();
                    }
                    else {
                        $("#btnExportExcel").hide();
                        alert("No Record Found...");
                    }
                    return;
                }
            });
        }
        function DisplayCharts() {
            var yKeys = new Array();
            var yLabels = new Array();
            var dataPointsBar = new Array();

            var Request = {
                DateFrom: $("#txtDateFrom").val(),
                DateTo: $("#txtDateTo").val(),
                BarType: $("#ddlBarType").val()
            }
            var CallReq = JSON.stringify(Request);
            var PostData = {
                data: CallReq,
                Mode: "GETDATA"
            }

            $.ajax({
                url: "../NSDL/frmDPSummaryReport.aspx",
                async: false,
                data: PostData,
                method: "POST",
                success: function (response) {
                    resultArray = JSON.parse(response);
                    jsontoExport = resultArray.data[1];
                    if ((resultArray != undefined || resultArray != null) && resultArray.data.length == 5) {
                        dataPointsBar = resultArray.data[2];
                        yKeys = resultArray.data[0];
                        $("#btnExportExcel").show();
                    }
                    else {
                        $("#btnExportExcel").hide();
                        alert("No Record Found...");
                    }
                    return false;
                }
            });
            yLabels = yKeys;
            var dataPointsDonut = new Array();
            displayBarWeeks(dataPointsBar, ($('#ddlBarType').val() == 'true'));
            function clearChartObjects() {
                if (chWK !== undefined) chWK.destroy();
                if (chDays !== undefined) chDays.destroy();
            }
            var chWK; var chDays; var chDay;
            function displayBarWeeks(dPoints, stacked) {
                if (dPoints != "") {
                    $('#graph').empty().show(); $('#graphDay').empty().hide();
                    $('#graphDonut').empty();
                    $('#graphDonutContainer').hide();
                    chWK = Morris.Bar({
                        element: 'graph',
                        data: jQuery.parseJSON(dPoints),
                        hideHover: 'auto',
                        xkey: 'WK_NUM',//'ENTRY_DATE',
                        ykeys: jQuery.parseJSON(yKeys),
                        labels: jQuery.parseJSON(yLabels),
                        stacked: stacked
                    }).on('click', function (i, row) {
                        if ($("#txtDateTo").val() == "dd/mm/yyyy" || $("#txtDateFrom").val() == "dd/mm/yyyy") {
                            alert("Enter Date Range.");
                            $("#gridDPsummaryReport").empty();
                            $("#dvContent").empty();                            
                        }
                        else {
                            var d = '<p>Selected Week: "' + row.WK_NUM + '", View Days of this Week?</p>';
                            $("#dialog").html(d);
                            $("#dialog").dialog({
                                autoOpen: false,
                                modal: true,
                                position: {
                                    my: "center",
                                    at: "center",
                                    of: $("body"),
                                    within: $("body")
                                },
                                buttons: {
                                    "OK": function () {
                                        var arrDays = new Array();
                                        $.each(jQuery.parseJSON(resultArray.data[3]), function (i, a) {
                                            if (row.WK_NUM == a.WK_NUM) {
                                                arrDays.push(a);
                                            }
                                        });
                                        WeekNo = arrDays;
                                        displyDayData(arrDays, stacked);
                                        //var fromdate = arrDays[0].ENTRY_DATE;
                                        //var todate = arrDays[arrDays.length - 1].ENTRY_DATE;
                                        //displayBarDays(JSON.stringify(arrDays), stacked);
                                        //GetDataForDay(fromdate, todate);
                                        $(this).dialog("close");
                                    },
                                    "CANCEL": function () {
                                        $(this).dialog("close");
                                    }
                                }
                            });
                            $("#dialog").dialog("open");
                        }
                    });
                    drawLegendBar(chWK);
                }
            }
            function displyDayData(arrDays, stacked) {
                var fromdate = arrDays[0].ENTRY_DATE;
                var todate = arrDays[arrDays.length - 1].ENTRY_DATE;
                displayBarDays(JSON.stringify(arrDays), stacked);
                GetDataForDay(fromdate, todate);
            }
            function displayBarDays(dPoints, stacked) {
                if (dPoints != "") {
                    $('#graph').empty().hide(); $('#graphDay').empty().show();
                    $('#graphDonut').empty();
                    $('#graphDonutContainer').hide();
                    clearChartObjects();
                    chDays = Morris.Bar({
                        element: 'graphDay',
                        data: jQuery.parseJSON(dPoints),
                        hideHover: 'auto',
                        xkey: 'ENTRY_DATE',
                        ykeys: jQuery.parseJSON(yKeys),
                        labels: jQuery.parseJSON(yLabels),
                        stacked: stacked
                    }).on('click', function (i, row) {
                        if ($("#txtDateTo").val() == "dd/mm/yyyy" || $("#txtDateFrom").val() == "dd/mm/yyyy") {
                            alert("Enter Date Range.");
                            $("#gridDPsummaryReport").empty();
                            $("#dvContent").empty();    
                        }
                        else {
                            var d = '<p>Selected Date: "' + row.ENTRY_DATE + '", View Details of this Date?</p>';
                            $("#dialog").html(d);
                            $("#dialog").dialog({
                                autoOpen: false,
                                modal: true,
                                position: {
                                    my: "center",
                                    at: "center",
                                    of: $("body"),
                                    within: $("body")
                                },
                                buttons: {
                                    "OK": function () {
                                        var arrDay = new Array();
                                        $.each(jQuery.parseJSON(resultArray.data[4]), function (i, a) {
                                            if (a[row.ENTRY_DATE] !== undefined) {
                                                arrDay.push(a[row.ENTRY_DATE]);
                                            }
                                        });
                                        //arrDay = [{"label":"Account Transfer Delivery (904)","value":"110"},{"label":"Account Transfer Receipt (905)","value":"207"},{"label":"Inter Settlement (907)","value":"1"},{"label":"Pledge Initiation (908)","value":"1"},{"label":"Pledge Invocation Confirmation (917)","value":"1"},{"label":"DIS BOOK ISSUE","value":"6"},{"label":"No. Of Exported Batches for Account Transfer Delivery (904)","value":"64"}];
                                        displayDonutDay(arrDay, row.ENTRY_DATE);
                                        GetDataForDay(row.ENTRY_DATE, row.ENTRY_DATE);
                                        DateF = row.ENTRY_DATE;
                                        DateT = row.ENTRY_DATE;
                                        $(this).dialog("close");
                                    },
                                    "BACK": function () {
                                        displayBarWeeks(dataPointsBar, ($('#ddlBarType').val() == 'true'));
                                        $("#gridDPsummaryReport").empty();
                                        var table = $.makeTable(JSON.parse(resultArray.data[1]));
                                        $(table).appendTo("#gridDPsummaryReport");
                                        $(this).dialog("close");
                                    },
                                    "CANCEL": function () {
                                        $(this).dialog("close");
                                    }
                                }
                            });
                            $("#dialog").dialog("open");
                        }
                    });
                    //debugger;
                    drawLegendBar(chDays);
                }
                
            }
            function displayDonutDay(dPoints, title) {
                $('#graph').empty().hide(); $('#graphDay').empty().hide();
                $('#graphDonut').empty();
                $('#graphDonutContainer').show();
                $('#graphDonutTitle').html(title);
                clearChartObjects();
                chDay = Morris.Donut({
                    element: 'graphDonut',
                    data: jQuery.parseJSON(dPoints),
                    formatter: function (x) { return x }
                }).on('click', function (i, row) {
                  var d = '<p>This is the last level of detail view, Go Back to the First View?</p>';
                  $("#dialog").html(d);
                  $("#dialog").dialog({
                      autoOpen: false,
                      modal: true,
                      position: {
                          my: "center",
                          at: "center",
                          of: $("body"),
                          within: $("body")
                      },
                      buttons: {
                          "OK": function () {
                              displayBarWeeks(dataPointsBar, ($('#ddlBarType').val() == 'true'));
                              $("#gridDPsummaryReport").empty();
                              var table = $.makeTable(JSON.parse(resultArray.data[1]));
                              $(table).appendTo("#gridDPsummaryReport");
                              $(this).dialog("close");
                          },
                          "BACK": function () {
                              displyDayData(WeekNo, ($('#ddlBarType').val() == 'true'));
                              $(this).dialog("close");
                          },
                          "CANCEL": function () {
                              $(this).dialog("close");
                          }
                      }
                  });
                  $("#dialog").dialog("open");
                });
                drawLegendDonut(chDay);
            }
            function drawLegendBar(ch) {
                if (ch != undefined) {
                    $('#legend').html('');
                    jQuery.each(ch.options.labels, function (indx, label) {
                        var legendItem = $('<span></span>').text(label).prepend('<i>&nbsp;&nbsp;&nbsp;</i>');
                        legendItem.find('i').css('backgroundColor', ch.options.barColors[indx]);
                        $('#legend').append(legendItem);
                    });
                }
            }
            function drawLegendDonut(ch) {
                if (ch != undefined) {
                    $('#legend').toggleClass('legend-donut').html('');
                    jQuery.each(ch.options.data, function (indx, label) {
                        var legendItem = $('<span></span>').text(label.label).prepend('<i>&nbsp;&nbsp;&nbsp;</i>');
                        legendItem.find('i').css('backgroundColor', ch.options.colors[indx]);
                        $('#legend').append(legendItem);
                    });
                }
            }
        }

        $.makeTable = function (mydata) {
            var table = $('<table id="tblSummary" border=1>');
            if (mydata != null) {
                var tblHeader = "<tr>";
                for (var k in mydata[0]) tblHeader += "<th>" + k + "</th>";
                tblHeader += "</tr>";
                $(tblHeader).appendTo(table);
                $.each(mydata, function (index, value) {
                    var TableRow = "<tr>";
                    $.each(value, function (key, val) {
                        TableRow += "<td>" + val + "</td>";
                    });
                    TableRow += "</tr>";
                    $(table).append(TableRow);
                });
            }
            return ($(table));
        };
        function JSONToCSVConvertor(JSONData, ReportTitle, ShowLabel) {
            //If JSONData is not an object then JSON.parse will parse the JSON string in an Object
            var arrData = typeof JSONData != 'object' ? JSON.parse(JSONData) : JSONData;
            var CSV = '';
            //Set Report title in first row or line
            CSV += ReportTitle + '\r\n\n';
            //This condition will generate the Label/Header
            if (ShowLabel) {
                var row = "";
                //This loop will extract the label from 1st index of on array
                for (var index in arrData[0]) {
                    //Now convert each value to string and comma-seprated
                    row += index + ',';
                }
                row = row.slice(0, -1);
                //append Label row with line break
                CSV += row + '\r\n';
            }
            //1st loop is to extract each row
            for (var i = 0; i < arrData.length; i++) {
                var row = "";
                //2nd loop will extract each column and convert it in string comma-seprated
                for (var index in arrData[i]) {
                    row += '"' + arrData[i][index] + '",';
                }
                row.slice(0, row.length - 1);
                //add a line break after each row
                CSV += row + '\r\n';
            }
            if (CSV == '') {
                alert("Invalid data");
                return;
            }
             fileName = currentdate() + ".csv";
            //this will remove the blank-spaces from the title and replace it with an underscore
            fileName = ReportTitle.replace(/ /g, "_") + fileName;
            var IEwindow = window.open();
            IEwindow.document.write('sep=,\r\n' + CSV);
            IEwindow.document.close();
            
            IEwindow.document.execCommand('SaveAs', false, fileName);
            //var object = new ActiveXObject("Scripting.FileSystemObject");
            //var file = object.GetFile("C:\Users\navnathk\Desktop"+fileName);
            //file.Move("D:\\DeMATrix3.0\DeMATrix3.5\EDPBOS_RPTS");
            IEwindow.close();
        }
        //function ExportToPdf() {
        //    var divContent1 = $("#dvContent").html();
        //    var divContents = $("#gridDPsummaryReport").html();

        //  /*  var w = window.open();*/
        //    //var html = $("#toNewWindow").html();
        //    var printWindow = window.open();
        //   printWindow.moveTo(0, 0);
        //   printWindow.resizeTo(screen.width, screen.height);
        //   printWindow.document.write('<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">');
        //    printWindow.document.write('<html xmlns="http://www.w3.org/1999/xhtml"><head><title>DP Summary Report</title>');
        //    printWindow.document.write('<link href="../Core/css/morris.css" rel="stylesheet" />');
        //    printWindow.document.write('<scr' + 'ipt type="text/javascript" src="../Core/Scripts/jquery-v1.9.0.min.js" charset="UTF-8"></scr' + 'ipt>');
        //    printWindow.document.write('<scr' + 'ipt type="text/javascript" src="../Core/Scripts/raphael-min.js" charset="UTF-8"></scr' + 'ipt>');
        //    printWindow.document.write('<scr' + 'ipt type="text/javascript" src="../Core/Scripts/morris.js" charset="UTF-8"></scr' + 'ipt>');
        //    printWindow.document.write('</head><body >');
        //    printWindow.document.write('<input id="btnPrint" type="submit" onclick="Print();" value="Print" name="btnPrint"/>');
        //    printWindow.document.write('<scr' + 'ipt> function Print(){window.print();}</scr' + 'ipt>');
        //    //printWindow.document.body.html(divContent1);
        //    //printWindow.document.body.html(divContents);
        //    printWindow.document.write(divContent1);
        //    printWindow.document.write(divContents);
        //    printWindow.document.write('</body></html>');
        //    //printWindow.document.execCommand('SaveAs', true, "my" + ".html");
        //    printWindow.document.close();
        //}
        function CheckFromDate() {
            retVal = isDate($("#txtDateFrom").val(), "dd/mm/yyyy")
            if (!retVal) {
                if ($("#txtDateFrom").val() == "dd/mm/yyyy") {
                    alert("Enter Valid From Date");
                    $('#txtDateFrom').focus();
                    return true;
                }
                else {
                    alert("Enter valid date");
                    $("#txtDateFrom").val("dd/mm/yyyy");
                    $('#txtDateFrom').focus();
                    return false;
                }
            } else
                return true;
        }
        function CheckToDate() {
            retVal = isDate($("#txtDateTo").val(), "dd/mm/yyyy")
            if (!retVal) {
                if ($("#txtDateTo").val() == "dd/mm/yyyy") {
                    alert("Enter Valid To Date");
                    $('#txtDateTo').focus();
                    return true;
                }
                else {
                    alert("Enter valid date");
                    $("#txtDateTo").val("dd/mm/yyyy");
                    $('#txtDateTo').focus();
                    return false;
                }
            } else
                return true;
        }
        function alertdate() {
            $('#txtDateFrom').focus();
            alert("From date should not be greater than to date");
        }

        $(document).ready(function () {
            $("#btnExportExcel").click(function (e) {
                if ((DateF == "" || DateT == null) && (DateF == "" || DateT == null)) {
                    DateF = $("#txtDateFrom").val();
                    DateT = $("#txtDateTo").val();
                }
                JSONToCSVConvertor(jsontoExport, "DP Summary Report", true);
                CreateExcelandSave(DateF, DateT);
                e.preventDefault();
            });
            //if ($("#txtDateFrom").val() === "dd/mm/yyyy" || $("#txtDateTo").val() === "dd/mm/yyyy") {
            //    alert("Enter valid date");
            //}
            //else {
            if ($("#txtDateFrom").val() === "dd/mm/yyyy" || $("#txtDateTo").val() === "dd/mm/yyyy")
            SetDefaultDate();
                var start = $("#txtDateFrom").val();
                var end = $("#txtDateTo").val();

                var d1 = start.split("/");
                var d2 = end.split("/");
                var datediff = getDateDiff(start, end);
                if (d1[2] > d2[2]) {
                    alertdate();
                }
                else if (d1[1] > d2[1]) {
                    alertdate();
                }
                else if ((d1[0] > d2[0]) && (d1[1] == d2[1]) && (d1[2] == d2[2])) {
                    alertdate();
                }
                else if (datediff > 31)
                    alert("Date Differance can not be more than 30 days")
                else {
                    DisplayCharts();
                    var data = resultArray.data[1];
                    if (data != null && data !== undefined && data != "") {
                        $("#gridDPsummaryReport").empty();
                        var table = $.makeTable(JSON.parse(resultArray.data[1]));
                        $(table).appendTo("#gridDPsummaryReport");
                    }
                }
           // }
            $("#txtDateFrom").blur(function () {
                CheckFromDate();
            });
            $("#txtDateTo").blur(function () {
                CheckToDate();
            });
            //$("#btnExportPdf").click(function (e) {
            //    ExportToPdf();
            //    e.preventDefault();
            //});
        });
    </script>
</head>


<body onload="InitializeMenuArea();addhandlers(document.all);">
    <div style="z-index: 1; left: 35px; visibility: visible; width: 95%; position: absolute; top: 5px">
        <form id="frmDPSummary" method="post" runat="server">
            <table id="MainPanel" cellspacing="0" cellpadding="0" width="100%" border="0">
                <tr>
                    <td>
                        <asp:Label ID="lblTitle" runat="server" Height="20px" Font-Size="X-Small" Font-Bold="True">DP Summary Report</asp:Label></td>
                </tr>
                <tr>
                    <td>&nbsp;From Date 
                        <%--<input class="inputtext" id="txtDateFrom" size="6" onblur="CheckDate();" value="dd/mm/yyyy" style="width: 100px; height: 20px" maxlength="10" name="txtDateFrom" runat="server" />&nbsp;To--%>
                        <INPUT class="inputtext" id="txtDateFrom" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10" value="dd/mm/yyyy" name="Text3" runat="server" />	&nbsp;To
                        <INPUT class="inputtext" id="txtDateTo" style="WIDTH: 75px; HEIGHT: 20px" type="text" onblur="CheckToDate();"
							maxLength="10" value="dd/mm/yyyy" name="Text3" runat="server" />
							<%--<input class="inputtext" id="txtDateTo" value="dd/mm/yyyy" maxlength="10" onblur="CheckToDate();" style="width: 100px; height: 20px" type="text" name="txtDateTo" runat="server" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <select id="ddlBarType" class="InputSelect" style="display:none;" name="ddlBarType" runat="server">
                                <option value="false">Normal Bar</option>
                                <option value="true">Stacked Bar</option>
                            </select>
                        <input id="cmdView" style="width: 80px; height: 20px" type="submit" value="View Report"  name="cmdView" runat="server" />
                        <input id="btnExportExcel" style="width: 80px; height: 20px" type="submit" value="Export Excel" name="btnExportExcel" runat="server" />
                       <%-- <input id="btnExportPdf" style="width: 80px; height: 20px" type="submit" value="Export HTML" name="btnExportPdf" runat="server" />--%>
                        <asp:Label ID="lblMessage" runat="server" CssClass="clsMsg" Width="464px" ForeColor="Red"></asp:Label>
                    </td>
                </tr>
            </table>
            <div id="dvContent" style="height: 550px; display:none;">
                <div id="graph" class="graph" style="height: 400px;"></div>
                <div id="graphDay" class="graph" style="height: 400px;"></div>
                <div id="graphDonutContainer">
                    <div id="graphDonut" class="graph" style="height: 400px;"></div>
                    <div id="graphDonutTitle" class="graph"></div>
                </div>
                <div id="legend" class="legend"></div>
            </div>
            <div id="dialog" title="Confirmation Box!!"></div>
            <div id="gridDPsummaryReport" style="overflow: scroll;">
                <%--<table id="gridDPsummaryReport" cellpadding="0" cellspacing="0" style="width: 100%;"></table>--%>
            </div>
            <%--<div id="editor"></div>
            <p>Only for display and not in pdf</p>--%>
            <asp:HiddenField ID="hdnyKeys" Value="" runat="server" />
            <asp:HiddenField ID="hdnJSONPointsBar" Value="" runat="server" />
        </form>
    </div>
</body>
</html>
