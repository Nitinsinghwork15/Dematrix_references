<%@ Page Language="c#" CodeBehind="frmIssueSlipsForRequisition.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmIssueSlipsForRequisition" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>frmIssueSlipsForRequisition</title>
    <meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>

    <script language="Javascript" src="../core/scripts/util.js"></script>

    <script language="Javascript" src="scripts/util.js"></script>

    <script language="Javascript" src="../core/scripts/util.js"></script>

    <script language="Javascript" src="scripts/tabsheet.js"></script>

    <script language="Javascript" src="scripts/IndividualAccnt.js"></script>

    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>

    <script>	


        function SelectAll() {

            for (var i = 0; i < document.all.length; i++) {
                var e = document.all(i);
                if (e.name == 'chkIssueSlip') {	//alert(document.all.length);
                    e.checked = document.all("chkSelectAll").checked;

                }
            }
        }


        function IsSlipSelected() {
            var chkFlag = 0;
            for (var i = 0; i < document.getElementsByName("chkIssueSlip").length; i++) {
                if (document.getElementsByName("chkIssueSlip").item(i).checked) {
                    chkFlag = 1;
                    break;
                }

            }

            if (chkFlag == 0) {
                alert("Please select Client(s) to be slip book Issued.");
                return false;
            }
            return true;
        }


        function cmdSearch_onClick() {
            sFromDate = document.all("txtFromDate").value;
            sToDate = document.all("txtTodate").value;
            var retValCompare = false;
            var sClientList = "";
            var sError = ""


            if (document.all("optClientsSelected").checked) {

                for (var j = 0; j < document.all("lstClients").length; j++) {
                    if (document.all("lstClients")(j).text != "") {
                        sClientList += document.all("lstClients")(j).text + ",";

                    }

                }

                if (sClientList == "") {
                    sError = sError + "Enter Selective Clients.\n";
                    document.all("hdnClientList").value = "";
                    document.all("txtSingleClient").focus();
                }
                else {
                    sClientList = sClientList.substring(0, sClientList.length - 1);
                    document.all("hdnClientList").value = sClientList;
                }
            }


            //var someVarName = sClientList;
            //var aa    = localStorage.setItem("someVarKey", someVarName);


            if (((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != "")) || ((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == ""))) {
                alert("From client id and To client id are mandatory fields.");
                document.all("pnlSearch").style["display"] = "none";
                return false;
            }
            else if (((document.all("txtFromDate").value == "dd/mm/yyyy") && (document.all("txtTodate").value != "dd/mm/yyyy")) || ((document.all("txtFromDate").value != "dd/mm/yyyy") && (document.all("txtTodate").value == "dd/mm/yyyy"))) {
                alert("Requisition From date and To date are mandatory fields.");
                document.all("pnlSearch").style["display"] = "none";
                return false;
            }
            else if (((document.all("TxtReqFrom").value == "") && (document.all("TxtReqTo").value != "")) || ((document.all("TxtReqFrom").value != "") && (document.all("TxtReqTo").value == ""))) {
                alert("Requisition From and Requisition To are mandatory fields.");
                document.all("pnlSearch").style["display"] = "none";
                return false;
            }

            else if (parseInt(document.all("TxtReqFrom").value) > parseInt(document.all("TxtReqTo").value)) {
                alert("From Requisition should be less than To Requisition.");
                document.all("pnlSearch").style["display"] = "none";
                return false;
            }

            else if (document.all("txtFromClientId").value != "" || document.all("txtToClientId").value != "") {
                if (document.all("txtFromClientId").value.length < 8 || document.all("txtToClientId").value.length < 8) {
                    alert("Enter 8 digits Client Id.");
                    document.all("pnlSearch").style["display"] = "none";
                    return false;
                }


                if (parseInt(document.all("txtFromClientId").value) > parseInt(document.all("txtToClientId").value)) {
                    alert("From client Id should be less than To client id.");
                    document.all("pnlSearch").style["display"] = "none";
                    return false;
                }
            }

            else if (sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy") {
                retValCompare = compareDates(sFromDate, sToDate);
                if (!retValCompare) {
                    alert("From Date cannot be greater than To Date.");
                    return false;
                }
            }
            else {
                return true;
            }
        }


        function cmdSearchClientIDTo_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = "All";
            retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal == null) {
                return;
            }
            document.all("txtToClientId").value = retVal.ClientId;

        }

        function cmdSearchClientID_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = "All";
            retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal == null) {
                return;
            }
            document.all("txtFromClientId").value = retVal.ClientId;
        }

        function cmdClear_onClick() {
            document.all("txtBranchCode").value = "";
            document.all("txtFromClientId").value = "";
            document.all("txtToClientId").value = "";
            document.all("txtFromDate").value = "dd/mm/yyyy";
            document.all("txtTodate").value = "dd/mm/yyyy";
            document.all("cmbStatus").value = "";
            document.all("pnlSearch").style["display"] = "none";
            document.all("lstClients").innerHTML = "";
            document.all("txtCopyClients").value = "";
            document.all("txtSingleClient").value = "";
        }

        function cmdSearchBranchCode_Onclick() {
            var retVal;
            retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm");
            if (retVal != null) {
                document.all("txtBranchCode").value = retVal.BranchCode;
                //document.all("txtName").value=retVal.BranchName; 
            }
            return;
        }

        function Bodyonload() {

            enableAllClients();

            addtobulk();



            //document.all("lstClients").innerHTML = document.all("hdnClientListwithoutcomma").value;


        }
        function addhandlers(f) {
            //cmdClear_onClick();

            for (var i = 0; i < f.length; i++) {
                var e = f[i];

                // numbers  
                if (e.name == "txtBranchCode" || e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "TxtReqFrom" || e.name == "TxtReqTo") {
                    e.onkeypress = new Function("eventHandler('NUMBER')");
                }
                else if (e.name == "txtFromDate" || e.name == "txtTodate") {
                    e.onkeydown = new Function("date_onkeydown();");
                }

            }
            return true;
        }

        function cmdsearchClient_OnClick(Dest) {
            var retVal;
            retVal = window.showModalDialog("FrameBOClientHelpList.htm");
            if (retVal != null && Dest == "FROM")
                document.all("txtFromClientId").value = retVal.ClientId;
            else if (retVal != null && Dest == "TO")
                document.all("txtToClientId").value = retVal.ClientId;
            else if (retVal != null && Dest == "SINGLE")
                document.all("txtSingleClient").value = retVal.ClientId;

            return;
        }

        function cmdremoveOnClick() {
            debugger;
            var lstClients = document.all("lstClients");
            for (var i = lstClients.length - 1; i >= 0; --i) {
                if (lstClients[i].selected == true) {
                    lstClients.remove(i);
                }
            }
        }

        function cmdRemoveAllOnClick() {
            document.all("lstClients").innerHTML = "";
        }
        function cmdAddOnClick() {

            var txtCopyClients;
            txtSingleClient = document.getElementById("txtSingleClient");
            var lstClients = document.all("lstClients");

            var newoption;

            if (txtSingleClient.value.length != 8) {
                alert("Enter 8 digit Client Id.");
                document.all("txtSingleClient").focus();
                return;
            }

            var bClientExists;
            for (var i = lstClients.length - 1; i >= 0; --i) {
                if (lstClients[i].text == txtSingleClient.value) {
                    bClientExists = true;
                }
            }
            if (!bClientExists) {
                newoption = document.createElement("OPTION");
                newoption.text = txtSingleClient.value;
                lstClients.add(newoption);
            }
            else {
                alert("This Client is already exist in list")
            }
        }
        function enableDisable() {

            if (document.all("optAllClients").checked) {
                document.all("lstClients").innerHTML = "";
                document.all("txtSingleClient").value = "";
                document.all("txtCopyClients").value = "";
                document.all("txtFromClientId").value = "";
                document.all("txtToClientId").value = "";

                document.all("txtFromClientId").disabled = true;
                document.all("txtToClientId").disabled = true;
                document.all("btnAdd").disabled = true;
                document.all("btnAddInBulk").disabled = true;
                document.all("btnRemoveAll").disabled = true;
                document.all("btnRemove").disabled = true;
                document.all("txtSingleClient").disabled = true;
                document.all("cmdClientID").disabled = true;
                document.all("cmdClientIDTo").disabled = true;
                document.all("cmdSearchClient").disabled = true;
                document.all("lstClients").disabled = true;
                document.all("txtCopyClients").disabled = true;
                document.all("hdnClientList").value = "";
            }
            if (document.all("optClientsRange").checked) {

                document.all("lstClients").innerHTML = "";
                document.all("txtSingleClient").value = "";
                document.all("txtCopyClients").value = "";
                document.all("txtFromClientId").value = "";
                document.all("txtToClientId").value = "";

                document.all("txtFromClientId").disabled = false;
                document.all("txtToClientId").disabled = false;
                document.all("btnAdd").disabled = true;
                document.all("btnRemoveAll").disabled = true;
                document.all("btnRemove").disabled = true;
                document.all("txtSingleClient").disabled = true;
                document.all("cmdClientID").disabled = false;
                document.all("cmdClientIDTo").disabled = false;
                document.all("cmdSearchClient").disabled = true;
                document.all("btnAddInBulk").disabled = true;
                document.all("lstClients").disabled = true;
                document.all("txtCopyClients").disabled = true;
                document.all("hdnClientList").value = "";
            }
            if (document.all("optClientsSelected").checked) {

                document.all("lstClients").innerHTML = "";
                document.all("txtSingleClient").value = "";
                document.all("txtCopyClients").value = "";
                document.all("txtFromClientId").value = "";
                document.all("txtToClientId").value = "";

                document.all("txtFromClientId").disabled = true;
                document.all("txtToClientId").disabled = true;
                document.all("btnAdd").disabled = false;
                document.all("btnRemoveAll").disabled = false;
                document.all("btnRemove").disabled = false;
                document.all("txtSingleClient").disabled = false;
                document.all("cmdClientID").disabled = true;
                document.all("cmdClientIDTo").disabled = true;
                document.all("cmdSearchClient").disabled = false;
                document.all("btnAddInBulk").disabled = false;
                document.all("lstClients").disabled = false;
                document.all("txtCopyClients").disabled = false;

            }
        }

        function enableAllClients() {
            if (document.all("optAllClients").checked) {
                //document.all("lstClients").innerHTML = "";
                document.all("txtSingleClient").value = "";
                //document.all("txtCopyClients").value = "";


                document.all("txtFromClientId").disabled = true;
                document.all("txtToClientId").disabled = true;
                document.all("btnAdd").disabled = true;
                document.all("btnAddInBulk").disabled = true;
                document.all("btnRemoveAll").disabled = true;
                document.all("btnRemove").disabled = true;
                document.all("txtSingleClient").disabled = true;
                document.all("cmdClientID").disabled = true;
                document.all("cmdClientIDTo").disabled = true;
                document.all("cmdSearchClient").disabled = true;
                document.all("lstClients").disabled = true;
                document.all("txtCopyClients").disabled = true;

            }
        }

        function addtobulk() {

            var arrClints = "";
            if (document.all("hdnClientList").value != "") {
                arrClints = document.all("hdnClientList").value.split(",");

                for (var i = 0; i < arrClints.length; i++) {

                    newoption = document.createElement("OPTION");
                    newoption.value = arrClints[i];
                    newoption.text = arrClints[i];
                    document.all("lstClients").add(newoption);
                }
            }

        }


        function CmdAddInBulk_onclick() {


            var sBulkClients = document.all("txtCopyClients").value;

            if (sBulkClients.length == 0) {
                alert("No Client data found.");
                document.all("txtCopyClients").focus();
                return;
            }
            var sBUlkBranchArray = sBulkClients.split("\n");
            var newoption;
            var sError = "";
            var sPresent;
            var sSpace;
            count = 0;

            for (var i = 0; i < sBUlkBranchArray.length; i++) {

                newoption = document.createElement("OPTION");
                newoption.text = sBUlkBranchArray[i].substring(0, 8);

                sPresent = "";
                sSpace = "";
                for (var j = 0; j < document.all("lstClients").length; j++) {
                    if (document.all("lstClients")(j).text == sBUlkBranchArray[i].substring(0, 8)) {
                        sPresent = sBUlkBranchArray[i].substring(0, 8);
                    }
                }

                for (var j = 1; j < 7; j++) {
                    if (sBUlkBranchArray[i].substring(0, j) == " ") {
                        sSpace = "Y";
                        sError = "Non numeric data excluded.";
                    }
                }

                if (!isNaN(sBUlkBranchArray[i].substring(0, 8)))
                    if (sSpace == "") {
                        if (sPresent == "") {
                            document.all("lstClients").add(newoption);
                            count = count + 1;
                        }
                    }
                if (isNaN(sBUlkBranchArray[i].substring(0, 8))) {
                    sError = "Non numeric data excluded.";
                }

            }


        }


    </script>
    <style type="text/css">
        .auto-style1 {
            height: 24px;
            width: 100px;
        }

        .auto-style4 {
            width: 81px;
        }

        .auto-style5 {
            overflow: auto;
            width: 90px;
            height: 90px;
            margin-left: 0px;
        }

        .auto-style6 {
            width: 134px;
        }

        .auto-style8 {
            background-color: buttonface;
            border: 1px solid #4D4A46;
            color: buttontext;
            font-family: Verdana, Arial, Helvetica;
            font-size: 100%;
            cursor: hand;
            width: 80px;
            height: 20px;
        }
    </style>
</head>
<body onload="InitializeMenuArea();addhandlers(document.all);Bodyonload();">
    <form id="IssueClientSlipBook" method="post" runat="server">
        <div style="z-index: 1; left: 56px; visibility: visible; width: 92.71%; position: absolute; top: 8px; height: 268px">
            <asp:Label ID="lblTitle" runat="server" Width="413px" CssClass="pageTitle" Font-Size="X-Small"
                Font-Bold="True"> Issue Slip Book for Requisitions</asp:Label>
            <table id="Table1" style="border-right: black 1px solid; border-top: black 1px solid; border-left: black 1px solid; border-bottom: black 1px solid"
                bordercolor="white" cellspacing="0" cellpadding="0" width="100%" border="0">
                <tr>
                    <td style="height: 18px" colspan="3">
                        <asp:Label ID="lblMessage" runat="server" Width="170px" ForeColor="Red">lblMessage</asp:Label></td>
                    <td colspan="2">&nbsp;</td>
                    <td style="height: 18px"></td>
                </tr>
                <tr>
                    <td style="width: 128px; height: 24px">&nbsp;</td>
                    <td style="width: 194px; height: 24px">&nbsp;</td>
                    <td class="auto-style1">Client ID
                    </td>
                    <td colspan="2">
                        <input id="optAllClients" onclick="enableDisable();" type="radio" checked="true" value="optAllClients"
                            name="optClients" runat="server">All
                        <input id="optClientsRange" onclick="enableDisable();" type="radio" value="optClientsRange"
                            name="optClients" runat="server">Range
                        <input id="optClientsSelected" onclick="enableDisable();" type="radio" value="optClientsSelected"
                            name="optClients" runat="server">Selected</td>
                    <td style="height: 24px">&nbsp;</td>
                </tr>
                <tr>
                    <td style="width: 128px; height: 24px">Branch Code
                    </td>
                    <td style="width: 194px; height: 24px">
                        <input class="InputText" id="txtBranchCode" style="width: 80px; height: 20px" tabindex="1"
                            type="text" maxlength="6" size="8" name="txtBranchCode" runat="server" width="137"
                            height="20px">&nbsp;<input class="inputbutton" id="cmdSearchBranchCode" style="width: 20px; height: 20px" onclick="cmdSearchBranchCode_Onclick();"
                                tabindex="2" type="button" value="..." name="cmdSearchBranchCode" runat="server">
                    </td>
                    <td class="auto-style1">Client Id&nbsp;From</td>
                    <td colspan="2" style="height: 24px">
                        <input class="InputText" id="txtFromClientId" style="width: 96px; height: 20px" tabindex="3"
                            type="text" maxlength="8" onchange="CopyTo(this.value,'txtToClientId');" size="10"
                            name="txtFromClientId" runat="server" width="271px" height="20px" enableviewstate="False">
                        <button class="inputbutton" id="cmdClientID" style="width: 20px; height: 20px;" onclick="cmdSearchClientID_Onclick();"
                            tabindex="4" name="cmdClientID" type="button" runat="server" value="...">
                            ...</button>
                        To
                        <input class="InputText" id="txtToClientId" style="width: 96px; height: 20px" tabindex="5"
                            type="text" maxlength="8" size="10" name="txtToClientId" runat="server" width="271px"
                            height="20px">
                        <button class="inputbutton" id="cmdClientIDTo" style="width: 20px; height: 20px" onclick="cmdSearchClientIDTo_Onclick();"
                            tabindex="6" name="cmdClientIDTo" type="button" runat="server" value="...">
                            ...</button>
                    </td>
                    <td style="height: 24px">&nbsp;&nbsp;</td>
                </tr>
                <tr>
                    <td style="width: 128px; height: 24px">Requisition Date From</td>
                    <td style="width: 194px; height: 24px">
                        <input class="InputText" id="txtFromDate" style="width: 80px; height: 20px" tabindex="7"
                            type="text" maxlength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"
                            width="271px" height="20px">
                        To&nbsp;
                        <input class="InputText" id="txtTodate" style="width: 86px; height: 20px" tabindex="8"
                            type="text" maxlength="10" size="9" value="dd/mm/yyyy" name="txtTodate" runat="server" width="271px" height="20px">
                    </td>
                    <td class="auto-style1">Single Entry</td>
                    <td colspan="2">
                        <input class="inputtext" id="txtSingleClient" style="width: 60px; height: 20px" type="text"
                            maxlength="8" name="txtSingleClient" runat="server"><input id="hdnClientList" style="display: none; width: 10px" type="text" size="1" name="hdnClientList"
                                runat="server">
                        <input class="InputButton" id="cmdSearchClient" style="width: 20px; height: 20px" onclick="cmdsearchClient_OnClick('SINGLE');"
                            type="button" value="..." name="cmdSearchClient">
                        <input class="InputButton" id="btnAdd" style="width: 60px; height: 20px" onclick="cmdAddOnClick();"
                            type="button" value="Add" name="btnAdd"></td>
                    <td style="height: 24px">&nbsp;
                    </td>
                </tr>
                <tr>
                    <td style="height: 24px">Requisition No. From</td>
                    <td style="height: 24px">
                        <input class="InputText" id="TxtReqFrom" style="width: 80px; height: 20px" tabindex="10"
                            type="text" maxlength="8" onchange="CopyTo(this.value,'TxtReqTo');" size="8" name="TxtReqFrom0"
                            runat="server" width="271px" height="20px">
                        To
                        <input class="InputText" id="TxtReqTo" style="width: 88px; height: 20px" tabindex="11"
                            type="text" maxlength="8" size="9" name="TxtReqFrom" runat="server" width="271px" height="20px">
                    </td>
                    <td class="auto-style1" rowspan="3" valign="top">
                        <select id="lstClients" enableviewstate="true" style="width: 90px; height: 90px" multiple="true"
                            size="8" name="lstClients" runat="server">
                        </select></td>
                    <td valign="top" align="center" rowspan="3" class="auto-style6">
                        <input class="InputButton" id="btnAddInBulk" style="width: 90px; height: 20px" onclick="CmdAddInBulk_onclick();"
                            type="button" value="<<Add in Bulk" name="btnAddInBulk"><br />
                        &nbsp;<br />
                        <input class="InputButton" id="btnRemove" style="width: 90px; height: 20px" onclick="cmdremoveOnClick();"
                            type="button" value="Remove" name="btnRemove">
                        <br />
                        <br />
                        <input class="auto-style8" id="btnRemoveAll" style="width: 90px" onclick="cmdRemoveAllOnClick();"
                            type="button" value="Remove All" name="btnRemoveAll"></td>
                    <td style="height: 24px" rowspan="3">
                        <textarea id="txtCopyClients" tabindex="6" name="txtCopyClients" enableviewstate="true" rows="7"
                            cols="12" class="auto-style5"></textarea>
                    </td>
                    <td style="height: 24px" rowspan="3">&nbsp;
                    </td>
                </tr>
                <tr>
                    <td style="width: 128px; height: 26px">Status
                    </td>
                    <td style="width: 194px; height: 26px">
                        <select id="cmbStatus" style="width: 130px" tabindex="9" name="cmbStatus" runat="server">
                            <option value="" selected>--ALL--</option>
                            <option value="W">Without Slip Books</option>
                            <option value="A">Assigned</option>
                            <option value="I">Issued</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td style="width: 128px; height: 28px">Inst Type</td>
                    <td style="width: 194px; height: 28px">
                        <select id="lstSearchInstType" style="width: 229px" tabindex="3" name="lstSearchInstType"
                            runat="server">
                        </select>
                    </td>
                </tr>
                <tr>
                    <td style="width: 128px">&nbsp;
                    </td>
                    <td style="width: 194px">&nbsp;
                    </td>
                    <td class="auto-style4">&nbsp;
                    </td>
                    <td align="right" colspan="2">&nbsp;</td>
                    <td align="right">
                        <input class="inputbutton" id="cmdSearch" style="width: 74px; height: 20px" accesskey="S"
                            onclick="return cmdSearch_onClick();" tabindex="12" type="submit" value="Search" name="cmdSearch"
                            runat="server">&nbsp;<input class="InputButton" id="cmdCancel" style="width: 72px; height: 20px" accesskey="N"
                                onclick="cmdClear_onClick()" tabindex="13" type="button" value="Cancel" name="cmdCancel" runat="server">
                    </td>
                </tr>
            </table>
            <table id="pnlSearch" style="border-right: lightsteelblue 1px solid; border-top: lightsteelblue 1px solid; border-left: lightsteelblue 1px solid; border-bottom: lightsteelblue 1px solid"
                cellspacing="0" cellpadding="0" width="100%" border="1" runat="server">
                <tr>
                    <td style="height: 21px">
                        <asp:Button ID="cmdFirst" TabIndex="9" runat="server" Width="20px" CssClass="InputButton" Height="20px"
                            Text="<<"></asp:Button><asp:Button ID="CmdPrev" AccessKey="," TabIndex="10" runat="server" Width="20px" CssClass="Inputbutton"
                                Height="20px" Text="<" CausesValidation="False"></asp:Button>&nbsp;Total 
							Records Per Page
							<select id="ddlTotalrecoredperpage" style="width: 50px" tabindex="12" name="lstStatus" runat="server">
                                <option value="10" selected>10</option>
                                <option value="50">50</option>
                                <option value="100">100</option>
                                <option value="200">200</option>
                                <option value="300">300</option>
                                <option value="400">400</option>
                                <option value="500">500</option>
                            </select>
                        &nbsp;Page
							<asp:Label ID="currentpg" runat="server" Width="21px">1</asp:Label>of&nbsp;
							<asp:Label ID="TotalPg" runat="server" Width="23px">1</asp:Label>&nbsp;
							<asp:Button ID="cmdNext" AccessKey="." TabIndex="11" runat="server" Width="20px" CssClass="Inputbutton"
                                Height="20px" Text=">" CausesValidation="False"></asp:Button><asp:Button ID="cmdLast" AccessKey="]" TabIndex="12" runat="server" Width="20px" CssClass="InputButton"
                                    Height="20px" Text=">>"></asp:Button>&nbsp;
							<asp:Label ID="lblInstructionDetails" runat="server" Width="378px"></asp:Label></td>
                </tr>
                <tr>
                    <td>
                        <asp:Xml ID="XmlIssueSlipsforRequisition" runat="server" TransformSource="css/SlipsIssueForRequisition.xslt"></asp:Xml></td>
                </tr>
                <tr>
                    <td align="right">
                        <input class="inputbutton" id="cmdIssue" style="width: 74px; height: 20px" accesskey="I"
                            onclick="return IsSlipSelected();" tabindex="14" type="submit" value="Issue" name="cmdIssue"
                            runat="server">
                        <input id="hdnPagesize" style="width: 14px; height: 19px" type="hidden" size="1" value="500"
                            name="hdnPagesize" runat="server">
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
