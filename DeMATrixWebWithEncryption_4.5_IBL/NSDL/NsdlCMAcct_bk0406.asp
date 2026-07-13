<%@ Page Language="c#" CodeBehind="NsdlCMAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.NsdlCMAcct" EnableEventValidation="false" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>Default</title>
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/DefaultValues.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="Scripts/CMAccnt.js"></script>
    <script language="Javascript" src="../Core/scripts/util.js"></script>
    <!--SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT-->
    <script language="Javascript" src="scripts/validations.js"></script>
    <script language="Javascript"> 	
        var accntType = "";
        var accntSubType = "";
        var XMLAccountTypes = "";
        var selectedCategoryTextBox;
        var selectedCategoryHidden;
        var bServerError = false;
        var bLoadDefaults;
        var XMLControlDetails = "";
        var SigrefNo = "";

        function imposeMaxLength(Object, MaxLen) {
            return (Object.value.length <= MaxLen);
        }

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
            //var RefNo = document.all("hdnRefNo").value;			

            if (retVal != null) {
                try {
                    document.all("txtPoaId").value = retVal.SchemeCode;
                    document.all("txtPoaId" + sRefNo).value = retVal.SchemeCode;
                }
                catch (e) { }

            }
            return;
        }

        function getSignatureClientId() {
            var SigClientId = document.all("lblClient").innerText;
            if (SigClientId.length > 16)
                return SigClientId.substring(8, 16);
            else
                return "";
        }

        function cmdSignatoryHelpList_onClick(sRefNo) {
            var oArg = null;
            var retVal = window.showModalDialog("../NSDL/FrameSignatoryHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtReference" + sRefNo).value = retVal.SignatoryId;
                document.all("txtSignatoryName" + sRefNo).value = retVal.SignatoryName
            }
        }

        function lstReportFormatOnClick() {
            if (document.all("lstReportFormat").value != "P") {
                document.all("chkSignPDFDigitally").checked = false;
                document.all("chkSignPDFDigitally").disabled = true;
                document.all("chkEncPDFWithPWD").checked = false;
                document.all("chkEncPDFWithPWD").disabled = true;
            }
            else {
                document.all("chkSignPDFDigitally").disabled = false;
                document.all("chkEncPDFWithPWD").disabled = false;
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
            //SBI CAP
            if (mCtrl.name == "txtITPANo")
                PANCtrl = "cmdVerifyPANFst";
            else if (mCtrl.name == "txtITPANo1")
                PANCtrl = "cmdVerifyPANFst1";
            else if (mCtrl.name == "txtSecPAN")
                PANCtrl = "cmdVerifyPANSec";
            else if (mCtrl.name == "txtTrdPAN")
                PANCtrl = "cmdVerifyPANTrd";

            document.getElementById(PANCtrl).disabled = false;
        }

        // Verify PAN
        function cmdVerifyPAN_onclick(mCtrl) {
            var PANCtrl = "";
            var PANHlderName = "";
            var PANDOB = "";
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
            //SBI CAP
            if (mCtrl.name == "cmdVerifyPANFst") {
                PANCtrl = "txtITPANo";
                PANHlderName = "txtHolderName";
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

            if (PANNo != "" && PANNo.length == 10)
                ValidatePANOnline(PANNo, 'NSDL', PANHldrName,PANfirsthldrDOB);
            else {
                alert("Invalid PAN Number, Enter valid PAN Number.");
                document.getElementById(PANCtrl).value = "";
                if (!document.getElementById(PANCtrl).disabled)
                    document.getElementById(PANCtrl).focus();
            }
            //alert("Unable to verify PAN online due to Digital Certificate details are not configured.");	

            mCtrl.disabled = true;
        }

        function cmdKYCCompliance_click() {
            var OArg = new Object();

            if (document.all("hdnSelectedItem").value == 0) {
                alert("KYC Compliance is allowed only for registered accounts.");
                return;
            }

            var strClientId = document.all("lblClient").innerText;
            var obj = new String();

            strClientId = strClientId.substring(8, 16);


            OArg.ClientId = strClientId;
            OArg.AcctId = document.all("hdnSelectedItem").value;
            OArg.FirstHolderName = document.all("txtName").value;
            OArg.SecondHolderName = "";
            OArg.ThirdHolderName = "";
            OArg.AcctType = "CM";

            window.showModalDialog("FrameKYCComplianceDetails.htm", OArg);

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
            //	retVal = window.showModalDialog("Signature.aspx",oArg);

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
                    alert("Invalid Mobile No. Please Enter 10 digit mobile no. starting with 8/9 . \nSMS is allowed only on valid mobile number.");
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


        function chkCopyDivBankOnclick() {
            if (document.all("chkCopyDivBank").checked) {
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

        function cmdAddNew_onClick() {
            var bConfirm;
            var sMessage;
            sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
            bConfirm = confirm(sMessage);
            return bConfirm;
        }

        function validateDates() {
            sDateErrors = "";
            if (document.all("txtRBIApprovalDate").value != "dd/mm/yyyy") {

                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtRBIApprovalDate").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {

                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {

                        sDateErrors = "Financial : RBI/IRDA Approval Date must be less or equal to Business Date.";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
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
            if (sDateErrors != "")
                return false;
            else
                return true;
        }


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
        function txtBillScheme_onChange() {
            document.getElementById("txtBillSchemeDesc").value = "";
        }
        function cmdCMSearch_onClick() {
            //var oArg = null;
            var oArg = new Object();
            var DpId = "";
            DpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
            //alert("DpId: "+DpId );
            oArg.DPId = DpId;
            var retVal = window.showModalDialog("CMBPIdHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtCMBPID").value = retVal.CMBPId;
                document.getElementById("txtName").value = retVal.CMName;
                document.getElementById("txtCCCMID").value = retVal.CCCMId;
                document.getElementById("txtCCID").value = retVal.CCId


                var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
                var szURL = "GetCMBPIDDetails.aspx?BP_ID=" + retVal.CMBPId;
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
                //if (objXmlDom.getElementsByTagName("RES/STATUS") != 'SUCCESS')
                //{
                //var err = objXmlDom.getElementsByTagName("RES/STATUS_DESCRIPTION");
                //alert ("Error " + err );
                //return	
                //}

                var node = objXmlDom.getElementsByTagName("RES/ADDRESS1");
                document.all("txtLAddress1").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/ADDRESS2");
                document.all("txtLAddress2").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/ADDRESS3");
                document.all("txtLAddress3").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/ADDRESS4");
                document.all("txtLAddress4").value = node.item(0).text;

                //SBI CAP
                if (node.item(0).text !== "" && node.item(0).text != null) {
                    SetValueForDropDown("ddlLAddress4", node.item(0).text);
                }
                var node = objXmlDom.getElementsByTagName("RES/PIN");
                document.all("txtLPIN").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/PHONE");
                document.all("txtLPhone").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/FAX");
                document.all("txtLFax").value = node.item(0).text;


                var node = objXmlDom.getElementsByTagName("RES/ADDRESS1");
                document.all("txtCAddress1").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/ADDRESS2");
                document.all("txtCAddress2").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/ADDRESS3");
                document.all("txtCAddress3").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/ADDRESS4");
                document.all("ddlCState").value = node.item(0).text;
                //SBI CAP	
                //if (node.item(0).text !== "" && node.item(0).text != null) {
                //    SetValueForDropDown("ddlCAddress4", node.item(0).text);
                //}
                var node = objXmlDom.getElementsByTagName("RES/PIN");
                document.all("txtCPIN").value = node.item(0).text;
                var node = objXmlDom.getElementsByTagName("RES/PHONE");
                document.all("txtCPhone").value = node.item(0).text;
            }
            return;
        }

        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
        function ddlpanflag_onChange() {
            if (document.all("ddlPan_Flag").value == "N" ) {
                alert("Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.");
            }

        }
        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END

        function cmdDivBankSearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtBnkName").value = retVal.BankName;
                //	+ "(" +retVal.BranchName  + ")";
                document.getElementById("txtBnkName").title = retVal.BankName
                    + "(" + retVal.BranchName + ")";
                //document.getElementById("txtBnkAddress0").value = retVal.BranchName;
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

        function populatelstAccntType() {

            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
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
                    e.type == "checkbox" ||
                    e.type == "radio") {
                    var retval = isChanged(e);
                    if (retval == true)
                        return true;
                }

                if (
                    e.name == "lstAddressPref" ||
                    e.name == "lstBnkAccntType" ||
                    e.name == "lstCBankAccntType" ||
                    e.name == "lstStatementFrequency") {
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
        function cmdSave_onClick() {
            var retval = true;
            document.all("cmdSave").style.display = "None";
            //Changes Start for SBI CAP
            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {
                document.getElementById("ddlCState").value = document.getElementById("ddlCState").value;
                document.getElementById("txtBnkAddress4").value = document.getElementById("ddlBnkAddress4").value;
                document.getElementById("txtLAddress4").value = document.getElementById("ddlLAddress4").value;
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
            var isOtherBankValid;
            var isFinancialBankValid;
            isValid = validateEntryForm();
            isDateValid = validateDates();
            isOtherBankValid = validate_OtherDetailTab_BankDetails();
            isFinancialBankValid = validate_FinancialTab_BankDetails();
            var isIFSCValid = Validate_IFSC();
            if (isValid && isDateValid && isIFSCValid && isOtherBankValid && isFinancialBankValid) {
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
                var msgPAN = "";

                if (document.getElementById("txtITPANo").value != "" && !document.getElementById("cmdVerifyPANFst").disabled)
                    msgPAN += "Financial Details: First holder PAN No\r\n";
                /*if(document.getElementById("txtSecPAN").value != "" && !document.getElementById("cmdVerifyPANSec").disabled)
                    msgPAN += "Holder/Nominee Details: Second holder PAN No\r\n";
                if(document.getElementById("txtTrdPAN").value != "" && !document.getElementById("cmdVerifyPANTrd").disabled)
                    msgPAN += "Holder/Nominee Details: Third holder PAN No\r\n";*/

                if (msgPAN != "") {
                    msgPAN = "Please verify following PAN Nos:\r\n\n" + msgPAN;
                    alert(msgPAN);
                    document.all("cmdSave").style.display = "inline";
                    return false;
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
        //----------------
        function clearErrorTable() {
            var oTable;
            oTable = document.all("Tblerror");
            for (curr_row = oTable.rows.length - 1; curr_row >= 0; curr_row--) {
                oTable.deleteRow(curr_row);
            }
        }
        function cmdRemoveSignatory_onClick(targetRow) {
            oTable = document.all("tblSignatories");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }

        function cmdAddPOADetails_onClick(PoaId, category) {

            //NSDL POA
            var NSDLbusinessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            /*var sSecName = document.all("txtSecHolderName").value.trim()
            var sTrdName = document.all("txtTrdHolderName").value.trim()
        	
            var SecHldrFlag = false;
            var TrdHldrFlag = false;
        	
            if(sSecName == "")
            {
                 SecHldrFlag = true;
            }
            if(sTrdName == "")
            {
                 TrdHldrFlag = true;
            }*/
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

            /*if(SecHldrFlag == false && TrdHldrFlag== false )					
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>"		
        	
            if(SecHldrFlag == false && TrdHldrFlag== true )
                newCell.innerHTML = "<select name='lstH8olderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option></select>"		
            	
            if(SecHldrFlag == true && TrdHldrFlag== true )*/
            newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option></select>"

            newCell = newRow.insertCell();

            //newCell.innerHTML = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H' >Individual POA</option><option value='C' >Corporate POA</option></select>"
             
            newCell.innerHTML = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='H' >Individual POA</option><option value='C' >Corporate POA</option><option value='D' >DDPI</option></select>"  //20 june 2022 byp
           


            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT MaxLength='8' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' class = 'inputText' id='txtPoaId" + refNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + PoaId + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + refNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtRemarks' name = 'txtRemarks' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' >"
            newCell = newRow.insertCell();

            //NSDL POA Circular 
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtPOARegisterDt' name = 'txtPOARegisterDt' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtPOADeRegisterDt' name = 'txtPOADeRegisterDt' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemovePOADetails' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + id + ")' type='button' value='-' name='cmdRemovePOADetails'>";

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
                newCell.innerHTML = "<INPUT  MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' ReadOnly='True' class = 'inputText'  id='txtReference" + refNo + "' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = ''>"
                    + "&nbsp; <INPUT class='inputButton' id='cmdSignatoryHelpList' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + refNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";
            else
                newCell.innerHTML = "<INPUT  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@[]-:{}#$%^\")' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18'>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='255' onkeypress='eventHandler(\"STRING\",\"!*@[]-:{}#$%^\")' class = 'inputText' id='txtSignatoryName" + refNo + "' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class = 'inputText'  id='txtCategoryText' readonly  style='WIDTH: 200px; HEIGHT: 20px' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText'>"
                + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue'>";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtSigReference' name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + SigrefNo + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveSignatory'>";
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
                        //	document.getElementById("txtBnkName").value += "(" +sBranchName  + ")";
                        document.getElementById("txtBnkName").title = sBankName;
                        if (sBranchName.length != 0)
                            document.getElementById("txtBnkName").title += "(" + sBranchName + ")";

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
                    //charges Bank Details 
                    if (bOverwriteDefaultChargeBank) {
                        document.getElementById("txtCBankCode").value = sBankBranchCode;
                        document.getElementById("txtCBankName").value = sBankName;
                        if (sBranchName.length != 0)
                            document.getElementById("txtCBranchName").value = sBranchName;

                        //document.getElementById("txtCBankName").title = sBankName; 
                        document.getElementById("txtCMICR").value = sMICR;
                    }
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
        //cm
        function cmdCopyDetails_onclick() {
            var oArg = new Object();
            oArg.operation = "COPY_DETAILS";
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtShortName").focus();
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
                    document.getElementById("ddlCState").value
                        = node.getElementsByTagName("ADDRESS4").item(0).text

                    //SBI CAP
                    //SetValueForDropDown("ddlCAddress4",node.getElementsByTagName("ADDRESS4").item(0).text);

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
                    //+ "(" + node.getElementsByTagName("BRANCH").item(0).text + ")";	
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

            }
        }
        function cmdGroupSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameGroupHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtGroup").value = retVal.GroupName;
                document.getElementById("hdnGroupId").value = retVal.GroupId;
                ///document.getElementById("txtGroupId").value =  retVal.GroupId ;		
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
            document.all("hdnAcSubType").value = document.all("lstAcctSubType").value;
            var acctSubType = document.all("lstAcctSubType");
            var acctType = document.getElementById("lstAccntType");
            var secondHolderPanel = document.getElementById("pnlSecondHolderDetails");
            var thirdHolderPanel = document.getElementById("pnlThirdHolderDetails");
            if (acctType.value == 1 && acctSubType.value == 3) {

                secondHolderPanel.enabled = false;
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
        }
        function body_onload() {
            if (document.all("hdnCommand").value == "ADD") {
                document.all("ddlLCountry").value = "356";
                document.all("ddlCCountry").value = "356";
                document.all("ddlDState").value = "27";
            }
            if (document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlLCountry").value != "356") {
                    document.all("ddlDState").disabled = true;
                }
                else {
                    document.all("ddlDState").disabled = false;
                }
            }
            if (document.all("hdnCommand").value != "MODIFY" && document.all("hdnCommand").value != "VIEW") {
                ddlLCountry_onchange();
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
                document.all("chkSecondHolderAuthFlag").style.display = "none";
                document.all("chkThirdHolderAuthFlag").style.display = "none";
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
                    }
                }
            }
            EnableIPVDetails();
            lstReportFormatOnClick();
            if (document.all("hdnCommand").value == "VIEW") {
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;

                // Name -: SiddheshG| 04/02/2025|Circular HUF 
                document.all("Label1sf").style.display = "inline";
                document.all("txtboxSfxs").style.display = "inline";
                document.all("txtboxSfxs").readOnly = "readonly";
            }

            if (bLoadDefaults) {
                loadDefaultValues();
            }

            if (document.all("hdnClientId").value != "" && document.all("hdnClientMode").value != "VIEW_EXST") {
                document.all("cmdViewreport").disabled = false;
                LoadControlDetails(document.all("hdnClientId").value);
            }

            try { InitializeMenuArea(); } catch (e) { }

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

            populatelstAccntType();
            if (bLoadDefaults) {
                loadDefaultValues();
            }
            addhandlers(document.forms[0].all);
            if (bServerError) {
                var errDlg = document.getElementById('errorDialog');
                errDlg.style.visibility = "visible";
            }
            lstAccntType_onchange();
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
            //document.all("imgClientSign").src="";
            //document.all("imgPoaSign").src="";
            //}
            // 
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

            GetKRAStatus('txtITPANo', 'spnFirstHldrPanKraStatus');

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

            //Changes Start for SBI CAP
            try {
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {

                    document.getElementById("divState").innerHTML = "State";
                    document.getElementById("divLocality").innerHTML = "Locality/City";

                    document.getElementById("ddlCState").disabled = document.getElementById("ddlCState").readOnly;
                    document.getElementById("ddlBnkAddress4").disabled = document.getElementById("txtBnkAddress4").readOnly;
                    document.getElementById("ddlLAddress4").disabled = document.getElementById("txtLAddress4").readOnly;
                    document.getElementById("txtITPANo1").readOnly = document.getElementById("txtITPANo").readOnly;
                    document.getElementById("cmdVerifyPANFst1").disabled = document.getElementById("cmdVerifyPANFst").disabled;

                    if (document.getElementById("ddlCState").value !== "" && document.getElementById("ddlCState").value !== null) {
                        SetValueForDropDown("ddlCState", document.getElementById("ddlCState").value);
                    }
                    SetValueForDropDown("ddlBnkAddress4", document.getElementById("txtBnkAddress4").value);
                    SetValueForDropDown("ddlLAddress4", document.getElementById("txtLAddress4").value);
                    document.getElementById("txtITPANo1").value = document.getElementById("txtITPANo").value;

                    document.getElementById("ddlCState").style["display"] = "none";
                    document.getElementById("txtBnkAddress4").style["display"] = "none";
                    document.getElementById("txtLAddress4").style["display"] = "none";
                    document.getElementById("tdPanMain").style["display"] = "none";
                    document.getElementById("tdPanMain1").style["display"] = "none";

                    //document.getElementById("ddlCAddress4").style["display"] = "inline";
                    document.getElementById("ddlBnkAddress4").style["display"] = "inline";
                    document.getElementById("ddlLAddress4").style["display"] = "inline";
                    document.getElementById("tdPanNew").style["display"] = "inline";
                    document.getElementById("tdPanNew1").style["display"] = "inline";

                    GetKRAStatus('txtITPANo1', 'spnFirstHldrPanKraStatus1');
                }

                //Changes End for SBI CAP 
                if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159')) {
                    document.getElementById("tdKYCRefNo").style.display = "inline";
                }
            }
            catch (ex) {
                stoperror();
            }
        }

        function stoperror() {
            return true;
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
                    //alert(1);
                    sImgLink = document.all("imgClientSign").src;
                    document.all("imgClientSign").src = sImgLink;
                    document.getElementById("lblSigFilePath").innerText = retVal.SigFilePath;
                    if (retVal.SigFilePath != "")
                        alert("Please use attach option to upload file.");
                }
                else if (sSigType == "POA") {
                    //alert(2);
                    sImgLink = document.all("imgPoaSign").src;
                    document.all("imgPoaSign").src = sImgLink;
                }
            }
        }
        function lstPDPM_onChange() {
            if (document.all("lstPDPM").value == 'C')
            // Cash 	
            {
                document.getElementById("txtPDChequeAmount").value = "";
                document.getElementById("txtPDChequeNumber").value = "";
                document.getElementById("txtPDBankName").value = "";
                document.getElementById("txtPDChequeAmount").readOnly = true;
                document.getElementById("txtPDChequeNumber").readOnly = true;
                document.getElementById("txtPDBankName").readOnly = true;
                document.getElementById("txtPDCash").readOnly = false;
                document.getElementById("txtPDCash").disabled = false;

            }
            if (document.all("lstPDPM").value == 'Q') {
                // Cheque 		
                document.getElementById("txtPDCash").value = "";
                document.getElementById("txtPDChequeAmount").readOnly = false;
                document.getElementById("txtPDChequeNumber").readOnly = false;
                document.getElementById("txtPDBankName").readOnly = false;
                document.getElementById("txtPDCash").readOnly = true;
            }

            if (document.all("lstPDPM").value == 'B') {
                // Both
                document.getElementById("txtPDChequeAmount").readOnly = false;
                document.getElementById("txtPDChequeNumber").readOnly = false;
                document.getElementById("txtPDBankName").readOnly = false;
                document.getElementById("txtPDCash").readOnly = false;
            }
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


                    document.all("ddlCState").value
                        = document.all("txtLAddress4").value;

                    //SBI CAP
                    //if (document.getElementById("ddlLAddress4").value !== "" && document.getElementById("ddlLAddress4").value !== null) {
                    //    SetValueForDropDown("ddlCAddress4", document.getElementById("ddlLAddress4").value);
                    //}
                    //PMLA
                    SetValueForDropDown("ddlCCountry", document.getElementById("ddlLCountry").value);

                    document.all("txtCPIN").value
                        = document.all("txtLPIN").value;
                    document.all("txtCPhone").value
                        = document.all("txtLPhone").value;
                }
                else {
                    document.all("txtCaddress1").value = "";
                    document.all("txtCaddress2").value = "";
                    document.all("txtCaddress3").value = "";
                    document.all("ddlCState").value = "";
                    //SBI CAP
                    //document.getElementById("ddlCAddress4").value="";
                    document.getElementById("ddlCCountry").value = "";

                    document.all("txtCPIN").value = "";
                    document.all("txtCPhone").value = "";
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
            catch (e) {
            }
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



        function txtContactPerson_onChange() {
            if (!ValidateName(document.all("txtContactPerson").value)) {
                alert("Invalid Contact Person Name");
                document.all("txtContactPerson").value = "";
                document.all("txtContactPerson").focus();
            }
        }

        function txtLAddress4_onChange() {
            if (!ValidateName(document.all("txtLAddress4").value)) {
                alert("Invalid State");
                document.all("txtLAddress4").value = "";
                document.all("txtLAddress4").focus();
            }
        }

        function txtCAddress3_onChange() {
            if (!ValidateName(document.all("txtCAddress3").value)) {
                alert("Invalid City");
                document.all("txtCAddress3").value = "";
                document.all("txtCAddress3").focus();
            }
        }

        function txtLAddress3_onChange() {
            if (!ValidateName(document.all("txtLAddress3").value)) {
                alert("Invalid City");
                document.all("txtLAddress3").value = "";
                document.all("txtLAddress3").focus();
            }
        }

        function ddlCState_onChange() {
            if (!ValidateName(document.all("ddlCState").value)) {
                alert("Invalid State");
                document.all("ddlCState").value = "";
                document.all("ddlCState").focus();
            }
        }

        function txtName_onChange() {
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

        /// Get POA Signature
        function getPOASignatureMPOA() {
            var ClientId = "";
            var AcctId = document.all("hdnSelectedItem").value;;
            var POAId = "";
            ClientId = document.all("hdnClientId").value;
            //alert(ClientId);
            if (AcctId == '' && ClientId == '') {
                //alert('Either account id or POA id is missing');
                return;
            }
            if (ClientId != "") {
                document.all("frmPOASignature").src = "../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + ClientId;

            }
        }

        /*function LoadControlDetails()
         {
              var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
            var sURL = "FRM_DescriptionByCode.aspx?MODE=GETINFO&CODE=CLIENTMODIFICATIONS&CODE_VALUE="+"10000029";  
            objHTTP.Open('POST',sURL,false)
            	
            objHTTP.Send();
            var szReply = objHTTP.ResponseText;	
    	
              var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
        	
            if(!objXMLDOM.loadXML(szReply))
            {		
                var Err = "Changed Control Details XML incorrect" ;
                alert(Err);		
            }
            else
            {
                var nodes = objXMLDOM.getElementsByTagName("CTL");	
                for(var i=0 ; i < nodes.length ; i++)
                {				
                    var oElement;
                    try
                    {
                        document.all(nodes.item(i).text).style.background="cyan";							
                    }catch(e)
                    {}
                }
            }
        }*/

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
        //Function added to disable right click function on signature IFrames
        function disableContextMenu() {
            window.frames["frmClientSignature"].document.oncontextmenu = function () { return false; };
            window.frames["frmPOASignature"].document.oncontextmenu = function () { return false; };
        }

        function btncmacctmobholder_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtisdcodecm").value = retVal.ISDCode;
            }
        }

        //sanjay
        //Validation For NWDate Mandatory
        function OnNetWorthEnter(txtNetWorth) {
            var EnteredValue = txtNetWorth.value;
            var NetworthDt = document.getElementById("txtNetWorthDt");
            
            if (EnteredValue != '') {
                if (document.all("txtNetWorthDt").value == "dd/mm/yyyy")
                {
                    alert('Net Worth Date Mandatory.');
                    NetworthDt.focus();
                }                
            }
        }

        //sanjay
        //Validation For Mob No
        function validateMobileNo() {
            var mobileformat = /^(\+\d{1,3}[- ]?)?\d{10}$/;
            //var mobileformat = /^[1-9]{1}[0-9]{9}$/;
            if (document.all("txtFstMobileNo").value != "") {
                if (!mobileformat.test(document.all("txtFstMobileNo").value)) {
                    alert("You have entered an invalid Mobile Number!");
                    return false;
                }
            }
        }
        //End

    </script>
    <style type="text/css">
        .auto-style1 {
            width: 267px;
        }
    </style>
</head>
<body class="body" leftmargin="0" topmargin="0" onload="body_onload();">
    <p>
&nbsp;</p>
    <div style="z-index: 1; position: absolute; width: 95%; visibility: visible; top: 10px; left: 30px">
        <input id="hdnHelpFileName" style="width: 105px; height: 19px" type="hidden" size="12"
            value="../NSDL/Help/1033/help_AccountEntry.htm">
        <table width="100%" align="center" border="0">
            <tr>
                <td align="center">
                    <asp:Label ID="lblTitle" runat="server" CssClass="PageTitle" Width="413px" Font-Size="X-Small"
                        Font-Bold="True">Clearing Member Account </asp:Label></td>
            </tr>
            <tr>
                <td>
                    <form id="NsdlInvAcct" method="post" runat="server">
                        <input id="hdnStatusCode" style="width: 129px; height: 19px" type="hidden" size="16" value="-1"
                            name="hdnStatusCode" runat="server">
                        <table class="clsTabSelected" id="idTabs" style="display: block; color: #ffffff" cellspacing="0"
                            cellpadding="0" width="95%" border="0">
                            <tbody>
                                <tr valign="middle">
                                    <td class="clsTab" id="tabs" onclick="fnTabClick('0');setFocusOnControl(txtBranchCode);"
                                        width="15%">
                                        <div id="tbGeneral">
                                            General&nbsp;
                                            <input style="width: 0px; height: 0px" accesskey="1" onclick="this.blur(); fnTabClick('0'); setFocusOnControl(cmdBranchSearch);"
                                                type="button">
                                            <font face="Verdana"></font>
                                        </div>
                                    </td>
                                    <td class="clsTab" id="tabs" onclick="fnTabClick('1');setFocusOnControl(txtLAddress1)"
                                        width="15%">
                                        <div id="tbAddresses">
                                            &nbsp;Addresses
                                            <input style="width: 0px; height: 0px" accesskey="2" onclick="this.blur(); fnTabClick('1'); setFocusOnControl(txtLAddress1);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td class="clsTab" id="tabs" onclick="fnTabClick('2');setFocusOnControl(txtBnkAccntNo)"
                                        width="25%">
                                        <div id="tbFinancialDetails">
                                            &nbsp;Financial Details
                                            <input style="width: 0px; height: 0px" accesskey="3" onclick="this.blur(); fnTabClick('2'); setFocusOnControl(txtBnkAccntNo);"
                                                type="button">
                                            <font face="Verdana"></font>
                                        </div>
                                    </td>
                                    <td class="clsTab" id="tabs" onclick="fnTabClick('3');setFocusOnControl(cmdAddSignatory);"
                                        width="20%">
                                        <div id="tbSignatories">
                                            &nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Signatories</nobr></font>
                                            <input style="width: 0px; height: 0px" accesskey="4" onclick="this.blur(); fnTabClick('3'); setFocusOnControl(cmdAddSignatory);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td class="clsTab" id="tabs" style="height: 39px" onclick="fnTabClick1('4');" width="10%">
                                        <div id="tbPOADetails">
                                            &nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;POA Details</nobr></font>
                                            <input style="width: 0px; height: 0px" accesskey="5" onclick="this.blur(); fnTabClick1('4');"
                                                type="button">
                                        </div>
                                    </td>
                                    <td class="clsTab" id="tabs" onclick="fnTabClick('5');setFocusOnControl(cmdBillScheme)"
                                        width="20%">
                                        <div id="tbOtherDetails">
                                            &nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Other Details</nobr></font>
                                            <input style="width: 0px; height: 0px" accesskey="5" onclick="this.blur(); fnTabClick('5'); setFocusOnControl(cmdBillScheme);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td class="clsTab" width="5%">&nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top" colspan="8" height="1">&nbsp;
                                        <input id="hdnClientId" style="width: 52px; height: 19px" type="hidden" size="3" name="hdnClientId"
                                            runat="server">
                                        <input id="RptXml" style="width: 32px; height: 19px" type="hidden" size="1" name="RptXml"
                                            runat="server"><input id="ExportType" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                                                value="PDF" name="ExportType" runat="server">
                                        <input id="hdnDocTypeCode" style="width: 24px; height: 19px" type="hidden" size="1" name="hdnDocTypeCode"
                                            runat="server"><input id="hdnInwardMandetory" style="width: 24px; height: 19px" type="hidden" size="1"
                                                name="hdnInwardMandetory" runat="server">
                                        <input id="hdnRefNoPOA" style="width: 24px; height: 19px" type="hidden" name="hdnRefNoPOA"
                                            runat="server">
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <table id="tabContent" cellspacing="0" cellpadding="0" width="100%" border="0">
                            <tbody>
                                <tr>
                                    <td style="width: 173px"></td>
                                    <td class="InputLable" colspan="4">
                                        <input id="chkGetDivBankDetails" tabindex="1" type="checkbox" name="chkGetDivBankDetails"
                                            runat="server" style="display: none">
                                        <input id="chkGetChargeBankDetails" tabindex="1" type="checkbox" name="chkGetChargeBankDetails"
                                            runat="server">&nbsp;Get Charge Bank 
											details&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input class="InputButton" id="cmdViewreport" style="width: 110px; height: 20px" onclick="return cmdView_Onclick();"
                                                tabindex="22" type="submit" value="Modified Details" name="cmdViewreport" runat="server"></td>
                                    <td colspan="4">
                                        <input class="inputButton" id="cmdCopyDetails" style="width: 80px; height: 20px" onclick="cmdCopyDetails_onclick()"
                                            tabindex="6" type="button" value="Copy Details" name="cmdCopyDetails" runat="server"></td>
                                </tr>
                                <tr>
                                    <td class="InputLable" width="12%">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                                    <td width="12%"></td>
                                    <td width="7%"></td>
                                    <td width="20%"></td>
                                    <td width="12%"></td>
                                    <td width="12%"></td>
                                    <td width="12%"></td>
                                    <td width="12%"></td>
                                </tr>
                                <tr>
                                    <td class="InputLable">Branch&nbsp;&nbsp;&nbsp;</td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtBranchCode" TabIndex="1" runat="server" CssClass="inputText" Width="55px"
                                            MaxLength="6" Height="20px"></asp:TextBox>&nbsp;<asp:TextBox ID="txtBranch" TabIndex="-1" runat="server" CssClass="inputText" Width="145px" Font-Size="Smaller"
                                                Height="20px" ReadOnly="True"></asp:TextBox>&nbsp;<input class="InputButton" id="cmdBranchSearch" style="width: 20px; height: 20px" onclick="cmdBranchSearch_onclick();"
                                                    tabindex="2" type="button" value="..." name="cmdBranchSearch" runat="server">
                                        <font color="red">*<font color="red">*</font></font>
                                    </td>
                                    <td>Form No /Inward Id
                                    </td>
                                    <td colspan="4">
                                        <asp:TextBox ID="txtARN" TabIndex="6" runat="server" CssClass="InputText" Width="100px" Height="20px"
                                            Columns="10" MaxLength="20"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td class="InputLable">Short Name</td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtShortName" TabIndex="3" runat="server" CssClass="InputText" Width="145px"
                                            MaxLength="16" Height="20px"></asp:TextBox>&nbsp;<font color="red">*<font color="red">*</font></font></td>
                                    <td id="tdPanNew" style="display: none">PAN No.<br>
                                        <span id="spnFirstHldrPanKraStatus1" style="color: red"></span>
                                    </td>
                                    <td id="tdPanNew1" style="display: none">
                                        <asp:TextBox ID="txtITPANo1" TabIndex="43" runat="server" CssClass="InputText" Width="106" MaxLength="30"
                                            Height="20px" onchange="txtPAN_onChange(this)" onblur="CopyTo(this.value,'txtITPANo');GetKRAStatus('txtITPANo1','spnFirstHldrPanKraStatus1');"></asp:TextBox><font color="red">*<input class="inputButton" id="cmdVerifyPANFst1" style="width: 40px; height: 20px" accesskey="G"
                                                onclick="cmdVerifyPAN_onclick(this)" tabindex="44" type="button" value="Verify" name="cmdVerifyPANFst1"></font>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">  </td>

                                    <td>Account Type</td>
                                    <td valign="top" colspan="4">
                                        <select id="lstAccntType" style="width: 136px" tabindex="7" onchange="lstAccntType_onchange()"
                                            name="lstAccntType" runat="server">
                                            <option selected></option>
                                        </select>&nbsp;<font color="red">*<font color="red">*</font></font></td>
                                </tr>
                                <tr>
                                    <td>CM&nbsp; BP ID</td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtCMBPID" TabIndex="4" runat="server" CssClass="Inputtext" Width="145px" MaxLength="8"
                                            Height="20px"></asp:TextBox>&nbsp;<input class="InputButton" id="cmdCMSearch" style="width: 20px; height: 20px" onclick="cmdCMSearch_onClick()"
                                                tabindex="4" type="button" value="..." name="cmdBranchSearch" runat="server">&nbsp;<font color="red">*</font></td>
                                    <td>Account Sub Type</td>
                                    <td colspan="4">
                                        <select id="lstAcctSubType" style="width: 136px" tabindex="8" onchange="lstAcctSubType_onChange()"
                                            name="lstAcctSubType" runat="server">
                                            <option selected></option>
                                        </select></td>
                                </tr>
                                <tr>
                                    <td>Name</td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtName" TabIndex="5" runat="server" CssClass="InputText" Width="247px" MaxLength="45"
                                            Height="20px" Columns="135"></asp:TextBox><font color="red">*<font color="red">*</font></font></td>
                                    <td>Introducer</td>
                                    <td colspan="4">
                                        <asp:TextBox ID="txtIntroducerRefID" TabIndex="9" runat="server" CssClass="InputText" Width="134px"
                                            MaxLength="8" Height="20px"></asp:TextBox>&nbsp;<input class="InputButton" id="cmdClientSearch" style="width: 20px; height: 20px" onclick="cmdClientSearch_onclick();"
                                                tabindex="9" type="button" value="..." name="cmdClientSearch" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>CC CM ID
                                    </td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtCCCMID" TabIndex="-1" runat="server" CssClass="inputText" Width="147px" Height="20px"
                                            Enabled="False"></asp:TextBox></td>
                                    <td>Group</td>
                                    <td colspan="4">
                                        <input class="inputtext" id="hdnGroupId" style="width: 48px; height: 20px" tabindex="9"
                                            maxlength="9" size="2" name="hdnGroupId" runat="server">
                                        <asp:TextBox ID="txtGroup" TabIndex="9" runat="server" CssClass="InputText" Width="81px" MaxLength="50"
                                            Height="20px" ReadOnly="True"></asp:TextBox>&nbsp;<input class="InputButton" id="cmdGroupSearch" style="width: 20px; height: 20px" onclick="cmdGroupSearch_onclick();"
                                                tabindex="10" type="button" value="..." name="cmdGroupSearch" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>CC ID</td>
                                    <td>
                                        <asp:TextBox ID="txtCCID" TabIndex="-1" runat="server" CssClass="inputText" Width="147px" Height="20px"
                                            ReadOnly="True" Enabled="False"></asp:TextBox></td>
                                    <td>
                                        <input id="hdnAcSubType" style="width: 21px; height: 19px" type="hidden" size="1" name="hdnAcSubType"
                                            runat="server">
                                        <input id="hdnAcType" style="width: 21px; height: 19px" type="hidden" size="1" name="hdnAcType"
                                            runat="server"><input id="hdnBoStatus" style="width: 24px; height: 19px" type="hidden" size="1" name="hdnBoStatus"
                                                runat="server"></td>
                                    <td>MAPIN ID</td>
                                    <td colspan="4">
                                        <asp:TextBox ID="txtFstMapinId" TabIndex="12" runat="server" CssClass="InputText" Width="80px"
                                            MaxLength="9" Height="20px" Columns="135"></asp:TextBox></td>
                                </tr>
                                <%--/////By sanju changes  for new circular on date 22/07/2021
                                    Start--%>
                                    <TR>   <%--SiddheshG|Suffix_Circular_Start--%>
										<TD>                                                
                                         <asp:Label ID="Label1sf" runat="server" Style="display:none" >Suffix</asp:Label>                                 
                                        </TD>
										<TD>
                                          <asp:TextBox ID="txtboxSfxs" TabIndex="5" runat="server" Style="display:none" Width="256px" CssClass="InputText"
                                                                        MaxLength="10" Height="20px" Columns="135"></asp:TextBox>
										</TD>
                                         <%--SiddheshG|Suffix_Circular_End--%>
										<TD></TD>
										<TD>LEI No.</TD>
										<TD colSpan="4"><asp:textbox id="txtLEINo" tabIndex="12" runat="server" CssClass="InputText" Width="80px"
												MaxLength="20" Height="20px" Columns="135"></asp:textbox></TD>
									</TR>
                                    <tr>
                                        <td></td>
                                        <td></td>
                                        <td></td>
                                        <td style="height: 21px">Gross Annual Income Range</td>
                                        <td style="height: 21px" colspan="4"><asp:DropDownList Style="heigth: 20px" ID="ddlGIncomeRange" TabIndex="7" Width="150" runat="server">
                                                                          </asp:DropDownList></td>
                                   </tr>
                                    <tr>
                                        <td></td>
                                        <td></td>
                                        <td></td>
                                        <td style="height: 21px">Net Worth</td>
                                        <td style="height: 21px" colspan="4"><asp:TextBox ID="txtNetWorth" TabIndex="-1" runat="server" Width="100px" CssClass="InputText"
                                                MaxLength="15" Height="20px" Columns="10" onchange="OnNetWorthEnter(this)"></asp:TextBox></td>
                                </tr>
                                 <tr>
                                        <td></td>
                                        <td></td>
                                        <td></td>
                                        <td style="height: 21px">Net Worth Date</td>
                                        <td style="height: 15px" colspan="4"> <%--<asp:TextBox style="width: 78px; height: 20px" id="txtNetWorthDt" tabindex="6"
                                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtNetWorthDt"  runat="server"></asp:TextBox><font color="red">*</font>--%>
                                            <input style="width: 78px; height: 20px" id="txtNetWorthDt" class="inputText" tabindex="6"
                                            value="dd/mm/yyyy" maxlength="10" size="7" name="Text1" runat="server">
                                        </td>
                                </tr>
                                    <%--/////By sanju changes  for new circular on date 22/07/2021
                                    End--%>
                                <tr>
                                    <td style="display: none" colspan="3">
                                        <input id="chkBSDA" tabindex="5" type="checkbox" value="" name="chkBSDA" runat="server">Basic 
											Service Demat Account
											<br>
                                        <span style="display: none">
                                            <input id="chkRGESS" tabindex="5" type="checkbox" value="" name="chkRGESS" runat="server">Rajiv 
												Gandhi Equity Savings Scheme</span></td>
                                    <td>
                                        <!--Aadhar Id (1st Holder)-->
                                    </td>
                                    <td colspan="2">
                                        <input id="txtAadharIdFirstHolder" tabindex="13" maxlength="12" name="txtAadharIdFirstHolder"
                                            class="inputtext" style="display: none; height: 20px" runat="server"></td>
                                    <td class="">Risk Category</td>
                                    <td class="" colspan="3">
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
                                    <td>
                                        <div id="DIVStatus" style="width: 106px; display: inline; height: 18px" runat="server"
                                            ms_positioning="FlowLayout">
                                            Beneficiary Status
                                        </div>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtBeneficiaryStatus" runat="server" CssClass="inputText" Height="20px" ReadOnly="True"
                                            Enabled="False"></asp:TextBox></td>
                                    <td></td>
                                    <td>
                                        <input id="hdnSelectedItem" style="width: 60px; height: 19px" type="hidden" size="4" name="hdnSelectedItem"
                                            runat="server"><input id="hdnCommand" style="width: 18.62%; height: 19px" type="hidden" size="5" name="hdnCommand"
                                                runat="server"></td>
                                    <td colspan="4"></td>
                                </tr>
                                <tr>
                                    <td>
                                        <div id="DivAcOpen" style="width: 106px; display: inline; height: 18px" runat="server"
                                            ms_positioning="FlowLayout">
                                            A/c Opening Date
                                        </div>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtAcctOpeningDate" TabIndex="-1" runat="server" CssClass="InputText" Width="91px"
                                            Height="20px" ReadOnly="True" Columns="10" Enabled="False"></asp:TextBox></td>
                                    <td></td>
                                    <td></td>
                                    <td colspan="4"></td>
                                </tr>
                                <tr>
                                    <td>
                                        <div id="DivAcClose" style="width: 106px; display: inline; height: 18px" runat="server"
                                            ms_positioning="FlowLayout">
                                            A/c Closure Date
                                        </div>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtAcctClosureDate" runat="server" CssClass="inputText" Height="20px" ReadOnly="True"
                                            Enabled="False"></asp:TextBox></td>
                                    <td></td>
                                    <td></td>
                                    <td colspan="4"></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td id="tdCommodity" colspan="7">
                                        <input id="chkCommodityFlag" tabindex="18" type="checkbox" value="" name="chkCommodityFlag"
                                            runat="server">&nbsp;Account for holding and dealing in electronic 
											warehouse receipts</td>
                                </tr>
                                <tr>
                                    <td colspan="7"></td>
                                </tr>
                                <tr>
                                    <td colspan="7">&nbsp;</td>
                                </tr>
                            </tbody>
                        </table>
                        <table id="tabContent" style="width: 726px; height: 159px" cellspacing="0" cellpadding="0"
                            width="726" border="0">
                            <tr>
                                <td colspan="3">
                                    <p><strong>Local Address</strong></p>
                                </td>
                                <td></td>
                                <td colspan="3"><strong>Correspondence&nbsp;Address
                                    <input id="chkCopyToCAddress" onclick="CopyLocalAddress()" tabindex="24" type="checkbox"
                                        name="chkCopyToCAddress"></strong>Same as Local Address</td>
                            </tr>
                            <tr>
                                <td></td>
                                <td colspan="2"></td>
                                <td>&nbsp;</td>
                                <td class="auto-style1"></td>
                                <td colspan="2"></td>
                            </tr>
                            <tr>
                                <td>Bldg/Street</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress1" TabIndex="17" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox><font color="red">*</font></td>
                                <td></td>
                                <td class="auto-style1">Contact Person</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtContactPerson" TabIndex="24" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="45" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress2" TabIndex="18" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td></td>
                                <td class="auto-style1">Bldg/Street</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress1" TabIndex="25" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>City</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress3" TabIndex="19" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td></td>
                                <td class="auto-style1">Area/Locality</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress2" TabIndex="26" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>State</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLAddress4" TabIndex="20" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox>
                                    <asp:DropDownList ID="ddlLAddress4" runat="server" Style="display: none"></asp:DropDownList>
                                    <font color="red">*</font></td>
                                <td></td>
                                <td class="auto-style1">City</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress3" TabIndex="27" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>PIN</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLPIN" TabIndex="21" runat="server" CssClass="inputtext" Width="92px" MaxLength="6"
                                        Height="20px"></asp:TextBox><font color="red">*</font></td>
                                <td></td>
                                <td class="auto-style1">City/State</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCAddress4" TabIndex="28" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td colspan="2"></td>
                                <td></td>
                                <td class="auto-style1">State(for GST)</td>
                                <td colspan="2">
                                    <asp:DropDownList ID="ddlCState" runat="server"></asp:DropDownList><font color="red">*</font>
                                </td>
                            </tr>
                            <tr class="pmlaSupport">
                                <td>Country
                                </td>
                                <td colspan="2">
                                    <asp:DropDownList ID="ddlLCountry" Style="heigth: 20px" Width="150" onchange="ddlLCountry_onchange()" runat="server"></asp:DropDownList></td>
                                <td></td>
                                <td class="auto-style1">Country
                                </td>
                                <td colspan="2">
                                    <asp:DropDownList ID="ddlCCountry" Style="heigth: 20px" Width="150" runat="server"></asp:DropDownList></td>
                            </tr>
                            <tr class="pmlaSupport">
                                <td>State for(DPM)
                                </td>
                                <td colspan="2">
                                    <asp:DropDownList Style="heigth: 20px" ID="ddlDState" TabIndex="6" runat="server"></asp:DropDownList></td>
                            </tr>
                            <tr>
                                <td>Phone</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLPhone" TabIndex="22" runat="server" CssClass="InputText" Width="175px" MaxLength="24"
                                        Height="20px"></asp:TextBox></td>
                                <td></td>
                                <td class="auto-style1">PIN</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCPIN" TabIndex="29" runat="server" CssClass="InputText" Width="92px" MaxLength="6"
                                        Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>
                                    <p align="left">Fax</p>
                                </td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtLFax" TabIndex="23" runat="server" CssClass="InputText" Width="175px" MaxLength="24"
                                        Height="20px"></asp:TextBox></td>
                                <td></td>
                                <td class="auto-style1">Phone</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtCPhone" TabIndex="30" runat="server" CssClass="InputText" Width="175px" MaxLength="24"
                                        Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td></td>
                                <td colspan="2"></td>
                                <td></td>
                                <td class="auto-style1">Mobile No.</td>
                               <TD colSpan="2"><asp:TextBox class="auto-style2" id="txtisdcodecm" tabindex="9" size="6" MaxLength="6"
									value="91" name="txtISDCodecm" runat="server" Width="35px"></asp:TextBox>&nbsp;
                                   
                                   <input class="InputButton" id="btncmacctmobholder" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btncmacctmobholder_onclick()"
									tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">
                                   <asp:textbox id="txtFstMobileNo" tabIndex="31" runat="server" CssClass="InputText" Width="122px"
											MaxLength="10" Height="20px" onchange="validateMobileNo()"></asp:textbox>&nbsp;&nbsp;SMS<INPUT id="chkFstSMSFlag" onclick="OnSMSFlagChange('txtFstMobileNo', this)" tabIndex="31"
											type="checkbox" name="chkFstSMSFlag" runat="server"></TD>
                            </tr>
                            <tr>
                                <td>No Email Download To RTA</td>
                                <td colspan="3">
                                    <input id="chkFirstEmailRTA" tabindex="10" type="checkbox" name="chkFirstEmailRTA" checked
                                        runat="server"></td>
                                <td class="auto-style1">email</td>
                                <td colspan="2">
                                    <asp:TextBox ID="txtEmail" TabIndex="32" runat="server" CssClass="InputText" Width="175px" MaxLength="24"
                                        Height="20px"></asp:TextBox></td>
                            </tr>
                        </table>
                        <table id="tabContent" style="width: 686px; height: 283px" cellspacing="0" cellpadding="0"
                            width="686" border="0">
                            <tr>
                                <td align="left" width="123">Bank Acct No</td>
                                <td style="width: 259px" align="left">
                                    <asp:TextBox ID="txtBnkAccntNo" TabIndex="32" runat="server" CssClass="InputText" Width="120px"
                                        MaxLength="16" Height="20px"></asp:TextBox><font color="red">*</font></td>
                                <td>Account Type</td>
                                <td>
                                    <select id="lstBnkAccntType" style="width: 121px" tabindex="41" name="lstBnkAccntType" runat="server"
                                        onchange="return validate_FinancialTab_BankDetails();">
                                        <option selected></option>
                                    </select></td>
                            </tr>
                            <tr id="trIFSC">
                                <td style="width: 123px; height: 22px" align="left" width="123">IFSC</td>
                                <td style="height: 22px" align="left" colspan="3">
                                    <asp:TextBox ID="txtIFSC" TabIndex="33" runat="server" CssClass="InputText" Width="120px" MaxLength="11"
                                        Height="20px"></asp:TextBox>&nbsp;<input class="InputButton" id="cmdDivIFSCSearch" style="width: 20px; height: 20px" onclick="cmdDivIFSCSearch_onClick();"
                                            tabindex="34" type="button" value="..." name="cmdDivIFSCSearch" runat="server">
                                </td>
                            </tr>
                            <tr>
                                <td align="left" width="123">Bank Name</td>
                                <td style="width: 259px" align="left">
                                    <asp:TextBox ID="txtBnkName" TabIndex="34" runat="server" CssClass="InputText" Width="200px" onblur="return validate_FinancialTab_BankDetails();" MaxLength="35" Height="20px"></asp:TextBox>&nbsp;<input class="InputButton" id="cmdDivBankSearch" style="width: 20px; height: 20px" onclick="cmdDivBankSearch_onClick();"
                                        tabindex="35" type="button" value="..." runat="server"></td>
                                <td>MICR No</td>
                                <td>
                                    <asp:TextBox ID="txtBnkMICR" TabIndex="42" runat="server" CssClass="InputText" Width="106" MaxLength="9"
                                        Height="20px"></asp:TextBox></td>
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
                                <td align="left" width="123">Address:Branch&nbsp;&nbsp;</td>
                                <td style="width: 259px" align="left">
                                    <asp:TextBox ID="txtBnkAddress" TabIndex="36" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox><font color="red">*</font></td>
                                <td id="tdPanMain">PAN No.<br>
                                    <span id="spnFirstHldrPanKraStatus" style="color: red"></span>
                                </td>
                                <td id="tdPanMain1">
                                    <asp:TextBox ID="txtITPANo" TabIndex="43" runat="server" CssClass="InputText" Width="106" MaxLength="30"
                                        Height="20px" onchange="txtPAN_onChange(this)" onblur="GetKRAStatus('txtITPANo','spnFirstHldrPanKraStatus');"></asp:TextBox><font color="red">*<input class="inputButton" id="cmdVerifyPANFst" style="width: 40px; height: 20px" accesskey="G"
                                            onclick="return cmdVerifyPAN_onclick(this);" tabindex="44" type="button" value="Verify" name="cmdVerifyPANFst"></font></td>
                            </tr>
                            <%--/////By sanju changes  for new circular on date 22/07/2021
                                    Start--%>
                                <TR>
									<TD ></TD>
									<TD ></TD>
									<TD>PAN Flag</TD>
									<TD><asp:DropDownList Style="heigth: 20px" ID="ddlPan_Flag" TabIndex="7" Width="150" runat="server"  onchange="return ddlpanflag_onChange();">
                                          </asp:DropDownList></TD>
								</TR>
								<%-- Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94--%>
                                <%--/////By sanju changes  for new circular on date 22/07/2021
                                    End--%>
                            <tr>
                                <td align="left">Bldg</td>
                                <td style="width: 259px" align="left">
                                    <asp:TextBox ID="txtBnkAddress2" TabIndex="37" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td>Tax Deduct Status
                                </td>
                                <td>
                                    <asp:TextBox ID="txtDeductStatus" TabIndex="45" runat="server" CssClass="InputText" Width="106"
                                        MaxLength="20" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <div id="divLocality">Street</div>
                                </td>
                                <td style="width: 259px" align="left" height="24">
                                    <asp:TextBox ID="txtBnkAddress3" TabIndex="38" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox></td>
                                <td>SEBI&nbsp;Registration No.&nbsp;</td>
                                <td>
                                    <asp:TextBox ID="txtSebiRegNo" TabIndex="46" runat="server" CssClass="InputText" Width="106"
                                        MaxLength="24" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td style="height: 16px" align="left" width="123">
                                    <div id="divState">Area/Locality/City</div>
                                </td>
                                <td style="width: 259px; height: 16px" align="left">
                                    <asp:TextBox ID="txtBnkAddress4" TabIndex="39" runat="server" CssClass="InputText" Width="250px"
                                        MaxLength="36" Height="20px"></asp:TextBox>
                                    <asp:DropDownList runat="server" ID="ddlBnkAddress4" Style="display: none"></asp:DropDownList>
                                    <font color="red">*</font>
                                </td>
                                <td style="height: 16px" align="left" width="166">RBI/IRDA Ref No.</td>
                                <td style="height: 16px" align="left">
                                    <asp:TextBox ID="txtRBIRefNo" TabIndex="47" runat="server" CssClass="InputText" Width="106" MaxLength="59"
                                        Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td align="left" width="123">Pin</td>
                                <td style="width: 259px">
                                    <asp:TextBox ID="txtBnkPIN" TabIndex="40" runat="server" CssClass="InputText" Width="92px" MaxLength="6"
                                        Height="20px"></asp:TextBox><font color="red">*</font></td>
                                <td align="left" width="166">RBI/IRDA Approval Date</td>
                                <td align="left">
                                    <input class="inputText" id="txtRBIApprovalDate" style="width: 121px; height: 20px" tabindex="48"
                                        maxlength="10" size="14" value="dd/mm/yyyy" name="txtRBIApprovalDate" runat="server"></td>
                            </tr>
                            <tr>
                                <td align="left" width="123">GSTIN No.</td>
                                <td style="width: 259px">
                                    <input type="text" id="txtGSTIN" tabindex="47" runat="server" class="InputText" width="100" maxlength="15"
                                        height="20px" />
                                </td>
                                <td align="left" width="166"></td>
                                <td align="left">
                                    <input id="hdnBnkBranchCode" style="width: 69px; height: 19px" type="hidden" size="6" name="hdnBnkBranchCode"
                                        runat="server"></td>
                            </tr>
                            <tr>
                                <td align="right" width="123">&nbsp;</td>
                                <td style="width: 259px">&nbsp;
                                </td>
                                <td align="left" width="166"></td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td style="width: 259px">&nbsp;</td>
                                <td align="left"></td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td style="width: 259px"></td>
                                <td align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td style="width: 259px"></td>
                                <td align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td style="width: 259px"></td>
                                <td align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td style="width: 259px"></td>
                                <td align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                            <tr>
                                <td align="right"></td>
                                <td style="width: 259px"></td>
                                <td align="left">&nbsp;</td>
                                <td align="left"></td>
                            </tr>
                        </table>
                        <table id="tabContent" cellspacing="0" cellpadding="0" width="95%" border="0">
                            <tbody>
                                <tr id="trAuthFlag">
                                    <td valign="top" colspan="3">Autorization Flag
                                        <input id="chkFirstHolderAuthFlag" tabindex="33" type="checkbox" name="chkFirstHolderAuthFlag"
                                            runat="server">
                                        First Holder
                                        <input id="chkSecondHolderAuthFlag" tabindex="33" type="checkbox" name="chkSecondHolderAuthFlag"
                                            runat="server">
                                        <input id="chkThirdHolderAuthFlag" tabindex="33" type="checkbox" name="chkThirdHolderAuthFlag"
                                            runat="server">
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top" colspan="3">
                                        <table id="tblSignatories" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                            border="0" runat="server">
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
                                    <td style="width: 299px" valign="top">&nbsp;
                                        <input class="inputButton" id="cmdAddSignatory" onclick="cmdAddSignatory_onClick()" type="button"
                                            value="+" runat="server">&nbsp;
                                        <input id="hdnRefNo" type="hidden" name="hdnRefNo" runat="server">
                                    </td>
                                    <td>&nbsp;<img id="imgClientSign" height="19" alt="Scan Signature " width="252" border="1" runat="server"
                                        style="width: 252px; display: none; height: 19px"></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td style="width: 299px"><strong>Client Signature</strong></td>
                                    <td><strong>POA Signature</strong></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td style="width: 299px" valign="top">&nbsp;<iframe id="frmClientSignature" onload="disableContextMenu();" style="width: 120.82%; height: 252px" width="100%"></iframe>
                                    </td>
                                    <td valign="top">
                                        <!--<IMG id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server">&nbsp;-->
                                        <iframe id="frmPOASignature" onload="disableContextMenu();" style="width: 350px; height: 250px"></iframe>
                                    </td>
                                    <td valign="top"></td>
                                </tr>
                                <tr>
                                    <td style="width: 299px" width="299">
                                        <input class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
                                            type="button" value="Scan" name="btnScanClientImage">
                                        <input class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
                                            type="button" value="Attach" name="btnAttachClientImage">
                                        <asp:Label ID="lblSigFilePath" Font-Bold="True" Font-Size="XX-Small" Width="416px" runat="server"
                                            ForeColor="Black"></asp:Label>
                                    </td>
                                    <td valign="top">
                                        <input class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
                                            value="Scan" name="btnScanPOAImage" style="display: none">
                                        <input class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
                                            type="button" value="Attach" name="btnAttachPOAImage" style="display: none">
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 299px" valign="top" width="299">
                                        <p>&nbsp;</p>
                                    </td>
                                    <td valign="top"></td>
                                    <td valign="top"></td>
                                </tr>
                                <tr>
                                    <td style="width: 299px" valign="top" width="299"></td>
                                    <td valign="top"></td>
                                    <td valign="top"></td>
                                </tr>
                            </tbody>
                        </table>
                        <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                            cellspacing="0" cellpadding="0" width="95%" border="2">
                            <tr>
                                <td colspan="4">
                                    <table width="100%">
                                        <tr>
                                            <td valign="top" colspan="3">
                                                <table id="tblPOADetails" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                                    border="0" runat="server">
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
                                                <input class="inputButton" id="cmdAddPOADetails" onclick="cmdAddPOADetails_onClick('', '')"
                                                    type="button" value="+" name="cmdAddPOADetails" runat="server">&nbsp;<input id="hdnPOARefNo" type="hidden" name="hdnRefNo" runat="server">
                                            </td>
                                            <td>&nbsp;</td>
                                            <td></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>
                        <table id="tabContent" style="width: 695px; height: 278px" cellspacing="0" cellpadding="0"
                            width="695" border="0">
                            <tbody>
                                <tr valign="top">
                                    <td style="width: 164px">Bill Scheme</td>
                                    <td>
                                        <asp:TextBox ID="txtBillScheme" runat="server" CssClass="InputText" Width="48px" MaxLength="2"
                                            Height="20px"></asp:TextBox>&nbsp;<input class="InputText" id="txtBillSchemeDesc" style="width: 108px; height: 20px"
                                                maxlength="0" size="12" name="txtBillSchemeDesc" runat="server">&nbsp;<input class="InputButton" id="cmdBillScheme" style="width: 20px; height: 20px" onclick="cmdBillScheme_onclick();"
                                                    type="button" value="..." name="cmdBillScheme" runat="server"></td>
                                    <td style="width: 156px">Statement Frequency
                                    </td>
                                    <td>
                                        <select id="lstStatementFrequency" style="width: 143px" name="lstStatementFrequency" runat="server">
                                            <option selected></option>
                                        </select></td>
                                </tr>
                                <tr>
                                    <td>Franchise Code</td>
                                    <td>
                                        <input class="InputText" id="txtFranchiseCode" style="width: 99px; height: 20px" maxlength="5"
                                            size="11" name="txtFranchiseCode" runat="server">&nbsp;<input class="InputButton" id="cmdSearchFranchise" style="width: 20px; height: 20px" onclick="cmdSearchFranchise_onclick();"
                                                type="button" value="..." name="cmdSearchFranchise" runat="server"></td>
                                    <td style="width: 156px"></td>
                                    <td>
                                        <asp:TextBox ID="txtRelId" runat="server" CssClass="InputText" Width="145px" Height="20px" Columns="14"
                                            Visible="False"></asp:TextBox><input class="InputButton" id="cmdCRNSearch" style="width: 20px; display: none; height: 20px"
                                                onclick="cmdSubbrokerSearchBtn_onClick();" type="button" value="..." name="cmdSubbrokerSearchBtn" runat="server"></td>
                                </tr>
                                <tr>
                                    <td><strong>Charges Bank Details</strong></td>
                                    <td colspan="2">
                                        <input id="chkCopyDivBank" onclick="chkCopyDivBankOnclick()" type="checkbox" name="chkCopyDivBank"
                                            runat="server">
                                        Same as Div Bank Details</td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td>Bank Acct No.</td>
                                    <td>
                                        <asp:TextBox ID="txtCBankAcctNumber" runat="server" CssClass="InputText" Width="120px" MaxLength="16"
                                            Height="20px"></asp:TextBox></td>
                                    <td>Account Type</td>
                                    <td>
                                        <select id="lstCBankAccntType" style="width: 145px" name="lstCBankAccntType" onchange="return validate_OtherDetailTab_BankDetails();"
                                            runat="server">
                                            <option selected></option>
                                        </select></td>
                                </tr>
                                <tr>
                                    <td>Bank Name</td>
                                    <td>
                                        <asp:TextBox ID="txtCBankName" runat="server" CssClass="InputText" Width="160px" onblur="return validate_OtherDetailTab_BankDetails();"
                                            Height="20px"></asp:TextBox>&nbsp;<input class="InputButton" id="cmdPaymentBankBtn" style="width: 20px; height: 20px" onclick="cmdPaymentBankBtn_onClick();"
                                                type="button" value="..." name="cmdPaymentBankBtn" runat="server"></td>
                                    <td>Branch Name</td>
                                    <td>
                                        <input class="InputText" id="txtCBranchName" style="width: 161px; height: 20px"
                                            size="21" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Bank Code</td>
                                    <td>
                                        <asp:TextBox ID="txtCBankCode" runat="server" CssClass="InputText" Width="94px" MaxLength="6"
                                            Height="20px"></asp:TextBox>&nbsp;<input class="inputButton" id="cmdChargeBankClear" style="width: 40px; height: 20px" accesskey="G"
                                                onclick="cmdChargeBankClear_onclick()" type="button" value="Clear" name="cmdChargeBankClear"></td>
                                    <td>MICR No</td>
                                    <td>
                                        <asp:TextBox ID="txtCMICR" runat="server" CssClass="InputText" MaxLength="9" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="trCBSDetails" runat="server">
                                    <td>1st Holder Customer Id</td>
                                    <td colspan="10">
                                        <input id="txtCustIdFirstHolder" maxlength="15" name="txtCustIdFirstHolder" runat="server">
                                    </td>
                                </tr>
                                <tr style="display: none">
                                    <td><strong>
                                        <input class="inputbutton" id="cmdShowPaymentDetails" style="width: 20px; height: 20px"
                                            onclick="cmdShowPayment_Click(this.value)" type="button" value="+" name="cmdShowPaymentDetails">Payment 
												Details</strong></td>
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td>Membership fees (Rs)</td>
                                    <td>
                                        <asp:TextBox ID="txtPDFees" runat="server" CssClass="InputText" MaxLength="12" Height="20px"></asp:TextBox></td>
                                    <td>Deposit Amount (Rs)</td>
                                    <td>
                                        <asp:TextBox ID="txtPDDepositAmt" runat="server" CssClass="InputText" MaxLength="12" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td>Receipt No.</td>
                                    <td>
                                        <asp:TextBox ID="txtPDRecepient" runat="server" CssClass="InputText" MaxLength="10" Height="20px"></asp:TextBox></td>
                                    <td>Deposit Receipt No.</td>
                                    <td>
                                        <asp:TextBox ID="txtPDDepoRecNo" runat="server" CssClass="InputText" MaxLength="15" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td>Payment Mode</td>
                                    <td>
                                        <asp:DropDownList ID="lstPDPM" runat="server" CssClass="InputLabel" Width="128px" Height="20px">
                                            <asp:ListItem Value="C">Cash</asp:ListItem>
                                            <asp:ListItem Value="Q">Cheque</asp:ListItem>
                                            <asp:ListItem Value="B" Selected="True">Both</asp:ListItem>
                                        </asp:DropDownList></td>
                                    <td>Cash Amount</td>
                                    <td>
                                        <asp:TextBox ID="txtPDCash" runat="server" CssClass="InputText" MaxLength="12" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td style="height: 22px">Cheque Amount</td>
                                    <td style="height: 22px">
                                        <asp:TextBox ID="txtPDChequeAmount" runat="server" CssClass="InputText" MaxLength="10" Height="20px"></asp:TextBox></td>
                                    <td style="height: 22px">Cheque No.</td>
                                    <td style="height: 22px">
                                        <asp:TextBox ID="txtPDChequeNumber" runat="server" CssClass="InputText" MaxLength="15" Height="20px"></asp:TextBox></td>
                                </tr>
                                <tr id="paydet" name="paydet">
                                    <td>Bank Name</td>
                                    <td>
                                        <asp:TextBox ID="txtPDBankName" runat="server" CssClass="InputText" Width="160px" MaxLength="50"
                                            Height="20px"></asp:TextBox></td>
                                    <td colspan="2">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td><strong>
                                        <input id="chkFaxIndemnity" type="checkbox" name="Checkbox1" runat="server">&nbsp;</strong>Fax 
											Indemnity</td>
                                    <td></td>
                                    <td colspan="2">
                                        <asp:CheckBox ID="ChkSI" runat="server" CssClass="InputLabel" Width="152px" Height="15px" Text="Standing Instruction indicator for credit"></asp:CheckBox>&nbsp;<input class="inputText" id="txtSIExecDate" style="width: 80px; height: 20px" maxlength="10"
                                            size="8" value="dd/mm/yyyy" name="txtSIExecDate" runat="server"></td>
                                </tr>
                                <tr>
                                    <td colspan="4" id="tdKYCRefNo" style="display: none"><b>KYC Ref No </b>
                                        <br />
                                        Holder KYC Ref No &nbsp;<input id="txtKYCRefNo1" class="InputText" tabindex="13" maxlength="16" name="txtKYCRefNo1"
                                            runat="server"><br>
                                    </td>
                                </tr>
                                <tr>
                                    <td><strong>Documents Received</strong></td>
                                    <td></td>
                                    <td colspan="2">
                                        <input class="inputbutton" id="cmdKYCCompliance" style="width: 104px; height: 20px" accesskey="c"
                                            onclick="cmdKYCCompliance_click()" type="button" value="KYC Compliance" name="cmdKYCCompliance"
                                            runat="server"></td>
                                </tr>
                                <tr>
                                    <td colspan="4">&nbsp;
											<asp:CheckBoxList ID="ChklstDocumentRecieved" runat="server" Width="653px" DESIGNTIMEDRAGDROP="1083" DataSource="<%# oDVRequiredDocuments %>" DataValueField="DOC_CODE" DataTextField="DOC_DESCRIPTION" RepeatColumns="4" RepeatDirection="Horizontal">
                                            </asp:CheckBoxList></td>
                                </tr>
                                <tr>
                                    <td style="height: 13px" colspan="4"><strong>In-Person Verification Details</strong></td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="chkIPVPerformed" onclick=" EnableIPVDetails()" type="checkbox" name="chkIPVPerformed"
                                            runat="server">&nbsp; IPV Performed</td>
                                    <td>IPV Type&nbsp;&nbsp;&nbsp;&nbsp;
                                        <input id="optActualIPV" title="Entry" style="width: 16px; height: 16px" onclick="" type="radio"
                                            checked value="optActualIPV" name="optIPV" runat="server">&nbsp;Actual&nbsp;&nbsp;<input id="optWebCamIPV" style="width: 20px; height: 16px" onclick="" type="radio" value="optWebCamIPV"
                                                name="optIPV" runat="server">Web-cam</td>
                                    <td>
                                        <input class="inputbutton" id="cmdViewIPV" style="width: 104px; height: 20px" onclick="return ViewIPVDetails();"
                                            type="button" value="View IPV" name="cmdViewIPV" runat="server"></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="4">
                                        <table id="tblPMLA" runat="server">
                                            <tr>
                                                <td colspan="4"><strong>PMLA Account Category Details</strong></td>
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
														with special category (CSC)
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="4">
                                                    <input id="chkOthers" onclick="return EnableIPVDetails();" type="checkbox" name="chkOthers"
                                                        runat="server">&nbsp;Others</td>
                                            </tr>
                                            <tr>
                                                <td colspan="4">Remarks
                                                    <textarea onkeypress="return imposeMaxLength(this,254);" id="txtPMLARemarks" style="width: 376px"
                                                        name="txtPMLARemarks" cols="44" runat="server"></textarea></td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="4">
                                        <table id="tblEmailDetails" runat="server" style="width: 640px; height: 80px">
                                            <tr>
                                                <td valign="top"><strong>Email Details</strong></td>
                                                <td></td>
                                                <td></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 20px" valign="top">Group Name</td>
                                                <td style="height: 20px" colspan="2">
                                                    <select id="lstGroup" style="width: 168px" onchange="" name="lstGroup" runat="server">
                                                        <option selected></option>
                                                    </select></td>
                                            </tr>
                                            <tr>
                                                <td valign="top">Compression</td>
                                                <td>
                                                    <select id="lstCompression" style="width: 95px" name="lstCompression" runat="server">
                                                        <option value="N" selected>No</option>
                                                        <option value="Y">Yes</option>
                                                    </select></td>
                                                <td>
                                                    <input id="chkSignPDFDigitally" type="checkbox" name="chkCopyDivBank" runat="server">&nbsp;Sign 
														PDF Digitally</td>
                                            </tr>
                                            <tr>
                                                <td valign="top">Report Format</td>
                                                <td>
                                                    <select id="lstReportFormat" style="width: 96px" onchange="lstReportFormatOnClick();" name="lstReportFormat"
                                                        runat="server">
                                                        <option value="0" selected>-- Select --</option>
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
                            <table class="clsTabSelected" id="Table1" style="display: block; height: 22px; color: #ffffff"
                                cellspacing="0" cellpadding="0" width="95%" border="0">
                                <tr>
                                    <td valign="top" height="22">
                                        <p align="left">
                                            &nbsp;<asp:Label ID="lblStatus" runat="server" Width="126px" Font-Size="XX-Small" Font-Bold="True"
                                                EnableViewState="True" ForeColor="Black"></asp:Label><asp:Label ID="lblMsgForm" runat="server" Width="152px" Font-Size="XX-Small" Font-Bold="True"
                                                    EnableViewState="False" ForeColor="Black" BackColor="Transparent"></asp:Label>
                                            <asp:Label ID="lblClient" runat="server" Width="118px" Font-Size="XX-Small" Font-Bold="True"
                                                EnableViewState="False" ForeColor="Black"></asp:Label><input id="chkRegisterOnly" tabindex="0" type="checkbox" name="chkRegisterOnly" runat="server">
                                            <asp:Label ID="lblRegisterOnly" runat="server" Width="80px" Font-Size="XX-Small" Font-Bold="True"
                                                EnableViewState="False" ForeColor="Black" BackColor="Transparent">Register Only </asp:Label><input class="inputbutton" id="cmdClr" style="width: 80px; display: none; height: 20px"
                                                    accesskey="c" onclick="clearDefaultValues(document.all);" type="button" value="Clear" name="cmdClr" runat="server">
                                            <input class="inputbutton" id="cmdSaveDefaultValues" style="width: 80px; height: 20px"
                                                accesskey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
                                                runat="server">
                                            <asp:Button ID="cmdUserAccount" AccessKey="B" TabIndex="200" runat="server" CssClass="inputButton"
                                                Width="80px" Height="20px" Text=" Back"></asp:Button><asp:Button ID="cmdRelase" AccessKey="B" TabIndex="200" runat="server" CssClass="inputButton"
                                                    Width="56px" Height="20px" Text="Release"></asp:Button>&nbsp;<input class="inputButton" id="cmdSave" style="width: 80px; height: 20px" accesskey="S"
                                                        onclick="return cmdSave_onClick()" tabindex="200" type="submit" value="Save" name="cmdSave" runat="server">
                                            <asp:Button ID="cmdAddNew" AccessKey="N" TabIndex="200" runat="server" CssClass="inputButton"
                                                Width="80px" Height="20px" Text="New "></asp:Button><input id="hdnPreviousTimeStamp" style="width: 12px; height: 22px" type="hidden" size="1"
                                                    name="hdnPreviousTimeStamp" runat="server">
                                            <input id="hdnDefaultValuesXml" style="width: 18px; height: 22px" type="hidden" size="1"
                                                name="hdnDefaultValues" runat="server"><input id="hdnBenfStatusCode" style="width: 18px; height: 22px" type="hidden" size="1"
                                                    name="hdnBenfStatusCode" runat="server">&nbsp;<input id="hdnBankAcctNoChkMsg" style="width: 18px; height: 22px" type="hidden" size="1"
                                                        name="hdnBankAcctNoChkMsg" runat="server"><input id="hdnClientMode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnClientMode"
                                                            runat="server"><input id="hdnDPMVersion" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnDPMVersion"
                                                                runat="server">
                                        </p>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="chkWarnings" type="checkbox" name="chkWarnings" runat="server"><asp:Label ID="lblWarnigs" Font-Bold="True" Font-Size="XX-Small" Width="88px" runat="server"
                                            ForeColor="Black" EnableViewState="False">Warnings</asp:Label></td>
                                </tr>
                            </table>
                        </p>
                        <script language="javascript">tabs[0].click();</script>
                </td>
            </tr>
        </table>
    </div>
    </TD></TR></TABLE></FORM>
		<div id="errorDialog" style="z-index: 100; border-bottom: #ffffcc 1px solid; position: absolute; filter: CheckerBoard; border-left: #ffffcc 1px solid; background-color: #ffffcc; visibility: hidden; border-top: #ffffcc 1px solid; top: 5px; border-right: #ffffcc 1px solid; left: 28px"
            runat="server">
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
    <div id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="z-index: 100; position: absolute; background-color: gainsboro; visibility: hidden; top: 10px; left: 200px">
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
