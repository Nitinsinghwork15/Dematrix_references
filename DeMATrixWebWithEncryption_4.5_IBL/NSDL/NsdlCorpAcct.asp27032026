<%@ Page Language="c#" CodeBehind="NsdlCorpAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.NsdlCorpAcct" EnableEventValidation="false" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>Default</title>
    <meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
    <meta name="CODE_LANGUAGE" content="C#">
    <meta name="vs_defaultClientScript" content="JavaScript">
    <meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
    <link rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
    <link rel="stylesheet" type="text/css" href="css/menu.css">
    <link rel="stylesheet" type="text/css" href="css/tabsheet.css">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/DefaultValues.js"></script>
    <script language="Javascript" src="../Core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="Scripts/CorporateAccnt.js"></script>
    <script language="Javascript" src="scripts/validations.js"></script>
    <style>
        .city {
        }
    </style>
    <script language="Javascript">  	
        var accntType = "";
        var accntSubType = "";
        var XMLAccountTypes = "";
        var selectedCategoryTextBox;
        var selectedCategoryHidden;
        var bServerError = false;
        var bLoadDefaults;
        var refNo = 0;
        var SigrefNo = "";
        var PostbackFlag = false;
        function cmdSearchFranchise_onclick() {
            var oArg = new Object();
            var retVal;
            retVal = window.showModalDialog("../CORE/FrameFranchiseHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtFranchiseCode").value = retVal.FranchiseCode;
                //document.all("txtSrchFranchiseCode").value=retVal.FirstHolderName;
            }
        }

        function cmdPOAHelpList_OnClick(sRefNo) {
            var retVal;
            var oArg = new Object();
            retVal = window.showModalDialog("FramePOAHelpList.htm", oArg);

            if (retVal != null) {
                try {
                    document.all("txtPoaId").value = retVal.SchemeCode;
                    document.all("txtPoaId" + sRefNo).value = retVal.SchemeCode;
                }
                catch (e) { }

            }
            return;
        }

        function imposeMaxLength(Object, MaxLen) {
            return (Object.value.length <= MaxLen);
        }

        function getSignatureClientId() {
            var SigClientId = document.all("lblClient").innerText;
            if (SigClientId.length > 16)
                return SigClientId.substring(8, 16);
            else
                return "";
        }
        function chkFirstHolderAuthFlag_Onclick() {

            if (document.all("txtName").value == "") {
                alert("First Holder details missing.");
                document.all("chkFirstHolderAuthFlag").checked = false;

            }
        }
        function chkSecondHolderAuthFlag_Onclick() {

            if (document.all("txtSecHolderName").value == "") {
                alert("Second Holder details missing.");
                document.all("chkSecondHolderAuthFlag").checked = false;

            }
        }

        function chkThirdHolderAuthFlag_Onclick() {

            if (document.all("txtTrdHolderName").value == "") {
                alert("Third Holder details missing.");
                document.all("chkThirdHolderAuthFlag").checked = false;

            }
        }

        function cmdSignatoryHelpList_onClick(sRefNo) {
            var oArg = null;
            var retVal = window.showModalDialog("../NSDL/FrameSignatoryHelpList.htm", oArg);
            if (retVal != null) {
                try {
                    document.all("txtReference").value = retVal.SignatoryId;
                    document.all("txtSignatoryName").value = retVal.SignatoryName;

                    document.all("txtReference" + sRefNo).value = retVal.SignatoryId;
                    document.all("txtSignatoryName" + sRefNo).value = retVal.SignatoryName;
                } catch (e)
                { }
            }
        }

        function cmdAddPOADetails_onClick(PoaId, category) {
            var sSecName = document.all("txtSecHolderName").value.trim();
            var sTrdName = document.all("txtTrdHolderName").value.trim();

            //NSDL POA
            var NSDLbusinessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

            var SecHldrFlag = false;
            var TrdHldrFlag = false;

            if (sSecName == "") {
                SecHldrFlag = true;
            }
            if (sTrdName == "") {
                TrdHldrFlag = true;
            }
            //alert("inside cmdAddSignatory_onClick");
            var oTable;
            var newRow;
            var newCell;
            var refNo = 0;//document.all("hdnRefNo").value  ;

            refNo = document.all("hdnRefNoPOA").value;
            refNo = (refNo * 1) + 1;
            document.all("hdnRefNoPOA").value = refNo;

            oTable = document.all("tblPOADetails");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();

            if (SecHldrFlag == false && TrdHldrFlag == false)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>"

            if (SecHldrFlag == false && TrdHldrFlag == true)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option></select>"

            if (SecHldrFlag == true && TrdHldrFlag == true)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option></select>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H' >Individual POA</option><option value='C' >Corporate POA</option><option value='D' >DDPI</option></select>"  //20 june 2022 byp
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input MaxLength='8' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + refNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + PoaId + "'>&nbsp;<input  onclick='cmdPOAHelpList_OnClick(" + refNo + ");' class = 'InputButton' id='cmdPOAHelpList" + refNo + "' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' >"
            newCell = newRow.insertCell();

            //NSDL POA Circular 
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtPOARegisterDt' name = 'txtPOARegisterDt' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtPOADeRegisterDt' name = 'txtPOADeRegisterDt' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input class='inputButton' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + id + ")' type='button' value='-' name='cmdRemovePOADetails'>";

            //NSDL POA
            /*if(document.all("txtPOARegisterDt").value == "dd/mm/yyyy")
			{
			    document.all("txtPOARegisterDt").value =  NSDLbusinessDate;
            }

            if(document.all("txtEffectiveFrom").value == "dd/mm/yyyy")
			{
			    document.all("txtEffectiveFrom").value =  NSDLbusinessDate;
			}*/
        }
        function cmdRemovePOADetails_onClick(targetRow) {
            oTable = document.all("tblPOADetails");

            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);

			/*	
			if((oTable.rows.length) == rowIndex )
				document.all("hdnRefNo").value = rowIndex - 1 ;
				*/
            //		
            //document.all("hdnRefPOAId").value = parseInt(document.all("hdnRefPOAId").value) - 1;		
        }
        function lstReportFormatOnClick() {
            if (document.all("lstReportFormat").value != "P") {
                document.all("chkSignPDFDigitally").checked = false;
                document.all("chkSignPDFDigitally").disabled = true;
                document.all("chkEncPDFWithPWD").checked = false;
                document.all("chkEncPDFWithPWD").disabled = true;
            }
            else {
                if (document.all("hdnCommand").value != "VIEW") {
                    document.all("chkSignPDFDigitally").disabled = false;
                    document.all("chkEncPDFWithPWD").disabled = false;
                }
            }
        }

        // View IPV Details
        function ViewIPVDetails() {
            var AcctId = document.all("hdnSelectedItem").value;
            ViewIPV_Details(AcctId);
        }
        function EnableIPVDetails() {
            if (document.all("chkIPVPerformed").checked) {
                document.all("optActualIPV").disabled = false;
                document.all("optWebCamIPV").disabled = false;
            }
            else {
                document.all("optActualIPV").disabled = true;
                document.all("optWebCamIPV").disabled = true;
            }
        }

        // Enable verify button for PAN verification
        function txtPAN_onChange(mCtrl) {
            var PANCtrl = "";
            var PANChkCtrl = "";
            //SBI CAP				
            if (mCtrl.name == "txtITPANo") {
                PANCtrl = "cmdVerifyPANFst";
                PANChkCtrl = "chkCorpPanNo";
            }
            else if (mCtrl.name == "txtITPANo1")
                PANCtrl = "cmdVerifyPANFst1";
            else if (mCtrl.name == "txtSecPAN")
                PANCtrl = "cmdVerifyPANSec";
            else if (mCtrl.name == "txtTrdPAN")
                PANCtrl = "cmdVerifyPANTrd";

            document.getElementById(PANCtrl).disabled = false;
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
            if (ValidatePANOnline == "Y") {
                document.getElementById(PANChkCtrl).disabled = true;
                document.getElementById(PANChkCtrl).checked = false;
            }
        }

        // Verify PAN
        function cmdVerifyPAN_onclick(mCtrl) {
            var PANCtrl = "";
            var PANHlderName = "";
            var PANChkCtrl = "";
            var PANDOB = "";
            //SBI CAP

            //IBL PAN
            if (mCtrl.name == "cmdVerifyPANFst") {
                if (document.all("txtHolderName").value.trim() == "") {
                    alert("Name on Pan Card required");
                    return false;
                }

                if (document.all("txtDtInception").value.trim() == "dd/mm/yyyy") {
                    alert("Date of Inception required");
                    return false;
                }                
            } 
            //IBL PAN

            if (mCtrl.name == "cmdVerifyPANFst") {
                PANCtrl = "txtITPANo";
                PANHlderName = "txtHolderName";
                PANChkCtrl = "chkCorpPanNo";
                PANDOB = "txtDtInception";
            }
            else if (mCtrl.name == "cmdVerifyPANFst1") {
                PANCtrl = "txtITPANo1";
                PANHlderName = "txtName";
            }
            else if (mCtrl.name == "cmdVerifyPANSec") {
                PANCtrl = "txtSecPAN";
                PANHlderName = "txtSecHolderName";
            }
            else if (mCtrl.name == "cmdVerifyPANTrd") {
                PANCtrl = "txtTrdPAN";
                PANHlderName = "txtTrdHolderName";
            }

            var PANNo = document.getElementById(PANCtrl).value;
            var PANHldrName = document.getElementById(PANHlderName).value;
            var PANfirsthldrDOB = document.getElementById(PANDOB).value;

            if (PANfirsthldrDOB == "dd/mm/yyyy") {
                PANfirsthldrDOB = "";
            }

            var IsValidate = false;
            if (PANNo != "" && PANNo.length == 10) {
                IsValidate = ValidatePANOnline(PANNo, 'NSDL', PANHldrName,PANfirsthldrDOB);
                document.getElementById(PANChkCtrl).checked = IsValidate;
            }
            else {
                alert("Invalid PAN Number, Enter valid PAN Number.");
                document.getElementById(PANCtrl).value = "";
                if (!document.getElementById(PANCtrl).disabled)
                    document.getElementById(PANCtrl).focus();
            }
            //alert("Unable to verify PAN online due to Digital Certificate details are not configured.");	

            mCtrl.disabled = IsValidate;
        }

        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
        function ddlpanflag_onChange() {
            if (document.all("ddlpanflag1").value == "N") {
                alert("Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.");
            }

        }
        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
        function cmdBusinessNatureHelp_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = 'ACTIVE';
            retVal = window.showModalDialog("Frame_CLI_BusinessNature.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtNatureOfBusiness").value = retVal.sInstReason;
            }
            return;
        }

        function cmdKYCCompliance_click() {

            if (document.all("hdnSelectedItem").value == 0) {
                alert("KYC Compliance is allowed only for registered accounts.");
                return;
            }

            var OArg = new Object();

            var strClientId = document.all("lblClient").innerText;
            var obj = new String();

            strClientId = strClientId.substring(8, 16);


            OArg.ClientId = strClientId;
            OArg.AcctId = document.all("hdnSelectedItem").value;
            OArg.FirstHolderName = document.all("txtName").value;
            OArg.SecondHolderName = document.all("txtSecHolderName").value;
            OArg.ThirdHolderName = document.all("txtTrdHolderName").value;
            OArg.AcctType = "CORP";
            window.showModalDialog("FrameKYCComplianceDetails.htm", OArg);

        }
        function HandleRBIApprovalDetails() {
            try {
                document.getElementById("txtRBIRefNo").readOnly = false;
                if (document.getElementById("lstAccntType") != undefined) {
                    var AcctType = document.getElementById("lstAccntType");
                    // Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058,7.91,7.92
                    var AcctTypevalue = AcctType.options[AcctType.selectedIndex].value;
        
             
                    if (AcctTypevalue == "22") {

                        document.getElementById("lblAOPName").style.display = "inline";
                        document.getElementById("txtAOPName").style.display = "inline";
                        document.getElementById("lblAOPPan").style.display = "inline";
                        document.getElementById("txtAOPPan").style.display = "inline";
                        document.getElementById("spanAOPPanStar").style.display = "inline";
                        document.getElementById("spanAOPNameStar").style.display = "inline";
                                                
                    }
                    else {
                        document.getElementById("lblAOPName").style.display = "none";
                        document.getElementById("txtAOPName").style.display = "none";
                        document.getElementById("lblAOPPan").style.display = "none";
                        document.getElementById("txtAOPPan").style.display = "none";
                        document.getElementById("spanAOPPanStar").style.display = "none";
                        document.getElementById("spanAOPNameStar").style.display = "none";
                    }
                    if (AcctType.options.length > 0) {
                        var AcctTypeText = AcctType.options[AcctType.selectedIndex].text;
                        var skillsSelect = document.getElementById("lstAcctSubType");
                        if (skillsSelect.options.length > 0) {
                            var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
                            var selectedValue = skillsSelect.options[skillsSelect.selectedIndex].value;

                            if ((AcctType = "5" && (selectedValue == "31" || selectedValue == "32" || selectedValue == "11" || selectedValue == "15" || selectedValue == "35" || selectedValue == "36" || selectedValue == "2" ||
                                selectedValue == "13" || selectedValue == "14")) || (AcctType = "18" && (selectedValue == "4" || selectedValue == "4" || selectedValue == "6")) || selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0 || AcctTypeText == "QIB") {
                                /*  if (selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0 || AcctTypeText == "QIB") {
                                      document.getElementById("txtRBIRefNo").readOnly = false;
                                  }*/
                                document.getElementById("txtRBIRefNo").readOnly = false;
                            }
                            else {
                                document.getElementById("txtRBIRefNo").value = "";
                                document.getElementById("txtRBIRefNo").readOnly = true;
                            }
                        }
                    }
                }
            }
            catch (e) { }
        }

        function SignatureFile_onclick(sSigType) {
            var sAcctId = document.all("hdnSelectedItem").value;
            var sAcctIdLen = sAcctId.length;
            if (sAcctIdLen == 0) {
                alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
                return;
            }
            var oArg = new Object();
            oArg.AcctId = document.all("hdnSelectedItem").value;
            oArg.Command = document.all("hdnCommand").value;
            oArg.SigType = sSigType;
            oArg.Command = ""
            var retVal;
            //var bReturn = confirm("Do you want to attach a scanned signature file or scan a new one, \nPress OK to attach file or cancel to scan signature.");
            //if(bReturn == true)
            //retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
            //else
            //	retVal = window.showModalDialog("fbtnScanClientImage",oArg);

            //retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
            var retVal = window.showModalDialog("frameSignFileUpload.htm", oArg);
            //window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test

            if (retVal != null) {
                var sImgLink;

                if (sSigType == 'CLIENT') {
                    //alert(sSigType);
                    sImgLink = document.all("imgClientSign").src;
                    document.all("imgClientSign").src = sImgLink;
                }
                else if (sSigType == 'POA') {
                    //alert(sSigType);
                    sImgLink = document.all("imgPoaSign").src;
                    document.all("imgPoaSign").src = sImgLink;
                }
            }
        }

        function OnSMSFlagChange(MobileNo, chkSMSflag) {
            if (chkSMSflag.checked == true) {
                if (document.all(MobileNo).value.length != 10) {
                    alert("Invalid Mobile No. \nSMS is allowed only on valid mobile number.");
                    chkSMSflag.checked = false;
                }
                else {
                    var sMobNo = "";
                    sMobNo = document.all(MobileNo).value;
					/*if(sMobNo.substring(0,1)!="9" && sMobNo.substring(0,1)!="8")
					{
						alert("Invalid Mobile No. Please Enter 10 digit mobile no. starting with 8/9 . \nSMS is allowed only on valid mobile number.");
						chkSMSflag.checked = false;			
					}*/

                    var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'NSDL');
                    var arr = new Array();
                    var iCnt = 0;
                    if (sMobNumbers != "") {
                        arr = sMobNumbers.split(",");
                        var j = 0;
                        for (j = 0; j < arr.length; j++) {
                            if (arr[j] == sMobNo.substring(0, 1)) {
                                iCnt = 1;
                            }
                        }
                        if (iCnt == 0) {
                            alert("Invalid Mobile No. \nSMS is allowed only on valid mobile number.");
                        }
                    }
                }
            }
        }

        function cmdAddNew_onClick() {
            var bConfirm;
            var sMessage;
            sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
            bConfirm = confirm(sMessage);
            return bConfirm;
        }

        function OnFirstHolderPanCheck_Click() {
            if (document.all("txtITPANo").readOnly == true) {
                if (document.all("chkCorpPanNo").checked)
                    document.all("chkCorpPanNo").checked = false;
                else
                    document.all("chkCorpPanNo").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

        }
        function OnSecHolderPanCheck_Click() {
            // jazz		
            if (document.all("txtSecHolderName").value.length == 0)
            //if(document.all("txtTrdHolderName").length == 0)
            {
                alert("Please Enter Second Holder Name.");
                return false;
            }
            else {
                if (document.all("chkSecondHolderPanNo").checked == true) {
                    document.all("txtSecPAN").disabled = false;
                    //document.all("txtSecPAN").style.display == "inline";
                    //alert(1);

                }
                else {
                    document.all("txtSecPAN").value = "";
                    document.all("txtSecPAN").disabled = true;
                    //alert("document.all(txtSecPAN).Text is: "+document.all("txtSecPAN").Text);
                    //document.all("txtSecPAN").style.display == "blocked";
                    //alert(2);
                }
                return true;
            }


        }
        function OnThirdHolderPanCheck_Click() {
            // jazz		
            if (document.all("txtTrdHolderName").value.length == 0)
            //if(document.all("txtTrdHolderName").length == 0)
            {
                alert("Please Enter Third Holder Name.");
                return false;
            }
            else {
                if (document.all("chkThirdHolderPanNo").checked == true) {
                    document.all("txtTrdPAN").disabled = false;
                    //document.all("txtSecPAN").style.display == "inline";
                    //alert(1);

                }
                else {

                    document.all("txtTrdPAN").value = "";
                    document.all("txtTrdPAN").disabled = true;
                    //document.all("txtSecPAN").style.display == "blocked";
                    //alert(2);
                }
                return true;
            }

        }

        function cmdShowPayment_Click(val) {
            var x = document.getElementById("cmdShowPaymentDetails");
            var elem = document.getElementsByName("paydet");
            var i;
            for (i = 0; i < elem.length; i++) {
                if (val == "-") {
                    x.value = "+";
                    elem(i).style.display = "none";
                }
                else {
                    x.value = "-";
                    elem(i).style.display = "inline";
                }
            }
        }

        function chkCopyDivBankOnclick() {
            if (document.all("chkCopyDivBank").checked) {
                if (document.all("hdnBnkBranchCode") != "") {
                    document.all("txtCBankAcctNumber").value = document.all("txtBnkAccntNo").value;
                    document.all("lstCBankAccntType").value = document.all("lstBnkAccntType").value;

                    var txtCBankCode = document.all("txtCBankCode");
                    var hdnBnkBranchCode = document.all("hdnBnkBranchCode");
                    if (trim(txtCBankCode.value) != "" && hdnBnkBranchCode.value == "") {// do not overwrite

                    }
                    else {// overwrite
                        document.all("txtCBankName").value = document.all("txtBnkName").value;
                        document.all("txtCBankCode").value = document.all("hdnBnkBranchCode").value;
                        document.all("txtCMICR").value = document.all("txtBnkMICR").value;
                        document.all("txtCBranchName").value = document.all("txtBnkAddress").value;
                    }
                }
            }
        }
        function validateDates() {
            sDateErrors = "";
            if (document.all("txtSIExecDate").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtSIExecDate").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(BusinessDate, ExecutionDate);
                    if (!retValCompare) {
                        sDateErrors = "Other Details : SI Execution Date must be greater than Business Date.";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
            if (document.all("txtRBIApprovalDate").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtRBIApprovalDate").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {

                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {

                        sDateErrors = "Error,RBI/IRDA Approval Date must be less or equal to Business Date.";
                        populateErrorTable(sDateErrors);
                    }
                }
            }


            if (sDateErrors != "")
                return false;
            else
                return true;

        }
        //Added By Chandni
        function FatcaDetailsShowHide() {

            if (document.getElementById("chkFATCAIncome").checked == true) {
                document.getElementById("tblFirstHldrfatcainfo").style.display = "inline";
            }
            else {
                if (
                    (document.all("txtTINCountry").value != "") ||
                    (document.all("txtTINNo").value != "") || (document.all("txtTINType").value != "")) {

                    if (confirm("Do you want to clear the Fatca Details of Account Holder\n Changes will be lost?")) {
                        document.getElementById("tblFirstHldrfatcainfo").style.display = "none";
                        // document.getElementById("txtFatcaCountryofBirth").value = "";
                        //document.getElementById("txtFatcaPlaceofBirth").value = "";
                        document.getElementById("txtTINCountry").value = "";
                        document.getElementById("txtTINNo").value = "";
                        document.getElementById("txtTINType").value = "";

                    }
                    else {

                        document.getElementById("chkFATCAIncome").checked = true;
                        return;
                    }
                }
                else {
                    document.getElementById("tblFirstHldrfatcainfo").style.display = "none";
                }
            }
        }
        //End
        function cmdPaymentBankBtn_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtCBankCode").value = retVal.BranchCode;
                document.getElementById("txtCBankName").value = retVal.BankName
                document.getElementById("txtCBranchName").value = retVal.BranchName;
                //				document.getElementById("txtCBankName").title = retVal.BankName 
                //					+ "(" +retVal.BranchName  + ")";
                document.getElementById("txtCMICR").value = retVal.MICR;

            }
        }
        function cmdBillScheme_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../nsdl/frameBillSchemeHelpList.htm", oArg, "dialogHeight:400px");
            if (retVal != null) {
                document.getElementById("txtBillScheme").value = retVal.SchemeCode;
                document.getElementById("txtBillSchemeDesc").value = retVal.SchemeDesc;

            }
        }
        function ddlLCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlLCountry").value != "356") {
                    document.all("ddlDState").value = " ";
                    document.all("ddlDState").disabled = true;
                }
                else {
                    document.all("ddlDState").value = "27";
                    document.all("ddlDState").disabled = false;
                }
            }
        }
        function ddlCCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlCCountry").value != "356") {
                    document.all("ddlDState1").value = " ";
                    document.all("ddlDState1").disabled = true;
                }else{
                    document.all("ddlDState1").value = "27";
                    document.all("ddlDState1").disabled = false;
                }
            }
        }
        function txtBillScheme_onChange() {
            document.getElementById("txtBillSchemeDesc").value = "";
        }
        function cmdDivBankSearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtBnkName").value = retVal.BankName;
                //if(retVal.BranchName.length != 0)
                //	document.getElementById("txtBnkName").value += "(" +retVal.BranchName  + ")";
                document.getElementById("txtBnkName").title = retVal.BankName
                if (retVal.BranchName.length != 0)
                    document.getElementById("txtBnkName").title += "(" + retVal.BranchName + ")";
                //alert(retVal.Add1);	
                document.getElementById("txtBnkMICR").value = retVal.MICR;
                document.getElementById("txtBnkAddress").value = retVal.BranchName;
                document.getElementById("txtBnkAddress2").value = retVal.Add1;
                document.getElementById("txtBnkAddress3").value = retVal.Add2;
                document.getElementById("txtBnkAddress4").value = retVal.Add3;

                //SBI CAP
                SetValueForDropDown("ddlBnkAddress4", retVal.Add3);

                document.getElementById("txtBnkPIN").value = retVal.Pin;
                document.getElementById("hdnBnkBranchCode").value = retVal.BranchCode;
                document.getElementById("txtifSC").value = retVal.IFSC;
                if (document.all("chkCopyDivBank").checked) {
                    chkCopyDivBankOnclick();
                }
            }
        }
        function cmdDivIFSCSearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("frameIFSCSearch.htm", oArg);
            if (retVal != null) {
                document.all("lstBnkAccntType").focus();
                document.getElementById("txtIFSC").value = retVal.IFSC;
                document.getElementById("txtBnkName").value = retVal.BankName;
                document.getElementById("txtBnkAddress").value = retVal.BranchName;
                document.getElementById("txtBnkAddress2").value = retVal.Add1;
                document.getElementById("txtBnkAddress3").value = (retVal.Add2 + retVal.Add3).substring(0, 36);
                document.getElementById("txtBnkAddress4").value = retVal.Add4;

                //SBI CAP
                SetValueForDropDown("ddlBnkAddress4", retVal.Add4);


                document.getElementById("txtBnkMICR").value = retVal.MICR;
                document.getElementById("txtBnkPIN").value = retVal.Pin;
            }
        }
        function Validate_IFSC() {
            if (document.all("txtIFSC") == null)
                return true;
            document.all("txtIFSC").value = document.all("txtIFSC").value.trim();
            if (document.all("txtIFSC").value == "")
                return true;
            if (document.all("txtIFSC").value.length != 11) {
                populateErrorTable("Financial : Please enter IFSC code 11 characters long");
                return false;
            }
            return true;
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

                for (var i = 0; i < nodes.length; i++) {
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


        function HideDropDown() {
            if (document.getElementById("ddlCAddress4").value != "") {
                document.getElementById("txtCAddress4").value = document.getElementById("ddlCAddress4").value;
            }
            if (document.getElementById("ddlLAddress4").value != "") {
                document.getElementById("txtLAddress4").value = document.getElementById("ddlLAddress4").value;
            }
            if (document.getElementById("ddlBnkAddress4").value != "") {
                document.getElementById("txtBnkAddress4").value = document.getElementById("ddlBnkAddress4").value;
            }

            document.getElementById("txtCAddress4").style["display"] = "inline";
            document.getElementById("ddlCAddress4").style["display"] = "none";

            document.getElementById("txtLAddress4").style["display"] = "inline";
            document.getElementById("ddlLAddress4").style["display"] = "none";

            document.getElementById("ddlBnkAddress4").style["display"] = "none";
            document.getElementById("txtBnkAddress4").style["display"] = "inline";

        }
        function ForeginAccountMaskingAdd() {
            //document.getElementById("txtBnkPIN").value = "";
            if (PostbackFlag) {
                document.getElementById("txtLPIN").value = "";
                document.getElementById("txtCPIN").value = "";
            }

            //document.getElementById("txtBnkPIN").maxLength = 7;
            document.getElementById("txtLPIN").maxLength = 7;
            document.getElementById("txtCPIN").maxLength = 7;
            /*
            document.getElementById("txtRBIRefNo").readOnly=false;
            document.getElementById("txtRBIApprovalDate").readOnly=false; */
            var genericMask = "!@#$%^&*_\\'{}\\\\[]<>?+=|\"";
            document.getElementById("txtLPIN").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            document.getElementById("txtCPIN").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            //document.getElementById("txtBnkPIN").onkeypress=new Function ("eventHandler('STRING','"+genericMask +"');") ;	

        }
        function ForeginAccountMaskingShow() {
            //document.getElementById("txtBnkPIN").value = "";
            if (PostbackFlag) {
                document.getElementById("txtLPIN").value = "";
                document.getElementById("txtCPIN").value = "";
            }

            //document.getElementById("txtBnkPIN").maxLength = 6;
            document.getElementById("txtLPIN").maxLength = 6;
            document.getElementById("txtCPIN").maxLength = 6;
            document.getElementById("txtLPIN").onkeypress = new Function("eventHandler('NUMBER','');");
            document.getElementById("txtCPIN").onkeypress = new Function("eventHandler('NUMBER','');");
            //document.getElementById("txtBnkPIN").onkeypress=new Function ("eventHandler('NUMBER','');") ;
            /*document.getElementById("txtRBIRefNo").readOnly=true;					
            document.getElementById("txtRBIApprovalDate").readOnly=true;*/

        }
        function ShowDropDown() {

            SetValueForDropDown("ddlCAddress4", document.getElementById("txtCAddress4").value);
            SetValueForDropDown("ddlLAddress4", document.getElementById("txtLAddress4").value);
            SetValueForDropDown("ddlBnkAddress4", document.getElementById("txtBnkAddress4").value);
            document.getElementById("ddlCAddress4").value = document.getElementById("txtCAddress4").value;
            document.getElementById("ddlLAddress4").value = document.getElementById("txtLAddress4").value;
            document.getElementById("ddlBnkAddress4").value = document.getElementById("txtBnkAddress4").value;

            document.getElementById("txtCAddress4").style["display"] = "none";
            document.getElementById("ddlCAddress4").style["display"] = "inline";

            document.getElementById("txtLAddress4").style["display"] = "none";
            document.getElementById("ddlLAddress4").style["display"] = "inline";

            document.getElementById("ddlBnkAddress4").style["display"] = "inline";
            document.getElementById("txtBnkAddress4").style["display"] = "none";


        }
        function PMSClientAccFlage_onchange() {
           
            if (document.all("chkPMSClientAccFlage").checked == false) {
                document.getElementById("txtPMSSEBIRegNo").value = "";
                document.getElementById("txtPMSSEBIRegNo").disabled = true;
            }
            if (document.all("chkPMSClientAccFlage").checked == true)
            { document.getElementById("txtPMSSEBIRegNo").disabled = false; }
        }
        function lstAccntType_onchange() {

            /*if (document.all("optHouse").checked == true )	
            {
            document.all("chkPMSClientAccFlage").disabled = false;
                //alert("Can not change account type for House Category");
                //document.all("lstAccntType").value  = 5;
                //document.all("lstAcctSubType").value  = 1;
            	
                //return false;
            }
            else*/
            {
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

                    for (var i = 0; i < nodes.length; i++) {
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


                var skillsSelect = document.getElementById("lstAcctSubType");
                if (skillsSelect.options.length > 0) {
                    var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
                    if (selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0) {
                        ForeginAccountMaskingAdd();

                    }
                    else {
                        ForeginAccountMaskingShow();
                    }
                }

                try {
                    if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {

                        if (lstElement.value == 2 || lstElement.value == 3) {
                            HideDropDown();
                        }
                        else {
                            ShowDropDown();
                        }

                        var skillsSelect = document.getElementById("lstAcctSubType");
                        if (skillsSelect.options.length > 0) {
                            var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
                            if (selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0) {
                                HideDropDown();

                            }
                            else {
                                ShowDropDown();
                            }
                        }
                    }
                }
                catch (ex) {
                    stoperror();
                }
                HandleRBIApprovalDetails();
                return true
            } // end of if optHouse.checked == true condition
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
                for (var i = 0; i < nodes.length; i++) {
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

        function CheckFor_Changes(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];

                if (e.type == "text" ||
                    e.type == "checkbox") {
                    var retval = isChanged(e);
                    if (retval == true)
                        return true;
                }

                if (
                    e.name == "lstAddressPref" ||
                    e.name == "lstBnkAccntType" ||
                    e.name == "lstCBankAccntType" ||
                    e.name == "lstStatementFrequency" ||
                    e.name == "optHouse" ||
                    e.name == "optNonHouse" ||
                    e.name == "lstFinancialStatus") {
                    var retval1 = isChanged(e);
                    if (retval1 == true)
                        return true;
                }
            }

            return false;
        }
        function validate_OtherDetailTab_BankDetails() {
            if (document.all("txtCBankAcctNumber").value != "" && (document.all("txtCBankName").value == "" || document.all("lstCBankAccntType").value == "-1")) {
                alert("Other Detail: select bank name and account type, if account number is available");
                return false;
            }
            return true;
        }
        function validate_FinancialTab_BankDetails() {
            if (document.all("txtBnkAccntNo").value != "" && (document.all("txtBnkName").value == "" || document.all("lstBnkAccntType").value == "-1")) {
                alert("Financial Detail: select bank name and account type, if account number is available");
                return false;
            }
            return true;
        }
        function ValidatePANForAllHolders() {
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
            var Validations = "";
            if (ValidatePANOnline == "Y") {
                if (!document.getElementById("chkCorpPanNo").checked) {
                    Validations += "Please Validate PAN No. \n";
                }
                if (Validations.length > 0) {
                    alert(Validations);
                    return false;
                }
                return true;
            }
            return true;
        }
        function cmdSave_onClick() {
            var retval = true;
            document.all("cmdSave").style.display = "None";
            var lstElement = document.getElementById("lstAccntType");
            //Changes Start for SBI CAP
            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {
                if (lstElement.options.length > 0) {
                    var selectedTextMain = lstElement.options[lstElement.selectedIndex].text;
                    if ((selectedTextMain.indexOf('FI') >= 0 || selectedTextMain.indexOf('Foreign') >= 0) && (document.getElementById("ddlCAddress4").style['display'] == "inline")) {
                        document.getElementById("txtCAddress4").value = document.getElementById("ddlCAddress4").value;
                        document.getElementById("txtLAddress4").value = document.getElementById("ddlLAddress4").value;
                        document.getElementById("txtBnkAddress4").value = document.getElementById("ddlBnkAddress4").value;
                    }
                }

				/*if((lstElement.value!=2 && lstElement.value!=3) &&( document.getElementById("ddlCAddress4").style['display']=="inline"))
				{						
				}*/
                var skillsSelect = document.getElementById("lstAcctSubType");
                if (skillsSelect.options.length > 0) {
                    var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
                    if ((selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0) && (document.getElementById("ddlCAddress4").style['display'] == "inline")) {

                        document.getElementById("txtCAddress4").value = document.getElementById("ddlCAddress4").value;
                        document.getElementById("txtLAddress4").value = document.getElementById("ddlLAddress4").value;
                        document.getElementById("txtBnkAddress4").value = document.getElementById("ddlBnkAddress4").value;
                    }
                }
            }
            //Changes End for SBI CAP

            if (document.all("lstAccntType").disabled != false)
                retval = CheckFor_Changes(document.forms[0].all);

            if (retval == false) {
                alert("No Details modified on the form,\nPlease update any of the allowed data before proceeding.");
                document.all("cmdSave").style.display = "inline";
                return false;
            }

            var isValid;
            var isDateValid;
            //isDateValid = validateDates();
            var isOtherBankValid;
            var isFinancialBankValid;
            var isPANValidate;
            isValid = validateEntryForm();
            isDateValid = validateDates();
            isOtherBankValid = validate_OtherDetailTab_BankDetails();
            isFinancialBankValid = validate_FinancialTab_BankDetails();
            isPANValidate = ValidatePANForAllHolders();
            var isIFSCValid = Validate_IFSC();

            if (isValid && isDateValid && isIFSCValid && isOtherBankValid && isFinancialBankValid && isPANValidate && ValidateInwardId()) {
                return true;
            }
            else {
                document.getElementById("errorDialog").style.visibility = "visible";
                //cmd_DisplayErrDialog_onclick();
                var errDlg = parent.frames("main").Tblerror;
                if (errDlg.style.display == "none")
                    errDlg.style.display = "inline";
                document.all("cmdSave").style.display = "inline";
                return false;
            }
        }
        function cmdRelease_OnClick() {
            var strValidatePAN = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
            if (strValidatePAN == "Y") {
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159') {
                    var msgPAN = "";

                    if (document.getElementById("txtITPANo").value != "" && !document.getElementById("cmdVerifyPANFst").disabled)
                        msgPAN += "Financial Details: First holder PAN No\r\n";
                    if (document.getElementById("txtSecPAN").value != "" && !document.getElementById("cmdVerifyPANSec").disabled)
                        msgPAN += "Holder/Nominee Details: Second holder PAN No\r\n";
                    if (document.getElementById("txtTrdPAN").value != "" && !document.getElementById("cmdVerifyPANTrd").disabled)
                        msgPAN += "Holder/Nominee Details: Third holder PAN No\r\n";

                    if (msgPAN != "") {
                        msgPAN = "Please verify following PAN Nos:\r\n\n" + msgPAN;
                        alert(msgPAN);
                        document.all("cmdSave").style.display = "inline";
                        return false;
                    }
                }
            }

            var sKRASupport = getKeyValueSetting('KRA_SUPPORT', 'SYS');
            if (sKRASupport.toString().toUpperCase() == "TRUE") {
                var acct_id = document.all("hdnSelectedItem").value;
                var msgValidate = GET_DECRIPTION_FOR_CODE('', 'VALIDATEKYCSTATUS', acct_id, 'null,null,null') + "\n";
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText != 'IN301098' && window.parent.frames("Header").document.all("lblNSDLDpId").innerText != 'IN300280') {
                    if (msgValidate.trim() != "") {
                        alert("Please register KYC for below PAN Numbers before authorization.\n\n" + msgValidate);
                        return false;
                    }
                } else {
                    if (msgValidate != "") {
                        var Confirm = confirm("Please register KYC for below PAN Numbers before authorization.\n\n" + msgValidate + "\n Do you want to continue ?")
                        if (Confirm == false) {
                            return false;
                        }
                    }
                }
            }

            return true;
        }
        function chkFATCAPlace_changed(chk) {
            if (chk.checked) {
                document.getElementById("txtFATCAPlace").style.display = "";
            }
            else {
                document.getElementById("txtFATCAPlace").style.display = "none";
            }
        }
        function chkFATCACountry_Changed(chk) {
            if (chk.checked) {
                document.getElementById("txtFATCACountry").style.display = "";
            }
            else {
                document.getElementById("txtFATCACountry").style.display = "none";
            }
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

        //-----------------------------------	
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
        function cmdRemoveSignatory_onClick(targetRow) {

            oTable = document.all("tblSignatories");
            //if((targetRow.all("txtCategoryvalue").value*1) <= (3) )
            //return;

            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);

            //if((oTable.rows.length) == rowIndex )
            //document.all("hdnRefNo").value = (document.all("hdnRefNo").value *1 )- 1 ;
            //if((oTable.rows.length) == rowIndex )
            //document.all("hdnSigRefNo").value = (document.all("hdnSigRefNo").value *1 )- 1 ;
        }
        function cmdAddSignatory_onClick() {
            var oTable;
            var newRow;
            var newCell;
            refNo = document.all("hdnRefNo").value;
            refNo = (refNo * 1) + 1;
            document.all("hdnRefNo").value = refNo;

            oTable = document.all("tblSignatories");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();
            if (document.all("hdnDPMVersion").value == "12.0")
                newCell.innerHTML = "<input  MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText'  id='txtReference" + refNo + "' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = ''>"
                    + "&nbsp; <input class='inputButton' id='cmdSignatoryHelpList" + refNo + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + refNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";
            else
                newCell.innerHTML = "<input  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@:{}[]-#$%^\")' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18'>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<input   MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@:{}[]-#$%^\")' class = 'inputText' id='txtSignatoryName" + refNo + "' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText'>"
                + "<input  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue'>";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtSigReference' name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + SigrefNo + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveSignatory'>";
        }

        //-------------------------------			
        function txtCategoryText_onclick() {
            var oDialog;
            var oTable;
            var oSourceButton;
            var newRow;
            var newCell;
            document.getElementById("categoryDialog").style.visibility = "visible";
            oTable = document.all("tblCategory");
            oDialog = document.all("categoryDialog");
            oDialog.style.visibility = "visible";

            oDialog.style.left = event.clientX;
            oDialog.style.top = event.clientY;

            selectedCategoryTextBox = window.event.srcElement;
            selectedCategoryHidden = window.event.srcElement.parentElement.children.item(1);

            // clear table 
            for (curr_row = oTable.rows.length - 1; curr_row >= 1; curr_row--) {
                oTable.deleteRow(curr_row);
            }

            if (document.all("txtName").value.toString() != "") {
                //1st Holder Authorised signaroty 		
                newRow = oTable.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "1st Holder Authorised signaroty";
                newCell = newRow.insertCell();
                newCell.innerHTML = "11";
            }

            if (document.all("txtSecHolderName").value.toString() != "") {
                //2nd  Holder Authorised signaroty 
                newRow = oTable.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "2nd  Holder Authorised signaroty ";
                newCell = newRow.insertCell();
                newCell.innerHTML = "12";
            }

            if (document.all("txtTrdHolderName").value.toString() != "") {
                //3rd Holder Authorised signaroty 
                newRow = oTable.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "3rd Holder Authorised signaroty";
                newCell = newRow.insertCell();
                newCell.innerHTML = "13";
            }

            document.all("categoryDialog").style.visibility = "visible";
        }

        function selectCategory() {
            selectedCategoryTextBox.value = window.event.srcElement.parentElement.children.item(0).innerHTML;
            selectedCategoryHidden.value = window.event.srcElement.parentElement.children.item(1).innerHTML;
        }

        function categoryDialog_onmouseleave() {
            document.all("categoryDialog").style.visibility = "hidden";
        }

        //----------- Toggle, display for error message table	
        function cmd_DisplayErrDialog_onclick() {
            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "block";
            else
                errDlg.style.display = "none";
        }

        function cmdBranchSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtShortName").focus();
                document.getElementById("txtBranch").value = retVal.BranchName;
                document.getElementById("txtBranch").title = retVal.BranchName;
                document.getElementById("txtBranchCode").value = retVal.BranchCode;
                return;
                var bOverwriteDefaultDivBank;
                var bOverwriteDefaultChargeBank;
                bOverwriteDefaultDivBank = document.getElementById("chkGetDivBankDetails").checked;
                bOverwriteDefaultChargeBank = document.getElementById("chkGetChargeBankDetails").checked;
                if (bOverwriteDefaultDivBank || bOverwriteDefaultChargeBank) {
                    var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                    var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
                    var szURL = "BranchHelpList.aspx?reqId=DEF_BNK_DETAILS&BranchCode=" + retVal.BranchCode;
                    var szHttpMethod = "POST";
                    var szRequest = "";

                    objHTTP.Open(szHttpMethod, szURL, false);
                    objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                    objHTTP.Send(szRequest);
                    var szReply = objHTTP.ResponseText;
                    if (objHTTP.status != 200) {
                        //failure
                        //szReply = "";
                        alert("status " + objHTTP.status + szReply);
                        return;
                    }
                    if (!objXmlDom.loadXML(szReply)) {
                        var sErr = "Response XML String is messed up or valuation not available \n";
                        alert(sErr);
                        document.write(szReply);
                        return;
                    }
                    var nodeDefBank = objXmlDom.getElementsByTagName("RES/DEFAULT_BANK").item(0);

                    var sBankBranchCode = nodeDefBank.getElementsByTagName("BANK_BR_CODE").item(0).text;
                    var sBranchName = nodeDefBank.getElementsByTagName("BRANCH_NAME").item(0).text;
                    var sBankName = nodeDefBank.getElementsByTagName("BANK_NAME").item(0).text;
                    var sMICR = nodeDefBank.getElementsByTagName("MICR").item(0).text;
                    var sAdd1 = nodeDefBank.getElementsByTagName("ADD1").item(0).text;
                    var sAdd2 = nodeDefBank.getElementsByTagName("ADD2").item(0).text;
                    var sAdd3 = nodeDefBank.getElementsByTagName("ADD3").item(0).text;
                    var sPin = nodeDefBank.getElementsByTagName("PIN").item(0).text;

                    if ((sBankBranchCode == null) || (sBankBranchCode == ""))
                        alert("Default bank branch code is not selected for this branch");

                    if (bOverwriteDefaultDivBank) {

                        document.getElementById("txtBnkName").value = sBankName;
                        //if(sBranchName.length !=0) 
                        //	document.getElementById("txtBnkName").value	+= "(" +sBranchName  + ")";
                        document.getElementById("txtBnkName").title = sBankName
                        if (sBranchName.length != 0) {
                            document.getElementById("txtBnkName").title += "(" + sBranchName + ")";
                            document.getElementById("txtCBranchName").value = sBranchName;
                        }
                        document.getElementById("txtBnkMICR").value = sMICR;
                        document.getElementById("txtBnkAddress").value = sBranchName;
                        document.getElementById("txtBnkAddress2").value = sAdd1;
                        document.getElementById("txtBnkAddress3").value = sAdd2;
                        document.getElementById("txtBnkAddress4").value = sAdd3;
                        //SBI CAP
                        SetValueForDropDown("ddlBnkAddress4", sAdd3);

                        document.getElementById("txtBnkPIN").value = sPin;
                        document.getElementById("hdnBnkBranchCode").value = sBankBranchCode;
                    }
                    if (bOverwriteDefaultChargeBank) {
                        document.getElementById("txtCBankCode").value = sBankBranchCode;

                        document.getElementById("txtCBankName").value = sBankName;
                        if (sBranchName.length != 0)
                            document.getElementById("txtCBankName").value += "(" + sBranchName + ")";
                        document.getElementById("txtCBankName").title = sBankName;
                        if (sBranchName.length != 0)
                            document.getElementById("txtCBankName").title += "(" + sBranchName + ")";
                        document.getElementById("txtCMICR").value = sMICR;
                    }
                }
            }
        }

        function Signature_onclick(sSigType) {

            var sAcctId = document.all("hdnSelectedItem").value;
            var sAcctIdLen = sAcctId.length;
            if (sAcctIdLen == 1) {
                alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
                return;
            }
            var oArg = new Object();
            oArg.AcctId = document.all("hdnSelectedItem").value;
            oArg.Command = document.all("hdnCommand").value;
            oArg.SigType = sSigType;
            oArg.Command = ""
            var retVal = window.showModalDialog("signature.aspx", oArg);
            //var sImgLink = document.all("imgClientSign").src
            //document.all("imgClientSign").src=sImgLink;

            if (retVal != null) {
                if (sSigType == "CLIENT") {
                    var sImgLink = document.all("imgClientSign").src
                    document.all("imgClientSign").src = sImgLink;
                    document.getElementById("lblSigFilePath").innerText = retVal.SigFilePath;
                    if (retVal.SigFilePath != "")
                        alert("Please use attach option to upload file.");
                }
                else if (sSigType == "POA") {
                    var sImgLink = document.all("imgPoaSign").src
                    document.all("imgPoaSign").src = sImgLink;
                }
            }
        }

        function cmdClientSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null) {
                //retVal.ClientId ;

                document.getElementById("txtIntroducerRefID").value = retVal.ClientId;
            }

        }
        //corp
        function cmdCopyDetails_onclick() {
            var oArg = new Object();
            oArg.operation = "COPY_DETAILS";
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null) {
                var ResponseXMLDOM = new ActiveXObject("MSXML2.DOMDocument");
                var xmlSelecteditem = retVal.selectedXml;
                if (!ResponseXMLDOM.loadXML(xmlSelecteditem)) {
                    var Err = "No details selected";
                    alert(Err);
                }

                //general details 
                var node;
                node = ResponseXMLDOM.selectSingleNode("/RESPONSE");
                if (node != null) {
                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/NAME") != null)
                        document.getElementById("txtName").value
                            = node.getElementsByTagName("NAME").item(0).text;

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/SHORT_NAME") != null)
                        document.getElementById("txtShortName").value
                            = node.getElementsByTagName("SHORT_NAME").item(0).text;

                    //SBI CAP				
                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/ITPA") != null) {
                        document.getElementById("txtITPANo").value = node.getElementsByTagName("ITPA").item(0).text;
                        document.getElementById("txtITPANo1").value = node.getElementsByTagName("ITPA").item(0).text;
                    }

                }

                //correspondance address 		
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/CADDRESS");
                if (node != null) {
                    document.getElementById("txtCAddress1").value
                        = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtCAddress2").value
                        = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtCAddress3").value
                        = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtCAddress4").value
                        = node.getElementsByTagName("ADDRESS4").item(0).text
                    //SBI CAP	
                    SetValueForDropDown("ddlCAddress4", node.getElementsByTagName("ADDRESS4").item(0).text);


                    document.getElementById("txtCPhone").value
                        = node.getElementsByTagName("PHONE").item(0).text;
                    document.getElementById("txtCPIN").value
                        = node.getElementsByTagName("PIN").item(0).text;
                }

                // local address 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/LADDRESS");
                if (node != null) {
                    document.getElementById("txtLAddress1").value
                        = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtLAddress2").value
                        = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtLAddress3").value
                        = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtLAddress4").value
                        = node.getElementsByTagName("ADDRESS4").item(0).text

                    //SBI CAP
                    SetValueForDropDown("ddlLAddress4", node.getElementsByTagName("ADDRESS4").item(0).text);

                    document.getElementById("txtLPhone").value
                        = node.getElementsByTagName("PHONE").item(0).text;
                    document.getElementById("txtLPIN").value
                        = node.getElementsByTagName("PIN").item(0).text;
                }



                node = ResponseXMLDOM.selectSingleNode("RESPONSE/DBANK");
                if (node != null) {
                    //=====		 
                    //BANK_CODE 
                    //BRANCH
                    //ADDRESS4 	
                    document.getElementById("txtBnkAccntNo").value
                        = node.getElementsByTagName("ACCT_NUMBER").item(0).text;

                    document.getElementById("txtBnkName").value
                        = node.getElementsByTagName("NAME").item(0).text;
                    //	+ "(" + node.getElementsByTagName("BRANCH").item(0).text + ")";	
                    document.getElementById("txtBnkAddress").value
                        = node.getElementsByTagName("ADDRESS1").item(0).text;
                    document.getElementById("txtBnkAddress2").value
                        = node.getElementsByTagName("ADDRESS2").item(0).text;
                    document.getElementById("txtBnkAddress3").value
                        = node.getElementsByTagName("ADDRESS3").item(0).text;
                    document.getElementById("txtBnkPIN").value
                        = node.getElementsByTagName("PIN").item(0).text;
                    document.getElementById("txtBnkMICR").value
                        = node.getElementsByTagName("MICR").item(0).text;

                    if (node.getElementsByTagName("ACCT_TYPE").item(0).text != "")

                        document.getElementById("lstBnkAccntType").value
                            = node.getElementsByTagName("ACCT_TYPE").item(0).text;
                }

                node = ResponseXMLDOM.selectSingleNode("RESPONSE/CBANK");
                if (node != null) {
                    //txtCBankName=			
                    //txtCBankAcctNumber=
                    //lstCBankAccntType=
                    document.getElementById("txtCBankAcctNumber").value
                        = node.getElementsByTagName("ACCT_NUMBER").item(0).text;
                    document.getElementById("txtCBankName").value
                        = node.getElementsByTagName("NAME").item(0).text
                    document.getElementById("txtCBranchName").value = node.getElementsByTagName("BRANCH").item(0).text;
                    document.getElementById("txtCMICR").value
                        = node.getElementsByTagName("MICR").item(0).text;
                    if (node.getElementsByTagName("ACCT_TYPE").item(0).text != "")
                        document.getElementById("lstCBankAccntType").value
                            = node.getElementsByTagName("ACCT_TYPE").item(0).text;
                    document.getElementById("txtCBankCode").value
                        = node.getElementsByTagName("BANK_CODE").item(0).text;
                }

                node = ResponseXMLDOM.selectSingleNode("RESPONSE/SECOND_HOLDER");
                if (node != null) {

                    document.getElementById("txtSecHolderName").value
                        = node.getElementsByTagName("NAME").item(0).text;
                }

                node = ResponseXMLDOM.selectSingleNode("RESPONSE/THIRD_HOLDER");
                if (node != null) {
                    document.getElementById("txtTrdHolderName").value
                        = node.getElementsByTagName("NAME").item(0).text;
                }
            }
        }
        function cmdGroupSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameGroupHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtGroup").value = retVal.GroupName;
                document.getElementById("hdnGroupId").value = retVal.GroupId;
            }
        }
        function optNominee_onclick() {
            document.all("pnlNGDetails").style.visibility = "visible";
            document.all("pnlNomineeDetails").style.visibility = "visible";
            document.all("pnlApplicantDetails").style.visibility = "hidden";

            document.all("pnlNomineeDetails").style.display = "block";
            document.all("pnlApplicantDetails").style.display = "none";
            document.all("pnlNGDetails").style.display = "block";
        }
        function optNone_onclick() {
            document.all("pnlNGDetails").style.visibility = "hidden";
            document.all("pnlNomineeDetails").style.visibility = "hidden";
            document.all("pnlApplicantDetails").style.visibility = "hidden";

            document.all("pnlNGDetails").style.display = "none";
            document.all("pnlNomineeDetails").style.display = "none";
            document.all("pnlApplicantDetails").style.display = "none";
        }

        function optGuardian_onclick() {
            document.all("pnlNGDetails").style.visibility = "visible";
            document.all("pnlNomineeDetails").style.visibility = "hidden";
            document.all("pnlApplicantDetails").style.visibility = "visible";

            document.all("pnlNomineeDetails").style.display = "none";
            document.all("pnlApplicantDetails").style.display = "block";
            document.all("pnlNGDetails").style.display = "block";
        }

        function lstAcctSubType_onChange() {
            HandleRBIApprovalDetails();


            /*if (document.all("optHouse").checked == true )	
            {
                //alert("Can not change account type for House Category");
                //document.all("lstAccntType").value  = 5;
                //document.all("lstAcctSubType").value  = 1;
            	
                //return false;
            }
            else*/

            document.all("hdnAcSubType").value = document.all("lstAcctSubType").value;
            //alert("Acct SUB Type:"+ document.all("lstAcctSubType").value  );
            var acctSubType = document.all("lstAcctSubType");
            var acctType = document.getElementById("lstAccntType");
            var secondHolderPanel = document.getElementById("pnlSecondHolderDetails");
            var thirdHolderPanel = document.getElementById("pnlThirdHolderDetails");
            if (acctType.value == 1 && acctSubType.value == 3) {

                secondHolderPanel.enabled = false
                thirdHolderPanel.enabled = false;

                document.getElementById("txtSecHolderName").enabled = false;
                document.getElementById("txtSecHolderName").readOnly = true;

                document.getElementById("txtSecFHName").enabled = false;
                document.getElementById("txtSecFHName").readOnly = true;

                document.getElementById("txtSecPAN").enabled = false;
                document.getElementById("txtSecPAN").readOnly = true;

                document.getElementById("txtTrdHolderName").enabled = false;
                document.getElementById("txtTrdHolderName").readOnly = true;

                document.getElementById("txtTrdFHName").enabled = false;
                document.getElementById("txtTrdFHName").readOnly = true;

                document.getElementById("txtTrdPAN").enabled = false;
                document.getElementById("txtTrdPAN").readOnly = true;
            }

            var AcctType = document.getElementById("lstAccntType");
            if (AcctType.options.length > 0) {
                var AcctTypeText = AcctType.options[AcctType.selectedIndex].text;

                var skillsSelect = document.getElementById("lstAcctSubType");
                if (skillsSelect.options.length > 0) {
                    var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
                    if (selectedText.indexOf('FII') >= 0 || selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0 || AcctTypeText == "QIB") {

                        ForeginAccountMaskingAdd();
                    }
                    else {

                        ForeginAccountMaskingShow();
                    }
                }
            }

            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {
                var skillsSelect = document.getElementById("lstAcctSubType");
                if (skillsSelect.options.length > 0) {
                    var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
                    if (selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0) {
                        HideDropDown();

                    }
                    else {
                        ShowDropDown();

                    }
                }
            }

            // end of if optHouse.checked == tru
        }
        function body_onload() {
            if (document.all("hdnCommand").value == "ADD") {
                document.all("ddlLCountry").value = "356";
                document.all("ddlCCountry").value = "356";
                document.all("ddlDState").value = "27";
                document.all("ddlDState1").value = "27";
            }
            if (document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlLCountry").value != "356") {
                    document.all("ddlDState").disabled = true;
                }
                else {
                    document.all("ddlDState").disabled = false;
                }
                if (document.all("ddlCCountry").value != "356") {
                    document.all("ddlDState1").disabled = true;
                }
                else {
                    document.all("ddlDState1").disabled = false;
                }
            }
            if (document.all("hdnCommand").value != "MODIFY" && document.all("hdnCommand").value != "VIEW") {
                ddlLCountry_onchange();
                ddlCCountry_onchange();
            }
            if (document.all("hdnDPMVersion").value == "12.0") {
                document.all("thReference").innerText = "Signatory Id";
                if (document.all("cmdSignatoryHelpList") != null) {
                    var mArrCtrl = document.getElementsByName("cmdSignatoryHelpList");
                    for (var i = 0; i < mArrCtrl.length; i++)
                        mArrCtrl[i].style.display = "inline";
                }
                document.all("trAuthFlag").style.display = "inline";
                document.all("trIFSC").style.display = "inline";
                var CommFlagKeyValue = getKeyValueSetting('COMMODITY_FLAG_SUPPORT', 'NSDL');
                if (CommFlagKeyValue == "Y") {
                    document.all("tdCommodity").style.display = "inline";
                }
                else {
                    document.all("tdCommodity").style.display = "none";
                }
                document.all("tabs")[4].style.display = "inline";

            }
            else {
                document.all("thReference").innerText = "Reference";
                if (document.all("cmdSignatoryHelpList") != null) {
                    var mArrCtrl = document.getElementsByName("cmdSignatoryHelpList");
                    for (var i = 0; i < mArrCtrl.length; i++)
                        mArrCtrl[i].style.display = "none";
                }
                document.all("trAuthFlag").style.display = "none";
                document.all("trIFSC").style.display = "none";
                document.all("tdCommodity").style.display = "none";
                document.all("tabs")[4].style.display = "none";
            }

            if (document.all("hdnCommand").value == "MODIFY") {
                var strALLVERIFIEDPANMOD = getKeyValueSetting('ALLVERIFIEDPANMOD', 'NSDL');

                if (strALLVERIFIEDPANMOD == 'N') {
                    if (document.all("hdnClientId").value.trim().length == 8) {
                        document.all("txtITPANo").readOnly = true;
                        document.all("chkCorpPanNo").readOnly = true;
                        document.all("txtSecPAN").readOnly = true;
                        document.all("chkSecondHolderPanNo").readOnly = true;
                        document.all("txtTrdPAN").readOnly = true;
                        document.all("chkThirdHolderPanNo").readOnly = true;
                    }
                }
            }
            EnableIPVDetails();
            lstReportFormatOnClick();
            if (document.all("chkSecondHolderPanNo").checked == false) {
                document.all("cmdVerifyPANSec").disabled = true;
            }
            if (document.all("chkThirdHolderPanNo").checked == false) {
                document.all("cmdVerifyPANTrd").disabled = true;
            }

            if (document.all("hdnCommand").value == "VIEW") {
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;

                // Name -: SiddheshG| 04/02/2025|Circular HUF 
                document.all("Label1ss").style.display = "inline";
                document.all("txtboxSfxs").style.display = "inline";
                document.all("txtboxSfxs").readOnly = "readonly";
            }

            var sHeadOfficeLocationId = "000000";
            //var CurrLocationId = window.parent.frames("Header").document.all("lblBranch").innerText;
            try {
                document.all("txtBranchCode").focus();
            }
            catch (e)
            { }
            /*if(CurrLocationId != sHeadOfficeLocationId)
            {
                document.all("imgClientSign").src="";
                document.all("imgPoaSign").src="";
            }*/


            try { InitializeMenuArea(); } catch (e) { }
            populatelstAccntType();
            if (bLoadDefaults) {
                loadDefaultValues();
            }
            //alert(document.all("hdnClientId").value);		
            if (document.all("hdnClientId").value != "" && document.all("hdnClientMode").value != "VIEW_EXST") {
                document.all("cmdViewreport").disabled = false;
                LoadControlDetails(document.all("hdnClientId").value);
            }

            addhandlers(document.forms[0].all);
            if (bServerError) {
                var errDlg = document.getElementById('errorDialog');
                errDlg.style.visibility = "visible";
            }

            cmdShowPayment_Click("-");

            //instead hardcoding 
            var ShowSignature = true;
            var ShowSignatureToBranches = false;
            var sHeadOfficeLocationId = '000000';
            ShowSignature = getKeyValueSetting('ShowSignature', 'NSDL');
            ShowSignatureToBranches = getKeyValueSetting('ShowSignatureToBranches', 'NSDL');

            //var CurrLocationId = window.parent.frames("Header").document.all("lblBranch").innerText;
            //if(CurrLocationId != sHeadOfficeLocationId && ShowSignatureToBranches == false)
            //{
            //	document.all("imgClientSign").src="";
            //	document.all("imgPoaSign").src="";
            //}
            var KYCKeyValue = getKeyValueSetting('SUPPORT_KYC_COMPLIANCE', 'NSDL');
            if (KYCKeyValue == "TRUE")
                document.all("cmdKYCCompliance").disabled = false;
            else
                document.all("cmdKYCCompliance").disabled = true;

            // POA Signature display
            if (document.all("hdnSelectedItem").value != "0") {
                getPOASignatureMPOA();
            }
            /*Below line removed to display for all 
            var strPMLASupport = getKeyValueSetting('PMLA_SUPPORT','NSDL') ;	*/
            var strPMLASupport = "Y";
            if (strPMLASupport == 'N') {
                document.all("tblPMLA").style.display = "none";
                var PMLARows = getElementsByClassName("pmlaSupport");
                for (var i = 0; i < PMLARows.length; i++) {
                    PMLARows[i].style["display"] = "none";
                }
            }
            else {
                document.all("tblPMLA").style.display = "inline";
            }

            // Hide/Show Email details
            var strEmailSupport = getKeyValueSetting('EMAIL_SUPPORT', 'NSDL');
            if (strEmailSupport == 'Y') {
                document.all("tblEmailDetails").style.display = "inline";
            }
            else {
                document.all("tblEmailDetails").style.display = "none";
            }

            if (document.all("hdnSelectedItem").value != "" && document.all("hdnSelectedItem").value != "0") {
                document.all("frmClientSignature").src = "ViewSignature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + document.all("hdnSelectedItem").value;// +"&ClientId=" + ClientId;			
            }
            // Display all textboxes in bold when VIEW is selected
            if (document.all("hdnCommand").value == "VIEW")
                View_ReadOnly(document);

            //Code added by Poonam to display Addr Pref flag correctly
            if (document.all("hdnSelectedItem").value != "") {
                var sAcctId = document.all("hdnSelectedItem").value;
                GET_DECRIPTION_FOR_CODE('', 'GETADDRPREFFLAG', sAcctId, 'hdnAddPrefFlag');
                if (document.all("hdnAddPrefFlag").value != "") {
                    document.all("lstAddressPref").value = document.all("hdnAddPrefFlag").value;
                }

            }

            GetKRAStatus('txtITPANo', 'spnFirstHldrPanKraStatus');
            GetKRAStatus('txtSecPAN', 'spnSecHldrPanKraStatus');
            GetKRAStatus('txtTrdPAN', 'spnThirdHldrPanKraStatus');
            try {
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159') {
                    document.getElementById("tblDISFATCA").style.display = "";
                    document.getElementById("tblfatcainfo").style.display = "";

                }

                FatcaDetailsShowHide(document.all("chkFATCAIncome").checked);

                if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159')) {
                    document.getElementById("tblfatcainfo").style.display = "";
                    document.getElementById("tdKYCRefNo").style.display = "inline";
                }
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300280') {
                    document.getElementById("tblfatcainfo").style.display = "";
                }
            }
            catch (ex) {
                stoperror();
            }
            //Changes Start for SBI CAP
            try {
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {
                    var lblLocality = getElementsByClassName("locality");
                    var lblCity = getElementsByClassName("city");
                    for (var i = 0; i < lblLocality.length; i++) {
                        lblLocality[i].innerHTML = "Locality/City";
                    }
                    for (var i = 0; i < lblCity.length; i++) {
                        lblCity[i].innerHTML = "State";
                    }

                    document.getElementById("ddlCAddress4").disabled = document.getElementById("txtCAddress4").readOnly;
                    document.getElementById("ddlBnkAddress4").disabled = document.getElementById("txtBnkAddress4").readOnly;
                    document.getElementById("ddlLAddress4").disabled = document.getElementById("txtLAddress4").readOnly;
                    document.getElementById("chkCorpPanNo1").disabled = document.getElementById("chkCorpPanNo").readOnly;
                    document.getElementById("txtITPANo1").readOnly = document.getElementById("txtITPANo").readOnly;
                    document.getElementById("cmdVerifyPANFst1").disabled = document.getElementById("cmdVerifyPANFst").disabled;

                    //document.getElementById("ddlCAddress4").value = document.getElementById("txtCAddress4").value;
                    //document.getElementById("ddlBnkAddress4").value = document.getElementById("txtBnkAddress4").value;
                    //document.getElementById("ddlLAddress4").value = document.getElementById("txtLAddress4").value;

                    SetValueForDropDown("ddlCAddress4", document.getElementById("txtCAddress4").value);
                    SetValueForDropDown("ddlBnkAddress4", document.getElementById("txtBnkAddress4").value);
                    SetValueForDropDown("ddlLAddress4", document.getElementById("txtLAddress4").value);
                    document.getElementById("chkCorpPanNo1").checked = document.getElementById("chkCorpPanNo").checked;
                    document.getElementById("txtITPANo1").value = document.getElementById("txtITPANo").value;


                    document.getElementById("txtCAddress4").style["display"] = "none";
                    document.getElementById("txtBnkAddress4").style["display"] = "none";
                    document.getElementById("txtLAddress4").style["display"] = "none";
                    document.getElementById("tdPanMain").style["display"] = "none";
                    document.getElementById("tdPanMain1").style["display"] = "none";

                    document.getElementById("ddlCAddress4").style["display"] = "inline";
                    document.getElementById("ddlBnkAddress4").style["display"] = "inline";
                    document.getElementById("ddlLAddress4").style["display"] = "inline";
                    document.getElementById("tdPanNew").style["display"] = "inline";
                    document.getElementById("tdPanNew1").style["display"] = "inline";


                }
            }
            catch (ex) {
                stoperror();
            }
            lstAccntType_onchange();
            if (document.getElementById("txtPMSSEBIRegNo").value.trim() == "") {

                document.getElementById("chkPMSClientAccFlage").checked = false;
            }
            else {
                document.getElementById("chkPMSClientAccFlage").checked = true;
            }

            
            PMSClientAccFlage_onchange();
            //Changes End for SBI CAP 
            PostbackFlag = true;

            //IBL PAN
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
            if (ValidatePANOnline == "Y") {                  
                document.all("trchkHolder").style.display = "inline";
                document.all("trtxtHolder").style.display = "inline";
                document.all("trDOB").style.display = "inline";
            }
            else {                
                document.all("trchkHolder").style.display = "none";
                document.all("trtxtHolder").style.display = "none";   
                document.all("trDOB").style.display = "none";
            }
            //IBL PAN
        }

        function stoperror() {
            return true;
        }

        function lstPDPM_onChange() {
            if (document.all("lstPDPM").value == 'C')
            // Cash 	
            {

                document.all("txtPDChequeAmount").value = "";
                document.all("txtPDChequeNumber").value = "";
                document.all("txtPDBankName").value = "";

                document.all("txtPDChequeAmount").readOnly = true;
                document.all("txtPDChequeNumber").readOnly = true;
                document.all("txtPDBankName").readOnly = true;
                document.all("txtPDCash").readOnly = false;
            }

            if (document.all("lstPDPM").value == 'Q') {
                // Cheque 

                document.all("txtPDCash").value = "";

                document.all("txtPDChequeAmount").readOnly = false;
                document.all("txtPDChequeNumber").readOnly = false;
                document.all("txtPDBankName").readOnly = false;
                document.all("txtPDCash").readOnly = true;
            }

            if (document.all("lstPDPM").value == 'B') {
                // Both
                document.all("txtPDChequeAmount").readOnly = false;
                document.all("txtPDChequeNumber").readOnly = false;
                document.all("txtPDBankName").readOnly = false;
                document.all("txtPDCash").readOnly = false;

            }

        }

        function optNonHouse_onclick() {
            document.getElementById("txtName").value = "";
            document.getElementById("txtLAddress1").value = "";
            document.getElementById("txtCAddress1").value = "";

            document.getElementById("txtLAddress2").value = "";
            document.getElementById("txtCAddress2").value = "";

            document.getElementById("txtLAddress3").value = "";
            document.getElementById("txtCAddress3").value = "";

            document.getElementById("txtLAddress4").value = "";
            document.getElementById("txtCAddress4").value = "";

            //SBI CAP		
            document.getElementById("ddlCAddress4").value = "";
            document.getElementById("ddlLAddress4").value = "";

            //PMLA
            document.getElementById("ddlCCountry").value = "";
            document.getElementById("ddlLCountry").value = "";

            document.getElementById("txtLPhone").value = "";
            document.getElementById("txtCPhone").value = "";

            document.getElementById("txtLPIN").value = "";
            document.getElementById("txtCPIN").value = "";

            // 09-11
            populatelstAccntType();
            document.all("lstAccntType").value = 1;
            document.all("lstAcctSubType").value = 0;

        }
        // beneficiary selection 
        function optHouse_onclick() {
            var oArg = null;
            var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
            var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
            var szURL = "NsdlCorpAcct.aspx?OP_ID=HOUSE_DETAILS";
            var szHttpMethod = "POST";
            var szRequest = "";
            objHTTP.Open(szHttpMethod, szURL, false);
            objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            objHTTP.Send(szRequest);
            var szReply = objHTTP.ResponseText;
            if (objHTTP.status != 200) {
                //failure
                szReply = "";
                alert("status " + objHTTP.status);
                return;
            }
            if (!objXmlDom.loadXML(szReply)) {
                var sErr = "Response XML String is messed up or valuation not available \n";
                alert(sErr);
                document.write(szReply);
                return;
            }
            var nodeDefBank = objXmlDom.getElementsByTagName("RES").item(0);

            document.getElementById("txtName").value = nodeDefBank.getElementsByTagName("BP_NAME").item(0).text

            document.getElementById("txtLAddress1").value = nodeDefBank.getElementsByTagName("ADDRESS1").item(0).text
            document.getElementById("txtCAddress1").value = nodeDefBank.getElementsByTagName("ADDRESS1").item(0).text

            document.getElementById("txtLAddress2").value = nodeDefBank.getElementsByTagName("ADDRESS2").item(0).text
            document.getElementById("txtCAddress2").value = nodeDefBank.getElementsByTagName("ADDRESS2").item(0).text

            document.getElementById("txtLAddress3").value = nodeDefBank.getElementsByTagName("ADDRESS3").item(0).text
            document.getElementById("txtCAddress3").value = nodeDefBank.getElementsByTagName("ADDRESS3").item(0).text

            document.getElementById("txtLAddress4").value = nodeDefBank.getElementsByTagName("ADDRESS4").item(0).text
            document.getElementById("txtCAddress4").value = nodeDefBank.getElementsByTagName("ADDRESS4").item(0).text

            //SBI CAP		
            SetValueForDropDown("ddlCAddress4", nodeDefBank.getElementsByTagName("ADDRESS4").item(0).text);
            SetValueForDropDown("ddlLAddress4", nodeDefBank.getElementsByTagName("ADDRESS4").item(0).text);

            document.getElementById("txtLPhone").value = nodeDefBank.getElementsByTagName("PHONE").item(0).text
            document.getElementById("txtCPhone").value = nodeDefBank.getElementsByTagName("PHONE").item(0).text

            document.getElementById("txtLPIN").value = nodeDefBank.getElementsByTagName("PIN").item(0).text
            document.getElementById("txtCPIN").value = nodeDefBank.getElementsByTagName("PIN").item(0).text

            //document.getElementById("").value = nodeDefBank.getElementsByTagName("BP_STATUS_CODE").item(0).text		
            //document.getElementById("").value = nodeDefBank.getElementsByTagName("CC_CM_ID").item(0).text		
            //document.getElementById("").value = nodeDefBank.getElementsByTagName("CC_ID").item(0).text		
            //document.getElementById("").value = nodeDefBank.getElementsByTagName("DP_ID").item(0).text		
            //document.getElementById("txt").value = nodeDefBank.getElementsByTagName("BP_CATEGORY_CODE").item(0).text		 
            //document.getElementById("txt").value = nodeDefBank.getElementsByTagName("BP_ID").item(0).text					

            // 09-11
            //document.all("lstAccntType").value  = 5;
            //lstAccntType_onchange();
            //PopulateAcctSubType();
            //document.all("lstAcctSubType").value  = 1;
            //end
        }

        function CopyLocalAddress() {
            if (event.srcElement.name == "chkCopyToCAddress");
            {
                if (document.all("chkCopyToCAddress").checked) {
                    document.all("txtCaddress1").value
                        = document.all("txtLAddress1").value;
                    document.all("txtCaddress2").value
                        = document.all("txtLAddress2").value;
                    document.all("txtCaddress3").value
                        = document.all("txtLAddress3").value;
                    document.all("txtCaddress4").value
                        = document.all("txtLAddress4").value;
                    //SBI CAP	
                    SetValueForDropDown("ddlCAddress4", document.getElementById("ddlLAddress4").value);

                    //PMLA
                    SetValueForDropDown("ddlCCountry", document.getElementById("ddlLCountry").value);
                    SetValueForDropDown("ddlDState1", document.getElementById("ddlDState").value);
                    document.all("ddlDState1").disabled = document.all("ddlDState").disabled;
                    /*if (document.all("ddlCCountry").value != "356") {
                        document.all("ddlDState1").disabled = true;
                    }
                    else {
                        document.all("ddlDState1").disabled = false;
                    }*/
                    document.all("txtCPIN").value
                        = document.all("txtLPIN").value;
                    document.all("txtCPhone").value
                        = document.all("txtLPhone").value;
                }
                else {
                    document.all("txtCaddress1").value = "";
                    document.all("txtCaddress2").value = "";
                    document.all("txtCaddress3").value = "";
                    document.all("txtCaddress4").value = "";
                    //SBI CAP
                    document.all("ddlCAddress4").value = "";
                    SetValueForDropDown("ddlDState1", "");
                    document.all("ddlCCountry").value = "";
                    SetValueForDropDown("ddlCAddress4", "");
                    document.all("txtCPIN").value = "";
                    document.all("txtCPhone").value = "";
                    document.all("ddlDState1").disabled = false;
                }
            }
        }
        function setFocusOnControl(name) {
            try {
                if (name != "undefined") {
                    if ((name.style.visibility != "hidden") && (name.style.display != "none") && (!name.disabled))
                        name.focus();
                }
            }
            catch (e)
            { }
        }

        //IBL PAN
        function CopyHldrName() {
            if (document.all("chkHolderName").checked) 
                document.all("txtHolderName").value = document.all("txtName").value;            
            else
                document.all("txtHolderName").value = "";
        }
        //IBL PAN

        function cmdChargeBankClear_onclick() {
            document.all("txtCBankName").value = "";
            document.all("txtCBankCode").value = "";
            document.all("txtCMICR").value = "";
            document.all("txtCBranchName").value = "";
            document.all("txtCBankAcctNumber").value = "";
            document.all("lstCBankAccntType").value = "-1";
        }

        function txtBranch_code_onChange() {
            document.all("txtBranch").value = "";
        }

        function txtLAddress4_onChange() {
            if (!ValidateName(document.all("txtLAddress4").value)) {
                alert("Invalid City");
                document.all("txtLAddress4").value = "";
                document.all("txtLAddress4").focus();
            }
        }

        function txtContactPerson_onChange() {
            if (!ValidateName(document.all("txtContactPerson").value)) {
                alert("Invalid Contact Person Name");
                document.all("txtContactPerson").value = "";
                document.all("txtContactPerson").focus();
            }
        }
        //shweta
        function btncorpacctmobholder_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtISDCodecorp").value = retVal.ISDCode;
            }
        }
        function txtCAddress4_onChange() {
            if (!ValidateName(document.all("txtCAddress4").value)) {
                alert("Invalid City");
                document.all("txtCAddress4").value = "";
                document.all("txtCAddress4").focus();
            }
        }

        function txtName_onChange() {
            if (trim(document.all("txtName").value) == "") {
                document.all("chkFirstHolderAuthFlag").checked = false;
            }
            if (!ValidateName(document.all("txtName").value)) {
                alert("Invalid Name");
                document.all("txtName").value = "";
                document.all("txtName").focus();
            }
        }

        function cmdView_Onclick() {
            var ExpType = "";
            ExpType = "PDF";
            var xml1 = "";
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
            if (document.all("txtName").value != "") {
                ClientName = document.all("txtName").value;
            }
            else {
                ClientName = "";
            }

            xml1 += "<REQUEST>";
            xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
            xml1 += ExpType;
            xml1 += "\" RPTNAME=\"RPT_ClientModifedDetails.rpt\">";
            xml1 += "<pARAMETERS>";
            xml1 += "<pARAM NAME=\"@CLIENT_ID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"1\" />";
            xml1 += "</pARAMETERS>";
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
        /// Get POA Signature
        function getPOASignatureMPOA() {
            var ClientId = "";
            var AcctId = document.all("hdnSelectedItem").value;;
            var POAId = "";
            ClientId = document.all("hdnClientId").value;

            if (AcctId == '' && ClientId == '') {
                alert('Either account id or POA id is missing');
                return;
            }
            if (ClientId != "") {
                document.all("frmPOASignature").src = "../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + ClientId;

            }
        }

        function getAccountId() {
            //alert('Account No : '+document.all("hdnSelectedItem").value);
            var AcctId = document.all("hdnSelectedItem").value;
            if (AcctId == '' || AcctId == '0')
                return '';
            else
                return AcctId + '~NDML';

        }

        function GetKRAStatus(sourcectrlname, targetctrlname) {
            document.all(targetctrlname).value = "";
            if (document.all(sourcectrlname).value != "") {
                var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');
                if (KeyValue.toUpperCase() == "TRUE")
                    GET_DECRIPTION_FOR_CODE('', 'GETKYCSTATUS', document.all(sourcectrlname).value, targetctrlname + ',null,null');
            }
        }
        function ValidateInwardId() {

            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159') {
                if (document.getElementById("txtARN").value != "") {
                    if (!GET_DECRIPTION_FOR_CODE('', 'INWARD_APP_NO', document.getElementById("txtARN").value, '')) {
                        document.getElementById("txtARN").focus();
                        return false;
                    }
                }
            }
            return true;
        }
        //Function added to disable right click function on signature IFrames
        function disableContextMenu() {
            window.frames["frmClientSignature"].document.oncontextmenu = function () { return false; };
            window.frames["frmPOASignature"].document.oncontextmenu = function () { return false; };
        }

        //Sanjay 12/08/2021
        function validateMobileNo() {
            var mobileformat = /^(\+\d{1,3}[- ]?)?\d{10}$/;
            if (document.all("txtFstMobileNo").value != "") {
                if (!mobileformat.test(document.all("txtFstMobileNo").value)) {
                    alert("You have entered an invalid Mobile Number!");
                    return false;
                }
            }
        }

        //sanjay
        //Validation For NWDate Mandatory
        function OnNetWorthEnter(txtNetWorth) {

            var EnteredValue = txtNetWorth.value;
            var NetworthDt = document.getElementById("txtNetWorthDt");

            if (EnteredValue != '') {
                if (document.all("txtNetWorthDt").value == "dd/mm/yyyy") {
                    alert('Net Worth Date Mandatory.');
                    NetworthDt.focus();
                }
            }
        }
        //End



    </script>
</head>
<body class="body" onload="body_onload();" leftmargin="0" topmargin="0">
    <p>&nbsp;</p>
    <p>
        <input style="width: 105px; height: 19px" id="hdnHelpFileName" value="../NSDL/Help/1033/help_AccountEntry.htm"
            size="12" type="hidden" name="hdnHelpFileName">
    </p>
    <div style="z-index: 1; left: 30px; visibility: visible; width: 95%; position: absolute; top: 10px">
        <form id="NsdlInvAcct" method="post" runat="server">
            <table border="0" width="100%" align="center">
                <tr>
                    <td align="center">&nbsp;
							<asp:Label ID="lblTitle" runat="server" CssClass="PageTitle" Font-Bold="True" Font-Size="X-Small"
                                Width="413px">Corporate Account</asp:Label></td>
                </tr>
                <tr>
                    <td></td>
                </tr>
                <tr>
                    <td>
                        <input style="width: 129px; height: 19px" id="hdnStatusCode" value="-1" size="16" type="hidden"
                            name="hdnStatusCode" runat="server">
                        <table style="display: block; color: #ffffff" id="idTabs" class="clsTabSelected" border="0"
                            cellspacing="0" cellpadding="0" width="95%">
                            <tbody>
                                <tr valign="middle">
                                    <td id="tabs" class="clsTab" onclick="fnTabClick('0');setFocusOnControl(txtBranchCode)"
                                        width="15%">
                                        <div id="tbGeneral">
                                            General&nbsp;
                                            <input accesskey="1" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick('0'); setFocusOnControl(cmdBranchSearch);"
                                                type="button">
                                            <font face="Verdana"></font>
                                        </div>
                                    </td>
                                    <td id="tabs" class="clsTab" onclick="fnTabClick('1');setFocusOnControl(txtLAddress1)"
                                        width="15%">
                                        <div id="tbAddresses">
                                            &nbsp;Addresses 
												<!-- <A class="clsTabLink" onclick="this.blur(); return fnTabClick('1');" href="javscript:void();">
												<FONT face="Verdana">&nbsp;</FONT></A><FONT face="Verdana"> </FONT> -->
                                            <input accesskey="2" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick('1'); setFocusOnControl(txtLAddress1);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td id="tabs" class="clsTab" onclick="fnTabClick('2');setFocusOnControl(txtBnkAccntNo);"
                                        width="25%">
                                        <div id="tbFinancialDetails">
                                            &nbsp;Financial Details
                                            <input accesskey="3" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick('2'); setFocusOnControl(txtBnkAccntNo);"
                                                type="button">
                                            <font face="Verdana"></font>
                                        </div>
                                    </td>
                                    <td id="tabs" class="clsTab" onclick="fnTabClick('3');setFocusOnControl(cmdAddSignatory);"
                                        width="20%">
                                        <div id="tbSignatories">
                                            &nbsp;&nbsp;<font face="Verdana">&nbsp;Signatories</font>
                                            <input accesskey="4" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick('3'); setFocusOnControl(cmdAddSignatory);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('4');" width="10%">
                                        <div id="tbPOADetails">
                                            &nbsp;&nbsp;<font face="Verdana">&nbsp;POA Details</font>
                                            <input accesskey="5" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('4');"
                                                type="button">
                                        </div>
                                    </td>
                                    <td id="tabs" class="clsTab" onclick="fnTabClick('5');setFocusOnControl(txtBillScheme)"
                                        width="20%">
                                        <div id="tbOtherDetails">
                                            &nbsp;&nbsp;<font face="Verdana">&nbsp;Other Details</font>
                                            <input accesskey="5" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick('5'); setFocusOnControl(txtBillScheme);"
                                                type="button">
                                            <font face="Verdana">&nbsp;</font>
                                        </div>
                                    </td>
                                    <td class="clsTab" width="5%">&nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td height="1" valign="top" colspan="8">&nbsp;
                                        <input style="width: 52px; height: 19px" id="hdnClientId" size="3" type="hidden" name="hdnClientId"
                                            runat="server"><input style="width: 32px; height: 19px" id="RptXml" size="1" type="hidden" name="RptXml"
                                                runat="server"><input style="width: 15px; height: 19px" id="ExportType" value="PDF" maxlength="2" size="1"
                                                    type="hidden" name="ExportType" runat="server">
                                        <input style="width: 24px; height: 19px" id="hdnInwardMandetory" size="1" type="hidden"
                                            name="hdnInwardMandetory" runat="server"><input style="width: 24px; height: 19px" id="hdnDocTypeCode" size="1" type="hidden" name="hdnDocTypeCode"
                                                runat="server">
                                        <input style="width: 24px; height: 19px" id="hdnRefNoPOA" type="hidden" name="hdnRefNoPOA"
                                            runat="server"><input style="width: 8px; height: 19px" id="hdnAddPrefFlag" size="1" type="hidden" name="hdnAddPrefFlag"
                                                runat="server">
                                        <input style="width: 8px; height: 22px" id="hdnDuplicateEmailMobileMsg" size="1" type="hidden"
                                            name="hdnDuplicateEmailMobileMsg" runat="server">
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <table id="tabContent" border="0" cellspacing="1" cellpadding="1" width="95%">
                            <tbody>
                                <tr>
                                    <td style="width: 141px" class="InputLable">
                                        <input style="display: none" id="chkGetDivBankDetails" tabindex="1" type="checkbox" name="chkGetDivBankDetails"
                                            runat="server"></td>
                                    <td style="width: 326px" colspan="2">
                                        <input id="chkGetChargeBankDetails" tabindex="1" type="checkbox" name="chkGetChargeBankDetails"
                                            runat="server">Get Charges Bank Details</td>
                                    <td>
                                        <input style="width: 110px; height: 20px" id="cmdViewreport" class="InputButton" tabindex="22"
                                            onclick="return cmdView_Onclick();" value="Modified Details" type="submit" name="cmdViewreport"
                                            runat="server">&nbsp;</td>
                                    <td colspan="4">
                                        <input style="width: 112px; height: 20px" id="cmdCopyDetails" class="inputButton" tabindex="7"
                                            onclick="cmdCopyDetails_onclick()" value="Copy Details(DPM)" type="button" name="cmdCopyDetails"
                                            runat="server">&nbsp;<input accesskey="G" style="width: 104px; height: 20px" id="Button1" class="inputButton"
                                                tabindex="7" onclick="cmdCopyDetails_onclick('BO')" value="Copy Details(BO)" type="button" name="cmdCopyDetails"
                                                runat="server"></td>
                                </tr>
                                <tr>
                                    <td style="width: 141px" class="InputLable">Branch</td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtBranchCode" TabIndex="1" runat="server" CssClass="inputText" Width="51px"
                                            MaxLength="6" Height="20px"></asp:TextBox>&nbsp;<asp:TextBox ID="txtBranch" TabIndex="-1" runat="server" CssClass="inputText" Font-Size="Smaller"
                                                Width="145px" Height="20px" Columns="7" ReadOnly="True"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdBranchSearch" class="InputButton" tabindex="2"
                                                    onclick="cmdBranchSearch_onclick();" value="..." type="button" name="cmdBranchSearch" runat="server">&nbsp;<font color="red">*<font color="red">*</font></font></td>
                                    <td>Form No. /Inward Id
                                    </td>
                                    <td colspan="4">
                                        <asp:TextBox ID="txtARN" TabIndex="8" runat="server" CssClass="InputText" Width="100px" MaxLength="20"
                                            onblur="ValidateInwardId()" Height="20px" Columns="10"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td style="width: 141px" class="InputLable">Short Name</td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtShortName" TabIndex="3" runat="server" CssClass="InputText" Width="145px"
                                            MaxLength="16" Height="20px"></asp:TextBox>&nbsp;<font color="red">*<font color="red">*</font></font></td>
                                    <td style="display: none" id="tdPanNew" height="24">PAN No<br>
                                        <span style="color: red" id="spnFirstHldrPanKraStatus1"></span>
                                    </td>
                                    <td style="display: none" id="tdPanNew1" colspan="4">
                                        <input id="chkCorpPanNo1" disabled tabindex="12" onclick="OnFirstHolderPanCheck_Click();"
                                            checked type="checkbox" name="chkCorpPanNo1" runat="server">&nbsp;&nbsp;
											<asp:TextBox onblur="CopyTo(this.value,'txtITPANo'); GetKRAStatus('txtITPANo1','spnFirstHldrPanKraStatus1');"
                                                ID="txtITPANo1" TabIndex="8" runat="server" CssClass="InputText" Width="106" MaxLength="10"
                                                Height="20px" onchange="txtPAN_onChange(this)"></asp:TextBox><font color="red">*<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANFst1" class="inputButton"
                                                    tabindex="8" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANFst1"></font>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 141px">Name</td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtName" TabIndex="4" runat="server" CssClass="InputText" Width="250px" MaxLength="135"
                                            Height="20px" Columns="135"></asp:TextBox><font color="red">*<font color="red">*</font></font></td>
                                    <td>Category</td>
                                    <td colspan="4">
                                        <input id="optHouse" tabindex="9" onclick="optHouse_onclick()" value="1" type="radio" name="optBeneficiaryCategory"
                                            runat="server">&nbsp;House
                                        <input id="optNonHouse" tabindex="10" onclick="optNonHouse_onclick()" value="2" checked
                                            type="radio" name="optBeneficiaryCategory" runat="server">&nbsp;Non House</td>
                                </tr>
                                <tr>
                                    <td style="width: 141px">Second holder</td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtSecHolderName" TabIndex="-1" runat="server" CssClass="InputText" Width="250px"
                                            MaxLength="45" Height="20px" Columns="135" ReadOnly="True"></asp:TextBox></td>
                                    <td>Account Type</td>
                                    <td colspan="4">
                                        <select style="width: 124px" id="lstAccntType" tabindex="11" onchange="lstAccntType_onchange()"
                                            name="lstAccntType" runat="server">
                                            <option selected></option>
                                        </select><font color="red">*<font color="red">*</font></font></td>
                                </tr>
                                <tr>
                                    <td style="width: 141px">Third holder
                                    </td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtTrdHolderName" TabIndex="-1" runat="server" CssClass="InputText" Width="250px"
                                            MaxLength="45" Height="20px" Columns="135" ReadOnly="True"></asp:TextBox></td>
                                    <td>Account Sub Type</td>
                                    <td colspan="4">
                                        <select style="width: 252px" id="lstAcctSubType" tabindex="12" onchange="lstAcctSubType_onChange()"
                                            name="lstAcctSubType" runat="server">
                                            <option selected></option>
                                        </select></td>
                                </tr>

                                <tr>
                                   <%--SiddheshG|Suffix_Circular_Start--%>
                                      <td><asp:Label ID="Label1ss" runat="server"  Style="display:none" >Suffix</asp:Label></td>
                                      <td>
                                                                      <asp:TextBox ID="txtboxSfxs" TabIndex="5" runat="server" Style="display:none" Width="256px" CssClass="InputText"
                                                                          MaxLength="10" Height="20px" Columns="135"></asp:TextBox></td>
                                      <%--SiddheshG|Suffix_Circular_End--%>
                                 </tr>

                                <tr>
                                    <td id="tdCommodity" colspan="5">
                                        <input id="chkCommodityFlag" tabindex="18" value="" type="checkbox" name="chkCommodityFlag"
                                            runat="server">Account for holding and dealing in electronic warehouse 
											receipts&nbsp;&nbsp;&nbsp; </td>
                                   
                                </tr>
                                     <%-- //add by sanjayh--%>
 <tr>
                                    <td  colspan="3">
                                         <input id="chkPMSClientAccFlage" tabindex="13"  type="checkbox" name="chkPMSClientAccFlage" onchange="PMSClientAccFlage_onchange()" 
                                            runat="server">PMS Client Account Flag
                                    </td>
                                    <td>
                                        </td>
                                   
                                </tr>
<tr>
                                    <td>

                                         <div  id="DivPMSSEBIRegNo" runat="server"
                                                              ms_positioning="FlowLayout" >
                                                          PMS SEBI Registration No.
                                                                  </div>
                                    </td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtPMSSEBIRegNo"  TabIndex="15" runat="server" Width="100px" CssClass="InputText"
                 MaxLength="12" Height="20px" Columns="10"></asp:TextBox>

                                       
                                       </td>
                                   
                                </tr>
    <tr>
        <td></td>
        <td></td>
        <td></td>
        <td style="height: 21px">LEI No.</td>
        <td style="height: 21px" colspan="2"><asp:TextBox ID="txtLEINo" TabIndex="3" runat="server" Width="100px" CssClass="InputText"
                MaxLength="20" Height="20px"  Columns="10"></asp:TextBox></td>
    </tr>
                                
    <tr>
        <%--7.5 Circular--%>
        <td><input id="chkBOAcctPMSFlag" tabindex="6" value="" type="checkbox" name="chkBOAcctPMSFlag" runat="server">&nbsp;
            Beneficial owner account of PMS Flag</td>
        <%--7.5 Circular End--%>
        <td></td>
        <td></td>
        <td style="height: 21px">Gross Annual Income Range</td>
        <td style="height: 21px" colspan="4"><%--<select style="width: 176px" id="ddlGIncomeRange" tabindex="12" name="ddlGIncomeRange"
                runat="server">
                <option value="0">Select</option>
              </select>--%>
            <asp:DropDownList Style="heigth: 20px" ID="ddlGIncomeRange" TabIndex="7" Width="150" runat="server">
                                          </asp:DropDownList><font color="red">*</font>

        </td>
    </tr>
    <tr>
         <%--Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058,7.91,7.92--%>
        <td><asp:Label ID="lblAOPName" runat="server" style="display: none">Principal Officer Name</asp:Label> </td>
        <td><asp:TextBox ID="txtAOPName" TabIndex="4" runat="server" CssClass="InputText" Width="220px" MaxLength="135"
                                     style="display: none" Height="20px" Columns="135"></asp:TextBox>
                 <span id="spanAOPNameStar" style="color: red; display: none">*</span>    
        </td>
        <td></td>
        <td style="height: 21px">Net Worth</td>
        <td style="height: 21px" colspan="4"><asp:TextBox ID="txtNetWorth" TabIndex="-1" runat="server" Width="100px" CssClass="InputText"
                MaxLength="15" Height="20px"  Columns="10" onchange="OnNetWorthEnter(this)"></asp:TextBox></td>
    </tr>

                        

     <tr>
         <%-- Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058,7.91,7.92--%>
        <td><asp:Label ID="lblAOPPan" runat="server" style="display: none">Principal Officer PAN</asp:Label> </td>
        <td><asp:TextBox ID="txtAOPPan" TabIndex="13" runat="server" CssClass="InputText" Width="106" MaxLength="10" Height="20px" style="display: none" ></asp:TextBox>
             <span id="spanAOPPanStar" style="color: red; display: none">*</span>
        </td>
        <td></td>
        <td style="height: 21px">Net Worth Date</td>
         
        <td style="height: 15px" colspan="4"><%--<input style="width: 78px; height: 20px" id="txtNetWorthDt" class="inputText" tabindex="6"
                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtNetWorthDt" disabled="disabled" onchange="CheckNetWorthDt(this)" runat="server">--%>
            <%--<asp:TextBox style="width: 78px; height: 20px" id="TextBox1" tabindex="6"
                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtNetWorthDt"  runat="server"></asp:TextBox>--%>
           <%-- <input style="width: 107px; height: 20px" id="txtNetWorthDt1" class="inputText" tabindex="24"
                                        value="dd/mm/yyyy" maxlength="10" size="12" name="txtNetWorthDt"  runat="server">--%>


           <%-- <input type="date" style="width: 107px; height: 20px" id="txtNetWorthDt" class="InputText" tabindex="24"
                                        value="dd/mm/yyyy" maxlength="10" size="12" name="txtNetWorthDt" runat="server">--%>


            <%--<input type="date" data-date="" data-date-format="DD MMMM YYYY" value="2015-08-09">--%>


            <%--<asp:TextBox style="width: 78px; height: 20px" id="txtNetWorthDt"  tabindex="24" 
                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtNetWorthDt"  runat="server"></asp:TextBox><font color="red">*</font>--%>
        <input style="width: 78px; height: 20px" id="txtNetWorthDt" class="inputText" tabindex="6"
                                            value="dd/mm/yyyy" maxlength="10" size="7" name="Text1" runat="server">
        </td>
    </tr>


                                <tr>
                                    <td>
                                        <!--Aadhar Id (1st Holder)-->
                                    </td>
                                    <td colspan="2">
                                        <input style="display: none; height: 20px" id="txtAadharIdFirstHolder" class="inputtext"
                                            tabindex="5" maxlength="12" name="txtAadharIdFirstHolder" runat="server"></td>
                                    <td>Nature Of Business</td>
                                    <td>
                                        <asp:TextBox ID="txtNatureOfBusiness" TabIndex="13" runat="server" CssClass="InputText" Width="176px"
                                            Height="20" MaxLength="100"></asp:TextBox>&nbsp;
                                        <button style="width: 20px; height: 20px" id="cmdBusinessNatureHelp" class="InputButton"
                                            onclick="cmdBusinessNatureHelp_Onclick();" name="cmd" runat="server" value="..." type="button">
                                            ...</button><font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td style="display: none" colspan="3">
                                        <input id="chkBSDA" tabindex="6" value="" type="checkbox" name="chkBSDA" runat="server">Basic 
											Service Demat Account
                                        <input id="chkRGESS" tabindex="6" value="" type="checkbox" name="chkRGESS" runat="server">Rajiv 
											Gandhi Equity Savings Scheme
                                    </td>
                                    <td>Financial Status</td>
                                    <td colspan="2">
                                        <select style="width: 176px" id="lstFinancialStatus" tabindex="14" onchange="" name="lstFinancialStatus"
                                            runat="server">
                                            <option selected></option>
                                        </select><font color="red">*</font></td>
                                    <td>Risk Category</td>
                                    <td colspan="3">
                                        <input id="optHighRisk" value="1" type="radio" name="optRisk" runat="server">
                                        <label for="optHighRisk">High</label>
                                        <input id="optMediumRisk" value="2" type="radio" name="optRisk" runat="server">
                                        <label for="optMediumRisk">Medium</label>
                                        <input id="optLowRisk" value="3" type="radio" name="optRisk" runat="server">
                                        <label for="optMediumRisk">Low</label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:CheckBox ID="chkCCF" runat="server" Text="Custodial Client Flag" Width="150" />
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 141px">
                                        <div style="display: inline; width: 106px; height: 18px" id="DIVStatus" runat="server"
                                            ms_positioning="FlowLayout">
                                            Beneficiary Status
                                        </div>
                                    </td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtBeneficiaryStatus" runat="server" CssClass="inputText" Height="20px" ReadOnly="True"
                                            Enabled="False"></asp:TextBox></td>
                                    <td>Introducer</td>
                                    <td colspan="4">
                                        <asp:TextBox ID="txtIntroducerRefID" TabIndex="15" runat="server" CssClass="InputText" Width="128px"
                                            MaxLength="8" Height="20px"></asp:TextBox>&nbsp;
                                        <input style="width: 20px; height: 20px" id="cmdClientSearch" class="InputButton" tabindex="16"
                                            onclick="cmdClientSearch_onclick();" value="..." type="button" name="cmdClientSearch" runat="server"></td>
                                </tr>
                                <tr>
                                    <td style="width: 141px">
                                        <div style="display: inline; width: 106px; height: 18px" id="DivAcOpen" runat="server"
                                            ms_positioning="FlowLayout">
                                            A/c Opening Date
                                        </div>
                                    </td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtAcctOpeningDate" TabIndex="-1" runat="server" CssClass="InputText" Width="94px"
                                            Height="20px" Columns="10" ReadOnly="True" Enabled="False"></asp:TextBox></td>
                                    <td>Group</td>
                                    <td colspan="4">
                                        <input style="width: 47px; height: 20px" id="hdnGroupId" class="inputtext" tabindex="17"
                                            maxlength="9" size="2" name="hdnGroupId" runat="server">
                                        <asp:TextBox ID="txtGroup" TabIndex="-1" runat="server" CssClass="InputText" Width="74px" MaxLength="9"
                                            Height="20px" ReadOnly="True"></asp:TextBox>&nbsp;
                                        <input style="width: 20px; height: 20px" id="cmdGroupSearch" class="InputButton" tabindex="18"
                                            onclick="cmdGroupSearch_onclick();" value="..." type="button" name="cmdGroupSearch" runat="server"></td>
                                </tr>
                                <tr>
                                    <td style="width: 141px">
                                        <div style="display: inline; width: 106px; height: 18px" id="DivAcClose" runat="server"
                                            ms_positioning="FlowLayout">
                                            A/c Closure Date
                                        </div>
                                    </td>
                                    <td style="width: 326px" colspan="2">
                                        <asp:TextBox ID="txtAcctClosureDate" runat="server" CssClass="inputText" Width="94px" Height="20px"
                                            ReadOnly="True" Enabled="False"></asp:TextBox></td>
                                    <td>MAPIN ID</td>
                                    <td colspan="4">
                                        <asp:TextBox ID="txtFstMapinId" TabIndex="19" runat="server" CssClass="InputText" Width="80px"
                                            MaxLength="9" Height="20px" Columns="135"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td colspan="3"></td>
                                    <td>MAPIN Id 2nd Hold.</td>
                                    <td>
                                        <asp:TextBox ID="txtSecMapinId" TabIndex="20" runat="server" CssClass="InputText" Width="80px"
                                            MaxLength="9" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td style="width: 141px"></td>
                                    <td style="width: 244px">
                                        <input style="width: 18.62%; height: 19px" id="hdnCommand" size="5" type="hidden" name="hdnCommand"
                                            runat="server">
                                        <input style="width: 60px; height: 19px" id="hdnSelectedItem" size="4" type="hidden" name="hdnSelectedItem"
                                            runat="server">
                                        <input style="width: 21px; height: 19px" id="hdnAcSubType" size="1" type="hidden" name="hdnAcSubType"
                                            runat="server">
                                        <input style="width: 21px; height: 19px" id="hdnAcType" size="1" type="hidden" name="hdnAcType"
                                            runat="server">&nbsp;<input style="width: 24px; height: 19px" id="hdnBoStatus" size="1" type="hidden" name="hdnBoStatus"
                                                runat="server"></td>
                                    <td style="width: 73px"></td>
                                    <td>MAPIN Id 3rd Hold.</td>
                                    <td colspan="4">
                                        <asp:TextBox ID="txtTrdMapinId" TabIndex="21" runat="server" CssClass="InputText" Width="80px"
                                            MaxLength="9" Height="20px" ReadOnly="True"></asp:TextBox>&nbsp;&nbsp;</td>
                                </tr>
                                <!-- Added by Chandani on 11-01-2017 -->
                                <tr>
                                    <td colspan="8">
                                        <div style="width: 100%">
                                            <table style="display: none" id="tblfatcainfo">
                                                <tr>
                                                    <td colspan="8"><strong>FATCA Details</strong></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="2">
                                                        <input id="chkFATCAIncome" tabindex="21" type="checkbox" name="chkFATCAIncome" runat="server"
                                                            onclick="FatcaDetailsShowHide(this.checked)">
                                                        <label for="lblFATCAIncome">
                                                            Tax 
																Resident of any country other than India?</label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                    </td>
                                    <tr>
                                        <td colspan="8">
                                            <div style="width: 100%">
                                                <table style="display: none" id="tblFirstHldrfatcainfo">
                                                    <%-- <tr>
                                        <td>
                                       <label id="lblFatcaCountryofBirth">Country of Birth</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtFatcaCountryofBirth" tabIndex="22" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox>
                                        </td>
                                         <td>
                                          <label id="lblFatcaPlaceofBirth">Place of Birth</label>
                                        </td>
                                         <td>
                                            <asp:textbox id="txtFatcaPlaceofBirth" tabIndex="23" runat="server" Width="128px" CssClass="InputText" runat="server"
												                MaxLength="50" Height="20px" ></asp:textbox>
                                        </td>
                                    </tr>--%>
                                                    <tr>
                                                        <td>
                                                            <label id="lblTINCountry">Country of TIN</label>
                                                        </td>
                                                        <td>
                                                            <asp:TextBox ID="txtTINCountry" TabIndex="24" runat="server" Width="128px" CssClass="InputText"
                                                                MaxLength="50" Height="20px"></asp:TextBox><font color="red">*</font>
                                                        </td>
                                                        <td>
                                                            <label id="lblTINNo">TIN No.</label>
                                                        </td>
                                                        <td>
                                                            <asp:TextBox ID="txtTINNo" TabIndex="25" runat="server" Width="128px" CssClass="InputText" MaxLength="30"
                                                                Height="20px"></asp:TextBox><font color="red">*</font>
                                                        </td>
                                                        <td>
                                                            <label id="lblTINType">TIN Type</label>
                                                        </td>
                                                        <td>
                                                            <asp:TextBox ID="txtTINType" TabIndex="26" runat="server" Width="128px" CssClass="InputText"
                                                                MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </div>
                                        </td>
                                        <!-- End -->
                                        <tr>
                                            <td style="width: 721px" colspan="7"></td>
                                        </tr>
                                <tr>
                                    <td style="width: 721px" colspan="7">&nbsp;</td>
                                </tr>
                            </tbody>
                        </table>
                        <table style="width: 726px; height: 159px" id="tabContent" border="0" cellspacing="0" cellpadding="0"
                            width="726">
                            <tr>
                                <td colspan="3">
                                    <p><strong>Local Address</strong></p>
                                </td>
                                <td></td>
                                <td colspan="3"><strong><span style="font-size: 10pt; font-family: Arial; mso-fareast-font-family: 'Times New Roman'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA">Correspondence</span>&nbsp;Address
											<input id="chkCopyToCAddress" onclick="CopyLocalAddress()" type="checkbox" name="chkCopyToCAddress"></strong>Same 
										as Local Address</td>
                            </tr>
                            <tr>
                                <td>Address/Bldg</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress1" TabIndex="1" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox><font color="red">*</font></td>
                                <td></td>
                                <td>Contact Person</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtContactPerson" TabIndex="9" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="45" Height="20px"></asp:TextBox><font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Street/Area</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress2" TabIndex="2" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox><font color="red"></font></td>
                                <td></td>
                                <td>Address/Bldg&nbsp;
                                </td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress1" TabIndex="10" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="locality">Locality </label>
                                </td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress3" TabIndex="3" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td></td>
                                <td>Street/Area</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress2" TabIndex="11" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="city">City</label></td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress4" TabIndex="4" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none" ID="ddlLAddress4" runat="server"></asp:DropDownList><font color="red">*</font></td>
                                <td></td>
                                <td>
                                    <label class="locality">Locality </label>
                                </td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress3" TabIndex="12" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>PIN</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLPIN" TabIndex="5" runat="server" CssClass="inputtext" Width="92px" MaxLength="6"
                                        Height="20px"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                <td></td>
                                <td>
                                    <label class="city">City</label></td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress4" TabIndex="13" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none" ID="ddlCAddress4" runat="server"></asp:DropDownList></td>
                            </tr>
                            <tr>
                                <td colspan="4"></td>
                                <td>State(for GST)</td>
                                <td>
                                    <asp:DropDownList ID="ddlCState" runat="server"></asp:DropDownList><font color="red">*</font></td>
                            </tr>
                            <tr class="pmlaSupport">
                                <td>Country</td>
                                <td colspan="2">
                                    <asp:DropDownList ID="ddlLCountry" runat="server" onchange="ddlLCountry_onchange()"></asp:DropDownList></td>
                                <td></td>
                                <td>Country</td>
                                <td colspan="2">
                                    <asp:DropDownList ID="ddlCCountry" Style="heigth: 20px" Width="150" runat="server" onchange="ddlCCountry_onchange()"></asp:DropDownList></td>
                            </tr>
                            <tr class="pmlaSupport">
                                <td>State for(DPM)
                                </td>
                                <td colspan="2">
                                    <asp:DropDownList Style="heigth: 20px" ID="ddlDState" TabIndex="6" Width="150" runat="server"></asp:DropDownList>
                                </td>
                                <td></td>
                                <td class="auto-style1">State for(DPM)
                                </td>
                                <td colspan="2">
                                    <asp:DropDownList Style="heigth: 20px" ID="ddlDState1" TabIndex="6" Width="150" runat="server"></asp:DropDownList>

                                </td>
                            </tr>
                            <tr>
                                <td>Phone</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLPhone" TabIndex="6" runat="server" CssClass="InputText" Width="175px" MaxLength="24"
                                        Height="20px"></asp:TextBox></td>
                                <td></td>
                                <td>PIN</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCPIN" TabIndex="14" runat="server" CssClass="InputText" Width="92px" MaxLength="6"
                                        Height="20px"></asp:TextBox><font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>
                                    <p align="left">Fax</p>
                                </td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLFax" TabIndex="7" runat="server" CssClass="InputText" Width="175px" MaxLength="24"
                                        Height="20px"></asp:TextBox></td>
                                <td></td>
                                <td>Phone</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCPhone" TabIndex="15" runat="server" CssClass="InputText" Width="175px" MaxLength="24"
                                        Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td></td>
                                <td colspan="2"></td>
                                <td></td>
                                <td>Family Flag for Mobile</td>
                                <td colspan="2">
                                    <input id="chkFstFamilyFlagMobile" tabindex="9" type="checkbox" name="chkFstFamilyFlagMobile"
                                        runat="server"></td>
                            </tr>
                            <tr>
                                <td>Address Pref</td>
                                <td colspan="2">
                                    <select style="width: 156px" id="lstAddressPref" tabindex="8" name="lstAddressPref" runat="server">
                                        <option selected value="Y">Local Address</option>
                                        <option value="N">Correspondence Address</option>
                                    </select></td>
                                <td></td>
                                <td>Mobile No</td>
                                <td colspan="2">
                                    &nbsp;&nbsp;<asp:TextBox class="auto-style3" id="txtisdcodecorp" size="6" MaxLength="6"
									value="91" name="txtISDCodecorp" runat="server" Width="31px"></asp:TextBox>&nbsp;<input class="InputButton" id="btncorpacctmobholder" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btncorpacctmobholder_onclick()"
									tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">&nbsp;
                                    <asp:TextBox ID="txtFstMobileNo" TabIndex="16" runat="server" CssClass="InputText" Width="122px"
                                        MaxLength="10" Height="20px" onchange="validateMobileNo()"></asp:TextBox><font color="red">*</font>&nbsp;SMS
                                    <input id="chkFstSMSFlag" onclick="OnSMSFlagChange('txtFstMobileNo', this)" type="checkbox"
                                        name="chkFstSMSFlag" runat="server"></td>

                                <%--//shweta
									<td>&nbsp;</td>
                                <td colspan="2">
                                    &nbsp;&nbsp;&nbsp;
                                    
                                    </asp:TextBox>--%></td>
								</tr>

                            </tr>
                            <tr>
                                <td style="height: 13px"></td>
                                <td style="height: 13px" colspan="3"></td>
                                <td>Family Flag for Email</td>
                                <td colspan="2">
                                    <input id="chkFstFamilyFlagEmail" tabindex="9" type="checkbox" name="chkFstFamilyFlagEmail"
                                        runat="server"></td>
                            </tr>
                            <tr>
                                <td>No Email Download To RTA</td>
                                <td colspan="3">
                                    <input id="chkFirstEmailRTA" tabindex="10" checked type="checkbox" name="chkFirstEmailRTA"
                                        runat="server"></td>
                                <td>Email</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtEmail" TabIndex="17" runat="server" CssClass="InputText" Width="250px" MaxLength="50"
                                        Height="20px"></asp:TextBox><font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td></td>
                                <td colspan="3"></td>
                                <td>Alternate Email</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtAlternateEmail" TabIndex="17" runat="server" Width="250px" CssClass="InputText"
                                        Height="20px" MaxLength="50"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td colspan="3" style="height: 13px"><strong>Additional Mobile Details</strong>
                                </td>
                                <td style="height: 13px"></td>
                                <td colspan="3" style="height: 13px"><strong>Additional Email Details</strong>
                                </td>
                            </tr>
                            <tr>
                                <td>Relationship
                                </td>
                                <td colspan="2">
                                    <asp:DropDownList Style="heigth: 20px" ID="ddlFirstHolderMobileRelation" TabIndex="7" Width="150"
                                        runat="server">
                                    </asp:DropDownList></td>
                                <td></td>
                                <td>Relationship</td>
                                <td colspan="2">
                                    <asp:DropDownList Style="heigth: 20px" ID="ddlFirstHolderEmailRelation" TabIndex="7" Width="150" runat="server"></asp:DropDownList></td>
                            </tr>
                            <tr>
                                <td>Relation Name</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtFirstHolderMobileName" TabIndex="13" runat="server" Width="256px" CssClass="InputText"
                                        MaxLength="135" Height="20px" Enabled="true"></asp:TextBox></td>
                                <td></td>
                                <td>Relation Name</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtFirstHolderEmailName" TabIndex="13" runat="server" Width="256px" CssClass="InputText"
                                        MaxLength="135" Height="20px" Enabled="true"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>Relation PAN</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtFirstHolderMobilePAN" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                        MaxLength="10" Height="20px" Enabled="true"></asp:TextBox>
                                </td>
                                <td></td>
                                <td>Relation PAN</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtFirstHolderEmailPAN" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                        MaxLength="10" Height="20px" Enabled="true"></asp:TextBox>
                                </td>
                            </tr>
                        </table>
                        <table style="width: 100%" id="tabContent" border="0" cellspacing="0" cellpadding="0" width="686">
                            <tr>
                                <td width="123" align="left">Bank Acct No.</td>
                                <td align="left">
                                    <asp:TextBox ID="txtBnkAccntNo" TabIndex="1" runat="server" CssClass="InputText" Width="120px"
                                        MaxLength="16" Height="20px"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                <td width="166">Account Type</td>
                                <td>
                                    <select style="width: 121px" id="lstBnkAccntType" tabindex="10" onchange="return validate_FinancialTab_BankDetails();"
                                        name="lstBnkAccntType" runat="server">
                                        <option selected></option>
                                    </select><font color="red">*</font></td>
                            </tr>
                            <tr id="trIFSC">
                                <td style="width: 123px; height: 22px" width="123" align="left">IFSC</td>
                                <td style="height: 22px" colspan="3" align="left">
                                    <asp:TextBox ID="txtIFSC" TabIndex="2" runat="server" CssClass="InputText" Width="120px" MaxLength="11"
                                        Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdDivIFSCSearch" class="InputButton" tabindex="3"
                                            onclick="cmdDivIFSCSearch_onClick();" value="..." type="button" name="cmdDivIFSCSearch" runat="server">
                                </td>
                            </tr>
                            <tr>
                                <td width="123" align="left">Bank Name</td>
                                <td align="left">
                                    <asp:TextBox onblur="return validate_FinancialTab_BankDetails();" ID="txtBnkName" TabIndex="3"
                                        runat="server" CssClass="InputText" Width="250px" MaxLength="35" Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdDivBankSearch" class="InputButton" tabindex="4"
                                            onclick="cmdDivBankSearch_onClick();" value="..." type="button" name="cmdDivBankSearch" runat="server">&nbsp;<font color="red">*</font></td>
                                <td>MICR No.</td>
                                <td>
                                    <asp:TextBox ID="txtBnkMICR" TabIndex="11" runat="server" CssClass="InputText" Width="106" MaxLength="9"
                                        Height="20px"></asp:TextBox><font color="red">*</font></td>
                            </tr>
                            <%--IBL PAN--%>
                            <tr id ="trDOB" style="display:none">
                                <td style="width: 123px" height="24" width="123" align="left"></td>
                                <td height="24" align="left"></td>
                                <td style="width: 166px" height="24" width="166">Date of Inception</td>
                                <td>
                                    <input style="width: 83px; height: 20px" id="txtDtInception" class="inputText" tabindex="6"
                                    value="dd/mm/yyyy" maxlength="10" size="7" name="txtDtInception" runat="server">
                                </td>
                            </tr>
                             <tr id ="trchkHolder" style="display:none">
                                <td style="width: 123px" height="24" width="123" align="left"></td>
                                <td height="24" align="left"></td>
                                <td style="width: 166px" height="24" width="166"></td>
                                <td>
                                    <input id="chkHolderName" tabindex="33" onclick="CopyHldrName()" 
                                     type="checkbox" name="chkHolderName" runat="server"><font size="1">Same as Holder Name</font>
                                </td>
                            </tr>
                            <tr id ="trtxtHolder" style="display:none">
                                <td style="width: 123px" height="24" width="123" align="left"></td>
                                <td height="24" align="left"></td>
                                <td style="width: 166px" height="24" width="166">Name on Pan Card</td>
                                <td>
                                    <asp:TextBox ID="txtHolderName" TabIndex="4" runat="server" Width="200px" 
                                    CssClass="InputText" MaxLength="45" Height="20px" Columns="135"></asp:TextBox>
                                </td>
                            </tr>
                            <%--IBL PAN--%>
                            <tr>
                                <td align="left">Address&nbsp;:Branch</td>
                                <td align="left">
                                    <asp:TextBox ID="txtBnkAddress" TabIndex="5" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td id="tdPanMain" height="24">First Holder PAN<br>
                                    <span style="color: red" id="spnFirstHldrPanKraStatus"></span>
                                </td>
                                <td id="tdPanMain1">
                                    <input id="chkCorpPanNo" disabled tabindex="12" onclick="OnFirstHolderPanCheck_Click();"
                                        checked type="checkbox" name="chkCorpPanNo" runat="server">&nbsp;&nbsp;<asp:TextBox onblur="GetKRAStatus('txtITPANo','spnFirstHldrPanKraStatus');" ID="txtITPANo" TabIndex="13"
                                            runat="server" CssClass="InputText" Width="106" MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)"></asp:TextBox><font color="red">*<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANFst" class="inputButton"
                                                tabindex="14" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANFst"></font></td>
                            </tr>

                              
                                <%--//byp--%>
                                     <tr>
                                      <td></td>
                                         <td></td>
                                          <td style="width: 166px" height="24" width="166">PAN Flag</td>
                                        <td><asp:DropDownList Style="heigth: 20px" ID="ddlpanflag1" TabIndex="7" Width="150" runat="server" onchange="return ddlpanflag_onChange();" >
                                          </asp:DropDownList></td>
                                    </tr>
								

                            <tr>
                                <td align="left">Bldg/Street</td>
                                <td align="left">
                                    <asp:TextBox ID="txtBnkAddress2" TabIndex="6" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td>Second Holder PAN<br>
                                    <span style="color: red" id="spnSecHldrPanKraStatus"></span>
                                </td>
                                <td>
                                    <input id="chkSecondHolderPanNo" disabled tabindex="15" onclick="return OnSecHolderPanCheck_Click();"
                                        type="checkbox" name="chkSecondHolderPanNo" runat="server">&nbsp;
										<asp:TextBox onblur="GetKRAStatus('txtSecPAN','spnSecHldrPanKraStatus');" ID="txtSecPAN" TabIndex="16"
                                            runat="server" CssClass="InputText" Width="106px" MaxLength="10" Height="20px" ReadOnly="True"
                                            onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
                                    <input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANSec" class="inputButton"
                                        tabindex="17" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANSec"></td>
                            </tr>
                              <%--//byp--%>
                                    <%-- <tr>
                                      <td></td>
                                         <td></td>
                                          <td style="width: 166px" height="24" width="166">Second PAN Flag</td>
                                        <td><asp:DropDownList Style="heigth: 20px" ID="ddlPANFlag2ndholder" TabIndex="7" Width="150" runat="server" >
                                          </asp:DropDownList></td>
                                    </tr>--%>
                            <tr>
                                <td width="123" align="left">
                                    <label class="locality">Locality </label>
                                    &nbsp;</td>
                                <td align="left">
                                    <asp:TextBox ID="txtBnkAddress3" TabIndex="7" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td width="166" align="left">Third Holder PAN<br>
                                    <span style="color: red" id="spnThirdHldrPanKraStatus"></span>
                                </td>
                                <td align="left">
                                    <input id="chkThirdHolderPanNo" disabled tabindex="18" onclick="return OnThirdHolderPanCheck_Click();"
                                        type="checkbox" name="chkThirdHolderPanNo" runat="server">&nbsp;
										<asp:TextBox onblur="GetKRAStatus('txtTrdPAN','spnThirdHldrPanKraStatus');" ID="txtTrdPAN" TabIndex="19"
                                            runat="server" CssClass="InputText" Width="106px" MaxLength="10" Height="20px" ReadOnly="True"
                                            onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
                                    <input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANTrd" class="inputButton"
                                        tabindex="20" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANTrd"></td>
                            </tr>
                             <%--//byp--%>
                                     <%--<tr>
                                      <td></td>
                                         <td></td>
                                          <td style="width: 166px" height="24" width="166">Third  PAN Flag</td>
                                        <td><asp:DropDownList Style="heigth: 20px" ID="ddlPANFlag3rdholder" TabIndex="7" Width="150" runat="server" >
                                          </asp:DropDownList></td>
                                    </tr>--%>
                            <tr>
                                <td width="123" align="left">
                                    <label class="city">City</label></td>
                                <td>
                                    <asp:TextBox ID="txtBnkAddress4" TabIndex="8" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none" ID="ddlBnkAddress4" runat="server"></asp:DropDownList>&nbsp;<font color="red">*</font></td>
                                <td width="166" align="left">Tax Deduct Status</td>
                                <td align="left">
                                    <asp:TextBox ID="txtDeductStatus" TabIndex="21" runat="server" CssClass="InputText" Width="106"
                                        MaxLength="20" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td width="123" align="left">Pin:</td>
                                <td>
                                    <asp:TextBox ID="txtBnkPIN" TabIndex="9" runat="server" CssClass="InputText" Width="72px" MaxLength="6"
                                        Height="20px"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                <td align="left">SEBI&nbsp;Registration No.&nbsp;</td>
                                <td align="left">
                                    <asp:TextBox ID="txtSebiRegNo" TabIndex="22" runat="server" CssClass="InputText" Width="106"
                                        MaxLength="24" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td align="left">GSTIN No.</td>
                                <td>
                                    <input type="text" id="txtGSTIN" runat="server" class="InputText" width="120px" maxlength="15"
                                        height="20px">
                                </td>
                                <td width="166" align="left">RBI/IRDA&nbsp; Ref No.</td>
                                <td align="left">
                                    <asp:TextBox ID="txtRBIRefNo" TabIndex="23" runat="server" CssClass="InputText" Width="106" MaxLength="59"
                                        Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td>&nbsp;</td>
                                <td align="left">RBI/IRDA&nbsp; Approval Date</td>
                                <td align="left">
                                    <input style="width: 107px; height: 20px" id="txtRBIApprovalDate" class="InputText" tabindex="24"
                                        value="dd/mm/yyyy" maxlength="10" size="12" name="txtRBIApprovalDate" runat="server"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td></td>
                                <td align="left"></td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td width="123" align="right"></td>
                                <td></td>
                                <td width="166" align="left">&nbsp;</td>
                                <td align="left">
                                    <input style="width: 51px; height: 19px" id="hdnBnkBranchCode" size="3" type="hidden" name="hdnBnkBranchCode"
                                        runat="server"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td></td>
                                <td align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td width="123" align="right"></td>
                                <td></td>
                                <td width="166" align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td width="123" align="right"></td>
                                <td></td>
                                <td width="166" align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                        </table>
                        <table id="tabContent" border="0" cellspacing="0" cellpadding="0" width="95%">
                            <tbody>
                                <tr id="trAuthFlag">
                                    <td valign="top" colspan="3">Autorization Flag
                                        <input id="chkFirstHolderAuthFlag" tabindex="33" onclick="chkFirstHolderAuthFlag_Onclick();"
                                            type="checkbox" name="chkFirstHolderAuthFlag" runat="server">
                                        First Holder
                                        <input id="chkSecondHolderAuthFlag" tabindex="33" onclick="chkSecondHolderAuthFlag_Onclick();"
                                            type="checkbox" name="chkSecondHolderAuthFlag" runat="server">Second Holder
                                        <input id="chkThirdHolderAuthFlag" tabindex="33" onclick="chkThirdHolderAuthFlag_Onclick();"
                                            type="checkbox" name="chkThirdHolderAuthFlag" runat="server">Third Holder
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top" colspan="3">
                                        <table id="tblSignatories" border="0" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                            runat="server">
                                            <tr>
                                                <th id="thReference">Reference</th>
                                                <th>Signatory Name</th>
                                                <th>Category</th>
                                                <th>Reference</th>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 297px" valign="top">&nbsp;
                                        <input id="cmdAddSignatory" class="inputButton" onclick="cmdAddSignatory_onClick()" value="+"
                                            type="button" name="cmdAddSignatory" runat="server">&nbsp;<input id="hdnRefNo" type="hidden" name="hdnRefNo" runat="server">
                                    </td>
                                    <td>&nbsp;
                                        <img style="display: none; width: 256px; height: 21px" id="imgClientSign" border="1"
                                            alt="Scan Signature " width="256" height="21" runat="server"></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td style="width: 297px"><strong>Client Signature</strong></td>
                                    <td><strong>POA Signature</strong></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td style="width: 297px; height: 251px" valign="top">
                                        <iframe style="width: 121.79%; height: 252px" id="frmClientSignature" onload="disableContextMenu();" width="100%"></iframe>
                                    </td>
                                    <td style="height: 251px" valign="top" colspan="2" align="left">
                                        <!--<IMG id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server"> -->
                                        <iframe style="width: 350px; height: 250px" id="frmPOASignature" onload="disableContextMenu();"></iframe>
                                    </td>
                                    <td style="height: 251px"></td>
                                </tr>
                                <tr>
                                    <td style="width: 297px">
                                        <input id="btnScanClientImage" class="inputbutton" onclick="Signature_onclick('CLIENT');"
                                            value="Scan" type="button" name="btnScanClientImage">
                                        <input id="btnAttachClientImage" class="inputbutton" onclick="SignatureFile_onclick('CLIENT');"
                                            value="Attach" type="button" name="btnAttachClientImage">
                                        <asp:Label ID="lblSigFilePath" runat="server" Font-Bold="True" Font-Size="XX-Small" Width="416px"
                                            ForeColor="Black"></asp:Label></td>
                                    <td valign="top">
                                        <input style="display: none" id="btnScanPOAImage" class="inputbutton" onclick="Signature_onclick('POA');"
                                            value="Scan" type="button" name="btnScanPOAImage">
                                        <input style="display: none" id="btnAttachPOAImage" class="inputbutton" onclick="SignatureFile_onclick('POA');"
                                            value="Attach" type="button" name="btnAttachPOAImage">
                                        <input id="chkPOAFlag" tabindex="7" type="checkbox" name="chkPOAFlag" runat="server">&nbsp;POA&nbsp;To 
											Operate Account
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 297px" valign="top">
                                        <p>&nbsp;</p>
                                    </td>
                                    <td valign="top"></td>
                                    <td valign="top"></td>
                                </tr>
                                <tr>
                                    <td style="width: 297px" valign="top"></td>
                                    <td valign="top"></td>
                                    <td valign="top"></td>
                                </tr>
                            </tbody>
                        </table>
                        <table style="border-right: 1px solid; border-top: 1px solid; border-left: 1px solid; border-bottom: 1px solid"
                            id="tabContent" border="2" cellspacing="0" cellpadding="0" width="95%">
                            <tr>
                                <td colspan="4">
                                    <table width="100%">
                                        <tr>
                                            <td valign="top" colspan="3">
                                                <table id="tblPOADetails" border="0" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                                    runat="server">
                                                    <tr>
                                                        <th>Holder</th>
                                                        <th>POA Type</th>
                                                        <th>POA/DDPI ID</th>
                                                        <th>From</th>
                                                        <th>To</th>
                                                        <th>Remarks</th>
                                                        <th>Reg.<br />Request Date</th>
                                                        <th>DeReg.<br />Request Date</th>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td valign="top">&nbsp;
                                                <input id="cmdAddPOADetails" class="inputButton" onclick="cmdAddPOADetails_onClick('', '')"
                                                    value="+" type="button" name="cmdAddPOADetails" runat="server">&nbsp;<input id="hdnPOARefNo" type="hidden" name="hdnRefNo" runat="server">
                                            </td>
                                            <td>&nbsp;</td>
                                            <td></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                        <table style="width: 100%; height: 278px" id="tabContent" border="0" cellspacing="0" cellpadding="0"
                            width="695">
                            <tbody>
                                <tr>
                                    <td style="width: 164px"></td>
                                    <td></td>
                                    <td style="width: 156px"></td>
                                    <td></td>
                                </tr>
                                <tr valign="top">
                                    <td style="width: 164px">Bill Scheme</td>
                                    <td>
                                        <asp:TextBox ID="txtBillScheme" runat="server" CssClass="InputText" Width="40px" MaxLength="2"
                                            Height="20px" Columns="20"></asp:TextBox>&nbsp;
                                        <input style="width: 122px; height: 20px" id="txtBillSchemeDesc" class="InputText" maxlength="0" size="15" name="txtBillSchemeDesc" runat="server">&nbsp;<input style="width: 20px; height: 20px" id="cmdBillScheme" class="InputButton" onclick="cmdBillScheme_onclick();"
                                            value="..." type="button" name="cmdBillScheme" runat="server"></td>
                                    <td style="width: 156px">Statement Frequency
                                    </td>
                                    <td>
                                        <select style="width: 143px" id="lstStatementFrequency" name="lstStatementFrequency" runat="server">
                                            <option selected></option>
                                        </select></td>
                                </tr>
                                <tr>
                                    <td>Franchise Code</td>
                                    <td>
                                        <input style="width: 99px; height: 20px" id="txtFranchiseCode" class="InputText" maxlength="5"
                                            size="11" name="txtFranchiseCode" runat="server">&nbsp;<input style="width: 20px; height: 20px" id="cmdSearchFranchise" class="InputButton" onclick="cmdSearchFranchise_onclick();"
                                                value="..." type="button" name="cmdSearchFranchise" runat="server"></td>
                                    <td></td>
                                    <td>
                                        <asp:TextBox ID="txtRelId" runat="server" CssClass="InputText" Width="134px" Height="20px" Columns="14"
                                            Visible="False"></asp:TextBox>&nbsp;
                                        <input style="display: none; width: 20px; height: 20px" id="cmdCRNSearch" class="InputButton"
                                            onclick="cmdSubbrokerSearchBtn_onClick();" value="..." type="button" name="cmdSubbrokerSearchBtn" runat="server"></td>
                                </tr>
                                <tr>
                                    <td style="height: 7px"><strong>Charges Bank Details</strong></td>
                                    <td style="height: 7px" colspan="3">
                                        <input id="chkCopyDivBank" onclick="chkCopyDivBankOnclick()" type="checkbox" name="chkCopyDivBank"
                                            runat="server">
                                        Same as Div Bank Details</td>
                                </tr>
                                <tr>
                                    <td>Bank Acct No.</td>
                                    <td>
                                        <asp:TextBox ID="txtCBankAcctNumber" runat="server" CssClass="InputText" Width="120px" MaxLength="16"
                                            Height="20px"></asp:TextBox></td>
                                    <td>Account Type</td>
                                    <td>
                                        <select style="width: 145px" id="lstCBankAccntType" onchange="return validate_OtherDetailTab_BankDetails();"
                                            name="lstCBankAccntType" runat="server">
                                            <option selected></option>
                                        </select></td>
                                </tr>
                                <tr>
                                    <td>Bank Name</td>
                                    <td>
                                        <asp:TextBox onblur="return validate_OtherDetailTab_BankDetails();" ID="txtCBankName" runat="server"
                                            CssClass="InputText" Width="160px" Height="20px" ReadOnly="True"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdPaymentBankBtn" class="InputButton" onclick="cmdPaymentBankBtn_onClick();"
                                                value="..." type="button" name="cmdPaymentBankBtn" runat="server"></td>
                                    <td>MICR No.</td>
                                    <td>
                                        <asp:TextBox ID="txtCMICR" runat="server" CssClass="InputText" MaxLength="9" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td style="width: 164px">Bank Code</td>
                                    <td>
                                        <asp:TextBox ID="txtCBankCode" runat="server" CssClass="InputText" Width="94px" MaxLength="6"
                                            Height="20px"></asp:TextBox>&nbsp;<input accesskey="G" style="width: 40px; height: 20px" id="cmdChargeBankClear" class="inputButton"
                                                onclick="cmdChargeBankClear_onclick()" value="Clear" type="button" name="cmdChargeBankClear"></td>
                                    <td style="width: 156px">Branch Name</td>
                                    <td>
                                        <input style="width: 168px; height: 20px" id="txtCBranchName" class="InputText" size="22" name="txtCBranchName" runat="server"></td>
                                </tr>
                                <tr id="trCBSDetails" runat="server">
                                    <td>1st Holder Customer Id</td>
                                    <td colspan="10">
                                        <input id="txtCustIdFirstHolder" class="InputText" maxlength="8" name="txtCustIdFirstHolder"
                                            runat="server">
                                    </td>
                                </tr>
                                <tr id="tdKYCRefNo" style="display: none">
                                    <td><b>KYC Ref No </b>
                                        <br>
                                        Holder KYC Ref No &nbsp;<br>
                                    </td>
                                    <td colspan="10">
                                        <br>
                                        <input id="txtKYCRefNo1" class="InputText" tabindex="13" maxlength="16" name="txtKYCRefNo1"
                                            runat="server"></td>
                                </tr>
                                <tr style="display: none">
                                    <td style="width: 164px; height: 23px"><strong>
                                        <input style="width: 20px; height: 20px" id="cmdShowPaymentDetails" class="inputbutton"
                                            onclick="cmdShowPayment_Click(this.value)" value="+" type="button" name="cmdShowPaymentDetails">Payment 
												Details</strong></td>
                                    <td style="height: 23px"></td>
                                    <td style="width: 156px; height: 23px"></td>
                                    <td style="height: 23px"></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td style="width: 164px">Membership fees (Rs)</td>
                                    <td>
                                        <asp:TextBox ID="txtPDFees" runat="server" CssClass="InputText" MaxLength="12" Height="20px"></asp:TextBox></td>
                                    <td style="width: 156px">Deposit Amount (Rs)</td>
                                    <td>
                                        <asp:TextBox ID="txtPDDepositAmt" runat="server" CssClass="InputText" MaxLength="12" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td style="width: 164px; height: 20px">Receipt No.</td>
                                    <td style="height: 20px">
                                        <asp:TextBox ID="txtPDRecepient" runat="server" CssClass="InputText" MaxLength="10" Height="20px"></asp:TextBox></td>
                                    <td style="width: 156px; height: 20px">Deposit Receipt No.</td>
                                    <td style="height: 20px">
                                        <asp:TextBox ID="txtPDDepoRecNo" runat="server" CssClass="InputText" MaxLength="15" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td style="width: 164px; height: 23px">Payment Mode</td>
                                    <td style="height: 23px">
                                        <asp:DropDownList ID="lstPDPM" runat="server" CssClass="InputLabel" Width="128px">
                                            <asp:ListItem Value="C">Cash</asp:ListItem>
                                            <asp:ListItem Value="Q">Cheque</asp:ListItem>
                                            <asp:ListItem Value="B" Selected="True">Both</asp:ListItem>
                                        </asp:DropDownList></td>
                                    <td style="width: 156px; height: 23px">Cash Amount</td>
                                    <td style="height: 23px">
                                        <asp:TextBox ID="txtPDCash" runat="server" CssClass="InputText" MaxLength="12" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td style="width: 164px">Cheque Amount</td>
                                    <td>
                                        <asp:TextBox ID="txtPDChequeAmount" runat="server" CssClass="InputText" MaxLength="10" Height="20px"></asp:TextBox></td>
                                    <td style="width: 156px">Cheque No.</td>
                                    <td>
                                        <asp:TextBox ID="txtPDChequeNumber" runat="server" CssClass="InputText" MaxLength="15" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td style="width: 164px; height: 38px">Bank Name</td>
                                    <td style="height: 38px">
                                        <asp:TextBox ID="txtPDBankName" runat="server" CssClass="InputText" Width="160px" MaxLength="50"
                                            Height="20px"></asp:TextBox></td>
                                    <td style="width: 156px; height: 38px" colspan="2"></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <asp:CheckBox ID="ChkSI" runat="server" CssClass="InputLabel" Width="192px" Height="4px" Text="Standing Instruction indicator for credit"></asp:CheckBox>&nbsp;<input style="width: 80px; height: 20px" id="txtSIExecDate" class="inputText" value="dd/mm/yyyy"
                                            maxlength="10" size="8" name="txtSIExecDate" runat="server"></td>
                                    <td style="width: 164px"><strong>
                                        <input id="chkFaxIndemnity" type="checkbox" name="Checkbox1" runat="server">&nbsp;</strong>Fax 
											Indemnity</td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <asp:CheckBox ID="chkPledge" TabIndex="24" runat="server" CssClass="InputLabel" Width="328px"
                                            Height="15px" Text="Standing Instruction indicator for Auto Pledge Confirmation"></asp:CheckBox></td>
                                </tr>
                                <tr>
                                    <td style="width: 164px"><strong>Documents Received</strong></td>
                                    <td></td>
                                    <td style="width: 156px" colspan="2">
                                        <input accesskey="c" style="width: 104px; height: 20px" id="cmdKYCCompliance" class="inputbutton"
                                            onclick="cmdKYCCompliance_click()" value="KYC Compliance" type="button" name="cmdKYCCompliance" runat="server"></td>
                                </tr>
                                <tr>
                                    <td colspan="4">&nbsp;
											<asp:CheckBoxList ID="ChklstDocumentRecieved" runat="server" Width="653px" RepeatDirection="Horizontal" RepeatColumns="4" DataTextField="DOC_DESCRIPTION" DataValueField="DOC_CODE" DataSource="<%# oDVRequiredDocuments %>" DESIGNTIMEDRAGDROP="1083">
                                            </asp:CheckBoxList></td>
                                </tr>
                                <tr>
                                    <td style="height: 13px" colspan="4"><strong>In-Person Verification Details</strong></td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="chkIPVPerformed" onclick="EnableIPVDetails()" type="checkbox" name="chkIPVPerformed"
                                            runat="server">&nbsp; IPV Performed</td>
                                    <td>IPV Type&nbsp;
                                        <input style="width: 16px; height: 16px" id="optActualIPV" title="Entry" onclick="" value="optActualIPV"
                                            checked type="radio" name="optIPV" runat="server">&nbsp;Actual&nbsp;&nbsp;<input style="width: 20px; height: 16px" id="optWebCamIPV" onclick="" value="optWebCamIPV"
                                                type="radio" name="optIPV" runat="server">Web-cam</td>
                                    <td>
                                        <input style="width: 104px; height: 20px" id="cmdViewIPV" class="inputbutton" onclick="return ViewIPVDetails();"
                                            value="View IPV" type="button" name="cmdViewIPV" runat="server"></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="4">
                                        <div>
                                            <table style="float: left; width: 49%" id="tblPMLA" runat="server">
                                                <tr>
                                                    <td colspan="4"><strong>PMLA Account Category Details<strong></strong></strong></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <input id="chkStaffAcct" onclick="return EnableIPVDetails();" type="checkbox" name="chkStaffAcct"
                                                            runat="server">&nbsp;Staff Accounts</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <input id="chkHouseAcct" onclick="return EnableIPVDetails();" type="checkbox" name="chkHouseAcct"
                                                            runat="server">&nbsp;House Accounts</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <input id="chkSuspBackground" onclick="return EnableIPVDetails();" type="checkbox" name="chkSuspBackground"
                                                            runat="server">&nbsp;Accounts with Suspicious background</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <input id="chkCircTrading" onclick="return EnableIPVDetails();" type="checkbox" name="chkCircTrading"
                                                            runat="server">&nbsp;Accounts used for Circular Trading</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <input id="chkAcctClosetoEstablishEntities" onclick="return EnableIPVDetails();" type="checkbox"
                                                            name="chkAcctClosetoEstablishEntities" runat="server">&nbsp;Accounts with 
															names very close to established business entities</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <input id="chkCSC" onclick="return EnableIPVDetails();" type="checkbox" name="chkCSC" runat="server">&nbsp;Client 
															with special category (CSC)</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <input id="chkOthers" onclick="return EnableIPVDetails();" type="checkbox" name="chkOthers"
                                                            runat="server">&nbsp;Others
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td colspan="4">
                                                        <p>
                                                            Remarks
                                                            <textarea style="width: 376px" id="txtPMLARemarks" onkeypress="return imposeMaxLength(this,254);"
                                                                cols="44" name="txtPMLARemarks" runat="server"></textarea>
                                                        </p>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table style="display: none; float: right; width: 50%" id="tblDISFATCA">
                                                <tr>
                                                    <td colspan="4"><strong>DIS issuance</strong>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <input id="chkDisBookLater" tabindex="1" value="1" type="radio" name="chkDisBook" runat="server">
                                                    </td>
                                                    <td colspan="3">
                                                        <label for="chkDisBookLater">
                                                            I/we do not wish to receive DIS booklet 
																with account opening. However, the DIS booklet should be issued me/us on my/our 
																request at any letter date</label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <input id="chkDisBookNow" tabindex="1" value="2" type="radio" name="chkDisBook" runat="server">
                                                    </td>
                                                    <td colspan="3">
                                                        <label for="chkDisBookNow">
                                                            I/we wish to receive DIS booklet with 
																account opening</label>
                                                    </td>
                                                </tr>
                                                <%--	<tr>
														<td colSpan="4"><strong>FATCA Details</strong>
														</td>
													</tr>
													<tr>
														<td><input id="chkFATCACountry" tabIndex="1" onclick="chkFATCACountry_Changed(this);" value="1"
																type="checkbox" name="chkFATCADetails" runat="server">
														</td>
														<td style="WIDTH: 256px"><label for="chkFATCACountry">Please confirm the country of 
																incorporation of your organization</label>
														</td>
														<td align="right"><input style="WIDTH: 70px; DISPLAY: none" id="txtFATCACountry" tabIndex="1" maxLength="50"
																name="txtFATCACountry" runat="server">
														</td>
													</tr>
													<tr>
														<td><input id="chkFATCAPlace" tabIndex="1" onclick="chkFATCAPlace_changed(this);" value="2"
																type="checkbox" name="chkFATCADetails" runat="server">
														</td>
														<td><label for="chkFATCAPlace">Please confirm the place of business/es of your 
																organization</label>
														</td>
														<td align="right"><input style="WIDTH: 70px; DISPLAY: none" id="txtFATCAPlace" tabIndex="1" maxLength="50"
																name="txtFATCAPlace" runat="server">
														</td>
													</tr>
													<tr>
														<td><input id="chkFATCAIncome" tabIndex="1" value="3" type="checkbox" name="chkFATCADetails"
																runat="server">
														</td>
														<td><label for="chkFATCAIncome">Are you a Tax Resident of any country other than India?</label>
														</td>
													</tr>--%>
                                            </table>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="4">
                                        <table style="width: 696px; height: 80px" id="tblEmailDetails" runat="server">
                                            <tr>
                                                <td style="width: 151px" valign="top"><strong>Email Details </strong>
                                                </td>
                                                <td></td>
                                                <td></td>
                                            </tr>
                                            <tr>
                                                <td style="width: 151px; height: 20px" valign="top">Group Name</td>
                                                <td style="height: 20px">
                                                    <select style="width: 168px" id="lstGroup" onchange="" name="lstGroup" runat="server">
                                                        <option selected></option>
                                                    </select></td>
                                                <td>
                                                    <input id="ChkEStatement" type="checkbox" name="ChkEStatement" runat="server">
                                                    <label for="ChkEStatement">
                                                        Subscribe for Estatement</label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="width: 151px" valign="top">Compression</td>
                                                <td>
                                                    <select style="width: 95px" id="lstCompression" name="lstCompression" runat="server">
                                                        <option selected value="N">No</option>
                                                        <option value="Y">Yes</option>
                                                    </select></td>
                                                <td>
                                                    <input id="chkSignPDFDigitally" type="checkbox" name="chkCopyDivBank" runat="server">&nbsp;Sign 
														PDF Digitally</td>
                                            </tr>
                                            <tr>
                                                <td style="width: 151px" valign="top">Report Format</td>
                                                <td>
                                                    <select style="width: 96px" id="lstReportFormat" onchange="lstReportFormatOnClick();" name="lstReportFormat"
                                                        runat="server">
                                                        <option selected value="0">-- Select --</option>
                                                        <option value="P">PDF</option>
                                                        <option value="H">HTML</option>
                                                        <option value="T">TEXT</option>
                                                    </select></td>
                                                <td>
                                                    <input id="chkEncPDFWithPWD" type="checkbox" name="chkEncPDFWithPWD" runat="server">&nbsp;Encrypt 
														PDF with PWD</td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <p class="clsContentText">
                            <table style="display: block; color: #ffffff" id="Table1" class="clsTabSelected" border="0"
                                cellspacing="0" cellpadding="0" width="100%">
                                <tr>
                                    <td height="22" valign="top">
                                        <p align="left">
                                            <asp:Label ID="lblStatus" runat="server" Font-Bold="True" Font-Size="XX-Small" Width="136px"
                                                ForeColor="Black" EnableViewState="true"></asp:Label><asp:Label ID="lblMsgForm" runat="server" Font-Bold="True" Font-Size="XX-Small" Width="176px"
                                                    ForeColor="Black" EnableViewState="False"></asp:Label><asp:Label ID="lblClient" runat="server" Font-Bold="True" Font-Size="XX-Small" Width="80px"
                                                        ForeColor="Black" EnableViewState="False"></asp:Label><input id="chkRegisterOnly" tabindex="48" type="checkbox" name="chkRegisterOnly" runat="server">
                                            <asp:Label ID="lblRegisterOnly" runat="server" Font-Bold="True" Font-Size="XX-Small" Width="80px"
                                                ForeColor="Black" EnableViewState="False"> Register Only</asp:Label><input accesskey="s" style="width: 80px; height: 20px" id="cmdSaveDefaultValues" class="inputbutton"
                                                    onclick="getDefaultValues(document.all);" value="Set" type="button" name="cmdSaveDefaultValues" runat="server">
                                            <input accesskey="c" style="display: none; width: 80px; height: 20px" id="cmdClr" class="inputbutton"
                                                onclick="clearDefaultValues(document.all);" value="Clear" type="button" name="cmdClr"
                                                runat="server"><asp:Button AccessKey="B" ID="cmdUserAccount" TabIndex="200" runat="server" CssClass="inputButton"
                                                    Width="80px" Height="20px" Text=" Back"></asp:Button>
                                            <asp:Button AccessKey="B" ID="cmdRelase" TabIndex="200" runat="server" CssClass="inputButton"
                                                Width="56px" Height="20px" Text="Release"></asp:Button><input accesskey="S" style="width: 80px; height: 20px" id="cmdSave" class="inputButton"
                                                    tabindex="200" value="Save" onclick="return cmdSave_onClick()" type="submit" name="cmdSave" runat="server">
                                            <asp:Button AccessKey="N" ID="cmdAddNew" TabIndex="200" runat="server" CssClass="inputButton"
                                                Width="80px" Height="20px" Text="New "></asp:Button><input style="width: 19px; height: 22px" id="hdnPreviousTimeStamp" size="1" type="hidden"
                                                    name="hdnPreviousTimeStamp" runat="server"><input style="width: 18px; height: 22px" id="hdnDefaultValuesXml" size="1" type="hidden"
                                                        name="hdnDefaultValues" runat="server">&nbsp;<input style="width: 18px; height: 22px" id="hdnBenfStatusCode" size="1" type="hidden"
                                                            name="hdnBenfStatusCode" runat="server">&nbsp;<input style="width: 18px; height: 22px" id="hdnBankAcctNoChkMsg" size="1" type="hidden"
                                                                name="hdnBankAcctNoChkMsg" runat="server"><input style="width: 8px; height: 22px" id="hdnClientMode" size="1" type="hidden" name="hdnClientMode"
                                                                    runat="server"><input style="width: 8px; height: 22px" id="hdnDPMVersion" size="1" type="hidden" name="hdnDPMVersion"
                                                                        runat="server">
                                        </p>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="chkWarnings" tabindex="36" type="checkbox" name="chkWarnings" runat="server"><asp:Label ID="lblWarnigs" runat="server" Font-Bold="True" Font-Size="XX-Small" Width="88px"
                                            ForeColor="Black" EnableViewState="False">Warnings</asp:Label></td>
                                </tr>
                            </table>
                        </p>
                        <script language="javascript">tabs[0].click();</script>
                    </td>
                </tr>
            </table>
        </form>
    </div>
    <div style="border-right: #ffffcc 1px solid; border-top: #ffffcc 1px solid; z-index: 100; filter: CheckerBoard; left: 28px; visibility: hidden; border-left: #ffffcc 1px solid; border-bottom: #ffffcc 1px solid; position: absolute; top: 5px; background-color: #ffffcc"
        id="errorDialog" runat="server">
        <table id="TblerrorHeader">
            <tr>
                <th>
                    <font color="#0000f">Validation summary </font>
                </th>
                <th>
                    <a id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" href="#" name="DisplayErrDialog">V </a>
                </th>
            </tr>
            <tr>
                <th>
                    <table id="Tblerror" runat="server">
                    </table>
                </th>
            </tr>
        </table>
    </div>
    <div id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="z-index: 100; left: 200px; visibility: hidden; position: absolute; top: 10px; background-color: gainsboro">
        <table id="tblCategory">
            <tr>
                <th>
                    <font color="#00000">Select Category </font>
                </th>
            </tr>
        </table>
    </div>
</body>
</html>
