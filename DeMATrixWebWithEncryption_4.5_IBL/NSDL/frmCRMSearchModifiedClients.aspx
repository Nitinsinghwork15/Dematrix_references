<%@ Page Language="c#" CodeBehind="frmCRMSearchModifiedClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmCRMSearchModifiedClients" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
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
        function cmdSearchUsers_onclick() {
            var sUserId;
            sUserId = "";//document.all("hdnUserId").value;
            var retVal;
            retVal = window.showModalDialog("../Core/frameUserList.htm");

            if (retVal == null)
                return;

            document.all("txtSearchUserName").value = retVal.UserId;
        }

        function body_onload() {
            populatelstAccntType();
            //lstAcctSubType_onchange();
            if (document.all("HdnAcctTypeValue").value != "")
                document.all("lstAccntType").value = document.all("HdnAcctTypeValue").value;
            lstAccntType_onchange();
            if (document.all("HdnAcctSubTypeValue").value != "")
                document.all("lstAcctSubType").value = document.all("HdnAcctSubTypeValue").value;
            //var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
            //document.all("txtTradingID").maxLength=sTradingIdLen;
        }

        function populatelstAccntType() {

            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
                var Err = "XML string incorrect ";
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
            //alert("Acct Type:"+selectedItem);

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
            }
        }

        function lstAccntType_onchange() {
            document.all("hdnAcType").value = document.all("lstAccntType").value;
            var lstElement = document.getElementById("lstAccntType")
            var selectedItem = lstElement.value;
            //alert("Acct Type:"+selectedItem);
            //alert(document.all("hdnAcType").value );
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
            }
            return true
        }
        function lstAcctSubType_onchange() {
            //alert(document.all("lstAcctSubType").value);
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
            document.all("txtShortName").value = "";
            document.all("txtBranchCode").value = "";
            document.all("txtFromDate").value = "dd/mm/yyyy";
            document.all("txtToDate").value = "dd/mm/yyyy";
            document.all("txtFromClientId").value = "";
            document.all("txtToClientId").value = "";
            document.all("txtSearchUserName").value = "";
            document.all("optAny").checked = true;
            if (document.getElementById("lstStatus") != null) {
                document.getElementById("lstStatus").selectedIndex = 0;
            }
            if (document.getElementById("lstBeneficiaryStatus") != null) {
                document.getElementById("lstBeneficiaryStatus").selectedIndex = 0;
            }
            if (document.getElementById("lstAccntType") != null) {
                document.getElementById("lstAccntType").selectedIndex = 0;
            }
            if (document.getElementById("lstAcctSubType") != null) {
                document.getElementById("lstAcctSubType").selectedIndex = 0;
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
                document.all("txtFromClientId").value = retVal.ClientId;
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

        // code changed  by navnath to valiidation for multiple
        function cmdView_onClick(sMode) {
            //if (selectedRecordCount == 0)
            if (document.all("hdnSelectedClient").value == "") {
                if (sMode == "VIEW") {
                    //if (document.all("hdnSelectedClient").value == "") {
                    alert("Select record to view.");
                    return false;
                    //}
                }
                else if (sMode == "CANCLE") {
                    alert("Select record to cancel.");
                    return false;
                }

                else if (sMode == "MODIFY") {
                    //if (document.all("hdnSelectedClient").value == "") {
                    alert("Select record to modify.");
                    return false;
                    //}
                }
                else if (sMode == "RELEASE") {
                    alert("Select record to release.");
                    return false;
                }
                else {
                    alert("Select record to reject.");
                    return false
                }
            }
            else if (sMode == "RELEASE") {
                var chkCollection = document.getElementsByName("chkStatus");
                var selectedRecordCount = 0;

                for (i = 0 ; i < chkCollection.length ; i++)
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;

                if (selectedRecordCount == 0) {
                    alert("Select record to release.");
                    return false;
                }
            }
            else if (sMode == "REJECT") {
                var chkCollection = document.getElementsByName("chkStatus");
                var selectedRecordCount = 0;

                for (i = 0 ; i < chkCollection.length ; i++)
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;

                if (selectedRecordCount > 0 && document.getElementById("hdnRejectionCode").value == 0) {
                    alert("Select rejection reason.");
                    return false;
                }

            }
            else if (sMode == "CANCLE") {
                var chkCollection = document.getElementsByName("chkStatus");
                var selectedRecordCount = 0;

                for (i = 0 ; i < chkCollection.length ; i++)
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;

                if (selectedRecordCount > 0 && document.getElementById("hdnRejectionCode").value == 0) {
                    alert("Select rejection reason.");
                    return false;
                }

            }
            else if (sMode == "MODIFY") {
                var chkCollection = document.getElementsByName("chkStatus");
                var selectedRecordCount = 0;

                for (i = 0 ; i < chkCollection.length ; i++)
                {
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;
                }
                if (selectedRecordCount > 1) {
                    alert("You san select only one record to modify.");
                    return false;
                }
            }
            else if (sMode == "VIEW") {
                var chkCollection = document.getElementsByName("chkStatus");
                var selectedRecordCount = 0;

                for (i = 0 ; i < chkCollection.length ; i++) {
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;
                }
                if (selectedRecordCount > 1) {
                    alert("You san select only one record to view.");
                    return false;
                }

            }
            return true;
        }
        // code changed by navnath to valiidation for multiple
        function cmdSearchClientAcct_onClick() {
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

        function SelectAll() {
            Reccount = 0;
            
            for (var i = 0; i < document.all.length; i++) {
                var e = document.all(i);
                if (e.name == 'chkStatus') {
                    e.checked = document.getElementById("chkselectall").checked;
                    chkRelease(e.checked);
                    if (document.getElementById("chkselectall").checked) {
                        Reccount = Reccount + 1;
                        document.all("hdnSelectedClient").value = 1;
                    }
                    else {
                        document.all("hdnSelectedClient").value = "";
                    }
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

            var chkCollection = document.getElementsByName("chkStatus");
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
                var retVal = window.showModalDialog("../NSDL/Frame_RejectionReason.htm", oArg, "dialogWidth:450px;dialogHeight:400px");

                if (retVal == null) {

                    return;
                }
                else {
                    document.getElementById("hdnRejectionCode").value = retVal;
                    return
                }
            }
        }

		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 58.18%; HEIGHT: 408px; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="frmCRMSearchModifiedClients" method="post" runat="server">
				<table id="pnlClientAcounts" cellspacing="0" cellpadding="0" width="100%" align="left"
					border="0">
					<tr>
						<td valign="top" align="left">
							<button class="inputButton" style="WIDTH: 20px; HEIGHT: 20px" onclick="onClick_cmdToggleFilerView()"
								name="cmdToggleFilerView">-</button>&nbsp; <input id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
								value="../NSDL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<input id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<asp:Label ID="lblTitle" runat="server" CssClass="PageTitle" Width="360px" Font-Size="Small"
								Font-Bold="True">Client Account Modification Search</asp:Label></td>
					</tr>
					<tr>
						<td valign="top">
							<table style="WIDTH: 937px; HEIGHT: 344px" cellspacing="1" cellpadding="1" width="937"
								border="0">
								<tbody>
									<tr>
										<td>
											<table id="TABLE_1" cellspacing="0" cellpadding="0" width="100%" border="1">
												<tr>
													<td>
														<!--- filter Table -->
														<table id="pnlClientAccountSearch" style="WIDTH: 928px; HEIGHT: 217px" cellspacing="0"
															cellpadding="0" width="928" border="0" runat="server" designtimedragdrop="270">
															<tbody>
																<tr>
																	<td style="WIDTH: 117px">Client ID</td>
																	<td style="WIDTH: 380px">
																		<input class="inputtext" id="txtFromClientId" style="WIDTH: 80px; HEIGHT: 20px" tabindex="1"
																			maxlength="8" onchange="CopyTo(this.value,'txtToClientId');" size="13" name="txtFromClientId"
																			runat="server">&nbsp; <button class="InputButton" id="cmdSearchFClients" style="WIDTH: 21px; HEIGHT: 20px" onclick="cmdSearchFClientId_onclick();"
																			tabindex="2" name="cmdSearchFClients">...</button>&nbsp;To <input class="inputtext" id="txtToClientId" style="WIDTH: 80px; HEIGHT: 20px" tabindex="3"
																			maxlength="8" size="13" name="txtToClientId" runat="server">&nbsp; <button class="InputButton" id="cmdSearchTClients" style="WIDTH: 21px; HEIGHT: 20px" onclick="cmdSearchTClientId_onclick();"
																			tabindex="4" name="cmdSearchTClients">...</button></td>
																	<td>Modification For <input id="optAny" tabindex="15" type="radio" checked value="optAny" name="optModification"
																			runat="server">&nbsp;Any&nbsp; <input id="optExact" tabindex="16" type="radio" value="optExact" name="optModification"
																			runat="server"> &nbsp;Exact</td>
																	<td></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px; HEIGHT: 10px">Client Name</td>
																	<td style="WIDTH: 380px; HEIGHT: 10px">
																		<input class="inputtext" id="txtClientName" style="WIDTH: 232px; HEIGHT: 20px" tabindex="5"
																			maxlength="135" size="33" name="txtClientName" runat="server"></td>
																	<td style="WIDTH: 434px" valign="top" colspan="2" rowspan="6">
																		<div id="chkList" style="BORDER-BOTTOM: #000000 1px solid; BORDER-LEFT: #000000 1px solid; HEIGHT: 130px; BORDER-TOP: #000000 1px solid; BORDER-RIGHT: #000000 1px solid"
																			tabindex="17" runat="server">
																			<asp:CheckBoxList ID="chkModificationFor" TabIndex="18" runat="server" Width="428px" Height="21px"
																				RepeatDirection="Horizontal" RepeatColumns="3"></asp:CheckBoxList>
																		</div>
																	</td>
																	<td style="HEIGHT: 10px"></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px; HEIGHT: 17px">Short Name</td>
																	<td style="WIDTH: 380px; HEIGHT: 17px">
																		<input class="inputtext" id="txtShortName" style="WIDTH: 232px; HEIGHT: 20px" tabindex="6"
																			maxlength="16" size="33" name="txtShortName" runat="server"><input id="hdnRejectionCode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
																			name="hdnRejectionCode" runat="server"><input id="hdnBoStatus" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
																			runat="server"> <input id="hdnAcType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcType"
																			runat="server">
																	</td>
																	<td style="HEIGHT: 17px"></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px; HEIGHT: 14px">Branch</td>
																	<td style="WIDTH: 380px; HEIGHT: 14px">
																		<input class="InputText" id="txtBranchCode" style="WIDTH: 80px; HEIGHT: 20px" tabindex="7"
																			maxlength="6" onchange="ClearDescription('txtBranchName');" size="8" name="txtBranchCode"
																			runat="server">&nbsp;<input class="inputText" id="txtBranchName" style="WIDTH: 184px; HEIGHT: 20px" tabindex="-1"
																			readonly maxlength="6" size="25" name="txtBranchName" runat="server"> <input class="inputButton" id="cmdBranchSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBranchSearch_onClick()"
																			tabindex="8" type="button" value="..." name="cmdBranchSearch"></td>
																	<td style="WIDTH: 140px; HEIGHT: 14px" colspan="2"></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px; HEIGHT: 10px">Application Type</td>
																	<td style="WIDTH: 380px; HEIGHT: 10px">
																		<select id="lstSrcApplication" style="WIDTH: 370px" tabindex="10" name="lstSrcApplication"
																			runat="server">
																			<option value="ALL" selected>All</option>
																			<option value="THIRDPARTY">Modification from third party application</option>
																			<option value="CRM">Modification from CRM application</option>
																			<option value="ITMS">Modification from ITMS application</option>
																			<option value="DEMATRIX">Modifications from DeMATrix</option>
																		</select></td>
																	<td style="WIDTH: 140px; HEIGHT: 10px" colspan="2"></td>
																	<td style="HEIGHT: 10px"></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px; HEIGHT: 15px">Type &amp; Sub-Type</td>
																	<td style="WIDTH: 380px; HEIGHT: 15px">
																		<select id="lstAccntType" style="WIDTH: 124px" tabindex="10" onchange="lstAccntType_onchange()"
																			name="lstAccntType" runat="server">
																			<option selected></option>
																		</select><select id="lstAcctSubType" style="WIDTH: 249px" tabindex="11" onchange="lstAcctSubType_onchange()"
																			name="lstAcctSubType" runat="server">
																			<option selected></option>
																		</select></td>
																	<td style="WIDTH: 140px; HEIGHT: 15px" colspan="2"></td>
																	<td style="HEIGHT: 15px"></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px">Modification From</td>
																	<td style="WIDTH: 380px">
																		<input class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" tabindex="12"
																			maxlength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;to
																		<input class="InputText" id="txtToDate" style="WIDTH: 76px; HEIGHT: 20px" tabindex="13"
																			maxlength="10" size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
																	<td style="WIDTH: 140px" colspan="2"></td>
																	<td></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px">Modified By User&nbsp;
																	</td>
																	<td style="HEIGHT: 16px">
																		<input class="inputText" id="txtSearchUserName" style="WIDTH: 80px; HEIGHT: 20px" maxlength="20"
																			size="9" name="txtAddGroupName" runat="server" tabindex="13">&nbsp; <button class="InputButton" id="txtSearchUser" style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px"
																			onclick="cmdSearchUsers_onclick();" name="cmdSaveBtn" runat="server" tabindex="13">
																			...</button></td>
																</tr>
																<tr>
																	<td style="WIDTH: 117px; HEIGHT: 16px">
																		<asp:Label ID="lblStatus" runat="server" Width="96px">Status</asp:Label></td>
																	<td style="WIDTH: 380px; HEIGHT: 16px">
																		<asp:DropDownList ID="lstStatus" TabIndex="13" runat="server" Width="248px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
																		</asp:DropDownList></td>
																	<td style="WIDTH: 140px; HEIGHT: 16px" colspan="2"></td>
																	<td style="HEIGHT: 16px"></td>
																</tr>
																<tr>
																	<td style="WIDTH: 492px" colspan="2">
																		<asp:CheckBoxList ID="chkLstAcctType" TabIndex="14" runat="server" Width="336px" Height="21px" RepeatDirection="Horizontal"
																			RepeatColumns="3"></asp:CheckBoxList></td>
																	<td align="right" colspan="3">
																		<input id="hdnSelectedModId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedModId"
																			runat="server"><input id="hdnSelectedClient" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
																			name="hdnSelectedClient" runat="server"><input class="inputButton" id="cmdSearchClientAcct" style="WIDTH: 90px; HEIGHT: 20px" accesskey="e"
																			onclick="return cmdSearchClientAcct_onClick()" tabindex="19" type="submit" value="Search" name="Submit1" runat="server">&nbsp;<input class="inputButton" id="cmdViewReport" style="WIDTH: 90px; HEIGHT: 20px" tabindex="19"
																			type="submit" value="View Report" name="cmdViewReport" runat="server">&nbsp;<input class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accesskey="c"
																			onclick="return cmdClear_onClick()" tabindex="20" type="button" value="Clear" name="cmdClear"></td>
																</tr>
																<tr>
																	<td style="WIDTH: 492px; HEIGHT: 18px" colspan="2">
																		<input class="inputButton" id="cmdViewDetails" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
																			accesskey="v" onclick="return cmdView_onClick('VIEW')" tabindex="20" type="submit"
																			value="View" name="cmdViewDetails" runat="server"> <input class="inputButton" id="cmdModify1" style="WIDTH: 80px; HEIGHT: 20px" accesskey="m"
																			onclick="return cmdView_onClick('MODIFY')" tabindex="20" type="submit" value="Modify" name="cmdModify1" runat="server">
																		<input class="inputButton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accesskey="v"
																			onclick="return cmdView_onClick('RELEASE')" tabindex="20" type="submit" value="Release"
																			name="cmdRelease" runat="server">&nbsp;<input class="inputButton" id="cmdCancle" style="WIDTH: 80px; HEIGHT: 20px" accesskey="v"
																			onclick="return cmdView_onClick('CANCLE')" tabindex="20" type="submit" value="Cancel" name="cmdCancle" runat="server">&nbsp;<input class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" accesskey="v"
																			onclick="return cmdView_onClick('REJECT')" tabindex="20" type="submit" value="Reject" name="cmdReject" runat="server">
																		<%--///new code by navnath for reject--%>
																		<input class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 133px; HEIGHT: 20px"
																			accesskey="o" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rejection Reason"
																			name="cmdSetRejectionReason" runat="server">
																		<%--///END new code by navnath for reject--%>
																		<input id="HdnAcctTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctTypeValue"
																			runat="server"><input id="HdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctSubType"
																			runat="server"><input id="hdnIPVChkMsg" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnIPVChkMsg"
																			runat="server"></td>
																	<td style="HEIGHT: 18px" align="right" colspan="3">
																		<input id="HdnAcctSubTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
																			name="HdnAcctSubTypeValue" runat="server"><input id="hdnPANNameChkMsg" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnPANNameChkMsg"
																			runat="server"><input id="hdnClientName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxlength="2"
																			size="1" name="hdnClientName" runat="server"><input id="hdnClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxlength="2" size="1"
																			name="hdnClientId" runat="server"><input id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxlength="2" size="1"
																			value="PDF" name="ExportType" runat="server"><input id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
																			runat="server"><input id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnLastPage"
																			runat="server"><input id="hdnEntryBy" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnEntryBy"
																			runat="server"><input id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
																			runat="server"><input id="hdnAcctType" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnAcctType"
																			runat="server"><input id="hdbBillRateCode" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdbBillRateCode"
																			runat="server"> <input id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server">
																		<input id="htxtAcctType" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" runat="server">
																		<input id="hdnNumberOfRecords" style="WIDTH: 34px; HEIGHT: 19px" type="hidden" size="1"
																			name="hdnNumberOfRecords" runat="server"> <input id="hdnBDOPId" style="WIDTH: 30px" type="hidden" size="1" name="hdnBDOPId" runat="server">
																		<input id="htxtLastModifiedOn" style="WIDTH: 32px" type="hidden" size="1" runat="server">
																		<input id="htxtCommand" style="WIDTH: 30px" type="hidden" size="1" name="htxtCommand" runat="server"><input id="htxtSelectedItem" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="htxtSelectedItem"
																			runat="server">
																		<%--///new code by navnath for reject--%>
																		<input id="Hidden1" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
																			name="hdnRejectionCode" runat="server">
																		<%--///END new code by navnath for reject--%>
																	</td>
																</tr>
															</tbody>
														</table>
														<asp:Label ID="lblMsg" runat="server" CssClass="clsmsg" Width="476px" ForeColor="Red"></asp:Label></td>
												</tr>
											</table>
											<table id="Table4" style="WIDTH: 100%; HEIGHT: 120px" cellspacing="0" cellpadding="0" border="0">
												<tr id="trPaging" runat="server">
													<td style="HEIGHT: 22px">
														<asp:Button ID="cmdFirst" AccessKey="[" TabIndex="22" runat="server" CssClass="InputButton"
															Width="20px" Height="20px" Visible="False" Text="<<"></asp:Button>&nbsp;
														<asp:Button ID="cmdPrev" AccessKey="," TabIndex="23" runat="server" CssClass="inputButton" Width="20px"
															Height="20px" Visible="False" Text="<"></asp:Button>&nbsp;
														<asp:Label ID="currentpg" runat="server" Width="16px" Visible="False">0</asp:Label><asp:Label ID="TotalPg" runat="server" Width="19px" Visible="False">0</asp:Label>&nbsp;
														<asp:Label ID="lblPageDetails" runat="server" Width="144px"></asp:Label><asp:Button ID="cmdNext" AccessKey="." TabIndex="24" runat="server" CssClass="inputButton" Width="20px"
															Height="20px" Visible="False" Text=">"></asp:Button><asp:Button ID="cmdLast" AccessKey="]" TabIndex="25" runat="server" CssClass="InputButton" Width="20px"
															Height="20px" Visible="False" Text=">>"></asp:Button><asp:Label ID="lblTotRecs" runat="server" Width="102px"></asp:Label>
														<asp:Label ID="lblselectpagesize" runat="server" Width="102px"></asp:Label>
														<asp:DropDownList ID="ddlpagesize" runat="server">
															<asp:ListItem>10</asp:ListItem>
															<asp:ListItem>20</asp:ListItem>
															<asp:ListItem>30</asp:ListItem>
															<asp:ListItem>50</asp:ListItem>
															<asp:ListItem>100</asp:ListItem>
														</asp:DropDownList>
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
			</form>
		</div>
	</body>
</HTML>
