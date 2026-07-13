<%@ Page Language="c#" CodeBehind="frmSignatoryModification.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmSignatoryModification" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >

<html>
<head>
    <title>frmSignatoryModification</title>
    <meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
    <meta name="CODE_LANGUAGE" content="C#">
    <meta name="vs_defaultClientScript" content="JavaScript">
    <meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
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
        function txtClientId_onBlur() {
            if (document.all("txtClientId").value == "") {
                document.all("tdHolder1").innerText = "";
                return;
            }
            addZerosToLeft(document.all("txtClientId"));

            var isNumber = parseInt(document.all("txtClientId").value);
            if (isNumber.toString() == "NaN") {
                alert("Invalid Client Id");
                document.all("txtClientId").value = "";
                document.all("txtClientId").focus();
                document.all("btnShowDetails").disabled = true;
                return;
            }
            else
                document.getElementById("hdnClientId").value = (document.getElementById("txtDpId").value + document.getElementById("txtClientId").value);
        }

        function cmdSearchSourceClient_Onclick() {
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm");
            if (retVal != null) {
                document.all("txtDpId").value = retVal.ClientId.trim().substring(0, 8);
                document.all("hdnClientId").value = retVal.ClientId.trim();
                document.all("txtClientId").value = retVal.ClientId.trim().substring(8);
                document.all("tdHolder1").innerText = retVal.FirstHolderName.trim();
                document.all("tdHolder2").innerText = retVal.SecondHolderName.trim();
                document.all("tdHolder3").innerText = retVal.ThirdHolderName.trim();
                document.all("tdCategory").innerText = "";
                document.all("tdTypeSubtype").innerText = "";
                document.all("tdACOpenDate").innerText = "";
                document.all("tdStatus").innerText = "";
                txtClientId_onBlur();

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
                //if (document.all("lblTitle").innerText == "Release Client Account Modification(s)" || document.all("lblTitle").innerText == "Cancel Client Account Modification(s)" || document.all("lblTitle").innerText == "Reject Client Account Modification(s)") {
                //    document.all("chkSelectAll").style.display = "block";
                //    hideAll(true);
                //}
                //else {
                //    document.all("chkSelectAll").style.display = "none";
                //    hideAll(false);
                //}
                hideAll(true);
            }
            catch (e) { }

        }
        function body_onload() {

            hide_Client_autho();
            //populatelstAccntType();
            //if (document.all("HdnAcctTypeValue").value != "")
            //    document.all("lstAccntType").value = document.all("HdnAcctTypeValue").value;
            //lstAccntType_onchange();
            //if (document.all("HdnAcctSubTypeValue").value != "")
            //    document.all("lstAcctSubType").value = document.all("HdnAcctSubTypeValue").value;
            if (document.getElementById('divErrors').innerText == "")
                document.getElementById('DivToggleErros').style["display"] = "none";
            else
                document.getElementById('DivToggleErros').style["display"] = "block";

            refNoSign = parseInt(document.all("hdnRefNoSign").value);
            // document.getElementById('ActionButtons').style["display"] = "none";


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
            //document.all("optAny").checked = true;
            if (document.getElementById("lstStatus") != null) {
                document.getElementById("lstStatus").selectedIndex = 0;
            }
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

                for (i = 0; i < chkCollection.length; i++) {
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;
                }
                if (selectedRecordCount > 1) {
                    alert("You can select only one record to view.");
                    return false;
                }
                if (document.all("hdnSelectedClient").value == "") {
                    alert("Select record to view.");
                    return false;

                }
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
                for (i = 0; i < chkCollection.length; i++)
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;

                if (selectedRecordCount > 0 && document.getElementById("hdnRejectionCode").value == 0) {
                    alert("Select cancellation reason.");
                    return false;
                }
                //END New code added by navnath for multiple reject
            }

            if (sMode == "MODIFY") {

                var chkCollection = document.getElementsByName("chkAuthorised");
                var selectedRecordCount = 0;

                for (i = 0; i < chkCollection.length; i++) {
                    if (chkCollection.item(i).checked)
                        selectedRecordCount = selectedRecordCount + 1;
                }
                if (selectedRecordCount > 1) {
                    alert("You can select only one record to modify.");
                    return false;
                }
                if (document.all("hdnSelectedClient").value == "") {
                    alert("Select record to modify.");
                    return false;
                }
            }
            if (sMode == "REJECT") {

                if (document.all("hdnSelectedClient").value == "") {
                    alert("Select record to reject.");
                    return false;
                }
                //New code added by navnath for multiple reject

                var chkCollection = document.getElementsByName("chkAuthorised");
                var selectedRecordCount = 0;
                for (i = 0; i < chkCollection.length; i++)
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
                else if (e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtAadhar") {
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

        function ValidateRecord() {
            clearErrorTable()
            var sErrMsg = "";
            if (document.getElementsByName("txtReference").length != 0) {
                var txtIsAadharverifyText;
                txtIsAadharverifyText = document.getElementsByName("txtIsAadharverifyText");
                var count = document.getElementsByName("txtReference").length
                txtAadhar = document.getElementsByName("txtAadhar");

                for (var i = 0; i < count; i++) {
                    if (txtIsAadharverifyText.item(i).value != "--Select--" && txtAadhar.item(i).value == "") {
                        sErrMsg += "Is Aadhar verified selected, So aadhar No is mandatory ";
                        populateErrorTable(sErrMsg);
                        break;
                    }
                    if (txtAadhar.item(i).value != "" && txtAadhar.item(i).value.length != 12) {
                        sErrMsg += "Aadhar No must be of 12 digits ";
                        populateErrorTable(sErrMsg);
                        break;
                    }
                }

                if (sErrMsg != "") {
                    var errDlg = document.getElementById('errorDialog');
                    errDlg.style.visibility = "visible";
                    var errDlgframe = parent.frames("main").Tblerror;
                    if (errDlgframe.style.display == "none")
                        errDlgframe.style.display = "inline";
                    return false;
                }
                else {
                    return true;
                }
            }
        }

        function ValidateData() {
            var dpid = document.getElementById("txtDpId").value;
            var clientid = document.getElementById("txtClientId").value;
            if (dpid == null || dpid == "") {
                alert("Enter DP id!!");
                return false;
            }
            else if (dpid.length != 8) {
                alert("DP id should be 8 digit!!");
                return false;
            }
            if (clientid == null || clientid == "") {
                alert("Enter client id!!");
                return false;
            }
            else if (clientid.length != 8) {
                alert("Client id should be 8 digit!!");
                return false;
            }
            return true;

        }
        //code by navnath for rejection
        function cmdSetRejectionReason_onclick() {

            var chkCollection = document.getElementsByName("chkAuthorised");
            var selectedRecordCount = 0;

            for (i = 0; i < chkCollection.length; i++)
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

        // code kajal for signatory modification
        function cmdAddClientSignatory_onClick(signame, category, Aadhar, IsAadharverify) {
            //alert("inside cmdAddSignatory_onClick");
            var oTableSig;
            var newRow;
            var newCell;

            if (document.all("tblSignatoriesDtls").rows.length == 1)
                refNoSign = 0;

            refNoSign += 1;
            oTableSig = document.all("tblSignatoriesDtls");
            newRow = oTableSig.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();
            //Removed Masking because in reference Alpha Numeric Value is allowed
            //onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' 
            newCell.innerHTML = "<input  MaxLength='15' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + refNoSign + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  class = 'inputText' id='txtSignatoryName' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + signame + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText' id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + category + "' />"
                + "<input  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='" + CategoryVal(category) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + Aadhar + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtIsAadharverifyText' style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + IsAadharverify + "' />"
                + "<input  type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + IsAadharverifyVal(IsAadharverify) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveClientSignatory'>";

        }
        function selectCategory() {
            selectedCategoryTextBox.value = window.event.srcElement.parentElement.children.item(0).innerHTML;
            selectedCategoryHidden.value = window.event.srcElement.parentElement.children.item(1).innerHTML;
        }
        function CategoryVal(CategoryVal) {
            if (CategoryVal == "1st Holder")
                return 1;
            if (CategoryVal == "2nd Holder")
                return 2;
            if (CategoryVal == "3rd Holder")
                return 3;
            if (CategoryVal == "1st Holder Authorised signaroty")
                return 11;
            else if (CategoryVal == "2nd Holder Authorised signaroty")
                return 12;
            else if (CategoryVal == "3rd Holder Authorised signaroty")
                return 13;
            else
                return 11;
        }

        function IsAadharverifyVal(IsAadharverifyVal) {

            if (IsAadharverifyVal == "--Select--")
                return "";
            if (IsAadharverifyVal == "Yes")
                return "Y";
            if (IsAadharverifyVal == "No")
                return "N";
        }

        function txtCategoryText_onclick() {
            var oDialog;
            var oTableSig;
            var oSourceButton;
            var newRow;
            var newCell;

            oTableSig = document.all("tblCategory");
            oDialog = document.all("categoryDialog");


            oDialog.style.left = event.clientX;
            oDialog.style.top = event.clientY;

            selectedCategoryTextBox = window.event.srcElement;
            selectedCategoryHidden = window.event.srcElement.parentElement.children.item(1);

            // clear table 
            for (curr_row = oTableSig.rows.length - 1; curr_row >= 1; curr_row--) {
                oTableSig.deleteRow(curr_row);
            }

            //if (document.all("txtHldrName").value.toString() != "") {
            //1st Holder Authorised signatory 		
            newRow = oTableSig.insertRow();
            newRow.attachEvent("onclick", selectCategory);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "1st Holder Authorised signatory";
            newCell = newRow.insertCell();
            newCell.innerHTML = "11";

            //}

            //if (document.all("txtSecHldrName").value.toString() != "") {
            //2nd  Holder Authorised signatory 
            newRow = oTableSig.insertRow();
            newRow.attachEvent("onclick", selectCategory);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "2nd  Holder Authorised signatory ";
            newCell = newRow.insertCell();
            newCell.innerHTML = "12";
            // }

            //if (document.all("txtTrdHldrName").value.toString() != "") {
            //3rd Holder Authorised signatory 
            newRow = oTableSig.insertRow();
            newRow.attachEvent("onclick", selectCategory);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "3rd Holder Authorised signatory";
            newCell = newRow.insertCell();
            newCell.innerHTML = "13";
            // }
            document.all("categoryDialog").style.visibility = "visible";


        }

        function txtIsAadharverifyText_onclick() {
            var oDialog;
            var oTableSig;
            var oSourceButton;
            var newRow;
            var newCell;

            oTableSig = document.all("tblIsAadharverify");
            oDialog = document.all("IsAadharverifyDialog");


            oDialog.style.left = event.clientX;
            oDialog.style.top = event.clientY;

            selectedIsAadharverifyTextBox = window.event.srcElement;
            selectedIsAadharverifyHidden = window.event.srcElement.parentElement.children.item(1);

            // clear table 
            for (curr_row = oTableSig.rows.length - 1; curr_row >= 1; curr_row--) {
                oTableSig.deleteRow(curr_row);
            }

            newRow = oTableSig.insertRow();
            newRow.attachEvent("onclick", selectIsAadharverify);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "--Select--";
            newCell = newRow.insertCell();
            newCell.innerHTML = "";

            newRow = oTableSig.insertRow();
            newRow.attachEvent("onclick", selectIsAadharverify);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "Yes";
            newCell = newRow.insertCell();
            newCell.innerHTML = "Y";

            newRow = oTableSig.insertRow();
            newRow.attachEvent("onclick", selectIsAadharverify);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "No";
            newCell = newRow.insertCell();
            newCell.innerHTML = "N";

            document.all("IsAadharverifyDialog").style.visibility = "visible";


        }

        function selectIsAadharverify() {
            selectedIsAadharverifyTextBox.value = window.event.srcElement.parentElement.children.item(0).innerHTML;
            selectedIsAadharverifyHidden.value = window.event.srcElement.parentElement.children.item(1).innerHTML;
        }

        function IsAadharverifyDialog_onmouseleave() {
            document.all("IsAadharverifyDialog").style.visibility = "hidden";
        }

        function categoryDialog_onmouseleave() {
            document.all("categoryDialog").style.visibility = "hidden";
        }

        function cmd_DisplayErrDialog_onclick() {

            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "inline";
            else
                errDlg.style.display = "none";
            //	showPopupErrorDialog();		
        }
        function showPopupErrorDialog() {
            var errDlg = parent.frames("main").Tblerror;
            errDlg.style.display = "inline";
            //	alert(errDlg.parentElement.innerHTML);
            var oPopupBody = oPopup.document.body;
            //oPopupBody.style.backgroundColor = "lightyellow";
            oPopupBody.style.border = "solid black 1px";
            oPopupBody.style.font = "normal 14pt tahoma";
            oPopupBody.style.overflow = "scroll";
            oPopupBody.style.filter = "progid:DXImageTransform.Microsoft.Gradient(GradientType=0, StartColorStr=gold, EndColorStr=#FFFFFF)"
            oPopupBody.innerHTML = "<table style=\"font:normal 14pt tahoma\">" + errDlg.innerHTML + "</table>";
            oPopup.show(100, 100, 400, 200, document.body);
        }

        function isNewValidation(strValidationMsg) {
            oTable = document.all("Tblerror");
            var nrows = oTable.rows.length;
            var i = 0;
            var strTmpMsg;
            for (i = 0; i < nrows; i++) {
                strTmpMsg = oTable.rows(i).cells(0).innerHTML.trim();
                ///alert(strTmpMsg.toUpperCase() +":::::"+strValidationMsg.toUpperCase());
                if (strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim()) {

                    return false;
                }
            }
            return true;
        }

        function populateErrorTable(sErrMsg) {
            var newErrorRow;
            var newErrorCell;
            var oTable;
            oTable = document.all("Tblerror");
            var innrHtml = "";
            innrHtml = "<font color=red size=1>" + sErrMsg + "</font>";
            if (isNewValidation(innrHtml)) {
                newErrorRow = oTable.insertRow();
                newErrorCell = newErrorRow.insertCell();
                newErrorCell.innerHTML = innrHtml;
            }
            return;
        }
        //---------------------
        function clearErrorTable() {
            var oTable;
            oTable = document.all("Tblerror");
            for (curr_row = oTable.rows.length - 1; curr_row >= 0; curr_row--) {
                oTable.deleteRow(curr_row);
            }
        }

        function cmdSearchClient_OnClick(Dest, Type) {
            var retVal;


            //var oArg = new Object();
            //if (Type != "CM") 
            //	Type = "NonCM";
            //oArg.AcctType=Type;
            retVal = window.showModalDialog("FrameBOClientHelpList.htm");//,oArg); 
            if (retVal != null && Dest == "FROM") {
                document.all("txtFromClientId").value = retVal.ClientId.substring(8, 16);
                document.all("txtToClientId").value = retVal.ClientId.substring(8, 16);
            }
            else if (retVal != null && Dest == "TO")
                document.all("txtToClientId").value = retVal.ClientId.substring(8, 16);;
            return;
        }
///end code kajal for signatory modification
    </script>


</head>
<body onload="addhandlers(document.all);body_onload();">
    <div style="z-index: 100; border-bottom: #ffffcc 1px solid; position: absolute; filter: CheckerBoard; border-left: #ffffcc 1px solid; background-color: #ffffcc; width: 300px; visibility: hidden; border-top: #ffffcc 1px solid; top: 5px; border-right: #ffffcc 1px solid; left: 28px"
        id="errorDialog" runat="server">
        <table id="TblerrorHeader">
            <tr>
                <th>
                    <font color="#0000f">Validation summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
								&nbsp;&nbsp;&nbsp;</font></th>
                <th>
                    <a accesskey="V" id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()"
                        href="#" name="DisplayErrDialog">V </a>
                </th>
            </tr>
            <tr>
                <th>
                    <table style="display: none" id="Tblerror" runat="server">
                    </table>
                </th>
            </tr>
        </table>
    </div>
    <div style="z-index: 1; margin-left: 30px; position: absolute; width: 58.18%; height: 408px; visibility: visible; top: 10px; left: 27px">
        <form id="frmCRMSearchModifiedClients" method="post" runat="server">
            <table id="pnlClientAcounts" cellspacing="0" cellpadding="0" width="100%" align="left"
                border="0">
                <tr>
                    <td valign="top" align="left">
                        <input id="hdnHelpFileName" style="width: 105px; height: 19px" type="hidden" size="12"
                            value="../CDSL/Help/1033/help_AccountSearch.htm" name="hdnHelpFileName">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <input id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Label ID="lblTitle" runat="server" CssClass="PageTitle" Width="600px" Font-Size="Small"
                            Font-Bold="True">Client Signatory Modification Search</asp:Label></td>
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
                                                    <table id="pnlClientAccountSearch" style="width: 800px; display: none; height: 100px" cellspacing="0"
                                                        cellpadding="0" border="0" runat="server" designtimedragdrop="270">
                                                        <tbody>
                                                            <tr>
                                                                <td style="width: 117px">Client ID</td>
                                                                <%-- <input class="inputtext" id="txtFromClientId" style="width: 80px; height: 20px" tabindex="1"
                                                                        maxlength="8" onblur="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="13" name="txtFromClientId"
                                                                        runat="server">&nbsp;
                                                                <button class="InputButton" id="cmdSearchFClients" style="width: 21px; height: 20px" onclick="cmdSearchFClientId_onclick();"
                                                                    tabindex="2" name="cmdSearchFClients">
                                                                    ...</button>&nbsp;To
                                                                <input class="inputtext" id="txtToClientId" style="width: 80px; height: 20px" tabindex="3"
                                                                    maxlength="8" size="13" name="txtToClientId" onblur="addZerosToLeft(this);" runat="server">&nbsp;
                                                                <button class="InputButton" id="cmdSearchTClients" style="width: 21px; height: 20px" onclick="cmdSearchTClientId_onclick();"
                                                                    tabindex="4" name="cmdSearchTClients">
                                                                    ...</button>--%>

                                                                <%--kajal--%>

                                                                <td style="width: 380px; height: 10px">
                                                                    <input style="width: 70px; height: 20px" id="txtFromClientDPID" class="inputtext" readonly
                                                                        maxlength="16" size="6" name="txtFromClientDPID" runat="server">
                                                                    <input style="width: 70px; height: 20px" id="txtFromClientId" class="inputtext" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');"
                                                                        maxlength="8" size="3" name="txtFromClientId" runat="server">
                                                                    <input style="width: 20px; height: 20px" id="cmdFromSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('FROM', 'ALL');"
                                                                        value="..." type="button" name="Button2">&nbsp;To
					                                        <input style="width: 70px; height: 20px" id="txtToClientDPID" class="inputtext" readonly
                                                                maxlength="16" size="6" name="txtToClientDPID" runat="server">
                                                                    <input style="width: 70px; height: 20px" id="txtToClientId" class="inputtext" onchange="addZerosToLeft(this);"
                                                                        maxlength="8" size="7" name="txtToClientId" runat="server">
                                                                    <input style="width: 20px; height: 20px" id="cmdToSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('TO', 'ALL');"
                                                                        value="..." type="button" name="cmdToSearchClient">
                                                                </td>
                                                                <%--end--%>
                                                            </tr>
                                                            <tr>
                                                                <td style="width: 117px; height: 10px">Client Name</td>
                                                                <td style="width: 380px; height: 10px">
                                                                    <input class="inputtext" id="txtClientName" style="width: 232px; height: 20px" tabindex="5"
                                                                        maxlength="135" size="33" name="txtClientName" runat="server"></td>
                                                                <td style="width: 434px" valign="top" colspan="2" rowspan="6">
                                                                    <asp:CheckBoxList ID="chkModificationFor" TabIndex="18" runat="server" RepeatDirection="Horizontal" RepeatColumns="3">
                                                                    </asp:CheckBoxList>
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
                                                                <td style="width: 117px; height: 16px">Modification From</td>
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
                                                                <td align="right" colspan="3" style="height: 16px">
                                                                    <input id="hdnSelectedModId" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnSelectedModId"
                                                                        runat="server"><input id="hdnSelectedClient" style="width: 16px; height: 19px" type="hidden" size="1"
                                                                            name="hdnSelectedClient" runat="server">&nbsp;<input class="inputButton" id="cmdSearchClientAcct" style="width: 90px; height: 20px" accesskey="e"
                                                                                onclick="return cmdSearchClientAcct_onClick()" tabindex="19" type="submit" value="Search" name="Submit1" runat="server">
                                                                    <input class="inputButton" id="cmdClear" style="width: 80px; height: 20px" accesskey="c"
                                                                        onclick="return cmdClear_onClick()" tabindex="20" type="button" value="Clear" name="cmdClear">
                                                                    <input id="hdnModification" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnSelectedModId"
                                                                        runat="server">
                                                                    <input id="hdnModificationId" style="width: 32px; height: 16px" type="hidden" size="1"
                                                                        name="hdnModificationId" runat="server">
                                                                </td>
                                                            </tr>
                                                            <tr style="height: 18px"></tr>
                                                            <tr id="ActionButtons" style="display: none" runat="server">
                                                                <td colspan="3">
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
                                                                        accesskey="o" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rej./Can. Reason" name="cmdSetRejectionReason"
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
                                                    <table id="tblClientId" runat="server" style="display: none;" cellspacing="1" cellpadding="1" width="100%">
                                                        <tr align="left">
                                                            <td style="height: 23px" width="7%">Client Id</td>
                                                            <td style="height: 23px" width="20%">
                                                                <asp:TextBox ID="txtDpId" onblur="txtClientId_onBlur();" runat="server" Width="66px" Height="20" MaxLength="8" ReadOnly="True"></asp:TextBox>
                                                                <asp:TextBox ID="txtClientId" onblur="txtClientId_onBlur();" runat="server" Width="66px" Height="20" MaxLength="8"></asp:TextBox>&nbsp;
                                                                <button class="InputButton" id="cmdSearchClients" style="width: 20px; height: 20px" onclick="cmdSearchSourceClient_Onclick();" tabindex="0">...</button>
                                                            </td>
                                                            <td style="height: 23px" width="10%">First Holder</td>
                                                            <td id="tdHolder1" style="height: 23px; font-weight: bold" width="28%" runat="server"></td>
                                                            <td style="width: 70px; height: 23px" width="70">Type/Subtype</td>
                                                            <td id="tdTypeSubtype" style="height: 23px; font-weight: bold" runat="server"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>Status</td>
                                                            <td id="tdStatus" style="font-weight: bold" runat="server"></td>
                                                            <td>Second Holder</td>
                                                            <td id="tdHolder2" style="font-weight: bold" runat="server"></td>
                                                            <td style="width: 70px">Category</td>
                                                            <td id="tdCategory" style="font-weight: bold" runat="server"></td>
                                                        </tr>
                                                        <tr>
                                                            <td></td>
                                                            <td>
                                                                <asp:Button class="inputButton" ID="BtnShowDetails" type="button" Text="Show Details" name="BtnShowDetails" runat="server" />
                                                            </td>
                                                            <td>Third Holder</td>
                                                            <td id="tdHolder3" style="font-weight: bold" runat="server"></td>
                                                            <td style="width: 72px">Ac Open Date</td>
                                                            <td id="tdACOpenDate" style="font-weight: bold" runat="server"></td>
                                                        </tr>
                                                        <tr>
                                                            <td colspan="6">
                                                                <input id="hdnModificationForCSV" style="width: 16px; height: 16px" type="hidden" size="1"
                                                                    name="hdnModificationForCSV" runat="server"><input id="hdnColumnList" style="width: 32px; height: 16px" type="hidden" size="1" name="hdnColumnList"
                                                                        runat="server"><input id="hdnValueList" style="width: 32px; height: 16px" type="hidden" size="1" name="hdnValueList"
                                                                            runat="server"><input id="Hidden1" style="width: 32px; height: 16px" type="hidden" size="1"
                                                                                name="hdnModificationId" runat="server"><input id="Hidden2" style="width: 32px; height: 16px" type="hidden" size="1" name="hdnClientId"
                                                                                    runat="server"><input id="hdnClientAcType" style="width: 16px; height: 16px" type="hidden" size="1" name="hdnModificationForCSV"
                                                                                        runat="server">
                                                                <input id="hdnBENEFICIARY_TYPE_CODE" style="width: 16px; height: 16px" type="hidden" size="1"
                                                                    name="hdnBENEFICIARY_TYPE_CODE" runat="server">
                                                                <input id="hdnBENEFICIARY_SUBTYPE_CODE" style="width: 16px; height: 16px" type="hidden"
                                                                    size="1" name="hdnBENEFICIARY_SUBTYPE_CODE" runat="server">
                                                                <input id="hdnBENEFICIARY_CATEGORY_CODE" style="width: 16px; height: 16px" type="hidden"
                                                                    size="1" name="hdnBENEFICIARY_CATEGORY_CODE" runat="server">
                                                                <input id="hdnBENEFICIARY_STATUS_CODE" style="width: 16px; height: 16px" type="hidden"
                                                                    size="1" name="hdnBENEFICIARY_STATUS_CODE" runat="server">
                                                                <input id="hdnIS_ACHOLDER_MINOR" style="width: 16px; height: 16px" type="hidden" size="1"
                                                                    name="hdnIS_ACHOLDER_MINOR" runat="server">
                                                                <input id="hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG" style="width: 16px; height: 16px"
                                                                    type="hidden" size="1" name="hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG" runat="server">
                                                                <input id="hdnMode" style="width: 16px; height: 16px" type="hidden" size="1" name="hdnMode"
                                                                    runat="server"><input id="hdnFormAction" style="width: 16px; height: 16px" type="hidden" size="1" name="hdnFormAction"
                                                                        runat="server">
                                                                <input id="Hidden3" style="width: 24px; height: 19px" type="hidden" size="1" value="0"
                                                                    name="hdnRejectionCode" runat="server">
                                                                <input id="hdnRefNoPOA" style="width: 24px; height: 19px" type="hidden" name="hdnRefNoPOA"
                                                                    runat="server">
                                                                <input id="hdnAcctId" style="width: 24px; height: 19px" type="hidden" name="hdnAcctId"
                                                                    runat="server">
                                                                <input id="hdnMappedPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                                                    name="hdnMappedPOAId" runat="server">&nbsp;<input id="hdnRefPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                                                        name="hdnRefPOAId" runat="server">&nbsp;<input id="hdnStatusCode" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                                                            name="hdnStatusCode" runat="server"><input id="hdnStatus" style="width: 24px; height: 19px" type="hidden" name="hdnStatus"
                                                                                runat="server"></td>
                                                        </tr>
                                                        <%-- <tr>
                                                            <td align="right" colspan="6">                                                                
                                                                <input class="inputButton" id="cmdBack" style="width: 80px; height: 20px" type="submit" value="Back" name="cmdBack" runat="server">
                                                            </td>
                                                        </tr>--%>
                                                    </table>
                                                    <asp:Label ID="lblMsg" runat="server" CssClass="clsmsg" Width="476px" ForeColor="Red"></asp:Label>
                                                </td>
                                            </tr>
                                        </table>
                                        <%--kajal--%>
                                        <br />
                                        <table id="tblSignatoriesDtls" cellspacing="1" cellpadding="1" style="display: none;" width="100%" bgcolor="whitesmoke"
                                            border="0" runat="server">
                                            <tr>
                                                <th>Reference</th>
                                                <th>Signatory Name</th>
                                                <th>Category</th>
                                                <th>Aadhar Id</th>
                                                <th>Is Aadhar Verified</th>
                                            </tr>
                                        </table>
                                        <br />
                                        <table id="tblSbuttons" cellspacing="1" cellpadding="1" style="display: none;" width="100%" border="0" runat="server">
                                            <tr>
                                                <td colspan="5" align="right">
                                                    <asp:Button CssClass="inputButton" ID="BtnsaveClientSignatory" Style="" type="button" Text="Save" OnClientClick="return ValidateRecord()" name="BtnsaveClientSignatory" runat="server" Width="50px" Height="20px" />
                                                    <input class="inputButton" id="cmdBack" style="width: 50px; height: 20px;" type="submit" value="Back" name="cmdBack" runat="server">
                                                    <input id="hdnRefNoSign" type="hidden" name="hdnRefNoSign" value="0" runat="server">
                                                </td>
                                            </tr>
                                        </table>
                                        <%-- end--%>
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
                                                    <asp:DropDownList ID="ddlpagesize" runat="server">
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
                                                    <asp:Xml ID="XmlClientAccountLookup" runat="server" TransformSource="css/ClientSingnatoryModificationSearch.xslt"></asp:Xml>
                                                </td>

                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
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
            </div>
        </form>
    </div>
    <div id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="z-index: 100; position: absolute; background-color: gainsboro; visibility: hidden; top: 10px; left: 200px">
        <table id="tblCategory">
            <tr>
                <th>
                    <font color="#00000">Select Category </font>
                </th>
            </tr>
        </table>
    </div>
    &nbsp;
    <div id="IsAadharverifyDialog" onmouseleave="IsAadharverifyDialog_onmouseleave();" style="z-index: 100; position: absolute; background-color: gainsboro; visibility: hidden; top: 10px; left: 100px">
        <table id="tblIsAadharverify">
            <tr>
                <th>
                    <font color="#00000">Select IsAadharVerified </font>
                </th>
            </tr>
        </table>
    </div>
</body>
</html>
