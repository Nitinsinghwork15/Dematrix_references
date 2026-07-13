<%@ Page Language="C#" AutoEventWireup="false" CodeBehind="FRM_ViewUCCMappingDetails.aspx.cs" Inherits="eDPBOS.NSDL.FRM_ViewUCCMappingDetails" %>

<!DOCTYPE  PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title>UCC Link-DeLink Details</title>
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <script language="Javascript" src="../NSDL/scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script language="Javascript" src="scripts/IndividualAccnt.js"></script>
    <script> 
        var accntType = "";
        var accntSubType = "";

        function body_onload() {
            //populatelstAccntType();
            //lstAcctSubType_onchange();
            //if(document.all("HdnAcctTypeValue").value != "")
            //document.all("lstAccntType").value=document.all("HdnAcctTypeValue").value;
        }
        function cmdViewClick() {
            if (document.all("htxtSelectedItem").value == "") {
                alert("Please Select Record To View");
                return false;
            }
            else
                return true;
        }
        function cmdClear_onClick() {

            document.all("txtFromDate").value = "dd/mm/yyyy";
            document.all("txtToDate").value = "dd/mm/yyyy";
            document.all("txtPAN").value = "";
            document.all("txtClientId").value = "";
            document.all("txtUCC").value = "";

        }
        function cmdCancel_onClientClick() {
            var numOfElements;
            var count;

            chkCollection = document.getElementsByName("chkCancel");
            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked)
                    return true;

            }
            alert("Please select record(s) to Cancel ");
            return false;
        }
        function cmdAuthorise_onClientClick() {
            var numOfElements;
            var count;

            if (trim(document.all("hdnCurrentUserId").value) == trim(document.all("hdnEntryBy").value)) {
                alert("Maker and Checker cannot be same.");
                return false;
            }

            chkCollection = document.getElementsByName("chkStatus");
            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked)
                    return true;

            }
            alert("Please select record(s) to release ");
            return false;
        }
        function cmdDeLink_onClientClick() {
            var numOfElements;
            var count;

            //if (trim(document.all("hdnCurrentUserId").value) == trim(document.all("hdnEntryBy").value)) {
            //    alert("Maker and Checker cannot be same.");
            //    return false;
            //}

            chkCollection = document.getElementsByName("chkStatus");
            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked)
                    return true;

            }
            alert("Please select record(s) to DeLink ");
            return false;
        }

        function onClick_cmdToggleFilerView() {
            var fltrDlg;
            fltrDlg = document.all("pnlPOASignatoryAccountsearch")
            if (fltrDlg.style.display == "none") {
                fltrDlg.style.display = "inline";
                document.all("cmdToggleFilerView").innerHTML = "-";
                document.all("hdnPanelDisplay").value = "inline";
            }

            else {
                fltrDlg.style.display = "none";
                document.all("cmdToggleFilerView").innerHTML = "+";
                document.all("hdnPanelDisplay").value = "none";
            }

            return;
        }

        function cmdSearchClientAcct_onClick() {
            var sRetValue = true
            var FromDate = document.all("txtFromDate").value;
            var ToDate = document.all("txtToDate").value;
            var sError = "";

            if (!ValidateDate(FromDate)) {
                sError = sError + "Invalid Serach Filter From Date";
            }

            if (!ValidateDate(ToDate)) {
                sError = sError + " Invalid Serach Filter To Date";
            }


            if ((FromDate == "dd/mm/yyyy" && ToDate != "dd/mm/yyyy") || (ToDate == "dd/mm/yyyy" && FromDate != "dd/mm/yyyy")) {
                sError = sError + "Enter Valid Date Range";
            }

            if ((isDate(FromDate, 'dd/mm/yyyy')) && isDate(ToDate, 'dd/mm/yyyy')) {
                if (!compareDates(FromDate, ToDate)) {
                    sError = sError + "To Date Must be Greater than From Date";

                }
            }

            if (sError != "") {
                alert(sError);
                return false;
            }
            else
                return true;
        }
        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];

                // Dates        
                if (e.name == "txtExecutionDate") {
                    //old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
                    e.onkeydown = new Function("date_onkeydown();");
                }

                if (e.name == "txtAcctId") {
                    e.onkeypress = new Function("eventHandler('NUMBER','')");
                }
                if (e.name == "txtClientId") {
                    e.onkeypress = new Function("eventHandler('NUMBER_FILTER')");
                }
                else if (e.name == "txtLocation") {
                    e.onkeypress = new Function("eventHandler('FILTER')");
                }
                else if (e.name == "txtPAN") {
                    e.onkeypress = new Function("eventHandler('PAN','')");
                }


            }
            InitializeMenuArea();
            return true;
        }
        function cmdView_Onclick() {
            var ExpType = "";
            ExpType = "PDF";

            var xml1 = "";
            //Display=document.all("DisplayType").value;
            var ClientId = "";
            var ClientIdDesc = "";
            var ClientName = "";
            if (document.all("hdnClientId").value != "") {
                ClientId = document.all("hdnClientId").value;
                ClientIdDesc = document.all("hdnClientId").value;
            }
            else {
                ClientId = "";
                ClientIdDesc = "";
            }
            if (document.all("hdnClientName").value != "") {
                ClientName = document.all("hdnClientName").value;
            }
            else {
                ClientName = "";
            }

            xml1 += "<REQUEST>";
            xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
            xml1 += ExpType;
            xml1 += "\" RPTNAME=\"RPT_ClientModifedDetails.rpt\">";
            xml1 += "<PARAMETERS>";
            xml1 += "<PARAM NAME=\"@CLIENT_ID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"1\" />";
            xml1 += "</PARAMETERS>";
            xml1 += "<FORMULAFIELDS>";
            xml1 += "<FRMFLD NAME=\"sClientId\" VALUE=\"" + ClientId + "\" />";
            xml1 += "<FRMFLD NAME=\"sClientName\" VALUE=\"" + ClientName + "\" />";
            xml1 += "</FORMULAFIELDS>";
            xml1 += "<DISPLAYSETTING TYPE=\"" + "VIEW" + "\" />";
            xml1 += "</REPORT>";
            xml1 += "</REQUEST>";
            //alert(xml1);
            document.all("RptXml").value = escape(xml1);
            return true;
        }
        function ValidateDebarredPAN_Name(AcctId) {
            var strBankAcctCSV = AcctId + ",,,";
            var PANNo = "" + ",,";
            var strHolderNameCSV = "RELEASE" + ",,,";

            GET_DECRIPTION_FOR_CODE('', 'VALIDATEBANKACCTNO', strBankAcctCSV + "," + PANNo + "," + strHolderNameCSV, 'hdnPANNameChkMsg');

            var sMsg = document.all("hdnPANNameChkMsg").value;
            if (sMsg != "") {
                var bConfirm = confirm(sMsg);
                if (!bConfirm) {
                    return false;
                }
                else {
                    return true;
                }
            }
            else {
                return true;
            }
        }

    </script>

</head>
<body onload="addhandlers(document.all);body_onload();">
    <div style="z-index: 1; left: 50px; visibility: visible; width: 95%; position: absolute; top: 10px">
        <form id="POASignatoryAccounts" method="post" runat="server">
            <table id="pnlClientAcounts" cellspacing="0" cellpadding="0" width="100%" align="left"
                border="0">
                <tr>
                    <td valign="top" align="left">
                        <button class="inputButton" style="width: 20px; height: 20px" onclick="onClick_cmdToggleFilerView()"
                            name="cmdToggleFilerView" type="button">
                            -</button>&nbsp;
                        <input id="hdnHelpFileName" style="width: 105px; height: 19px" type="hidden" size="12"
                            value="../NSDL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<input id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:Label ID="lblTitle" runat="server" Font-Bold="True" Font-Size="Small" Width="507px" CssClass="PageTitle">UCC Link-DeLink Details</asp:Label></td>
                </tr>
                <tr>
                    <td valign="top">
                        <table style="width: 100%" cellspacing="1" cellpadding="1" width="695" border="0">
                            <tbody>
                                <tr>
                                    <td>
                                        <table id="TABLE_1" cellspacing="0" cellpadding="0" width="100%" border="1">
                                            <tr>
                                                <td>
                                                    <!--- filter Table -->
                                                    <table id="pnlPOASignatoryAccountsearch" cellspacing="0" cellpadding="0" width="100%" border="0"
                                                        runat="server" designtimedragdrop="270">
                                                        <tbody>
                                                            <tr>
                                                                <td style="width: 140px">Client ID</td>
                                                                <td style="width: 178px">
                                                                    <input class="inputtext" id="txtClientId" style="width: 110px; height: 20px" type="text" maxlength="8"
                                                                        size="13" name="txtClientId" runat="server">&nbsp;</td>
                                                                <td style="width: 147px; height: 16px">PAN</td>
                                                                <td style="width: 448px; height: 16px">
                                                                    <input class="inputtext" id="txtPAN" style="width: 110px; height: 20px" type="text" maxlength="10"
                                                                        size="13" name="txtPAN" runat="server"><asp:Label ID="lblStatus" runat="server" Width="45px"></asp:Label>
                                                                </td>
                                                                <td></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 147px">UCC</td>
                                                                <td style="width: 448px">
                                                                    <input class="inputtext" id="txtUCC" style="width: 110px; height: 20px" type="text" maxlength="11"
                                                                        size="13" name="txtUCC" runat="server"></td>
                                                                <td style="width: 140px">Entry From</td>
                                                                <td style="width: 178px">
                                                                    <input class="InputText" id="txtFromDate" style="width: 80px; height: 20px" type="text"
                                                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To<input class="InputText" id="txtToDate" style="width: 76px; height: 20px" type="text" maxlength="10"
                                                                            size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
                                                                <td></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 553px" colspan="2"></td>
                                                                <td align="right" colspan="3">&nbsp;<input class="inputButton" id="cmdSearchClientAcct" style="width: 90px; height: 20px" accesskey="e"
                                                                    onclick="return cmdSearchClientAcct_onClick()" type="submit" value="Search" name="Submit1" runat="server">
                                                                    <input type="button" class="inputButton" id="cmdExportToExcel" value="Export Excel" name="Export Excel" style="width: 95px; height: 20px" runat="server" />
                                                                    <input class="inputButton" id="cmdClear" style="width: 80px; height: 20px" accesskey="c"
                                                                        onclick="return cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
                                        <table id="Table4" style="width: 100%" cellspacing="0" cellpadding="0" border="1">
                                            <tr>
                                                <td style="height: 43px">
                                                    <asp:Button ID="cmdModify" AccessKey="m" runat="server" Width="80px" CssClass="inputButton"
                                                        Height="20px" Text="Modify"></asp:Button>&nbsp;<asp:Button ID="cmdView" AccessKey="v" runat="server" Width="80px" CssClass="inputButton" Height="20px"
                                                            Text="View"></asp:Button>&nbsp;<asp:Button ID="cmdAuthorise" AccessKey="l" runat="server" Width="80px" CssClass="inputButton"
                                                                Height="20px" Text="Release"></asp:Button>&nbsp;<asp:Button ID="cmdDeLink" AccessKey="l" runat="server" Width="80px" CssClass="inputButton"
                                                                    Height="20px" Text="DeLink"></asp:Button>&nbsp;<%--<asp:button id="cmdReject" accessKey="j" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="Reject"></asp:button>&nbsp;--%><asp:Button ID="cmdCancel" AccessKey="x" runat="server" Width="80px" CssClass="inputButton"
                                                                Height="20px" Text="Cancel"></asp:Button>
                                                    <input id="htxtLastModifiedOn" style="width: 32px" type="hidden" size="1" runat="server"><input id="htxtCommand" style="width: 30px" type="hidden" size="1" name="htxtCommand" runat="server"><input id="hdnBoStatus" style="width: 24px; height: 19px" type="hidden" size="1" name="hdnBoStatus"
                                                        runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
														<input id="hdnBDOPId" style="width: 30px" type="hidden" size="1" name="hdnBDOPId" runat="server">&nbsp;
														<input id="hdnCurrentUserId" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnCurrentUserId"
                                                            runat="server"><input id="hdnNumberOfRecords" style="width: 34px; height: 19px" type="hidden" size="1"
                                                                name="hdnNumberOfRecords" runat="server"><input id="hdnClientId" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                                                                    name="hdnClientId" runat="server">
                                                    <input id="hdnEntryBy" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnEntryBy"
                                                        runat="server"><input id="hdnCurrentPage" style="width: 16px; height: 19px" type="hidden" size="1" runat="server">&nbsp;<input id="htxtSelectedItem" style="width: 35px" type="hidden" size="1" name="htxtSelectedItem"
                                                            runat="server"><input id="hdnLastPage" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnLastPage"
                                                                runat="server">&nbsp;&nbsp; 
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="height: 22px">
                                                    <asp:Button ID="cmdFirst" AccessKey="[" runat="server" CssClass="InputButton" Width="20px" Height="20px"
                                                        Text="<<" Visible="False"></asp:Button>&nbsp;<asp:Button ID="cmdPrev" runat="server" Width="20px" CssClass="inputButton" Height="20px" Text="<"
                                                            Visible="False" AccessKey=","></asp:Button>&nbsp;
														<asp:Label ID="currentpg" runat="server" Width="16px" Visible="False">0</asp:Label><asp:Label ID="TotalPg" runat="server" Width="19px" Visible="False">0</asp:Label>&nbsp;<asp:Label ID="lblPageDetails" runat="server" Width="144px"></asp:Label><asp:Button ID="cmdNext" runat="server" Width="20px" CssClass="inputButton" Height="20px" Text=">"
                                                            Visible="False" AccessKey="."></asp:Button>
                                                    <asp:Button ID="cmdLast" AccessKey="]" runat="server" CssClass="InputButton" Width="20px" Height="20px"
                                                        Text=">>" Visible="False"></asp:Button><asp:Label ID="lblTotRecs" runat="server" Width="360px"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <p>
                                                        <asp:Xml ID="XmlClientAccountLookup" runat="server" TransformSource="css/ClientAccountHelpList.xslt"></asp:Xml>
                                                    </p>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:Label ID="lblMsg" runat="server" Width="476px" CssClass="clsmsg" ForeColor="Red"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div>
                                                        <asp:Button ID="cmdForceRelease" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
                                                            Text="Force Release" Visible="False"></asp:Button>
                                                    </div>
                                                </td>
                                            </tr>
                                        </table>
                                        <p>&nbsp;</p>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <div>&nbsp;</div>
                    </td>
                </tr>
            </table>
        </form>
    </div>

</body>
</html>
