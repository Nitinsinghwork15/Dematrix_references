<%@ Page Language="c#" CodeBehind="frmCRMSearchModifiedClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmCRMSearchModifiedClients" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>frmCRMSearchModifiedClients</title>
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="scripts/IndividualAccnt.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script>
        var accntType = "";
        var accntSubType = "";


        function getSignatureClientId() {
            return document.all("hdnClientId").value;
        }
        function HideErrors() {
            if (document.all("divErrors").style.display == "block") {
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("s1").innerText = "Show Messages";
            }
            else {
                document.all("divErrors").style.display = "block";
                document.all("divErrors").style.visibility = "visible";
                document.all("s1").innerText = "Hide Messages";
            }
        }

        function hideAll(flag) {
            for (var i = 0; i < document.all.length; i++) {
                var e = document.all(i);
                var r = document.all(r);

                if (e.name == 'divauthorised') {
                    if (flag == true) {

                        e.style.display = "inline";

                    }
                    else {
                        e.style.display = "none";
                    }


                }
            }
        }
        //document.all("lblTitle").innerText == "Reject Client Account Modification(s)") adedd by Navnath for multiple rejection  & cancelation
        function hide_Client_autho() {
            try {
                if (document.all("lblTitle").innerText == "Release Client Account Modification(s)" || document.all("lblTitle").innerText == "Cancel Client Account Modification(s)" || document.all("lblTitle").innerText == "Reject Client Account Modification(s)") {
                    document.all("chkSelectAll").style.display = "block";
                    hideAll(true);
                }
                else {
                    document.all("chkSelectAll").style.display = "none";
                    hideAll(false);
                }
            }
            catch (e) { }

        }
        function body_onload() {

            hide_Client_autho();
            populatelstAccntType();
            if (document.all("HdnAcctTypeValue").value != "")
                document.all("lstAccntType").value = document.all("HdnAcctTypeValue").value;
            lstAccntType_onchange();
            if (document.all("HdnAcctSubTypeValue").value != "")
                document.all("lstAcctSubType").value = document.all("HdnAcctSubTypeValue").value;
            if (document.getElementById('divErrors').innerText == "")
                document.getElementById('DivToggleErros').style["display"] = "none";
            else
                document.getElementById('DivToggleErros').style["display"] = "block";
        }

        function populatelstAccntType() {
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
                var Err = "XML string incorrect";
                alert(Err);
            }
            else {
                var OptionSizelstAccntType = document.getElementById("lstAccntType").options.length - 1;

                // remove all items
                for (var i = OptionSizelstAccntType; i >= 0; i--)
                    document.getElementById("lstAccntType").remove(i);

                var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");
                for (var i = 0 ; i < nodes.length ; i++) {
                    newoption = document.createElement("OPTION");
                    newoption.text = nodes.item(i).childNodes.item(1).text;
                    newoption.value = nodes.item(i).childNodes.item(0).text;
                    if (accntType != null && newoption.value == accntType) {
                        newoption.selected = true;
                    }
                    document.getElementById("lstAccntType").add(newoption);
                }
                lstAccntType_onchange();
            }
        }

        function PopulateAcctSubType() {
            document.all("hdnAcType").value = document.all("lstAccntType").value;

            var lstElement = document.getElementById("lstAccntType")
            var selectedItem = lstElement.value;

            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstAcctSubType").options.length - 1;

            // remove all items
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstAcctSubType").remove(i);

            if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");
                var listsize = document.getElementById("lstAcctSubType").options.length - 1;

                for (var i = 0 ; i < nodes.length ; i++) {
                    if (nodes.item(i).childNodes.item(0).text == selectedItem) {
                        newoption = document.createElement("OPTION");
                        newoption.text = nodes.item(i).childNodes.item(2).text;
                        newoption.value = nodes.item(i).childNodes.item(1).text;
                        if (accntSubType != null && newoption.value == accntSubType) {
                            newoption.selected = true;
                        }
                        document.getElementById("lstAcctSubType").add(newoption);
                    }
                }
            }
        }

        function lstAccntType_onchange() {
            document.all("hdnAcType").value = document.all("lstAccntType").value;
            var lstElement = document.getElementById("lstAccntType")
            var selectedItem = lstElement.value;
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstAcctSubType").options.length - 1;

            // remove all items 
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstAcctSubType").remove(i);

            if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");
                var listsize = document.getElementById("lstAcctSubType").options.length - 1

                for (var i = 0 ; i < nodes.length ; i++) {
                    if (nodes.item(i).childNodes.item(0).text == selectedItem) {
                        //alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
                        newoption = document.createElement("OPTION");
                        newoption.text = nodes.item(i).childNodes.item(2).text;
                        newoption.value = nodes.item(i).childNodes.item(1).text;
                        if (accntSubType != null && newoption.value == accntSubType) {
                            newoption.selected = true;
                        }
                        document.getElementById("lstAcctSubType").add(newoption);
                    }
                }
                lstAcctSubType_onchange();
            }
            return true;
        }

        function lstAcctSubType_onchange() {
            document.all("HdnAcctSubType").value = document.all("lstAcctSubType").value;
        }

        function DisplayOperationResult(sTableContent) {
            sContent = "Operation completed successfully, Following are the details<BR>";
            sTableContent = "<Table border=1>" + sTableContent + "</Table>";
            sContent = sContent + sTableContent;

            var oMsgData = new Object();
            oMsgData.MsgHeader = "";
            oMsgData.MsgDetails = sContent;
            var retVal = window.showModalDialog("frmMessage.htm", oMsgData, "dialogWidth:450px;dialogHeight:200px");
        }

        function cmdClear_onClick() {
            document.all("txtClientName").value = "";
            document.all("txtBranchName").value = "";
            document.all("txtBranchCode").value = "";
            document.all("txtFromDate").value = "dd/mm/yyyy";
            document.all("txtToDate").value = "dd/mm/yyyy";
            document.all("txtFromClientId").value = "";
            document.all("txtToClientId").value = "";
            document.all("optAny").checked = true;
            if (document.getElementById("lstStatus") != null) {
                document.getElementById("lstStatus").selectedIndex = 0;
            }
            if (document.getElementById("lstBeneficiaryStatus") != null) {
                document.getElementById("lstBeneficiaryStatus").selectedIndex = 0;
            }
            if (document.getElementById("lstAccntType") != null) {
                document.getElementById("lstAccntType").selectedIndex = 0;
                lstAccntType_onchange();
            }

            document.getElementById("lstSrcApplication").selectedIndex = 0;

            var chkBoxListModificationFor = document.getElementById("chkModificationFor");
            var chkInputModificationFor = chkBoxListModificationFor.getElementsByTagName("input");

            for (var i = 0; i < chkInputModificationFor.length; i++)
                chkInputModificationFor[i].checked = false;
        }

        function cmdSearchFClientId_onclick() {
            var oArg = new Object();
            var retVal;
            retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtFromClientId").value = retVal.ClientId.substring(8);
                document.all("txtToClientId").value = retVal.ClientId.substring(8);
            }
        }

        function cmdSearchTClientId_onclick() {
            var oArg = new Object();
            var retVal;
            retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtToClientId").value = retVal.ClientId;
            }
        }

        function cmdBranchSearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtBranchCode").value = retVal.BranchCode;
                document.getElementById("txtBranchName").value = retVal.BranchName;

            }
        }
        function SelectAll() {
            for (var i = 0; i < document.all.length; i++) {
                var e = document.all(i);
                if (e.name == 'chkAuthorised') {
                    e.checked = document.all("chkSelectAll").checked;
                    chkRelease(e.checked);
                    if (document.getElementById("chkSelectAll").checked) {

                        document.getElementById("hdnSelectedClient").value = 1;
                    }
                    else {
                        document.getElementById("hdnSelectedClient").value = "";
                    }

                    //if (e.checked==true)
                    //{
                    //document.all("cmdRelease").disabled=false;
                    //document.all("cmdDelete").disabled=false;
                    //}
                    //else
                    //{
                    //document.all("cmdRelease").disabled=true;
                    //document.all("cmdDelete").disabled=true;
                    //}
                }

            }
        }

        function cmdView_onClick(sMode) {

            if ((document.all("hdnModification").value == "" || document.all("hdnModification").value == null || document.all("hdnModification").value == "") && sMode == "RELEASE") {
                alert("Select record to release.");
                return false;
            }
            else {
                isRelease = 1;
            }

            if (sMode == "VIEW") {

                var chkCollection = document.getElementsByName("chkAuthorised");
                var selectedRecordCount = 0;

                for (i = 0 ; i < chkCollection.length ; i++) {
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;
                }
                if (selectedRecordCount > 1) {
                    alert("You san select only one record to view.");
                    return false;
                }
                //if (document.all("hdnSelectedClient").value == "") {
                //    alert("Select record to view.");
                //    return false;
                    
                //}
            }

            if (sMode == "RELEASE") {
                if (document.all("hdnSelectedClient").value == "") {
                    if ((document.all("hdnModification").value == "" || document.all("hdnModification").value == null || document.all("hdnModification").value == "")) {
                        alert("Select record to release.");
                        return false;
                    }
                }
            }

            if (sMode == "CANCLE") {
                if (document.all("hdnSelectedClient").value == "") {
                    alert("Select record to cancel.");
                    return false;
                }
                //New code added by navnath for multiple reject
                var chkCollection = document.getElementsByName("chkAuthorised");
                var selectedRecordCount = 0;
                for (i = 0 ; i < chkCollection.length ; i++)
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;

                if (selectedRecordCount > 0 && document.getElementById("hdnRejectionCode").value == 0) {
                    alert("Select rejection reason.");
                    return false;
                }
                //END New code added by navnath for multiple reject
            }

            if (sMode == "MODIFY") {

                var chkCollection = document.getElementsByName("chkAuthorised");
                var selectedRecordCount = 0;

                for (i = 0 ; i < chkCollection.length ; i++) {
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;
                }
                if (selectedRecordCount > 1) {
                    alert("You san select only one record to view.");
                    return false;
                }
                //if (document.all("hdnSelectedClient").value == "") {
                //    alert("Select record to modify.");
                //    return false;
                //}
            }
            if (sMode == "REJECT") {
                
                if (document.all("hdnSelectedClient").value == "") {
                    alert("Select record to reject.");
                    return false;
                }
                //New code added by navnath for multiple reject
                var chkCollection = document.getElementsByName("chkAuthorised");
                var selectedRecordCount = 0;
                for (i = 0 ; i < chkCollection.length ; i++)
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;                              
               
                if (selectedRecordCount > 0 && document.getElementById("hdnRejectionCode").value == 0) {
                    alert("Select rejection reason.");
                    return false;
                }                
                //END New code added by navnath for multiple reject

            }
            return true;
        }

        function cmdSearchClientAcct_onClick() {

            document.all("hdnSelectedClient").value = "";
            document.all("hdnModification").value = "";
            var sRetValue = true
            var FromDate = document.all("txtFromDate").value;
            var ToDate = document.all("txtToDate").value;
            var sError = "";

            if ((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == "")) {
                sError = sError + "Enter valid client range\n";
            }
            if ((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != "")) {
                sError = sError + "Enter valid client range\n";
            }

            if ((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != "")) {
                if ((document.all("txtFromClientId").value.trim().length < 8) || (document.all("txtToClientId").value.trim().length < 8)) {
                    sError = sError + "Enter 8 digits Client ID\n";
                    //document.all("txtFromClientId").value="";
                    //document.all("txtToClientId").value="";
                    //document.all("txtFromClientId").focus();
                }
                else if (document.all("txtFromClientId").value > document.all("txtToClientId").value) {
                    sError = sError + "From client Id should be less than To client id.\n";
                    //document.all("txtFromClientId").value="";
                    //document.all("txtToClientId").value="";
                    //document.all("txtFromClientId").focus();
                }
            }

            if (!ValidateDate(FromDate)) {
                sError = sError + "Invalid serach filter from date";
                return false;
            }

            if (!ValidateDate(ToDate)) {
                sError = sError + " Invalid serach filter to date";
                return false;
            }


            if ((FromDate == "dd/mm/yyyy" && ToDate != "dd/mm/yyyy") || (ToDate == "dd/mm/yyyy" && FromDate != "dd/mm/yyyy")) {
                sError = sError + "Enter valid date range";
            }

            if ((isDate(FromDate, 'dd/mm/yyyy')) && isDate(ToDate, 'dd/mm/yyyy')) {
                if (!compareDates(FromDate, ToDate)) {
                    sError = sError + "To date must be greater than from date";

                }
            }

            if (sError != "") {
                alert(sError);
                return false;
            }
            else
                return true;

            /*		if (fromDate.toString()!= "dd/mm/yyyy" )
                    {		
                        if (isDate(fromDate)!=1 )		
                        {
                        alert("Incorrect from date ");
                        return (false);
                        }
                    }
                    
                    if (toDate.toString()!= "dd/mm/yyyy" )
                    {		
                        if (isDate(toDate)!=1)		
                        {
                        alert("Incorrect to date");
                        return (false);	
                        }
                    }				
                    return(true);
                    */

        }

        function onClick_cmdToggleFilerView() {
            var fltrDlg;
            fltrDlg = document.all("pnlClientAccountSearch")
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

        function txtBranchName_onblur() {
            var BranchName = document.getElementById("txtBranchName");
            if (BranchName.value.toString() == "")
                document.all("txtBranchCode").value = "";


        }
        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];

                // Dates        
                if (e.name == "txtFromDate" || e.name == "txtToDate") {
                    //old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
                    e.onkeydown = new Function("date_onkeydown();");
                }
                else if (e.name == "txtFromClientId" || e.name == "txtToClientId") {
                    e.onkeypress = new Function("eventHandler('NUMBER')");
                }
                else {
                    e.onkeypress = new Function("eventHandler('STRING')");
                }


            }
            InitializeMenuArea();
            return true;
        }

        function ValidateName() {
            var AcctID = document.all("hdnAcctType").value;
            if (AcctID == "") {
                AcctID = document.all("htxtSelectedItem").value;
            }
            if (AcctID != "") {
                if (ValidateDebarredPAN_Name(AcctID)) {
                    return true;
                }
                else {
                    return false;
                }
            }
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
        //code by navnath for rejection
        function cmdSetRejectionReason_onclick() {
           
            var chkCollection = document.getElementsByName("chkAuthorised");
            var selectedRecordCount = 0;

            for (i = 0 ; i < chkCollection.length ; i++)
                if (chkCollection.item(i).checked)
                    selectedRecordCount = selectedRecordCount + 1;

            if (selectedRecordCount == 0) {
                alert("Select record to reject.");
                return false;
            }
            else {
                var rejectionReasonCode;
                var retVal;
                rejReasonCode = document.getElementById("hdnRejectionCode").value;
                var oArg = new Object();
                oArg.rejReasonCode = rejReasonCode;
                var retVal = window.showModalDialog("../CDSL/Frame_RejectionReason.htm", oArg, "dialogWidth:450px;dialogHeight:400px");

                if (retVal == null) {

                    return;
                }
                else {
                    document.getElementById("hdnRejectionCode").value = retVal;
                    return
                }
            }
        }
        //END code by navnath for rejection
    </script>
</head>
<body onload="addhandlers(document.all);body_onload();">
    <div style="z-index: 1; position: absolute; width: 58.18%; height: 408px; visibility: visible; top: 10px; left: 27px">
        <form id="frmCRMSearchModifiedClients" method="post" runat="server">
            <table id="pnlClientAcounts" cellspacing="0" cellpadding="0" width="100%" align="left"
                border="0">
                <tr>
                    <td valign="top" align="left">
                        <button class="inputButton" style="width: 20px; height: 20px" onclick="onClick_cmdToggleFilerView()"
                            name="cmdToggleFilerView">
                            -</button>&nbsp;
                        <input id="hdnHelpFileName" style="width: 105px; height: 19px" type="hidden" size="12"
                            value="../CDSL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<input id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:Label ID="lblTitle" runat="server" CssClass="PageTitle" Width="360px" Font-Size="Small"
                                Font-Bold="True">Client Account Modification Search</asp:Label></td>
                </tr>
                <tr>
                    <td valign="top">
                        <table style="width: 937px; height: 344px" cellspacing="1" cellpadding="1" width="937"
                            border="0">
                            <tbody>
                                <tr>
                                    <td>
                                        <table id="TABLE_1" cellspacing="0" cellpadding="0" width="100%" border="1">
                                            <tr>
                                                <td>
                                                    <!--- filter Table -->
                                                    <table id="pnlClientAccountSearch" style="width: 928px; height: 217px" cellspacing="0"
                                                        cellpadding="0" width="928" border="0" runat="server" designtimedragdrop="270">
                                                        <tbody>
                                                            <tr>
                                                                <td style="width: 117px">Client ID</td>
                                                                <td style="width: 380px">
                                                                    <input class="inputtext" id="txtFromClientId" style="width: 80px; height: 20px" tabindex="1"
                                                                        maxlength="8" onblur="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="13" name="txtFromClientId"
                                                                        runat="server">&nbsp;
                                                                    <button class="InputButton" id="cmdSearchFClients" style="width: 21px; height: 20px" onclick="cmdSearchFClientId_onclick();"
                                                                        tabindex="2" name="cmdSearchFClients">
                                                                        ...</button>&nbsp;To
                                                                    <input class="inputtext" id="txtToClientId" style="width: 80px; height: 20px" tabindex="3"
                                                                        maxlength="8" size="13" name="txtToClientId" onblur="addZerosToLeft(this);" runat="server">&nbsp;
                                                                    <button class="InputButton" id="cmdSearchTClients" style="width: 21px; height: 20px" onclick="cmdSearchTClientId_onclick();"
                                                                        tabindex="4" name="cmdSearchTClients">
                                                                        ...</button></td>
                                                                <td>Modification For
                                                                    <input id="optAny" tabindex="15" type="radio" checked value="optAny" name="optModification"
                                                                        runat="server">&nbsp;Any&nbsp;
                                                                    <input id="optExact" tabindex="16" type="radio" value="optExact" name="optModification"
                                                                        runat="server">
                                                                    &nbsp;Exact</td>
                                                                <td></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 117px; height: 10px">Client Name</td>
                                                                <td style="width: 380px; height: 10px">
                                                                    <input class="inputtext" id="txtClientName" style="width: 232px; height: 20px" tabindex="5"
                                                                        maxlength="135" size="33" name="txtClientName" runat="server"></td>
                                                                <td style="width: 434px" valign="top" colspan="2" rowspan="6">
                                                                    <div id="chkList" style="border-bottom: #000000 1px solid; border-left: #000000 1px solid; height: 130px; border-top: #000000 1px solid; border-right: #000000 1px solid"
                                                                        tabindex="17" runat="server">
                                                                        <asp:CheckBoxList ID="chkModificationFor" TabIndex="18" runat="server" Width="428px" Height="21px"
                                                                            RepeatDirection="Horizontal" RepeatColumns="3">
                                                                        </asp:CheckBoxList>
                                                                    </div>
                                                                </td>
                                                                <td style="height: 10px"></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 117px; height: 14px">Branch</td>
                                                                <td style="width: 380px; height: 14px">
                                                                    <input class="InputText" id="txtBranchCode" style="width: 80px; height: 20px" tabindex="7"
                                                                        maxlength="6" onchange="ClearDescription('txtBranchName');" size="8" name="txtBranchCode" runat="server">&nbsp;<input class="inputText" id="txtBranchName" style="width: 184px; height: 20px" tabindex="-1"
                                                                            readonly maxlength="6" size="25" name="txtBranchName" runat="server">
                                                                    <input class="inputButton" id="cmdBranchSearch" style="width: 20px; height: 20px" onclick="cmdBranchSearch_onClick()"
                                                                        tabindex="8" type="button" value="..." name="cmdBranchSearch"></td>
                                                                <td style="width: 140px; height: 14px" colspan="2"></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 117px; height: 10px">Application Type</td>
                                                                <td style="width: 380px; height: 10px">
                                                                    <select id="lstSrcApplication" style="width: 370px" tabindex="10" name="lstSrcApplication"
                                                                        runat="server">
                                                                        <option value="ALL" selected>All</option>
                                                                        <option value="1">Modification from third party application</option>
                                                                        <option value="0">Modifications from DeMATrix</option>
                                                                    </select></td>
                                                                <td style="width: 140px; height: 10px" colspan="2"></td>
                                                                <td style="height: 10px"></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 117px; height: 15px">Type &amp; Sub-Type</td>
                                                                <td style="width: 380px; height: 15px">
                                                                    <select id="lstAccntType" style="width: 124px" tabindex="10" onchange="lstAccntType_onchange()"
                                                                        name="lstAccntType" runat="server">
                                                                        <option selected></option>
                                                                    </select><select id="lstAcctSubType" style="width: 249px" tabindex="11" onchange="lstAcctSubType_onchange()"
                                                                        name="lstAcctSubType" runat="server">
                                                                        <option selected></option>
                                                                    </select></td>
                                                                <td style="width: 140px; height: 15px" colspan="2"></td>
                                                                <td style="height: 15px"></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 117px">Modification From</td>
                                                                <td style="width: 380px">
                                                                    <input class="InputText" id="txtFromDate" style="width: 80px; height: 20px" tabindex="12"
                                                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;to
																		<input class="InputText" id="txtToDate" style="width: 76px; height: 20px" tabindex="13"
                                                                            maxlength="10" size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
                                                                <td style="width: 140px" colspan="2"></td>
                                                                <td></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 117px; height: 16px">
                                                                    <asp:Label ID="lblStatus" runat="server" Width="96px">Status</asp:Label></td>
                                                                <td style="width: 380px; height: 16px">
                                                                    <asp:DropDownList ID="lstStatus" TabIndex="13" runat="server" Width="248px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
                                                                    </asp:DropDownList></td>
                                                                <td style="width: 140px; height: 16px" colspan="2"></td>
                                                                <td style="height: 16px"></td>
                                                            </tr>
                                                              <tr>
                                                                <td style="width: 117px; height: 16px">
                                                                    <asp:Label ID="Label1" runat="server" Width="96px">Modified BY</asp:Label></td>
                                                                <td style="width: 380px; height: 16px">
                                                                    <input class="InputText" id="txtModifiedBy" style="width: 80px; height: 20px" tabindex="7"
                                                                        maxlength="8" size="8" name="txtModifiedBy" runat="server"></td>
                                                                <td style="width: 140px; height: 16px" colspan="2"></td>
                                                                <td style="height: 16px"></td>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 492px" colspan="2">
                                                                    <asp:CheckBoxList ID="chkLstAcctType" TabIndex="14" runat="server" Width="336px" Height="21px" RepeatDirection="Horizontal"
                                                                        RepeatColumns="3">
                                                                    </asp:CheckBoxList></td>
                                                                <td align="right" colspan="3">
                                                                    <input id="hdnSelectedModId" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnSelectedModId"
                                                                        runat="server"><input id="hdnSelectedClient" style="width: 16px; height: 19px" type="hidden" size="1"
                                                                            name="hdnSelectedClient" runat="server">&nbsp;<input class="inputButton" id="cmdSearchClientAcct" style="width: 90px; height: 20px" accesskey="e"
                                                                                onclick="return cmdSearchClientAcct_onClick()" tabindex="19" type="submit" value="Search" name="Submit1" runat="server">
                                                                    <input class="inputButton" id="cmdClear" style="width: 80px; height: 20px" accesskey="c"
                                                                        onclick="return cmdClear_onClick()" tabindex="20" type="button" value="Clear" name="cmdClear">
                                                                    <input id="hdnModification" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnSelectedModId"
                                                                        runat="server">
                                                                </td>

                                                            </tr>
                                                            <tr>
                                                                <td style="width: 492px; height: 18px" colspan="2">
                                                                    <input class="inputButton" id="cmdViewDetails" style="width: 80px; display: none; height: 20px"
                                                                        accesskey="v" onclick="return cmdView_onClick('VIEW')" tabindex="20" type="submit" value="View" name="cmdViewDetails" runat="server">
                                                                    <input class="inputButton" id="cmdModify1" style="width: 80px; height: 20px" accesskey="m"
                                                                        onclick="return cmdView_onClick('MODIFY')" tabindex="20" type="submit" value="Modify"
                                                                        name="cmdModify1" runat="server">
                                                                    <input class="inputButton" id="cmdRelease" style="width: 80px; height: 20px" accesskey="v"
                                                                        onclick="return cmdView_onClick('RELEASE')" tabindex="20" type="submit" value="Release" name="cmdRelease" runat="server">&nbsp;<input class="inputButton" id="cmdCancle" style="width: 80px; height: 20px" accesskey="v"
                                                                            onclick="return cmdView_onClick('CANCLE')" tabindex="20" type="submit" value="Cancel" name="cmdCancle" runat="server">&nbsp;<input class="inputButton" id="cmdReject" style="width: 80px; height: 20px" accesskey="v"
                                                                                onclick="return cmdView_onClick('REJECT')" tabindex="20" type="submit" value="Reject" name="cmdReject" runat="server">
                                                                    <%--///new code by navnath for reject--%>
                                                                    <input class="inputButton" id="cmdSetRejectionReason" style="width: 133px; height: 20px"
                                                                        accesskey="o" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rejection Reason" name="cmdSetRejectionReason"
                                                                        runat="server">
                                                                    <%--///END new code by navnath for reject--%>
                                                                    <input id="HdnAcctTypeValue" style="width: 16px; height: 19px" type="hidden" size="1" name="HdnAcctTypeValue"
                                                                        runat="server"><input id="HdnAcctSubType" style="width: 16px; height: 19px" type="hidden" size="1" name="HdnAcctSubType"
                                                                            runat="server"><input id="hdnIPVChkMsg" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnIPVChkMsg"
                                                                                runat="server"></td>
                                                                <td style="height: 18px" align="right" colspan="3">
                                                                    <input id="HdnAcctSubTypeValue" style="width: 16px; height: 19px" type="hidden" size="1"
                                                                        name="HdnAcctSubTypeValue" runat="server"><input id="hdnPANNameChkMsg" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnPANNameChkMsg"
                                                                            runat="server"><input id="hdnClientName" style="width: 16px; height: 19px" type="hidden" maxlength="2"
                                                                                size="1" name="hdnClientName" runat="server"><input id="hdnClientId" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                                                                                    name="hdnClientId" runat="server"><input id="ExportType" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                                                                                        value="PDF" name="ExportType" runat="server"><input id="RptXml" style="width: 32px; height: 19px" type="hidden" size="1" name="RptXml"
                                                                                            runat="server"><input id="hdnLastPage" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnLastPage"
                                                                                                runat="server"><input id="hdnEntryBy" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnEntryBy"
                                                                                                    runat="server"><input id="hdnCurrentUserId" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnCurrentUserId"
                                                                                                        runat="server"><input id="hdnAcctType" style="width: 24px; height: 16px" type="hidden" size="1" name="hdnAcctType"
                                                                                                            runat="server"><input id="hdbBillRateCode" style="width: 24px; height: 16px" type="hidden" size="1" name="hdbBillRateCode"
                                                                                                                runat="server">
                                                                    <input id="hdnCurrentPage" style="width: 16px; height: 19px" type="hidden" size="1" runat="server">
                                                                    <input id="htxtAcctType" style="width: 24px; height: 19px" type="hidden" size="1" runat="server">
                                                                    <input id="hdnNumberOfRecords" style="width: 34px; height: 19px" type="hidden" size="1"
                                                                        name="hdnNumberOfRecords" runat="server">
                                                                    <input id="hdnBDOPId" style="width: 30px" type="hidden" size="1" name="hdnBDOPId" runat="server">
                                                                    <input id="htxtLastModifiedOn" style="width: 32px" type="hidden" size="1" runat="server">
                                                                    <input id="htxtCommand" style="width: 30px" type="hidden" size="1" name="htxtCommand" runat="server"><input id="htxtSelectedItem" style="width: 11px; height: 19px" type="hidden" size="1" name="htxtSelectedItem"
                                                                        runat="server"></td>
                                                            </tr>
                                                            <tr>
                                                                <td colspan="4">
                                                                    <input id="hdnRejectionCode" style="width: 24px; height: 19px" type="hidden" size="1" value="0"
                                                                        name="hdnRejectionCode" runat="server"><input id="hdnBoStatus" style="width: 24px; height: 19px" type="hidden" size="1" name="hdnBoStatus"
                                                                            runat="server">
                                                                    <input id="hdnAcType" style="width: 21px; height: 19px" type="hidden" size="1" name="hdnAcType"
                                                                        runat="server">
                                                                </td>
                                                                <td style="height: 17px"></td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                    <asp:Label ID="lblMsg" runat="server" CssClass="clsmsg" Width="476px" ForeColor="Red"></asp:Label></td>
                                            </tr>
                                        </table>
                                        <table id="Table4" style="width: 100%; height: 120px" cellspacing="0" cellpadding="0" border="0">
                                            <tr id="trPaging" runat="server">
                                                <td style="height: 22px">
                                                    <asp:Button ID="cmdFirst" AccessKey="[" TabIndex="22" runat="server" CssClass="InputButton"
                                                        Width="20px" Height="20px" Visible="False" Text="<<"></asp:Button>&nbsp;
														<asp:Button ID="cmdPrev" AccessKey="," TabIndex="23" runat="server" CssClass="inputButton" Width="20px"
                                                            Height="20px" Visible="False" Text="<"></asp:Button>&nbsp;
														<asp:Label ID="currentpg" runat="server" Width="16px" Visible="False">0</asp:Label><asp:Label ID="TotalPg" runat="server" Width="19px" Visible="False">0</asp:Label>&nbsp;
														<asp:Label ID="lblPageDetails" runat="server" Width="144px"></asp:Label><asp:Button ID="cmdNext" AccessKey="." TabIndex="24" runat="server" CssClass="inputButton" Width="20px"
                                                            Height="20px" Visible="False" Text=">"></asp:Button><asp:Button ID="cmdLast" AccessKey="]" TabIndex="25" runat="server" CssClass="InputButton" Width="20px"
                                                                Height="20px" Visible="False" Text=">>"></asp:Button><asp:Label ID="lblTotRecs" runat="server" Width="107px"></asp:Label>
                                                  <%-- code by navath --%>
                                                    <asp:Label ID="lblselectpagesize" Text="Select Page Size" runat="server" Width="107px"></asp:Label>
                                                        <asp:DropDownList ID="ddlpagesize" runat="server" >
                                                            <asp:ListItem>10</asp:ListItem>
                                                            <asp:ListItem>20</asp:ListItem>
                                                            <asp:ListItem>30</asp:ListItem>
                                                            <asp:ListItem>50</asp:ListItem>
                                                            <asp:ListItem>100</asp:ListItem>
                                                    </asp:DropDownList>
                                                    <%--End code by navath --%>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td valign="top">
                                                    <asp:Xml ID="XmlClientAccountLookup" runat="server" TransformSource="css/ClientAcctModificationSearch.xslt"></asp:Xml></td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <div>&nbsp;</div>
                    </td>
                </tr>
            </table>
            <div id="DivToggleErros" style="z-index: 102; position: absolute; background-color: gainsboro; display: none; color: #ff0033; top: 5px; left: 550px"
                runat="server">
                <span id="s1" style="cursor: hand" onclick="HideErrors();" runat="server"><u>Hide 
							Messages</u></span>
            </div>
            <div id="divErrors" style="z-index: 102; position: absolute; background-color: gainsboro; display: none; color: #ff0033; top: 18px; left: 550px"
                runat="server">
                </SPAN>
            </div>
        </form>
    </div>
</body>
</html>
