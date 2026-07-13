<%@ Page Language="c#" CodeBehind="SlipBookRequisition.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.SlipBookRequisition" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>InwardSlips</title>
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script>
        function cmdClear_onClick() {
            document.all("txtLocation").value = "";
            document.all("txtLocationName").value = "";
            var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            document.all("rdClient").checked = true;
            document.all("txtSearchRequesterId").value = "";
            document.all("ddlInstCodeSearch").value = "ALL";
            document.all("lstsStatus").value = "ALL";
            document.all("txtRecievedOnFrom").value = businessdate;
            document.all("txtRecievedOnTo").value = businessdate;
            //alert(businessdate);
        }

        function cmdSearch_click() {
            if (Date.parse(document.all("txtRecievedOnFrom").value) > Date.parse(document.all("txtRecievedOnTo").value)) {
                alert("From date should be less than To date.");
                //document.all("pnlSearch").style["display"]="none"; 
                return false;
            }
        }
        function optPOA_Click(bFlag) {
            document.all("txtRequesterId").onkeypress = new Function("eventHandler('SLIP')");
            document.all("txtRequesterId").maxLength = 16;
        }
        function optClient_Click(bFlag) {
            document.all("txtRequesterId").onkeypress = new Function("eventHandler('NUMBER')");
            document.all("txtRequesterId").maxLength = 8;
        }
        // added by jigar on 13-dec-2005
        function getSignatureClientId() {
            return document.all("txtRequesterId").value;
        }
        //end	
        function cmdSearchLocations_onclick() {
            var sUserId;
            var retVal;
            retVal = window.showModalDialog("../Core/frameLocationHelpList.htm");

            if (retVal == null)
                return;
            if (retVal != null) {
                document.all("txtLocation").value = retVal.LocationId;
                document.all("txtLocationName").value = retVal.LocationName;
            }

        }
        function SetControlFocus(ctrl) {
            if (trim(document.all(ctrl.id).value).length == 0)
                document.all(ctrl.id).value = "";
        }

        function SetBlankValue(ctrl) {
            var txt = document.all(ctrl.id).value;

            if (trim(txt).length == 0)
                document.all(ctrl.id).value = "         ";
        }

        function body_onload() {
            var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            document.all("txtReceivedOn").value = businessdate + ' ' + document.all("txtReceivedOn").value;
            var txtSeries = document.all("txtSeries");
            var txtRecievedOnFrom = document.all("txtRecievedOnFrom");
            var txtRecievedOnTo = document.all("txtRecievedOnTo");
        }

        function cmdSearchSlipBookRequests_onclick() {
            var retVal;
            retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm");
            if (retVal != null) {

            }

        }

        function chkNoOfBooks() {
            var instcode = document.all("ddlInstCode").value;

            if (instcode == "A" || instcode == "B" || instcode == "W") {
                document.all("txtNoOfBooks").value = "01";
                event.keyCode = 0;
            }
        }




        function validateEntry(cmdFlag) {

            if (document.all("optClient").checked == true) {
                if (!GET_DECRIPTION_FOR_CODE('OUTSTANDING', 'OUTSTANDING', document.all('txtRequesterId').value, '')) {
                    return false;
                }
            }

            var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            var futureRecdOnErrFlag = 0;
            var sErrors = "";

            if (document.all("optClient").checked) {
                if (trim(document.all("txtRequesterId").value) == "")
                    sErrors = sErrors + "\nMissing Client Id";
                if (document.all("txtRequesterId").value.length < 8)
                    sErrors = sErrors + "\nEnter 8 Digits Client Id";
            }
            if (document.all("optPOA").checked) {
                if (trim(document.all("txtRequesterId").value) == "")
                    sErrors = sErrors + "\nMissing POA Id";
            }
            // added by priya
            if (document.all("optDDPI").checked) {
                if (trim(document.all("txtRequesterId").value) == "")
                    sErrors = sErrors + "\nMissing DDPI Id";
            }

            var NoOfBooks = document.all("txtNoOfBooks").value;
            if (NoOfBooks == '')
                sErrors = sErrors + "\n" + "Missing No. Of Books";
            else {
                if (NoOfBooks <= 0)
                    sErrors = sErrors + "\n" + "Invalid No. Of Books";
            }


            var BookSize = document.all("txtBookSize").value;
            if (BookSize == '')
                sErrors = sErrors + "\n" + "Missing Book Size";
            else {
                if (BookSize <= 0)
                    sErrors = sErrors + "\n" + "Invalid Book Size";
            }


            var RecdDate = document.all("txtReceivedOn").value.substring(0, 10);
            if (document.all("txtReceivedOn").value == "") {
                sErrors = sErrors + "\n" + "Invalid Received on Date";
                futureRecdOnErrFlag = 1;
            }
            else if (!isDate(RecdDate, "dd/MM/yyyy")) {
                sErrors = sErrors + "\n" + "Invalid Received on Date";
                futureRecdOnErrFlag = 1;
            }
            else {
                if (!compareDates(RecdDate, BusinessDate)) {
                    sErrors = sErrors + "\n" + "Invalid Received on Date, future date not allowed";
                    futureRecdOnErrFlag = 1;
                }
            }

            if (sErrors == "") {
                return true;
            }
            else {
                alert(sErrors);
                if (futureRecdOnErrFlag == 1 && cmdFlag == "SAVE") {
                    RecdOnDateTime = document.all("txtReceivedOn").value;
                    RecdOnDateTime = RecdOnDateTime.replace(RecdOnDateTime.substring(0, 11), '');
                    document.all("txtReceivedOn").value = BusinessDate + ' ' + RecdOnDateTime;;
                }
                return false;

            }
        }


        function cmdNew_Click() {
            document.all("optClient").checked = true;
            document.all("txtRequesterId").value = '';
            document.all("txtNoOfBooks").value = '01';
            document.all("txtBookSize").value = '';
            document.all("txtInstType").style.display = "none";
            document.all("txtInstType").style.visibility = "hidden";
            document.all("ddlInstCode").style.visibility = "visible";
            document.all("ddlInstCode").style.display = "block";
            document.all("ddlInstCode").value = "E";
            document.all("txtInstType").value = '';
            document.all("txtReceivedOn").value = '';
            document.all("cmdSave").disabled = false;
            //txtReceivedOn
            try {
                document.all("cmdDelete").disabled = "disabled";
                document.all("cmdUpdate").disabled = "disabled";
            }
            catch (e) { }
            return true;
        }

        ////
        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                if (e.type == "text") {
                    //SetBlankValue(e);
                    //  e.onfocus = new Function ("SetControlFocus(this)") ;	
                    //  e.onblur = new Function ("SetBlankValue(this)") ;	
                }

                // Dates        
                if (e.name == "txtRecievedOnFrom" ||
                    e.name == "txtExecutionDate" ||
                    e.name == "txtRecievedOnTo") {

                    e.onkeydown = new Function("date_onkeydown();");
                }
                // numbers  

                else if (e.name == "txtNoOfBooks" || e.name == "txtBookSize" || e.name == "txtRequesterId" || e.name == "txtSearchRequesterId" || e.name == "txtLocation") {
                    e.onkeypress = new Function("eventHandler('NUMBER')");
                }
                else if (e.name == "txtLocation" || e.name == "txtSearchRequesterId") {
                    e.onkeypress = new Function("eventHandler('FILTER')");
                }

            }
            return true;
        }
        /////

        document.onkeydown = function () {

            if (window.event && window.event.keyCode == 116) { // Capture and remap F5
                window.event.keyCode = 505;
            }

            if (window.event && window.event.keyCode == 505) { // New action for F5
                //alert('F5 key was pressed');
                return false;
                // Must return false or the browser will refresh anyway
            }
        }

        function cmdDelete_OnClick() {
            var RetVal = confirm("Are you sure, you want to delete an entry");
            //alert("RetVal: "+RetVal);
            //if(

            return RetVal;

        }
    </script>
    <style type="text/css">
        .auto-style1 {
            height: 25px;
        }
    </style>
</head>
<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
    <div style="z-index: 1; left: 40px; visibility: visible; width: 95%; position: absolute; top: 10px">
        <form id="InwardSlips" method="post" runat="server">
            <table id="Table2" style="width: 100%" cellspacing="0" cellpadding="0" align="center" border="0">
                <tr>
                    <td align="left">
                        <asp:Label ID="lblTitle" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small"
                            CssClass="pageTitle"> Slip Book Requisition</asp:Label></td>
                </tr>
                <tr>
                    <td align="left">
                        <asp:Label ID="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:Label></td>
                </tr>
                <tr>
                    <td>
                        <table style="border-right: 1px solid; border-top: 1px solid; border-left: 1px solid; width: 100%; border-bottom: 1px solid"
                            bordercolor="black">
                            <tr>
                                <td>
                                    <table id="Table4" style="border-right: 1px solid; border-top: 1px solid; border-left: 1px solid; width: 100%; border-bottom: 1px solid"
                                        cellspacing="0" cellpadding="1" width="100%" border="1">
                                        <tr>
                                            <td style="height: 23px">Issue Type</td>
                                            <td style="height: 23px">
                                                <input id="optClient" onclick="optClient_Click(this.checked)" type="radio" checked value="optClient"
                                                    name="optIssueType" runat="server">&nbsp;Client&nbsp;&nbsp;&nbsp;
                                                <input id="optPOA" onclick="optPOA_Click(this.checked)" type="radio" value="optPOA" name="optIssueType"
                                                    runat="server">POA&nbsp;&nbsp;&nbsp;
                                                <input id="optDDPI" onclick="optPOA_Click(this.checked)" type="radio" value="optDDPI" name="optIssueType"
                                                    runat="server">DDPI
                                            </td>
                                            <td style="height: 23px">Client/POA/DDPI Id</td>
                                            <td style="width: 105px; height: 23px">
                                                <input class="InputText" id="txtRequesterId" style="width: 107px; height: 20px" type="text"
                                                    maxlength="8" size="12" name="txtRequesterId" runat="server"></td>
                                            <td style="height: 23px"></td>
                                            <td style="height: 23px"></td>
                                            <td style="height: 23px"></td>
                                        </tr>
                                        <tr>
                                            <td>Instruction Type&nbsp;</td>
                                            <td>
                                                <input class="InputText" id="txtInstType" style="display: none; visibility: hidden; width: 182px; height: 20px"
                                                    readonly type="text" size="25" name="Text1" runat="server"><select id="ddlInstCode" name="ddlInstCode" runat="server"></select></td>
                                            <td>No Of Books</td>
                                            <td style="width: 105px">
                                                <input class="InputText" id="txtNoOfBooks" style="width: 84px; height: 20px" type="text"
                                                    maxlength="5" size="8" value="01" name="txtNoOfBooks" runat="server" width="70px"></td>
                                            <td>Book Size</td>
                                            <td>
                                                <input class="InputText" id="txtBookSize" style="width: 62px; height: 20px" type="text"
                                                    maxlength="4" size="5" name="txtNoOfBooks" runat="server" width="72px"></td>
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td>Received On</td>
                                            <td>
                                                <input class="InputText" id="txtReceivedOn" style="height: 20px" type="text" maxlength="19"
                                                    size="19" name="txtReceivedOn" runat="server" width="70px"></td>
                                            <td></td>
                                            <td colspan="3"></td>
                                            <td></td>
                                        </tr>
                                        <tr>
                                            <td></td>
                                            <td>&nbsp;&nbsp;</td>
                                            <td align="right" colspan="5">
                                                <input id="hdnRequestId" style="width: 14px; height: 19px" type="hidden" size="1" name="Hidden1"
                                                    runat="server">&nbsp;
                                                <input class="inputbutton" id="cmdNew" style="width: 80px; height: 20px" accesskey="N"
                                                    onclick="return cmdNew_Click();" type="submit" value="New" name="cmdNew" runat="server">
                                                <input class="InputButton" id="cmdSave" style="width: 80px; height: 20px" accesskey="S"
                                                    onclick="return validateEntry('SAVE');" type="submit" value="Save" runat="server">
                                                <input class="inputbutton" id="cmdUpdate" style="width: 80px; height: 20px" disabled accesskey="U"
                                                    onclick="return validateEntry('UPDATE')" type="submit" value="Update" name="Submit1"
                                                    runat="server">
                                                <input class="inputbutton" id="cmdDelete" style="width: 80px; height: 20px" disabled accesskey="D"
                                                    onclick="return cmdDelete_OnClick()" type="submit" value="Delete" name="cmdDelete" runat="server">
                                                <input id="hdnTimeStamp" style="width: 17px; height: 19px" type="hidden" size="1" name="hdnTimeStamp"
                                                    runat="server" width="0px"></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                        <asp:Label ID="Label1" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle">View  Slip  Book Requests</asp:Label>
                        <table style="border-right: 1px solid; border-top: 1px solid; border-left: 1px solid; width: 100%; border-bottom: 1px solid"
                            bordercolor="black">
                            <tr>
                                <td>
                                    <table id="Table3" style="border-right: 1px solid; border-top: 1px solid; border-left: 1px solid; width: 100%; border-bottom: 1px solid"
                                        cellspacing="0" cellpadding="0" width="604" border="1">
                                        <tr>
                                            <td style="height: 22px">Instruction&nbsp;Type&nbsp; &nbsp;&nbsp;
													<asp:DropDownList ID="ddlInstCodeSearch" runat="server"></asp:DropDownList></td>
                                            <td style="height: 22px">Issue Type&nbsp;&nbsp;&nbsp;<input id="rdClient" type="radio" checked value="optClient" name="optIssueType1" runat="server">&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp;
													<input id="rdPOA" type="radio" value="optPOA" name="optIssueType1" runat="server">
                                                &nbsp;POA&nbsp;&nbsp;&nbsp;&nbsp;
													<input id="rdDDPI" type="radio" value="optDDPI" name="optIssueType1" runat="server">
                                                &nbsp;DDPI

                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Requester&nbsp;Id&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                                <input class="InputText" id="txtSearchRequesterId" style="width: 107px; height: 20px" type="text"
                                                    maxlength="8" size="8" name="txtSearchRequesterId" runat="server"></td>
                                            <td align="left">Location &nbsp;
                                                <input class="inputtext" id="txtLocation" style="width: 110px; height: 20px" type="text"
                                                    maxlength="6" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation" runat="server">
                                                <input class="inputbutton" id="cmdSearchLocations" style="width: 20px; height: 20px" onclick="cmdSearchLocations_onclick()"
                                                    type="button" value="..." name="cmdSearchLocations" runat="server">
                                                <input class="inputtext" id="txtLocationName" style="width: 124px; height: 20px" disabled
                                                    readonly type="text" maxlength="15" size="15" name="txtLocationName" runat="server">&nbsp;</td>
                                        </tr>
                                        <tr>
                                            <td>Recvd.&nbsp;Date From&nbsp;&nbsp;
                                                <input class="InputText" id="txtRecievedOnFrom" style="width: 81px; height: 20px" type="text"
                                                    maxlength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;To
													<input class="InputText" id="txtRecievedOnTo" style="width: 82px; height: 20px" type="text"
                                                        maxlength="10" size="8" value="dd/mm/yyyy" name="Text2" runat="server"></td>
                                            <td>Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<select id="lstsStatus" style="width: 118px" tabindex="12" name="lstStatus" runat="server">
                                                <option value="ALL" selected>ALL</option>
                                                <option value="Y">Issued</option>
                                                <option value="N">Pending</option>
                                            </select></td>
                                            <td align="right" colspan="2">&nbsp;&nbsp;</td>
                                        </tr>
                                        <tr>
                                            <td class="auto-style1"></td>
                                            <td align="right" colspan="2" class="auto-style1">
                                                <asp:Button ID="cmdSearch" AccessKey="E" runat="server" Width="80px" CssClass="InputButton"
                                                    Text="Search" Height="20px"></asp:Button>&nbsp;<input class="InputButton" id="cmdCancel" style="width: 72px; height: 20px" accesskey="N"
                                                        onclick="cmdClear_onClick();" tabindex="8" type="button" value="Cancel" name="cmdCancel" runat="server">
                                                <input id="hdnPagesize" style="width: 14px; height: 19px" type="hidden" size="1" value="500" name="hdnPagesize"
                                                    runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">
                                                <asp:Button ID="cmdFirst" AccessKey="{" designtimesp="10515" runat="server" CssClass="InputButton"
                                                    Width="24px" Height="18px" Text="<<"></asp:Button>&nbsp;<asp:Button ID="CmdPrev" AccessKey="<" runat="server" Width="24px" CssClass="Inputbutton" Text="<"
                                                        Height="18px" CausesValidation="False"></asp:Button>&nbsp;Total Records Per Page
                                                <select id="ddlTotalrecoredperpage" style="width: 50px" tabindex="12" name="lstStatus" runat="server">
                                                    <option value="10" selected>10</option>
                                                    <option value="50">50</option>
                                                    <option value="100">100</option>
                                                    <option value="200">200</option>
                                                    <option value="300">300</option>
                                                    <option value="400">400</option>
                                                    <option value="500">500</option>
                                                </select>
                                                Page
													<asp:Label ID="currentpg" runat="server" Width="21px">1</asp:Label>&nbsp;of&nbsp;
													<asp:Label ID="TotalPg" runat="server" Width="23px">1</asp:Label>&nbsp;&nbsp;
													<asp:Button ID="cmdNext" AccessKey=">" runat="server" Width="26px" CssClass="Inputbutton" Text=">"
                                                        Height="18px" CausesValidation="False"></asp:Button>
                                                <asp:Button ID="cmdLast" AccessKey="}" designtimesp="10520" runat="server" CssClass="InputButton"
                                                    Width="23px" Height="18px" Text=">>"></asp:Button></td>


                                        </tr>
                                        <tr>
                                            <td colspan="2">
                                                <asp:Xml ID="xmlSlipBookRequisition" runat="server" TransformSource="css/SlipBookRequests.xslt"></asp:Xml></td>
                                        </tr>
                                        <tr>
                                            <td align="right" colspan="2"></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </form>
    </div>
</body>
</html>
