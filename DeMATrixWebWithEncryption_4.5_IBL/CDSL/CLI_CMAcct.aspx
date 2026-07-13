<%@ Page Language="c#" CodeBehind="CLI_CMAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CLI_CMAcct" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>Default</title>
    <meta content="False" name="vs_showGrid">
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="javascript" src="Script/tabsheet.js"></script>
    <script language="Javascript" src="script/menu.js"></script>
    <script language="Javascript" src="script/util.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../Core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/DefaultValues.js"> </script>
    <script language="Javascript" src="../core/scripts/util.js"> </script>
    <script language="Javascript" src="Scripts/CLI_CMAcct.js"></script>
    <script>

        var refNo = 0;
        var refNoSign = 0;
        var Foreigner = "22";
        var FII = "23";
        var NRI = "24";
        var Foreigner = "27";
        var Mfund = "28";
        var Trust = "29";
        var Bank = "30";
        var OtherDepositoryAccnt = "32";


        var accntType = "";
        var accntSubType = "";
        var product = ""
        var occupationCode = "";
        var TdsCode = "";
        var XMLAccountTypes = "";
        var selectedCategoryTextBox;
        var selectedCategoryHidden;
        var bServerError = false;
        var bLoadDefaults;
        var priPhone;
        var altPhone;
        var priPhoneValue;
        var altPhoneValue;

        function getSignatureClientId() {
            if (document.all("lblClient").innerText == "") {
                return "";
            }
            return document.all("lblClient").innerText.substring(8, 24);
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

        function cmdSearchFranchise_onclick() {
            var oArg = new Object();
            var retVal;
            retVal = window.showModalDialog("FrameFranchiseHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtFranchiseCode").value = retVal.FranchiseCode;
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
            if (mCtrl.name == "txtHldrPAN")
                PANCtrl = "cmdVerifyPANFst";
            else if (mCtrl.name == "txtSecHldrPAN")
                PANCtrl = "cmdVerifyPANSec";
            else if (mCtrl.name == "txtTrdHldrPAN")
                PANCtrl = "cmdVerifyPANTrd";

            document.getElementById(PANCtrl).disabled = false;
        }
        function validate_OtherDetailTab_BankDetails() {
            if (document.all("txtChrBankAccntNo").value != "" && (document.all("txtChrBankName").value == "" || document.all("lstChrBankAccntType").value == "-1")) {
                alert("Other Detail: select bank name and account type, if account number is available");
                return false;
            }
            return true;
        }
        function validate_FinancialTab_BankDetails() {
            if (document.all("txtDivBankAccntNo").value != "" && (document.all("txtDivBankName").value == "" || document.all("lstDivBankAcctType").value == "-1")) {
                alert("Financial Detail: select bank name and account type, if account number is available");
                return false;
            }
            return true;
        }
        function cmdSave_onClick() {
            var isValid;
            var isOtherBankValid;
            var isFinancialBankValid;
            isValid = validate();
            isOtherBankValid = validate_OtherDetailTab_BankDetails();
            isFinancialBankValid = validate_FinancialTab_BankDetails();
            var strValidatePAN = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'CDSL')
            if (isValid && isOtherBankValid && isFinancialBankValid) {
                if (strValidatePAN == "Y") {
                    var msgPAN = "";

                    if (document.getElementById("txtHldrPAN").value != "" && !document.getElementById("cmdVerifyPANFst").disabled)
                        msgPAN += "Financial Details: First holder PAN No\r\n";
                    /*if(document.getElementById("txtSecHldrPAN").value != "" && !document.getElementById("cmdVerifyPANSec").disabled)
                        msgPAN += "Holder/Nominee Details: Second holder PAN No\r\n";
                    if(document.getElementById("txtTrdHldrPAN").value != "" && !document.getElementById("cmdVerifyPANTrd").disabled)
                        msgPAN += "Holder/Nominee Details: Third holder PAN No\r\n";*/

                    if (msgPAN != "") {
                        msgPAN = "Please verify following PAN Nos:\r\n\n" + msgPAN;
                        alert(msgPAN);
                        document.all("cmdSaveCopy").style.display = "inline";
                        return false;
                    }
                }
                return true;
            }
            else {
                document.all("cmdSaveCopy").style.display = "inline";
                return false;
            }
        }


        // Disable PAN Textbox for PAN Exemption

        function chkPANExemption_onChange(mCtrl) {
            if (mCtrl == "FIRST") {
                if (document.all("ChkFirstHldrPanExemption").checked) {
                    document.all("txtHldrPAN").value = "EXMPT1234E";
                    document.all("txtHldrPAN").readOnly = true;
                    document.all("cmdVerifyPANFst").disabled = true;
                }
                else {
                    document.all("txtHldrPAN").value = "";
                    document.all("txtHldrPAN").readOnly = false;
                }
            }

            if (mCtrl == "SEC") {
                if (document.all("ChkSecHldrPanExemption").checked) {
                    document.all("txtSecHldrPAN").value = "EXMPT1234E";
                    document.all("txtSecHldrPAN").readOnly = true;
                    document.all("cmdVerifyPANSec").disabled = true;
                }
                else {
                    document.all("txtSecHldrPAN").value = "";
                    document.all("txtSecHldrPAN").readOnly = false;
                }
            }

            if (mCtrl == "THIRD") {
                if (document.all("ChkThirdHldrPanExemption").checked) {
                    document.all("txtTrdHldrPAN").value = "EXMPT1234E";
                    document.all("txtTrdHldrPAN").readOnly = true;
                    document.all("cmdVerifyPANTrd").disabled = true;
                }
                else {
                    document.all("txtTrdHldrPAN").value = "";
                    document.all("txtTrdHldrPAN").readOnly = false;
                }
            }

        }

        // Verify PAN
        function cmdVerifyPAN_onclick(mCtrl) {
            var PANCtrl = "";
            var PANHlderName = "";
            var PANHlderDOB = "";

            //IBL Pan
            //1st Holder
            if (mCtrl.name == "cmdVerifyPANFst") {
                if (document.all("txtFirstHldrNamePan").value.trim() == "") {
                    alert("First Holder name on Pan Card required");
                    return false;
                }

                if (document.all("txtHldrDOB").value.trim() == "dd/mm/yyyy") {
                     alert("Date of Inception required");
                     return false;
                }
            }

            //2nd Holder
            //if (mCtrl.name == "cmdVerifyPANSec") {
            //   if (document.all("txtSecondHldrNamePan").value.trim() == "") {
            //        alert("Second Holder name on Pan Card required");
            //        return false;
            //    }

            //    if (document.all("txtHldrDOB").value.trim() == "dd/mm/yyyy") {
            //         alert("Date of Inception required");
            //         return false;
            //    }
            //}

            //3rd Holder
            //if (mCtrl.name == "cmdVerifyPANTrd") {
            //    if (document.all("txtThirdHldrNamePan").value.trim() == "") {
            //        alert("Third Holder name on Pan Card required");
            //        return false;
            //    }

            //    if (document.all("txtHldrDOB").value.trim() == "dd/mm/yyyy") {
            //         alert("Date of Inception required");
            //         return false;
            //    }
            //}
            //IBL Pan

            if (mCtrl.name == "cmdVerifyPANFst") {
                PANCtrl = "txtHldrPAN";
                PANHlderName = "txtFirstHldrNamePan";
                PANHlderDOB = "txtHldrDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANSec") {
                PANCtrl = "txtSecHldrPAN";
                PANHlderName = "txtSecondHldrNamePan";
                PANHlderDOB = "txtHldrDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANTrd") {
                PANCtrl = "txtTrdHldrPAN";
                PANHlderName = "txtThirdHldrNamePan";
                PANHlderDOB = "txtHldrDOB";
            }

            var PANNo = document.getElementById(PANCtrl).value;
            var PANHldrName = document.getElementById(PANHlderName).value;
            var PANHldrDOB = document.getElementById(PANHlderDOB).value;

            if (PANNo != "" && PANNo.length == 10)
                ValidatePANOnline(PANNo, 'CDSL', PANHldrName,PANHldrDOB);
            else {
                alert("Invalid PAN Number, Enter valid PAN Number.");
                document.getElementById(PANCtrl).value = "";
                if (!document.getElementById(PANCtrl).disabled)
                    document.getElementById(PANCtrl).focus();
            }
            //alert("Unable to verify PAN online due to Digital Certificate details are not configured.");	

            mCtrl.disabled = true;
        }

        //Added on 15-11
        //Reason: to fix Bug # 002436
        //start
        function lstBoCategory_onBlur() {
            var ProductCode = document.getElementById("lstProduct").value;
            //alert("Product_Code:"+ProductCode);
            var BoCategory = document.getElementById("lstBoCategory").value;
            //alert("before:"+BoCategory);
            //alert("BoCategory  :"+BoCategory);
            if (ProductCode == 11 || ProductCode == 12 || ProductCode == 29 ||
                ProductCode == 30 || ProductCode == 31 || ProductCode == 32 ||
                ProductCode == 33 || ProductCode == 34) {
                if (BoCategory != 12) {
                    document.getElementById("lstBoCategory").value = 12;
                    alert("Invalid Bo Category for selected Product");
                    //alert(document.getElementById("lstBoCategory").value);
                    return false;
                }
            }
            else if (ProductCode == 9 || ProductCode == 10) {
                if (BoCategory != 02) {
                    document.getElementById("lstBoCategory").value = 02;
                    alert("Invalid Bo Category for selected Product");
                    //alert(document.getElementById("lstBoCategory").value);
                    return false;
                }
            }
            else if (ProductCode == 19 || ProductCode == 38 || ProductCode == 42) {
                if (BoCategory != 14) {
                    document.getElementById("lstBoCategory").value = 14;
                    alert("Invalid Bo Category for selected Product");
                    //alert(document.getElementById("lstBoCategory").value);
                    return false;
                }

            }
            else if (ProductCode == 62)
            {
                if (BoCategory != 8) {
                    document.getElementById("lstBoCategory").value = 8;
                    alert("Invalid Bo Category for selected Product");
                    return false;
                }
            }
            else if (ProductCode != 62)
            {
                if (BoCategory == 8) {
                    document.getElementById("lstBoCategory").value = 0;
                    alert("Invalid Bo Category for selected Product");
                    return false;
                }
            }
            else {
                return true;
            }
            // These Product Codes are not handled -- 13,14,15,16,17,18,20,23,24,25,26,27,28,35,36,37,39,40,41
            //coz they are not handled in getClientDetailsForCDSLDownload SP.
            // needs to be added as n when we get requirement.
        }
        //end
        function lstHldrStockEx_onChange() {
            var Product_Type = document.getElementById("lstProduct").value;
            //alert("Product_Type:"+Product_Type);
            // added on 08-11-2006
            //REason to handle Stock exchange combo value for CISA accounts.

            if (Product_Type == 29) {
                alert("Can not change Stock Exchange type for selected Product Code");
                document.getElementById("lstHldrStockEx").value = 11;
                document.getElementById("lstHldrStockEx").style.display = "block";

            }
            else if (Product_Type == 30) {
                alert("Can not change Stock Exchange type for selected Product Code");
                document.getElementById("lstHldrStockEx").value = 12;
                document.getElementById("lstHldrStockEx").style.display = "block";

            }
            else if (Product_Type == 31) {
                alert("Can not change Stock Exchange type for selected Product Code");
                document.getElementById("lstHldrStockEx").value = 15;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
            else if (Product_Type == 32) {
                alert("Can not change Stock Exchange type for selected Product Code");
                document.getElementById("lstHldrStockEx").value = 13;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
            else if (Product_Type == 33) {
                alert("Can not change Stock Exchange type for selected Product Code");
                document.getElementById("lstHldrStockEx").value = 14;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
            else if (Product_Type == 34) {
                alert("Can not change Stock Exchange type for selected Product Code");
                document.getElementById("lstHldrStockEx").value = 19;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
        }
        function NameTxtOnChange(ctrl) {
            //alert(ctrl.value);
            //return;
            if (ctrl.value != "") {
                if (!ValidateName(ctrl.value)) {
                    alert("Invalid Name");
                    ctrl.value = "";

                    if (!ctrl.disabled)
                        ctrl.focus();
                }
            }
        }
        /*
        function chkCopyFinBnkDetails_onclick()
        {
            if (document.all("chkCopyFinBnkDetails").checked)
            {
                document.all("txtDivBankName").value = document.all("txtBankName").value;				
                document.all("txtDivBankCode").value = document.all("txtBankCode").value;
                document.all("txtDivBankAccntNo").value = document.all("txtBankAcctNo").value;  
            }
        }*/
        function chkDivBankECS_onClick() {
            /*var bChecked = document.all("chkDivBankECS").checked;
            document.all("txtDivBankName").value = ""
            document.all("txtDivBankCode").value = ""
            document.all("txtDivBankAccntNo").value = ""
            document.all("lstDivBankAcctType").value = -1 ;
            document.all("lstDivBankCurrency").value = -1 ;		*/
            //if (!bChecked)
            //document.all("chkCopyFinBnkDetails").checked = bChecked;
            //document.all("chkCopyFinBnkDetails").disabled = (!bChecked) 
            /*document.all("cmdDivBankSearch").disabled = (!bChecked)
            document.all("txtDivBankName").disabled = (!bChecked)
            document.all("txtDivBankCode").disabled = (!bChecked)
            document.all("txtDivBankAccntNo").disabled = (!bChecked) 
            document.all("lstDivBankAcctType").disabled = (!bChecked) 
            document.all("lstDivBankCurrency").disabled = (!bChecked)*/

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
            oArg.ImageSrcNo = document.all("hdnImageSrcNo").value;
            var retVal = window.showModalDialog("signature.aspx", oArg);
            var sImgLink = document.all("imgClientSign").src
            document.all("imgClientSign").src = sImgLink;
            try {
                document.getElementById("lblSigFilePath").innerText = retVal.SigFilePath;
                alert("Please use attach option to upload file.");
            } catch (e)
            { }

        }

        function SignatureFile_onclick(sSigType) {
            lstImageNoClient_OnClick();
            lstPOANumber_OnClick();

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
            oArg.ImageSrcNo = document.all("hdnImageSrcNo").value;

            var retVal = window.showModalDialog("frameSignFileUpload.htm", oArg);
            var sImgLink;

            if (sSigType == 'CLIENT') {
                sImgLink = document.all("imgClientSign").src;
                document.all("imgClientSign").src = sImgLink;
            }
            else if (sSigType == 'POA') {
                sImgLink = document.all("imgPoaSign").src;
                document.all("imgPoaSign").src = sImgLink;
            }
        }

        //POA signatures

        function lstPOANumber_OnClick() {
            var iImageNo = 1;
            var ClientId = "";
            document.all("lstImageSrc").value = 1;
            document.all("hdnMappedPOAId").value = document.all("lstPOANumber").value;

            var POAAccountId = document.getElementById("hdnMappedPOAId").value;
            var ArrPOADetails = POAAccountId.split('~');

            var AcctId = ArrPOADetails[0];
            var TotalNoOfSig = ArrPOADetails[1];
            var POAID = ArrPOADetails[2];
            if (AcctId != 0);
            document.all("imgPoaSign").src = "../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + POAID + "&IMAGE_NO= " + iImageNo;

            //var AcctId =document.all("hdnMappedPOAId").value;		
            //document.all("imgPoaSign").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+iImageNo;
        }
        // ImageSrcNo.
        function lstImageSrc_OnClick() {
            document.all("hdnImageSrcNo").value = document.all("lstImageSrc").value;
            var iImageNo = document.all("hdnImageSrcNo").value;
            document.all("hdnMappedPOAId").value = document.all("lstPOANumber").value;

            var POAAccountId = document.getElementById("hdnMappedPOAId").value;
            var ArrPOADetails = POAAccountId.split('~');

            var AcctId = ArrPOADetails[0];
            var TotalNoOfSig = ArrPOADetails[1];
            var POAID = ArrPOADetails[2];
            if (AcctId != 0);
            document.all("imgPoaSign").src = "../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + POAID + "&IMAGE_NO= " + iImageNo;

            //var AcctId =document.all("hdnMappedPOAId").value;		
            //document.all("imgPoaSign").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+iImageNo;

        }
        function lstImageNoClient_OnClick() {
            document.all("hdnImageSrcNo").value = document.all("lstImageNoClient").value;

            var iImageNo = document.all("hdnImageSrcNo").value;
            var AcctId = document.all("hdnSelectedItem").value;
            var ClientId = ""
            if (document.all("hdnClientId").value.length != 16)
                ClientId = "";
            else
                ClientId = document.all("hdnClientId").value;
            document.all("imgClientSign").src = "../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + ClientId + "&IMAGE_NO= " + iImageNo;

        }

        function cmdDelete_OnClick() {
            document.all("hdnImageSrcNo").value = document.all("lstImageNoClient").value;

            var iImageNo = document.all("hdnImageSrcNo").value;
            var AcctId = document.all("hdnSelectedItem").value;
            var ClientId = "";
            var bConfirm;
            var sAcctIdLen = AcctId.length;
            if (sAcctIdLen == 1) {
                alert("Signature deletion is allowed only after registration of Account.\nAnd account has signature details. ");
                return;
            }
            var sMessage;
            sMessage = "Do you want to delete the signature number [" + iImageNo + "] for this client?";
            bConfirm = confirm(sMessage);
            if (bConfirm) {
                document.all("imgClientSign").src = "../CDSL/signature.aspx?reqId=DELETE&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + ClientId + "&IMAGE_NO= " + iImageNo;
            }
            else
            { return false; }
        }
        // For POA Details.
        function cmdPOAHelpList_OnClick(RefNo) {
            var oArg = new Object();
            var retVal = window.showModalDialog("FramePOAHelpList.htm", oArg);
            if (retVal != null)
                document.all("txtPoaId" + RefNo).value = retVal.SchemeCode;
        }
        function cmdRemoveSignatory_onClick(targetRow) {
            oTable = document.all("tblSignatories");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }
        function cmdAddSignatory_onClick(PoaId, category) {
            var sSecLastName = document.all("txtSecHldrLstName").value.trim()
            var sSecMiddleName = document.all("txtSecHldrName").value.trim()
            var sSecName = document.all("txtTrdHldrLstName").value.trim()

            var sTrdLastName = document.all("txtTrdHldrLstName").value.trim()
            var sTrdMiddleName = document.all("txtTrdHldrName").value.trim()
            var sTrdName = document.all("txtTrdHldrMidName").value.trim()

            var SecHldrFlag = false;
            var TrdHldrFlag = false;

            if ((sSecLastName.trim() + '' + sSecMiddleName.trim() + '' + sSecName.trim()) == "") {
                SecHldrFlag = true;
            }
            if ((sTrdLastName.trim() + '' + sTrdMiddleName.trim() + '' + sTrdName.trim()) == "") {
                TrdHldrFlag = true;
            }
            //alert("inside cmdAddSignatory_onClick");
            var oTable;
            var newRow;
            var newCell;

            refNo += 1;
            document.all("hdnRefNo").value = refNo;

            var RefId = document.all("hdnRefPOAId").value;

            document.all("hdnRefNo").value = refNo;
            document.all("hdnRefPOAId").value = refNo;

            oTable = document.all("tblSignatories");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id;
            newCell = newRow.insertCell();

            if (SecHldrFlag == false && TrdHldrFlag == false)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option></select>"

            if (SecHldrFlag == false && TrdHldrFlag == true)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option></select>"

            if (SecHldrFlag == true && TrdHldrFlag == true)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option></select>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='G' >General POA</option><option value='B' >Bank POA</option><option value='S'>Settlement</option><option value='P'>Margin Pledge</option><option value='M'>Mutual Fund</option><option value='T'>Tender Offers</option></select>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + refNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + PoaId + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + refNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' >"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveSignatory'>";

        }
        // End


        //function for adding ucc controls by ABhilash
        function cmdAddClientUCC_onClick(exchangeid) {

            var oTable;
            var newRow;
            var newCell;

            refNo += 1;
            document.all("hdnUccRefNo").value = refNo;

            var RefId = document.all("hdnUccRefUccId").value;

            document.all("hdnUccRefNo").value = refNo;
            document.all("hdnUccRefUccId").value = refNo;

            oTable = document.all("tblUCC");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id;
            newCell = newRow.insertCell();
            newCell.innerHTML = "<select name='lstConsentflag' id='lstConsentflag'><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>"

            //newCell = newRow.insertCell();
            //newCell.innerHTML = "<input MaxLength='2' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId" + refNo + "' name = 'txtExchangeId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId' name = 'txtExchangeId' style='WIDTH: 150px; HEIGHT: 20px'  type='text' MaxLength='2' value = '" + exchangeid + "'>"

            //newCell = newRow.insertCell();
            //newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtUniqueClientCode'   style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='11' name='txtUniqueClientCode'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtUniqueClientCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' type='text' MaxLength='11' value='' name='txtUniqueClientCode'>"

            //newCell = newRow.insertCell();
            //newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtSegmentcode'   style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='2' name='txtSegmentcode'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtSegmentcode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'   style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' type='text' MaxLength='2' name='txtSegmentcode'>"

            //newCell = newRow.insertCell();
            //newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtCM_ID'   style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='8' name='txtCM_ID'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtCM_ID'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' MaxLength='8' type='text' name='txtCM_ID'>"

            //newCell = newRow.insertCell();
            //newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtTMCode'   style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='8' name='txtTMCode'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtTMCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' type='text'MaxLength='8'   name='txtTMCode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveUCC' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + id + ")' type='button' value='-' name='cmdRemoveUCC'>";

        }

        function cmdRemoveUCC_onClick(targetRow) {
            oTable = document.all("tblUCC");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }

        //end ucc

        // Signatory Details.
        // Start.
        function cmdRemoveClientSignatory_onClick(targetRow) {
            oTableSig = document.all("tblSignatoriesDtls");
            var rowIndex = targetRow.rowIndex;
            oTableSig.deleteRow(rowIndex);
        }
        function cmdAddClientSignatory_onClick(signame, category, Aadhar, IsAadharverify) {
            //alert("inside cmdAddSignatory_onClick");
            var oTableSig;
            var newRow;
            var newCell;

            if (document.all("tblSignatoriesDtls").rows.length == 1)
                refNoSign = 0;

            refNoSign += 1;
            document.all("hdnRefNoSign").value = refNo;
            oTableSig = document.all("tblSignatoriesDtls");
            newRow = oTableSig.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id;
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='15' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + refNoSign + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + signame + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='20'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryMidname' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + signame + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='20'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryLastname' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + signame + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + category + "' >"
                + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='" + CategoryVal(category) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + Aadhar + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtIsAadharverifyText' style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + IsAadharverify + "' />"
                + "<input  type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + IsAadharverifyVal(IsAadharverify) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveClientSignatory'>";

        }
        function CategoryVal(CategoryVal) {

            if (CategoryVal == "1st Holder")
                return 1;
            if (CategoryVal == "2nd Holder")
                return 2;
            if (CategoryVal == "3rd Holder")
                return 3;
            if (CategoryVal == "1st Holder Authorised signatory")
                return 11;
            else if (CategoryVal == "2nd Holder Authorised signatory")
                return 12;
            else if (CategoryVal == "3rd Holder Authorised signatory")
                return 13;
            else
                return 11;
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

            if (document.all("txtHldrName").value.toString() != "") {
                //1st Holder Authorised signatory
                newRow = oTableSig.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "1st Holder Authorised signatory";
                newCell = newRow.insertCell();
                newCell.innerHTML = "11";

            }

            if (document.all("txtSecHldrName").value.toString() != "") {
                //2nd  Holder Authorised signatory
                newRow = oTableSig.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "2nd  Holder Authorised signatory ";
                newCell = newRow.insertCell();
                newCell.innerHTML = "12";
            }

            if (document.all("txtTrdHldrName").value.toString() != "") {
                //3rd Holder Authorised signatory
                newRow = oTableSig.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "3rd Holder Authorised signatory";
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

        //	End.

        //Added by Kajal
        function IsAadharverifyVal(IsAadharverifyVal) {

            if (IsAadharverifyVal == "--Select--")
                return "";
            if (IsAadharverifyVal == "Yes")
                return "Y";
            if (IsAadharverifyVal == "No")
                return "N";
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
        //end
        function cmdAddNew_onClick() {
            var bConfirm;
            var sMessage;
            sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
            bConfirm = confirm(sMessage);
            return bConfirm;
        }
        function CDSLBankSearch() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm", oArg);
            if (retVal != null) {

                if (event.srcElement.name == 'cmdBankSearch') {

                    document.all("txtBankName").value = retVal.BankName;
                    document.all("txtBankCode").value = retVal.BankCode;

                    /*
                    if (document.all("chkCopyFinBnkDetails").checked)
                    {
                        document.all("txtDivBankName").value = document.all("txtBankName").value;				
                        document.all("txtDivBankCode").value = document.all("txtBankCode").value;
                    }*/
                }
                if (event.srcElement.name == 'cmdDivBankSearch') {
                    document.all("txtDivBankName").value = retVal.BankName;
                    document.all("txtDivBankCode").value = retVal.BankCode;
                    document.all("txtIFSC").value = retVal.IFSC;
                }
            }
        }



        function Tab_onclick(crrAddress, nriLocalAddess, nriFrgnAddress) {

            if (crrAddress) {

                document.all("pnlCrrAddress").style.display = "inline";

            }
            if (nriLocalAddess) {
                document.all("pnlCrrAddress").style.display = "none";
                document.all("pnlNRILocalAddess").style.display = "inline";
                document.all("pnlNRIFrgnAddress").style.display = "none";
            }
            if (nriFrgnAddress) {
                document.all("pnlCrrAddress").style.display = "none";
                document.all("pnlNRILocalAddess").style.display = "none";
                document.all("pnlNRIFrgnAddress").style.display = "inline";
            }
        }
        function populateErrorTable(sErrMsg) {
            //alert('inside populate error table');
            var newErrorRow;
            var newErrorCell;
            var oTable;
            oTable = document.all("Tblerror");
            var innrHtml = "";
            innrHtml = "<font color=red size=1>" + sErrMsg + "</font>";
            if (isNewValidation(innrHtml)) {
                newErrorRow = oTable.insertRow();
                newErrorCell = newErrorRow.insertCell();
                newErrorCell.innerHTML = "<font color = red size = 1 >" + sErrMsg + "</font>";
            }
            //cmd_DisplayErrDialog_onclick();		
            var errDlg = parent.frames("main").Tblerror;
            errDlg.style.display = "inline";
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
        function cmd_DisplayErrDialog_onclick() {
            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "inline";
            else
                errDlg.style.display = "none";
        }


        function cmdChrgsBnkSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtChrBankName").value = retVal.BankName;
                document.getElementById("txtCBnkBranchName").value = retVal.BranchName
                document.getElementById("txtChrBankCode").value = retVal.BranchCode
                document.getElementById("hdnChrBank").value = retVal.BranchCode
                document.getElementById("txtChrBankMICR").value = retVal.MICR;
            }
        }

        function cmdSearchGroup_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameGroupHelpList.htm", oArg);
            if (retVal != null) {
                //document.getElementById("txtGroup").valuet = retVal.GroupName;		
                document.getElementById("txtGroup").value = retVal.GroupName;
                document.getElementById("hdnGroup").value = retVal.GroupId;
            }
        }
        function cmdBranchSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                if (!document.all("txtHldrTitle").disabled)
                    document.all("txtHldrTitle").focus();
                document.getElementById("txtBranch").value = retVal.BranchName;
                document.getElementById("txtBranch").title = retVal.BranchName;
                document.getElementById("hdnBranch").value = retVal.BranchCode.trim();
                var bOverwriteDefaultDivBank;
                var bOverwriteDefaultChargeBank;
                bOverwriteDefaultChargeBank = document.getElementById("chkGetChargeBankDetails").checked;
                if (bOverwriteDefaultChargeBank) {
                    var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                    var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
                    var szURL = "BranchHelpList.aspx?reqId=DEF_BNK_DETAILS&BranchCode=" + retVal.BranchCode;
                    var szHttpMethod = "POST";
                    var szRequest = "";
                    objHTTP.Open(szHttpMethod, szURL, false);
                    objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                    objHTTP.Send(szRequest);
                    var szReply = objHTTP.ResponseText;
                    //alert(szReply);
                    if (objHTTP.status != 200) {
                        //failure
                        szReply = "";
                        //alert("No data");
                        return;
                    }
                    if (!objXmlDom.loadXML(szReply)) {
                        var sErr = "Response XML String is messed up or valuation not available \n";
                        //alert(sErr);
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
                    if (bOverwriteDefaultDivBank) {
                        document.getElementById("txtBnkName").value = sBankName;
                        //document.getElementById("txtBnkName").title = sBankName;
                        if (sBranchName.length != 0)

                            document.getElementById("txtCBranchName").value = sBranchName;
                        document.getElementById("txtBnkMICR").value = sMICR;
                        //if(sBranchName.length != 0)
                        //	document.getElementById("txtBnkAddress").value = sBranchName + ",";

                        document.getElementById("txtBnkAddress").value = sBranchName;
                        document.getElementById("txtBnkAddress2").value = sAdd1;
                        document.getElementById("txtBnkAddress3").value = sAdd2;
                        document.getElementById("txtBnkAddress4").value = sAdd3;
                        document.getElementById("txtBnkPIN").value = sPin;
                    }
                    if (bOverwriteDefaultChargeBank) {

                        document.getElementById("txtCBnkBranchName").value = sBranchName
                        document.getElementById("txtChrBankMICR").value = sMICR;
                        document.getElementById("txtChrBankCode").value = sBankBranchCode
                        document.getElementById("txtChrBankName").value = sBankName;
                        document.getElementById("hdnChrBank").value = sBankBranchCode;

                        /*	document.getElementById("txtCBankCode").value = sBankBranchCode;
                            document.getElementById("txtCBankName").value = sBankName;
                             if(sBranchName.length != 0) 
                                document.getElementById("txtCBankName").value += "(" +sBranchName  + ")";
                            document.getElementById("txtCBankName").title = sBankName;
                            if(sBranchName.length != 0)  
                                document.getElementById("txtCBankName").title += "(" +sBranchName  + ")";
                            document.getElementById("txtCMICR").value = sMICR;
                        */
                    }
                }

            }

        }
        function body_onload() {
            refNo = parseInt(document.all("hdnRefPOAId").value);
            refNoSign = parseInt(document.all("hdnRefNoSign").value);
            fnTabClick('0');
            /// simulate click 
            /// needs review 
            HolderCountry_Onchange();
            PermanentAddCountry_Onchange();          
            if (document.all("hdnClientMode").value == "NEW") {
                if (document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur('FH');
                }
                if (document.getElementById("txtCAddress5").value.toUpperCase() == "INDIA") {
                    PIN_onBlur('FHLADD');
                }
            }
            lstReportFormatOnClick();
            EnableIPVDetails();
            document.all("pnlCrrAddress").style.display = "inline";
            try { InitializeMenuArea(); } catch (e) { }

            populatelstAccntType();
            //Removed occupation code from CM Account
            //setOccupationCode();	

            setTaxDeductionStatus();
            if (document.all("hdnCommand").value == "VIEW") {
                document.all("chkCorrAddress").disabled = true;
                document.all("cmdDelete").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;

                document.all("cmdCopyDetails").disabled = true;
                document.all("Button1").disabled = true;
                document.all("cmdBranchSearch").disabled = true;
                document.all("cmdSearchCMID").disabled = true;
                document.all("cmdDivBankSearch").disabled = true;
                document.all("cmdBillScheme").disabled = true;
                document.all("cmdRelSearch").disabled = true;
                document.all("cmdChrgsBnkSearch").disabled = true;
                document.all("cmdSearchCMID").disabled = true;

                document.all("chkDivBankECS").disabled = true;
                document.all("chkSMSFlag").disabled = true;
                document.all("chkSmsFlag").disabled = true;
                document.all("txtDivBankAccntNo").disabled = true;
                document.all("txtDivBankName").disabled = true;
                document.all("txtDivBankCode").disabled = true;
                document.all("lstHldrTaxDedStat").disabled = true;
                document.all("txtTradingId").disabled = true;

                document.all("chkGetChargeBankDetails").disabled = true;
                document.all("cmdViewreport").disabled = true;
                document.all("txtCAddress5").disabled = true;
                document.all("ChkFirstHldrPanExemption").disabled = true;
                document.all("cmdAddSignatory").disabled = true;
                document.all("cmdAddClientSignatory").disabled = true;
                //document.all("lstPOANumber").disabled = true;
                //document.all("lstImageNoClient").disabled = true;
                //document.all("lstImageSrc").disabled = true;
                document.all("cmdFranchise").disabled = true;
                document.all("chkIPVPerformed").disabled = true;
                document.all("cmdKYCCompliance").disabled = true;
            }
            if (document.all("hdnStatusCode").value != 0) {
                document.all("cmdDelete").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;
                document.all("cmdSearchGroup").disabled = true;
                document.all("cmdSearchCMID").disabled = true;
                document.all("txtHldrCCID").disabled = true;
                document.all("lstHldrStockEx").disabled = true;
                document.all("txtHldrCMID").disabled = true;
                document.all("cmdSearchCMID").disabled = true;
                document.all("Button1").disabled = true;
                document.all("txtHldrSEBIRegNo").disabled = true;
                document.all("lstHldrTaxDedStat").disabled = true;
            }
            try {
                document.all("hdnBranch").focus();
            }
            catch (e)
            { }

            if (bLoadDefaults) {

                loadDefaultValues();
                //added by kiran to set value back to control on load
                document.getElementById("lstHldrPriPhoneInd").value = "M";
                document.getElementById("txtHldrCountry").value = "India";
				document.getElementById("txtCAddress5").value = "India"
            }

            if (document.all("hdnClientId").value != "" && document.all("hdnClientMode").value != "VIEW_EXST") {
                document.all("cmdViewreport").disabled = false;
                LoadControlDetails(document.all("hdnClientId").value);
            }
            addhandlers(document.forms[0].all);
            if (bServerError) {
                var errDlg = document.getElementById('errorDialog');
                cmd_DisplayErrDialog_onclick();
                //var errTbl = document.getElementById('TblerrorHeader');
                errDlg.style.visibility = "visible";
                //errTbl.style.visibility = "visible"; 	

            }
            var Product_Type = document.getElementById("lstProduct").value;
            if (Product_Type == 38 || Product_Type == 42) {
                ClearSebiRegNo();
            }
            document.getElementById("cmdPaymentDetails").value = "+";
            cmdShowPayment_Click("+")
            lstImageNoClient_OnClick();
            lstPOANumber_OnClick();
            EnableDisablePayment();
            // Hide/Show PMLA details
            /*Below line removed to display for all 
            var strPMLASupport = getKeyValueSetting('PMLA_SUPPORT','CDSL') ;	*/
            var strPMLASupport = "Y";
            if (strPMLASupport == 'N') {
                document.all("tblPMLA").style.display = "none";
            }
            else {
                document.all("tblPMLA").style.display = "inline";
            }

            // Hide/Show Email details
            var strEmailSupport = getKeyValueSetting('EMAIL_SUPPORT', 'CDSL');
            if (strEmailSupport == 'Y') {
                document.all("tbEmailDetails").style.display = "inline";
            }
            else {
                document.all("tbEmailDetails").style.display = "none";
            }

            // PAN Exemption

            if (document.all("txtHldrPAN").value == "EXMPT1234E") {
                document.all("ChkFirstHldrPanExemption").checked = true;
                document.all("txtHldrPAN").readOnly = true;
            }

            document.all("ChkSecHldrPanExemption").disabled = true;
            document.all("ChkThirdHldrPanExemption").disabled = true;

            GetKRAStatus('txtHldrPAN', 'spnFirstHldrPanKraStatus');
            GetKRAStatus('txtSecHldrPAN', 'spnSecHldrPanKraStatus');
            GetKRAStatus('txtTrdHldrPAN', 'spnThirdHldrPanKraStatus');
			try {
            if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText == '13029500') {
                document.getElementById("tdKYCRefNo").style.display = "inline";
                 }
            }
            catch (e) { }
            //alert(document.getElementById("txtHldrCountry").value);
            //alert("M")
            //alert(document.getElementById("lstHldrPriPhoneInd").value);
            //IBL PAN
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'CDSL');
            if (ValidatePANOnline == "Y") {  
                
                //document.all("trtxtHolder").style.display = "inline";
                //document.all("trchkHolder").style.display = "inline";
                document.all("trchkFirstHolder").style.display = "inline";
                document.all("trtxtFirstHolder").style.display = "inline";                
            }
            else {                
                //document.all("trtxtHolder").style.display = "none";
                //document.all("trchkHolder").style.display = "none";
                document.all("trchkFirstHolder").style.display = "none";
                document.all("trtxtFirstHolder").style.display = "none";
            }
            //IBL PAN
        }

        function HolderCountry_Onchange() {
            if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                document.all("txtCorpState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
            } else {
                document.all("txtCorpState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
            }
        }

        function PermanentAddCountry_Onchange() {
            if (document.all("txtCAddress5").value.toUpperCase() == "INDIA") {
                document.all("txtNRILState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            } else {
                document.all("txtNRILState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
            }
        }

        function cmdShowPayment_Click(val) {
            var x = document.getElementById("cmdPaymentDetails");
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

        function EnableDisablePayment() {
            if (document.all("optCash").checked) {
                optCash_onclick();
            }
            else if (document.all("optCheque").checked) {
                optCheque_onclick();
            }
            else {
                optBoth_onclick();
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

        function lstAccntType_onchange() {
            var selectedAcctHolder = "";
            selectedAcctHolder = document.getElementById("lstAccntType").value
            setProdtType();
            setAcctSubType();

            //setTaxDeductionStatus();
            //setOccupationCode();

        }


        //var sXMLValidTaxDedCombination =  "<MAIN><ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' ><TDS> <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>   </TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' ><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' ><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' ><TDS> <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS>        </ACCT_TYPE>   <ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' ><TDS>  </TDS>  </ACCT_TYPE>   <ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'>     <TDS>    </TDS>        </ACCT_TYPE> <ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'><TDS>   </TDS>     </ACCT_TYPE>  <ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'><TDS>   </TDS></ACCT_TYPE>  <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'><TDS>   </TDS></ACCT_TYPE>  <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'><TDS>   </TDS></ACCT_TYPE>  	<ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'><TDS>   </TDS></ACCT_TYPE>     <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'><TDS>  </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'><TDS>  </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'><TDS></TDS></ACCT_TYPE> <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'><TDS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'><TDS>   </TDS></ACCT_TYPE> </MAIN>";
        var sXMLValidTaxDedCombination = "<MAIN><ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' ><TDS> <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS></ACCT_TYPE>   <ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' ><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS></ACCT_TYPE><ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' ><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS></ACCT_TYPE><ACCT_TYPE CODE= '12' DESC = 'CM-POOL CORPORATE'><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS></ACCT_TYPE><ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' ><TDS> <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS></TDS></ACCT_TYPE><ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' ><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS></TDS></ACCT_TYPE><ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS></TDS></ACCT_TYPE> <ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS>     </ACCT_TYPE>  <ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>  <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>  <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>  	<ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><TDS><TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>     <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>  </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>  </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS></TDS></ACCT_TYPE> <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'><TDS><TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   </TDS></ACCT_TYPE>       <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'><TDS><TAX_DED_STATUS CODE = '0'>NOT APPLICABLE</TAX_DED_STATUS>   </TDS></ACCT_TYPE> <ACCT_TYPE CODE='15' DESC='SETTLEMENT DEFAULT ACCOUNT (CH POOL)' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='16' DESC='SETTLEMENT ESCROW ACCOUNT (CH ESCROW)' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='17' DESC='OTHER DEPOSITORY NOSTRO ACCOUNT' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='43' DESC='NSCCL Clearing Member Account - NSE SLB' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='44' DESC='CM Investors Securities Account - NSE - SLB' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='45' DESC='CM Principal Account - BSE - SLB' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='46' DESC='CM Pool Account -BSE - SLB' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='47' DESC='CM Investors Securities Account - BSE - SLB' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='50' DESC='NSEL Clearing Member Pool Account' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='51' DESC='MCX-SX Clearing Member Account' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='52' DESC='RSX Clearing Member Account' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE> <ACCT_TYPE CODE='53' DESC='ACE Clearing Member Account' > <TDS> <TAX_DED_STATUS CODE='10'>OTHERS</TAX_DED_STATUS>  </TDS> </ACCT_TYPE></MAIN>"

        // Added on 07-11	
        function setTaxDeductionStatus() {
            var lstElement = document.getElementById("lstProduct")
            var selectedItem = lstElement.value;
            //alert(selectedItem);
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstHldrTaxDedStat").options.length - 1;
            // remove all items 		
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstHldrTaxDedStat").remove(i);

            if (!objTypesXMLDOM.loadXML(sXMLValidTaxDedCombination)) {
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOM.getElementsByTagName("MAIN");
                var listsize = document.getElementById("lstHldrTaxDedStat").options.length - 1


                var nodes = objTypesXMLDOM.selectNodes("MAIN/ACCT_TYPE[@CODE=" + selectedItem + "]/TDS/TAX_DED_STATUS");
                //alert(" Nodez  "  + nodes[0].text);
                //alert(" Nodez  "  + nodes[0].getAttribute("CODE"));
                //alert("nodes s Length:"+ nodes.length);
                for (var i = 0; i < nodes.length; i++) {
                    //if (nodes.item(i).childNodes.item(0).text == selectedItem )
                    //	{	
                    newoption = document.createElement("OPTION");
                    newoption.text = nodes[i].text;
                    newoption.value = nodes[i].getAttribute("CODE");
                    //alert("newoption:"+newoption);
                    //alert("item(0).text"+nodes.item(i).childNodes.item(0).text);
                    //alert("item(0).text"+nodes.item(0).text);
                    //alert("item(1).text"+nodes.item(i).childNodes.item(1).text);	
                    if (TdsCode != null && newoption.value == TdsCode) {
                        newoption.selected = true;
                    }

                    document.getElementById("lstHldrTaxDedStat").add(newoption);

                    //	 }			
                }
            }
            if (lstElement != null) {
                var selectedElement = lstElement.value;
            }
        }

        //var sXMLOccupationCode = "<MAIN> <ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> </OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' ><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'> <OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION> </ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>  <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'><OCCUPATION><OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE> </MAIN>";
        //var sXMLOccupationCode = "<xml id='XMLValidTaxDedCombination'><MAIN><ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '15' DESC = 'SETTLEMENT DEFAULT ACCOUNT (CH POOL)' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '16' DESC = 'SETTLEMENT ESCROW ACCOUNT (CH ESCROW)' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '17' DESC = 'OTHER DEPOSITORY NOSTRO ACCOUNT' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '12' DESC = 'CM-POOL CORPORATE' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'>  <OCCUPATION>  <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE> </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION>  	 </ACCT_TYPE> 	<ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'>	<OCCUPATION>  	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	  <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> </MAIN> </xml>";
        var sXMLOccupationCode = "<MAIN><ACCT_TYPE CODE= '9' DESC = 'CM-PRINCIPAL INDIVIDUAL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '10' DESC = 'CM-PRINCIPAL CORPORATE' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '11' DESC = 'CM-POOL INDIVIDUAL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '15' DESC = 'SETTLEMENT DEFAULT ACCOUNT (CH POOL)' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '16' DESC = 'SETTLEMENT ESCROW ACCOUNT (CH ESCROW)' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '17' DESC = 'OTHER DEPOSITORY NOSTRO ACCOUNT' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE>  <ACCT_TYPE CODE= '12' DESC = 'CM-POOL CORPORATE' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '13' DESC = 'SETTELMENT LIEN  ACCOUNT CM ESCROW' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '14' DESC = 'CM VYAJ BADLA POOL' >	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 	</OCCUPATION>  </ACCT_TYPE><ACCT_TYPE CODE= '19' DESC= 'NSCCL CLEARING MEMBER ACCOUNT'>  <OCCUPATION>  <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE> </OCCUPATION>  </ACCT_TYPE> <ACCT_TYPE CODE= '23' DESC = 'AHEMDABAD CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION>  	 </ACCT_TYPE> 	<ACCT_TYPE CODE= '25' DESC = 'CSE CLEARING MEMBER ACCOUNT'>	<OCCUPATION>  	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '26' DESC = 'DSE CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	  <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '27' DESC = 'NSCCL ALBM ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '28' DESC = 'OTCEI CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '29' DESC = 'CM INVESTORS SECURITIES ACCOUNT-BSE'><OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '30' DESC = 'CM INVESTORS SECURITIES ACCOUNT-NSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE>  <ACCT_TYPE CODE= '31' DESC = 'CM INVESTORS SECURITIES ACCOUNT-ASE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '32' DESC = 'CM INVESTORS SECURITIES ACCOUNT-CSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '33' DESC = 'CM INVESTORS SECURITIES ACCOUNT-DSE'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '34' DESC = 'CM INVESTORS SECURITIES ACCOUNT-OTCEI'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '35' DESC = 'EARLY PAYIN ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '38' DESC = 'NCDEX CLEARING MEMBER POOL'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE><OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE>	 <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE>	</OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '42' DESC = 'MCX CLEARING MEMBER ACCOUNT'>	<OCCUPATION>	 <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> </MAIN> ";
        function setOccupationCode() {
            var lstElement = document.getElementById("lstProduct");
            var selectedItem = lstElement.value;
            //alert("pRODUCT cODE:"+selectedItem);
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstHldrOccupation").options.length - 1;
            // remove all items 		
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstHldrOccupation").remove(i);
            //alert("XML:"+sXMLOccupationCode)
            if (!objTypesXMLDOM.loadXML(sXMLOccupationCode)) {
                //alert("1:");	
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOM.getElementsByTagName("MAIN");
                var listsize = document.getElementById("lstHldrOccupation").options.length - 1


                var nodes = objTypesXMLDOM.selectNodes("MAIN/ACCT_TYPE[@CODE=" + selectedItem + "]/OCCUPATION/OCCUPATION_CODE");
                //alert(" Nodez  "  + nodes[0].text);
                //alert(" Nodez  "  + nodes[0].getAttribute("CODE"));
                //alert("nodes s Length:"+ nodes.length);

                for (var i = 0; i < nodes.length; i++) {
                    //if (nodes.item(i).childNodes.item(0).text == selectedItem )
                    //	{	
                    newoption = document.createElement("OPTION");
                    newoption.text = nodes[i].text;
                    newoption.value = nodes[i].getAttribute("CODE");
                    //alert("newoption:"+newoption);
                    //alert("item(0).text"+nodes.item(i).childNodes.item(0).text);
                    //alert("inewoption.value"+newoption.value);
                    //alert("item(1).text"+nodes.item(i).childNodes.item(1).text);
                    if (occupationCode != null && newoption.value == occupationCode) {
                        newoption.selected = true;
                    }

                    document.getElementById("lstHldrOccupation").add(newoption);

                    //	 }			
                }
            }
            if (lstElement != null) {
                var selectedElement = lstElement.value;
            }
        }
        //end 07-11		
        function setAcctSubType() {


            var lstElement = document.getElementById("lstAccntType")
            var selectedItem = lstElement.value;

            var lstElement1 = document.getElementById("lstProduct")
            var selectedItemProduct = lstElement1.value;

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
                    if (nodes.item(i).childNodes.item(1).text == selectedItem && nodes.item(i).childNodes.item(3).text == selectedItemProduct) {

                        //alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
                        newoption = document.createElement("OPTION");
                        newoption.text = nodes.item(i).childNodes.item(2).text;
                        newoption.value = nodes.item(i).childNodes.item(0).text;
                        if (accntSubType != null && newoption.value == accntSubType) {
                            newoption.selected = true;
                        }
                        document.getElementById("lstAcctSubType").add(newoption);
                    }
                }
            }
            if (lstElement != null) {
                var selectedElement = lstElement.value;
            }
        }
        function setProdtType() {
            //alert("HIDEN Value len: "+document.getElementById("hdnProductType").value.length	 );

            var lstElement = document.getElementById("lstAccntType")
            var selectedItem = lstElement.value;
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstProduct").options.length - 1;
            // remove all items 

            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstProduct").remove(i);
            if (!objTypesXMLDOM.loadXML(XMLProductsDetails.xml)) {
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/Product_master");
                var listsize = document.getElementById("lstProduct").options.length - 1
                for (var i = 0; i < nodes.length; i++) {
                    if (nodes.item(i).childNodes.item(1).text == selectedItem) {
                        //alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
                        newoption = document.createElement("OPTION");
                        newoption.text = nodes.item(i).childNodes.item(2).text;
                        newoption.value = nodes.item(i).childNodes.item(0).text;
                        if (product != null && newoption.value == product) {
                            newoption.selected = true;
                        }
                        document.getElementById("lstProduct").add(newoption);
                    }
                }
            }

            if (lstElement != null) {

                var selectedElement = lstElement.value;
            }

            if (document.getElementById("hdnProductType").value.trim().length > 0) {
                //alert(222);
                //alert(document.getElementById("hdnProductType").value);
                document.getElementById("lstProduct").value = document.getElementById("hdnProductType").value;
            }
        }
        function chkCorrAddress_onclick() {
            if (document.all("chkCorrAddress").checked) {
                //modified on 16-10

                if (document.getElementById("txtHldrAddress2").value != "" && document.getElementById("txtHldrAddress1").value != "") {
                    if ((document.getElementById("txtHldrAddress1").value + "," +
                        document.getElementById("txtHldrAddress2").value).length > 30) {
                        alert("Length of Bldg/Street cannot be more than 30. Hence enter the address manually.");
                        document.all("chkCorrAddress").checked = false;
                        return;

                    }
                    else {
                        document.getElementById("txtCAddress1").value = document.getElementById("txtHldrAddress1").value + "," +
                            document.getElementById("txtHldrAddress2").value;
                    }
                    // document.getElementById("txtCAddress1").value =document.getElementById("txtHldrAddress1").value +","+
                    //document.getElementById("txtHldrAddress2").value ;
                }
                else {
                    document.getElementById("txtCAddress1").value = document.getElementById("txtHldrAddress1").value;
                }

                if (document.getElementById("txtHldrAddress1").value == "") {
                    document.getElementById("txtCAddress1").value = document.getElementById("txtHldrAddress2").value;
                }


                document.getElementById("txtCAddress2").value = document.getElementById("txtHldrAddress3").value;

                document.getElementById("txtCAddress3").value = document.getElementById("txtHldrCity").value;
                //state country
                /*
                commented on 31-10-2006
                reason: instead of concatting the fields, added text box for country.
                document.getElementById("ddlNRILState").value =document.getElementById("ddlCorpState").value 
                + "," + document.getElementById("txtHldrCountry").value;						
                if (document.getElementById("ddlNRILState").value.trim() == ",")
                {
                    document.getElementById("ddlNRILState").value = "";
                }
                */
                document.getElementById("ddlNRILState").value = document.getElementById("ddlCorpState").value
                document.getElementById("txtCAddress5").value = document.getElementById("txtHldrCountry").value;
                //end 31-10-2006

                //mail
                document.getElementById("txtCE_mail").value = document.getElementById("txtHldrEmail").value;
                //fax
                document.getElementById("txtCFAX").value = document.getElementById("txtHldrFAX").value;
                //phone
                document.getElementById("txtCPhone").value = document.getElementById("txtHldrPriPhone").value;
                //PIN
                document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value;

                //CitySequence no for permanant
                document.getElementById("hdnNRILStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                document.getElementById("hdnNRILCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                document.getElementById("hdnNRILocalCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
            }

            else {
                //do notthing 
            }


        }

        //IBL PAN
        //First Holder
        function CopyFirstHldrName() {
            if (document.all("chkFirstHolder").checked) 
                document.all("txtFirstHldrNamePan").value = document.all("txtHldrName").value;            
            else
                document.all("txtFirstHldrNamePan").value = "";                 
        }

        //Second Holder
        //function CopySecondHldrName() {
        //    if (document.all("chkSecondHolder").checked) 
        //        document.all("txtSecondHldrNamePan").value = document.all("txtSecHldrName").value;            
        //    else
        //        document.all("txtSecondHldrNamePan").value = "";
        //}

        //Third Holder
        //function CopyThirdHldrName() {
        //    if (document.all("chkThirdHolder").checked) 
        //        document.all("txtSecondHldrNamePan").value = document.all("txtTrdHldrName").value;            
        //    else
        //        document.all("txtSecondHldrNamePan").value = "";
        //}
        //IBL PAN

        function optBoth_onclick() {
            document.all("txtCash").disabled = false;
            document.all("txtChequeAmt").disabled = false;
            document.all("txtChequeNo").disabled = false;
            document.all("txtPaymentBankName").disabled = false;
        }
        function optCash_onclick() {
            if (document.all("optCash").checked) {
                if (document.all("txtChequeAmt").value != "") {
                    if (confirm("Remove all cheque details ?")) {
                        document.all("txtCash").disabled = false;
                        document.all("txtChequeAmt").disabled = true
                        document.all("txtChequeNo").disabled = true
                        document.all("txtPaymentBankName").disabled = true
                        document.all("txtChequeAmt").value = "";
                        document.all("txtChequeNo").value = "";
                        document.all("txtPaymentBankName").value = "";
                        document.all("hdnPaymentBank").value = "";
                    }
                    else {
                        document.all("optBoth").checked = true;
                        optBoth_onclick();
                    }
                }
                else {
                    document.all("txtChequeAmt").disabled = true
                    document.all("txtChequeNo").disabled = true
                    document.all("txtPaymentBankName").disabled = true
                    document.all("txtCash").disabled = false;
                }
            }

        }
        function optCheque_onclick() {

            if (document.all("optCheque").checked) {

                if (document.all("txtCash").value != "") {
                    if (confirm("Remove all cash details ?")) {
                        document.all("txtCash").value = "";
                        document.all("txtCash").disabled = true;
                        document.all("txtChequeAmt").disabled = false;
                        document.all("txtChequeNo").disabled = false;
                        document.all("txtPaymentBankName").disabled = false;

                    }
                    else {
                        document.all("optBoth").checked = true;
                    }
                }
                else {
                    document.all("txtCash").disabled = true;
                    document.all("txtChequeAmt").disabled = false;
                    document.all("txtChequeNo").disabled = false;
                    document.all("txtPaymentBankName").disabled = false;
                }

            }

        }
        function cmdBillScheme_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../cdsl/frameBillSchemeHelpList.htm", oArg, "dialogWidth:480px;dialogHeight:500px");
            if (retVal != null) {
                document.getElementById("txtBillScheme").value = retVal.SchemeCode;
                document.getElementById("txtBillSchemeName").value = retVal.SchemeDesc;


            }
        }

        function setFocusOnControl(name) {
            if (name != "undefined") {
                if ((name.style.visibility != "hidden") && (name.style.display != "none") && (!name.disabled))
                    name.focus();
            }
        }
        function cmdSearchCMID_OnClick() {
            var retVal;
            var oArg = new Object();
            var sExchangeId = document.all("lstHldrStockEx").value;
            oArg.ExchangeId = sExchangeId;
            retVal = window.showModalDialog("FrameCMMasterHelpList.htm", oArg);
            if (retVal != null) {
                var lstHldrStockEx = document.all("lstHldrStockEx");

                document.all("lstHldrStockEx").value = retVal.ExchangeId;
                document.all("txtHldrCCID").value = retVal.ClearingHouseCode;
                lstHldrStockEx.title = lstHldrStockEx.item(lstHldrStockEx.selectedIndex).text;

                document.all("txtHldrCMID").value = retVal.CM_ID;
            }
            return;
        }


        //-copy details on click 
        function cmdCopyDetails_onclick(mType) {
            var oArg = new Object();
            oArg.operation = "COPY_DETAILS_CM";
            var retVal;
            if (mType == "BO")
                retVal = window.showModalDialog("FrameTempBOClientHelpList.htm", oArg);
            else
                retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);

            if (retVal != null) {
                var ResponseXMLDOM = new ActiveXObject("MSXML2.DOMDocument");
                var xmlSelecteditem = retVal.selectedXml;
                if (!ResponseXMLDOM.loadXML(xmlSelecteditem)) {
                    var Err = "No details selected";
                    alert(Err);
                }

                //GENERAL DETAILS 
                var node;
                node = ResponseXMLDOM.selectSingleNode("/RESPONSE");
                if (node != null) {
                    //if (ResponseXMLDOM.selectSingleNode("RESPONSE/ACCT_TYPE")!=null)
                    //{
                    //	document.getElementById("lstAccntType").value 
                    //		= node.getElementsByTagName("ACCT_TYPE").item(0).text;		
                    //	lstAccntType_onchange();
                    //}
                    //if (ResponseXMLDOM.selectSingleNode("RESPONSE/ACCT_SUBTYPE")!=null)	
                    //document.getElementById("lstAcctSubType").value 
                    //	= node.getElementsByTagName("ACCT_SUBTYPE").item(0).text;											

                    //if (ResponseXMLDOM.selectSingleNode("RESPONSE/PRODUCT_CODE")!=null)	
                    //document.getElementById("lstProduct").value 
                    //		= node.getElementsByTagName("PRODUCT_CODE").item(0).text;							

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/BILL_SCHEME") != null)
                        document.getElementById("txtBillScheme").value
                            = node.getElementsByTagName("BILL_SCHEME").item(0).text;
                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/FAX_INDEMNITY") != null)
                        if (node.getElementsByTagName("FAX_INDEMNITY").item(0).text == 'True')
                            document.getElementById("chkFaxIndemnity").checked = true;
                        else
                            document.getElementById("chkFaxIndemnity").checked = false;
                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/PRODUCT_CODE") != null) {
                        document.getElementById("lstProduct").value = node.getElementsByTagName("PRODUCT_CODE").item(0).text;
                    }

                }
                // HOLDER DETAILS 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/FIRST_HOLDER");
                if (node != null) {
                    document.getElementById("txtHldrAddress1").value =
                        node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtHldrAddress2").value =
                        node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtHldrAddress3").value =
                        node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtHldrCity").value =
                        node.getElementsByTagName("CITY").item(0).text
                    document.getElementById("txtHldrCountry").value =
                        node.getElementsByTagName("COUNTRY").item(0).text
                    //alert(document.getElementById("txtHldrCountry").value);
                    document.getElementById("txtHldrEmail").value =
                        node.getElementsByTagName("EMAIL").item(0).text
                    document.getElementById("txtHldrFAX").value =
                        node.getElementsByTagName("FAX").item(0).text
                    document.getElementById("txtHldrFthrHsbName").value =
                        node.getElementsByTagName("FH_NAME").item(0).text
                    document.getElementById("txtHldrLastName").value =
                        node.getElementsByTagName("LAST_NAME").item(0).text
                    document.getElementById("txtHldrMiddleName").value =
                        node.getElementsByTagName("MIDDLE_NAME").item(0).text
                    document.getElementById("txtHldrName").value =
                        node.getElementsByTagName("FIRST_NAME").item(0).text
                    document.getElementById("txtHldrPIN").value =
                        node.getElementsByTagName("PIN").item(0).text
                    document.getElementById("txtHldrPriPhone").value =
                        node.getElementsByTagName("PHONE").item(0).text
                    document.getElementById("txtHldrSecPhone").value =
                        node.getElementsByTagName("ALT_PHONE").item(0).text
                    document.getElementById("ddlCorpState").value =
                        node.getElementsByTagName("STATE").item(0).text
                    document.getElementById("txtHldrSuffx").value =
                        node.getElementsByTagName("SUFFIX").item(0).text
                    document.getElementById("txtHldrTitle").value =
                        node.getElementsByTagName("TITLE").item(0).text

                    if (node.getElementsByTagName("DOB").item(0).text != "") {
                        document.getElementById("txtHldrDOB").value =
                            node.getElementsByTagName("DOB").item(0).text
                    }
                    else {
                        document.getElementById("txtHldrDOB").value = "dd/mm/yyyy";

                    }
                }

                // NOMINEE  DETAILS  		
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");
                if (node != null) {
                }
                // GUARDIAN DETAILS 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/GUARDIAN");
                if (node != null) {
                }

                // SECOND HOLDER DETAILS 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/SEC_HOLDER");
                if (node != null) {

                    document.getElementById("txtSecHldrCW").value = node.getElementsByTagName("ITCIRWRD").item(0).text;
                    document.getElementById("txtSecHldrFHName").value = node.getElementsByTagName("FH_NAME").item(0).text;
                    document.getElementById("txtSecHldrLstName").value = node.getElementsByTagName("LAST_NAME").item(0).text;
                    document.getElementById("txtSecHldrMidName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text;
                    document.getElementById("txtSecHldrName").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
                    document.getElementById("txtSecHldrPAN").value = node.getElementsByTagName("PAN").item(0).text;
                    document.getElementById("txtSecHldrSuffx").value = node.getElementsByTagName("SUFFIX").item(0).text;
                    document.getElementById("txtSecHldrTitle").value = node.getElementsByTagName("TITLE").item(0).text;
                }
                //THIRD HOLDER DETAILS 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/TRD_HOLDER");
                if (node != null) {
                    document.getElementById("txtTrdHldrCW").value = node.getElementsByTagName("ITCIRWRD").item(0).text;
                    document.getElementById("txtTrdHldrFHName").value = node.getElementsByTagName("FH_NAME").item(0).text;
                    document.getElementById("txtTrdHldrLstName").value = node.getElementsByTagName("LAST_NAME").item(0).text;
                    document.getElementById("txtTrdHldrMidName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text;
                    document.getElementById("txtTrdHldrName").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
                    document.getElementById("txtTrdHldrTitle").value = node.getElementsByTagName("TITLE").item(0).text;
                    document.getElementById("txtTrdHldrPAN").value = node.getElementsByTagName("PAN").item(0).text;
                    document.getElementById("txtTrdHldrSuffx").value = node.getElementsByTagName("SUFFIX").item(0).text;
                }
                //CHARGES BANK 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/CHARGES_BANK");
                if (node != null) {
                    document.getElementById("hdnChrBank").value = node.getElementsByTagName("BANK_CODE").item(0).text;
                    document.getElementById("lstChrBankAccntType").value = node.getElementsByTagName("ACCT_TYPE").item(0).text;
                    document.getElementById("txtChrBankAccntNo").value = node.getElementsByTagName("ACCT_NUMBER").item(0).text;
                    document.getElementById("txtChrBankCode").value = node.getElementsByTagName("BANK_CODE").item(0).text;
                    document.getElementById("txtChrBankMICR").value = node.getElementsByTagName("MICR").item(0).text;
                    document.getElementById("txtChrBankName").value = node.getElementsByTagName("NAME").item(0).text;
                }
                //Dividend BANK
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/DIV_BANK");
                if (node != null) {
                }
                //CORRESPONDANCE 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/CORR_ADDRESS");
                if (node != null) {
                    document.getElementById("txtCAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtCAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtCAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("ddlNRILState").value = node.getElementsByTagName("ddlCorpState").item(0).text
                    document.getElementById("txtCCntPerson").value = node.getElementsByTagName("CONTACT_PERSON").item(0).text
                    document.getElementById("txtCE_mail").value = node.getElementsByTagName("EMAIL").item(0).text
                    document.getElementById("txtCFAX").value = node.getElementsByTagName("FAX").item(0).text
                    document.getElementById("txtCPhone").value = node.getElementsByTagName("PHONE").item(0).text
                    document.getElementById("txtCPIN").value = node.getElementsByTagName("PIN").item(0).text
                }
                //LOCAL ADDRESS
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/LOCAL_ADDRESS");
                if (node != null) {
                }

                //FOREIGN ADDRESS
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/FOREIGN_ADDRESS");
                if (node != null) {
                }
                //POA	
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/POA");
                if (node != null) {
                    document.getElementById("txtPOAAddesss1").value = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtPOAAddesss2").value = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtPOAAddesss3").value = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtPOAAltPh").value = node.getElementsByTagName("ALT_PHONE").item(0).text
                    document.getElementById("txtPOACity").value = node.getElementsByTagName("CITY").item(0).text
                    document.getElementById("txtPOACountry").value = node.getElementsByTagName("COUNTRY").item(0).text
                    document.getElementById("txtPOAEmail").value = node.getElementsByTagName("EMAIL").item(0).text
                    document.getElementById("txtPOAFAX").value = node.getElementsByTagName("FAX").item(0).text
                    document.getElementById("txtPOAFHName").value = node.getElementsByTagName("FH_NAME").item(0).text
                    document.getElementById("txtPOAFirstName").value = node.getElementsByTagName("FIRST_NAME").item(0).text
                    document.getElementById("txtPOAITCrWard").value = node.getElementsByTagName("ITCIRWRD").item(0).text
                    document.getElementById("txtPOALastName").value = node.getElementsByTagName("LAST_NAME").item(0).text
                    document.getElementById("txtPOAMiddleName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text
                    document.getElementById("txtPOAPANGIR").value = node.getElementsByTagName("PAN").item(0).text
                    document.getElementById("txtPOAPIN").value = node.getElementsByTagName("PIN").item(0).text
                    document.getElementById("txtPOAPriPh").value = node.getElementsByTagName("PHONE").item(0).text
                    document.getElementById("txtPOARemark").value = node.getElementsByTagName("REMARK").item(0).text
                    document.getElementById("txtPOAState").value = node.getElementsByTagName("STATE").item(0).text
                    document.getElementById("txtPOASuffix").value = node.getElementsByTagName("SUFFIX").item(0).text
                    document.getElementById("txtPOATitle").value = node.getElementsByTagName("TITLE").item(0).text
                    document.getElementById("txtPOAUsrTxt1").value = node.getElementsByTagName("UT1").item(0).text
                    document.getElementById("txtPOAUsrTxt2").value = node.getElementsByTagName("UT2").item(0).text
                    document.getElementById("txtPOAUsrTxt3").value = node.getElementsByTagName("UT3").item(0).text
                    document.getElementById("lstPOAAltPhInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
                    document.getElementById("lstPOAPriPhInd").value = node.getElementsByTagName("PHONE_IND").item(0).text
                }

            }
        }

        function ClearSebiRegNo() {
            //Removed occupation code from CM Account
            //setOccupationCode();
            setTaxDeductionStatus();
            var Product_Type = document.getElementById("lstProduct").value;
            //alert("Product_Type:"+Product_Type);
            // added on 08-11-2006
            //REason to handle Stock exchange combo value for CISA accounts.
            setAcctSubType();
            if (Product_Type == 29) {
                //alert("Product_Type:"+Product_Type);
                document.getElementById("lstHldrStockEx").value = 11;
                document.getElementById("lstHldrStockEx").style.display = "block";

            }
            else if (Product_Type == 30) {
                document.getElementById("lstHldrStockEx").value = 12;
                document.getElementById("lstHldrStockEx").style.display = "block";

            }
            else if (Product_Type == 31) {
                document.getElementById("lstHldrStockEx").value = 15;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
            else if (Product_Type == 32) {
                document.getElementById("lstHldrStockEx").value = 13;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
            else if (Product_Type == 33) {
                document.getElementById("lstHldrStockEx").value = 14;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
            else if (Product_Type == 34) {
                document.getElementById("lstHldrStockEx").value = 19;
                document.getElementById("lstHldrStockEx").style.display = "block";
            }
            //end
            if (Product_Type == 38 || Product_Type == 42) {
                document.getElementById("txtHldrSEBIRegNo").value = "";
                document.getElementById("txtHldrSEBIRegNo").readOnly = true;
            }
            else {
                document.getElementById("txtHldrSEBIRegNo").readOnly = false;
            }

            if (Product_Type == 29 || Product_Type == 30 || Product_Type == 31 || Product_Type == 32 || Product_Type == 33 || Product_Type == 34) {
                document.getElementById("lstBoCategory").value = 12;
            }
            else if (Product_Type == 62)
            {
                document.getElementById("lstBoCategory").value = 8;
            }
            else if (Product_Type != 62)
            {
                if (document.getElementById("lstBoCategory").value == 8)
                {
                    document.getElementById("lstBoCategory").value = 0;
                }
            }
        }

        function hdnBranch_onChange() {
            document.all("txtBranch").value = "";
        }
        function chkSmsFlag() {

            priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
            altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
            priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
            altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
            document.getElementById("hdnPriPhone").value = priPhone;
            document.getElementById("hdnAltPhone").value = altPhone;
            if (priPhone != "M" && altPhone != "M") {
                alert("To Select SMS Flag, Select one of the primary or alternate Phone as Mobile.");
                document.all("chkSMSFlag").checked = false;
            }
            else if (priPhone == "M" || altPhone == "M") {
                if (priPhone == "M") {
                    if (priPhoneValue.length != 10) {
                        alert("To Select SMS Flag, Mobile No must be 10 digits");
                        document.all("chkSMSFlag").checked = false;
                    }
                }
                else if (altPhone == "M") {
                    if (altPhoneValue.length != 10) {
                        alert("To Select SMS Flag, Mobile No must be 10 digits");
                        document.all("chkSMSFlag").checked = false;
                    }
                }
            }

            /*if(document.getElementById("txtTotalNoOfImages").value == 0 || document.getElementById("txtTotalNoOfImages").value=="")
            {
                alert("SMS Flag is not allowed if signatures are not attached.Please attach signatures to select SMS Flag.");
                document.all("chkSMSFlag").checked = false;
            }*/
        }
        function priPhoneOnChange() {
            priPhone = document.getElementById("txtHldrPriPhone").value.trim();
            altPhone = document.getElementById("txtHldrSecPhone").value.trim();
            if (priPhone != "M" && altPhone != "M") {
                if (document.all("chkSMSFlag").checked) {
                    var confirmed = window.confirm("SMS Flag will be UnChecked, if you change the selected Phone Number");
                    if (confirmed) {
                        document.all("chkSMSFlag").checked = false;
                    }
                    else {
                        document.all("lstHldrPriPhoneInd").value = document.getElementById("hdnPriPhone").value.trim();
                        document.all("lstHldrSecPhoneInd").value = document.getElementById("hdnAltPhone").value.trim();
                        priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
                        altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();

                        if (priPhone == "" && altPhone == "") {
                            alert("To Select SMS Flag, Select one of the primary or alternate Phone.");
                            document.all("chkSMSFlag").checked = false;
                        }


                    }
                }
            }//End.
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
            if (document.all("txtHldrName").value != "") {
                ClientName = document.all("txtHldrName").value;
            }
            else {
                ClientName = "";
            }
            xml1 += "<REQUEST>";
            xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
            xml1 += ExpType;
            xml1 += "\" RPTNAME=\"RPT_ClientModifedDetails.rpt\">";
            xml1 += "<PARAMETERS>";
            xml1 += "<PARAM NAME=\"@CLIENT_ID\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"50\" />";
            xml1 += "</PARAMETERS>";
            xml1 += "<FORMULAFIELDS>";
            xml1 += "<FRMFLD NAME=\"sClientId\" VALUE=\"" + ClientIdDesc + "\" />";
            xml1 += "<FRMFLD NAME=\"sClientName\" VALUE=\"" + ClientName + "\" />";
            xml1 += "</FORMULAFIELDS>";
            xml1 += "<DISPLAYSETTING TYPE=\"" + "VIEW" + "\" />";
            xml1 += "</REPORT>";
            xml1 += "</REQUEST>";
            //alert(xml1);
            document.all("RptXml").value = escape(xml1);
            return true;
        }

        function cmdKYCCompliance_click() {

            var OArg = new Object();

            var strClientId = document.all("lblClient").innerText;
            var obj = new String();

            if (document.all("hdnSelectedItem").value == 0) {
                alert("KYC Compliance is allowed only for registered accounts.");
                return;
            }

            strClientId = strClientId.substring(8, 16);

            OArg.ClientId = strClientId;
            OArg.AcctId = document.all("hdnSelectedItem").value;
            OArg.FirstHolderName = document.all("txtHldrName").value;
            OArg.SecondHolderName = document.all("txtSecHldrName").value;
            OArg.ThirdHolderName = document.all("txtTrdHldrName").value;

            window.showModalDialog("FrameKYCComplianceDetails.htm", OArg, "dialogHeight:550px;dialogWidth:600px");

        }

        function getAccountId() {
            //alert('Account No : '+document.all("hdnSelectedItem").value);
            var AcctId = document.all("hdnSelectedItem").value;
            if (AcctId == '' || AcctId == '0')
                return '';
            else
                return AcctId + '~CVLKRA';

        }

        function GetKRAStatus(sourcectrlname, targetctrlname) {
            if (document.all(sourcectrlname).value != "") {
                var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');
                if (KeyValue == "TRUE" || KeyValue == "true" || KeyValue == "True")
                    GET_DECRIPTION_FOR_CODE('', 'GETKYCSTATUS', document.all(sourcectrlname).value, targetctrlname + ',null,null');
            }
        }

        function btnISDHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtISDCode").value = retVal.ISDCode;
            }
        }
        function btnSecPhISDHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecPhISDCode").value = retVal.ISDCode;
            }
        }

        function FillCitiDropdownForPin(AllCitiesString, BtnHiddenCity, CityControl) {

            var Hldrcities = "";
            Hldrcities = AllCitiesString.substring(1).split(",");
            //alert(Hldrcities);
            if (Hldrcities.length > 1) {
                BtnHiddenCity.style.display = 'inline';
                alert("Please select city from helplist");
            } else {
                BtnHiddenCity.style.display = 'none';
                CityControl.value = AllCitiesString.substring(1);
            }
            /*
                        for (var i = 0; i < Hldrcities.length; i++) {
                            CityDropDown.options[CityDropDown.options.length] = new Option(Hldrcities[i].split("-")[0], Hldrcities[i].split("-")[1]);
                        }
                        LoadCitySeqNo(CityDropDown, HdnCitySeqNo.id);*/
        }
        function PIN_onBlur(Holder_ID) {

            switch (Holder_ID) {
                case "FH"://1st holder


                    if (document.getElementById("txtHldrPIN").value.length == 6 && document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA") {
                        document.getElementById("txtHldrCity").value = "";
                        document.getElementById("txtCorpState").value = "";
                        document.getElementById("ddlCorpState").value = "";
                        document.getElementById("hdnFirstHoldCitySeqNo").value = "";
                        document.getElementById("hdnFirstHoldStateIsoCode").value = "";
                        document.getElementById("hdnHldrCity").value = "";
                        if (document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA") {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtHldrPIN").value, 'hdnHldrCity,ddlCorpState,hdnFirstHoldCitySeqNo,hdnFirstHoldStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnHldrCity").value, document.getElementById("btnCityHlist"), document.getElementById("txtHldrCity"));
                        } else {

                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtHldrPIN").value, 'hdnHldrCity,txtCorpState,hdnFirstHoldCitySeqNo,hdnFirstHoldStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnHldrCity").value, document.getElementById("btnCityHlist"), document.getElementById("txtHldrCity"));
                        }
                    } else {
                        document.getElementById("txtHldrCity").value = "";
                        document.getElementById("txtCorpState").value = "";
                        document.getElementById("hdnFirstHoldCitySeqNo").value = "";
                        document.getElementById("hdnFirstHoldStateIsoCode").value = "";
                        document.getElementById("hdnHldrCity").value = "";
                    }
                    break;
                case "FHLADD":
                    //Permanent Address
                    document.getElementById("txtCAddress3").value = "";
                    document.getElementById("txtNRILState").value = "";
                    document.getElementById("hdnNRILCitySeqNo").value = "";
                    document.getElementById("hdnNRILStateIsoCode").value = "";
                    document.getElementById("hdnNRILCity").value = "";
                    if (document.getElementById("txtCPIN").value.length == 6 && document.getElementById("txtCAddress5").value.toUpperCase() == "INDIA") {
                        if (document.getElementById("txtCAddress5").value.toUpperCase() == "INDIA") {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtCPIN").value, 'hdnNRILCity,ddlNRILState,hdnNRILCitySeqNo,hdnNRILStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnNRILCity").value, document.getElementById("btnNRILCity"), document.getElementById("txtCAddress3"));
                        }
                        else {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtCPIN").value, 'hdnNRILCity,txtNRILState,hdnNRILCitySeqNo,hdnNRILStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnNRILCity").value, document.getElementById("btnNRILCity"), document.getElementById("txtCAddress3"));
                        }
                    } else {
                        document.getElementById("txtCAddress3").value = "";
                        document.getElementById("txtNRILState").value = "";
                        document.getElementById("hdnNRILCitySeqNo").value = "";
                        document.getElementById("hdnNRILStateIsoCode").value = "";
                        document.getElementById("hdnNRILCity").value = "";
                        //return;
                    }
                    break;


            }

        }
        function btnCityHlist_onclick1(Controls) {
            var ControlsID = Controls.split(",");
            if (document.getElementById(ControlsID[0]).value != "") {

                var URL = "CityHelplist.aspx?Pincode=" + document.getElementById(ControlsID[0]).value;
                var retVal = window.showModalDialog(URL);
                if (retVal != null) {
                    document.getElementById(ControlsID[1]).value = retVal.CityName;
                    document.getElementById(ControlsID[2]).value = retVal.CitySeqNo;
                    if (ControlsID.length > 3) {
                        document.getElementById(ControlsID[3]).value = retVal.StateIsoCode;
                    }
                }
            } else {
                alert("Please enter Pincode");
            }
        }

        function btnCityHlist_onclick1(Controls) {
            var ControlsID = Controls.split(",");
            if (document.getElementById(ControlsID[0]).value != "") {

                var URL = "CityHelplist.aspx?Pincode=" + document.getElementById(ControlsID[0]).value;
                var retVal = window.showModalDialog(URL);
                if (retVal != null) {
                    document.getElementById(ControlsID[1]).value = retVal.CityName;
                    document.getElementById(ControlsID[2]).value = retVal.CitySeqNo;
                    if (ControlsID.length > 3) {
                        document.getElementById(ControlsID[3]).value = retVal.StateIsoCode;
                    }
                }
            } else {
                alert("Please enter Pincode");
            }
        }

        function btnNRILCountryHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtCAddress5").value = retVal.CountryName;
                document.getElementById("hdnNRILocalCountryISOCode").value = retVal.CountryCodeIso;
            }
            if (document.all("txtCAddress5").value.toUpperCase() == "INDIA") {
                document.all("txtNRILState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            } else {
                document.all("txtNRILState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
            }
        }



        function btnCountryHlist1_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtHldrCountry").value = retVal.CountryName;
                //document.getElementById("txtISDCode").value = retVal.ISDCode;
                document.getElementById("hdnFirstHolderCountryISOCode").value = retVal.CountryCodeIso;
            }

            if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                document.all("txtCorpState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
            } else {
                document.all("txtCorpState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
            }
        }



    </script>
    <style type="text/css">
        .auto-style1 {
            HEIGHT: 39px
        }

        .auto-style3 {
            BORDER-BOTTOM: #4d4a46 1px solid;
            BORDER-LEFT: #4d4a46 1px solid;
            BACKGROUND-COLOR: white;
            WIDTH: 142px;
            FONT-FAMILY: Verdana, Arial, Helvetica;
            HEIGHT: 20px;
            COLOR: windowtext;
            BORDER-TOP: #4d4a46 1px solid;
            BORDER-RIGHT: #4d4a46 1px solid
        }

        .auto-style5 {
            BORDER-BOTTOM: #4d4a46 1px solid;
            BORDER-LEFT: #4d4a46 1px solid;
            BACKGROUND-COLOR: white;
            WIDTH: 233px;
            FONT-FAMILY: Verdana, Arial, Helvetica;
            HEIGHT: 20px;
            COLOR: windowtext;
            BORDER-TOP: #4d4a46 1px solid;
            BORDER-RIGHT: #4d4a46 1px solid
        }

        .auto-style6 {
            BORDER-BOTTOM: #4d4a46 1px solid;
            BORDER-LEFT: #4d4a46 1px solid;
            BACKGROUND-COLOR: white;
            WIDTH: 100px;
            FONT-FAMILY: Verdana, Arial, Helvetica;
            HEIGHT: 20px;
            COLOR: windowtext;
            BORDER-TOP: #4d4a46 1px solid;
            BORDER-RIGHT: #4d4a46 1px solid
        }

        .auto-style7 {
            WIDTH: 324px
        }

        .auto-style8 {
            WIDTH: 324px;
            HEIGHT: 19px
        }

        .auto-style9 {
            WIDTH: 14%
        }

        .auto-style10 {
            WIDTH: 14%;
            HEIGHT: 28px
        }

        .auto-style11 {
            WIDTH: 14%;
            HEIGHT: 18px
        }

        .auto-style12 {
            WIDTH: 14%;
            HEIGHT: 19px
        }

        .auto-style15 {
            BORDER-BOTTOM: #4d4a46 1px solid;
            BORDER-LEFT: #4d4a46 1px solid;
            BACKGROUND-COLOR: white;
            WIDTH: 25px;
            FONT-FAMILY: Verdana, Arial, Helvetica;
            HEIGHT: 20px;
            COLOR: windowtext;
            BORDER-TOP: #4d4a46 1px solid;
            BORDER-RIGHT: #4d4a46 1px solid
        }

        .auto-style17 {
            BORDER-BOTTOM: #4d4a46 1px solid;
            BORDER-LEFT: #4d4a46 1px solid;
            BACKGROUND-COLOR: white;
            WIDTH: 55px;
            FONT-FAMILY: Verdana, Arial, Helvetica;
            HEIGHT: 20px;
            COLOR: windowtext;
            BORDER-TOP: #4d4a46 1px solid;
            BORDER-RIGHT: #4d4a46 1px solid
        }

        .auto-style19 {
            BORDER-BOTTOM: #4d4a46 1px solid;
            BORDER-LEFT: #4d4a46 1px solid;
            BACKGROUND-COLOR: white;
            WIDTH: 60px;
            FONT-FAMILY: Verdana, Arial, Helvetica;
            HEIGHT: 20px;
            COLOR: windowtext;
            BORDER-TOP: #4d4a46 1px solid;
            BORDER-RIGHT: #4d4a46 1px solid
        }
    </style>
</head>
<body class="body" leftmargin="0" topmargin="0" onload="body_onload()">
    <div id="errorDialog" style="z-index: 102; border-bottom: #ffffcc 1px solid; position: absolute; filter: CheckerBoard; border-left: #ffffcc 1px solid; background-color: #ffffcc; visibility: hidden; border-top: #ffffcc 1px solid; top: 5px; border-right: #ffffcc 1px solid; left: 28px"
        runat="server">
        <table id="TblerrorHeader">
            <tr>
                <th>
                    <font color="#0000f">Validation summary </font>
                </th>
                <th>
                    <a id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" name="DisplayErrDialog">
                        <span style="cursor: hand"><u>V</u></span> </a>
                </th>
            </tr>
            <tr>
                <th>
                    <table id="Tblerror" style="display: none" runat="server">
                    </table>
                </th>
            </tr>
        </table>
    </div>
    <div style="z-index: 1; position: absolute; width: 95%; visibility: visible; top: 10px; left: 35px">
        <form id="Form1" name="CLI_SimpleAcct" method="post" runat="server">
            <table>
                <tr class="pageTitle">
                    <td width="300"></td>
                    <td align="center"><span id="lblTitle">CM Account </span>
                    </td>
                </tr>
            </table>
            <table class="clsTabSelected" id="idTabs" style="display: inline; color: #ffffff" cellspacing="0"
                cellpadding="0" width="95%" border="0">
                <tr valign="middle">
                    <td class="clsTab" id="tabs" onclick="fnTabClick('0');setFocusOnControl(hdnBranch)"
                        width="15%">General&nbsp;
                        <input style="width: 0px; height: 0px" accesskey="1" onclick="this.blur(); fnTabClick('0'); setFocusOnControl(cmdBranchSearch);"
                            type="button">
                        <font face="Verdana">&nbsp;</font></A><font face="Verdana"> </font>
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('1');setFocusOnControl(txtSecHldrTitle)">&nbsp;Holder 
							Details
                        <input style="width: 0px; height: 0px" accesskey="2" onclick="this.blur(); fnTabClick('1'); setFocusOnControl(txtSecHldrTitle);"
                            type="button"><font face="Verdana"></font>
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('2');">&nbsp;Addresses
                        <input style="width: 0px; height: 0px" accesskey="3" onclick="this.blur(); fnTabClick('2')"
                            type="button">
                        <font face="Verdana"></font>
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('3');setFocusOnControl(txtHldrPAN)">Financial&nbsp;
							<input style="width: 0px; height: 0px" accesskey="4" onclick="this.blur(); fnTabClick('3'); setFocusOnControl(txtHldrPAN);"
                                type="button">
                        <font face="Verdana"></font>
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('4');">&nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Signatories</nobr></font>
                        <input style="width: 0px; height: 0px" accesskey="5" onclick="this.blur(); fnTabClick('4');"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('5');">&nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Signature</nobr></font>
                        <input style="width: 0px; height: 0px" accesskey="6" onclick="this.blur(); fnTabClick('5');"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('6');setFocusOnControl(cmdBillScheme)"><font face="Verdana">Other&nbsp;Details</font>&nbsp;
							<input style="width: 0px; height: 0px" accesskey="7" onclick="this.blur(); fnTabClick('6'); setFocusOnControl(cmdBillScheme);"
                                type="button">
                    </td>
                    <td class="clsTab" width="0%">&nbsp;
                    </td>
                </tr>
                <tr>
                    <td class="clsTab" width="15%"></td>
                    <td class="clsTab" width="15%">
                        <input id="hdnCommand" style="width: 56px; height: 16px" type="hidden" size="4" name="hdnCommand"
                            runat="server">&nbsp;<input id="hdbBoStatus" style="width: 56px; height: 16px" type="hidden" size="4" name="hdbBoStatus"
                                runat="server"></td>
                    <td class="clsTab" width="10%">
                        <input id="hdnSelectedItem" style="width: 40px; height: 19px" type="hidden" size="1" name="hdnSelectedItem"
                            runat="server"></td>
                    <td class="clsTab" width="15%">
                        <input id="hdnPreviousTimeStamp" style="width: 36px; height: 19px" type="hidden" size="1"
                            name="hdnPreviousTimeStamp" runat="server"></td>
                    <td class="clsTab" width="15%">
                        <input id="hdnClientId" style="width: 36px; height: 19px" type="hidden" size="1" name="hdnClientId"
                            runat="server"></td>
                    <td class="clsTab" width="15%">
                        <input id="ExportType" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                            value="PDF" name="ExportType" runat="server"><input id="RptXml" style="width: 32px; height: 19px" type="hidden" size="1" name="RptXml"
                                runat="server"></td>
                    <td class="clsTab" width="15%"></td>
                    <td class="clsTab" width="20%"></td>
                    <td class="clsTab"></td>
                </tr>
            </table>
            <table id="tabContent" style="width: 752px; height: 278px" width="752" border="0">
                <tr>
                    <td class="auto-style9"></td>
                    <td width="35%" colspan="2">
                        <input id="chkGetChargeBankDetails" tabindex="1" type="checkbox" checked name="chkGetChargeBankDetails"
                            runat="server">&nbsp;Get Charge Bank details<input id="hdnStatusCode" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                name="hdnStatusCode" runat="server"><input id="hdnRefPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                    name="hdnRefPOAId" runat="server"><input id="hdnMappedPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                        name="hdnMappedPOAId" runat="server"></td>
                    <td style="width: 108px" width="108">
                        <input class="InputButton" id="cmdViewreport" style="width: 110px; height: 20px" onclick="return cmdView_Onclick();"
                            tabindex="22" type="submit" value="Modified Details" name="cmdViewreport" runat="server"></td>
                    <td width="15%">
                        <input class="inputButton" id="cmdCopyDetails" style="width: 120px; height: 20px" onclick="cmdCopyDetails_onclick()"
                            tabindex="0" type="button" value="Copy Details(CDAS)" name="cmdCopyDetails" runat="server"></td>
                    <td style="width: 338px" width="338">
                        <input class="inputButton" id="Button1" style="width: 120px; height: 20px" accesskey="G"
                            onclick="cmdCopyDetails_onclick('BO')" tabindex="7" type="button" value="Copy Details(BO)"
                            name="cmdCopyDetails" runat="server"></td>
                </tr>
                <tr>
                    <td class="auto-style9">Branch</td>
                    <td width="35%" colspan="2">
                        <input class="inputText" id="hdnBranch" style="width: 48px; height: 20px" tabindex="-1"
                            maxlength="6" size="2" value="000000" name="hdnBranch" runat="server" readonly>&nbsp;<input class="InputText" id="txtBranch" style="width: 160px; height: 20px" tabindex="-1"
                                readonly size="21" name="txtBranch" runat="server" value="HEAD OFFICE">&nbsp;
							<input class="InputButton" id="cmdBranchSearch" style="width: 20px; height: 20px" onclick="cmdBranchSearch_onclick()"
                                tabindex="1" type="button" value="..." name="cmdBranchSearch" runat="server">&nbsp;<font color="red">*</font></td>
                    <td style="width: 108px" width="108"></td>
                    <td width="15%">Appl No.</td>
                    <td style="width: 338px" width="338">
                        <input class="InputText" id="txtApplicationNumber" style="width: 99px; height: 20px" tabindex="2"
                            maxlength="20" size="11" name="txtApplicationNumber" runat="server"></td>
                </tr>
                <tr>
                    <td class="auto-style9">Title &amp; Name</td>
                    <td style="width: 355px" colspan="3">
                        <input class="InputText" id="txtHldrTitle" style="width: 41px; height: 20px" tabindex="1"
                            maxlength="10" size="1" name="txtHldrTitle" runat="server">&nbsp;
                        <input class="InputText" id="txtHldrName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="1" maxlength="99" size="38" name="txtHldrName" runat="server"><font color="red">*</font>&nbsp;</td>
                    <td>Acct Type</td>
                    <td style="width: 338px">
                        <select id="lstAccntType" style="width: 125px" tabindex="2" onchange="lstAccntType_onchange()"
                            name="lstAccntType" runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td class="auto-style9">Middle Name</td>
                    <td style="width: 355px" colspan="3">
                        <input class="InputText" id="txtHldrMiddleName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="1" maxlength="20" size="38" name="txtMiddleName" runat="server"></td>
                    <td>Product</td>
                    <td style="width: 338px">
                        <select id="lstProduct" style="width: 316px" tabindex="2" onchange="ClearSebiRegNo();" name="Select3"
                            runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td class="auto-style10">Search/Last&nbsp;&nbsp;&nbsp;&nbsp; Name &amp; Suffix</td>
                    <td style="width: 355px; height: 28px" colspan="3">
                        <input class="InputText" id="txtHldrLastName" onblur="NameTxtOnChange(this);" style="width: 234px; height: 20px"
                            tabindex="1" maxlength="20" size="33" name="txtLastName" runat="server"><font color="red">*</font>
                        <input class="InputText" id="txtHldrSuffx" style="width: 69px; height: 20px" tabindex="1"
                            maxlength="10" size="6" name="Text6" runat="server"></td>
                    <td style="height: 28px">Acct Sub Type</td>
                    <td style="width: 338px; height: 28px">
                        <select id="lstAcctSubType" style="width: 316px" tabindex="2" name="lstAcctSubType" runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td class="auto-style10">Father/Hus Name</td>
                    <td style="width: 355px; height: 22px" colspan="3">
                        <input class="InputText" id="txtHldrFthrHsbName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="1" maxlength="50" size="38" name="txtFthrHsbName" runat="server"></td>
                    <td style="height: 18px">BO Category</td>
                    <td style="width: 338px; height: 18px">
                        <select id="lstBoCategory" style="width: 318px" tabindex="2" onchange="return lstBoCategory_onBlur();"
                            name="Select3" runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td class="auto-style9">Receipt Date</td>
                    <td colspan="3">
                        <input class="InputText" id="txtReceiptDate" style="width: 99px; height: 19px" tabindex="1"
                            maxlength="10" size="8" name="txtReceiptDate" runat="server" value="dd/mm/yyyy">
                        &nbsp;<font color="red">*</font>&nbsp;</td>
                    <td>Custodian/PMS Email Id</td>
                    <td>
                        <input class="InputText" id="txtCustodianEmailId" style="width: 180px; height: 19px" tabindex="2"
                            maxlength="50" size="25" name="txtCustodianEmailId" runat="server"></td>
                </tr>
                <tr>
                    <td class="auto-style11"></td>
                    <td style="width: 355px; height: 18px" colspan="3"><strong>Correspondence&nbsp; Address</strong></td>
                    <td>CCID</td>
                    <td style="width: 338px">
                        <input class="InputText" id="txtHldrCCID" style="width: 118px; height: 20px" tabindex="2"
                            maxlength="8" size="14" name="txtHldrCCID" runat="server">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style9">Building</td>
                    <td style="width: 355px" colspan="3">
                        <input class="InputText" id="txtHldrAddress1" style="width: 262px; height: 20px" tabindex="1"
                            maxlength="30" size="38" name="txtAddress1" runat="server">&nbsp;<font color="red">*</font></td>
                    <td>Stock Exchange</td>
                    <td style="width: 338px">
                        <select id="lstHldrStockEx" style="width: 342px; height: 20px" tabindex="2" onchange="lstHldrStockEx_onChange();"
                            name="lstOccupation" runat="server">
                            <option value="" selected></option>
                        </select></td>
                </tr>
                <tr>
                    <td class="auto-style9">Street</td>
                    <td style="width: 355px" colspan="3">
                        <input class="InputText" id="txtHldrAddress2" style="width: 262px; height: 20px" tabindex="1"
                            maxlength="30" size="38" name="txtAddress2" runat="server"></td>
                    <td>CMID</td>
                    <td style="width: 338px">
                        <input class="InputText" id="txtHldrCMID" style="width: 99px; height: 20px" tabindex="2"
                            maxlength="8" size="11" name="txtHldrCMID" runat="server">
                        <input class="InputButton" id="cmdSearchCMID" style="width: 20px; height: 20px" onclick="cmdSearchCMID_OnClick();"
                            tabindex="2" type="button" value="..." name="cmdSearchCMID" runat="server"><font color="red">*</font>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style9">Area/Locality</td>
                    <td style="width: 355px" colspan="3">
                        <input class="InputText" id="txtHldrAddress3" style="width: 262px; height: 20px" tabindex="1"
                            maxlength="30" size="38" name="txtAddress3" runat="server"></td>
                    <td>Legal Entity Identifire (LEI)</td>
                    <td><input class="InputText" maxlength="20" style="WIDTH: 170px; HEIGHT: 20px" id="txtLEINo"
									name="txtLEINo"  runat="server"></td>
                </tr>
               

                <tr>
                    <td class="auto-style9">City</td>
                    <td class="auto-style7">
                        <input class="auto-style6" id="txtHldrCity" tabindex="1" maxlength="25" size="11" name="txtHldrCity"
                            runat="server">&nbsp;<input class="InputButton" id="btnCityHlist" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtHldrPIN,txtHldrCity,hdnFirstHoldCitySeqNo,hdnFirstHoldStateIsoCode')"
                                tabindex="5" type="button" value="..." name="btnCityHlist" runat="server"><font color="red">*</font></td>
                    <td>PIN</td>
                    <td style="width: 108px">
                        <input class="auto-style19" id="txtHldrPIN" onblur="PIN_onBlur('FH');" tabindex="1" maxlength="6"
                            size="11" name="txtPIN" runat="server">&nbsp;<font color="red">*</font>&nbsp;</td>
                    <td>Trading ID</td>
                    <td style="width: 338px">
                        <input class="inputtext" id="txtTradingId" style="width: 118px; height: 20px" tabindex="2"
                            maxlength="8" size="14" name="txtTradingId" runat="server">&nbsp;<font color="red">*</font></td>
                </tr>
                <tr>
                    <td class="auto-style9">State</td>
                    <%-- <td class="auto-style7">
                        <div id="dvddlState" >
                            <asp:DropDownList ID="ddlCorpState" runat="server" TabIndex="6" Height="27px" Width="100px"></asp:DropDownList>
                            <font color="red">*</font>
                        </div>
                    </td>--%>
                    <td class="auto-style7">
                        <div id="dvddlState" style="display: none">
                            <asp:DropDownList ID="ddlCorpState" runat="server" TabIndex="6" Height="27px" Width="100px"></asp:DropDownList>
                        </div>
                        <input class="InputText" id="txtCorpState" tabindex="6" runat="server" style="display: none">
                        <font color="red">*</font> &nbsp;</td>
                    <td>Country</td>
                    <td style="width: 108px">
                        <input class="auto-style19" id="txtHldrCountry" tabindex="1" maxlength="25" size="11" name="txtCountry"
                            value="India" runat="server">
                        <font color="red">
                            <input class="InputButton" id="btnCountryHlist" style="width: 20px; height: 20px" onclick="btnCountryHlist1_onclick()"
                                tabindex="5" type="button" value="..." name="btnCountryHlist" runat="server">*&nbsp;&nbsp;&nbsp;
                        </font>
                    </td>
                    <td>Group</td>
                    <td style="width: 338px">
                        <input class="inputText" id="hdnGroup" style="width: 35px; height: 20px" tabindex="2" maxlength="4"
                            size="1" name="hdnGroup" runat="server">&nbsp;<input class="inputtext" id="txtGroup" style="width: 70px; height: 20px" tabindex="-1"
                                readonly maxlength="9" size="6" name="txtGroup" runat="server">&nbsp;
                        <input class="InputButton" id="cmdSearchGroup" style="width: 20px; height: 20px" onclick="cmdSearchGroup_onclick()"
                            tabindex="2" type="button" value="..." name="cmdSearchGroup" runat="server"></td>
                </tr>
                <tr>
                    <td class="auto-style9">ISD Code</td>
                    <td class="auto-style7">
                        <select id="lstHldrPriPhoneInd" style="display: none" tabindex="1" onchange="priPhoneOnChange();"
                            name="lstPriPhoneInd" runat="server">
                        </select>
                        <input class="auto-style15" id="txtISDCode" tabindex="9" style="width: 20px; height: 20px"
                            value="91" name="txtISDCode" runat="server">&nbsp;<input class="InputButton" id="btnISDHlist" style="width: 20px; height: 20px" onclick="btnISDHlist_onclick()"
                                tabindex="9" type="button" value="..." name="btnISDHlist" runat="server">&nbsp;Pri 
							Ph No
                        <input class="auto-style17" id="txtHldrPriPhone" tabindex="1" style="width: 75px; height: 20px"
                            maxlength="24" size="11" name="txtPriPhone" runat="server">
                    </td>
                    <td>&nbsp;Fax</td>
                    <td style="width: 108px">
                        <input class="InputText" id="txtHldrFAX" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="24" size="11" name="txtFAX" runat="server">
                    </td>
                    <td>Access code</td>
                    <td style="width: 338px">
                        <input class="inputText" id="txtSecurityAccessCode" style="width: 30px; height: 20px" tabindex="2"
                            maxlength="2" name="txtSecurityAccessCode" runat="server"></td>
                </tr>
                <tr>
                    <td class="auto-style9">ISD Code</td>
                    <td class="auto-style7">
                        <select id="lstHldrSecPhoneInd" style="display: none" tabindex="1" onchange="priPhoneOnChange();"
                            name="lstSecPhoneInd" runat="server">
                        </select><input class="auto-style15" id="txtSecPhISDCode" tabindex="10" style="width: 20px; height: 20px"
                            value="91" name="txtSecPhISDCode" runat="server">&nbsp;<input class="InputButton" id="btnSecPhISDHlist" style="width: 20px; height: 20px" onclick="btnSecPhISDHlist_onclick()"
                                tabindex="10" type="button" value="..." name="btnSecPhISDHlist" runat="server">
                        Alt Ph No
                        <input class="auto-style17" id="txtHldrSecPhone" tabindex="1" style="width: 75px; height: 20px"
                            maxlength="24" size="11" name="txtSecPhone" runat="server">
                    </td>
                    <td>Email</td>
                    <td style="width: 108px">
                        <input class="InputText" id="txtHldrEmail" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="50" size="11" name="Text18" runat="server">&nbsp;<font color="red">*</font></td>
                    <td>Inception date(DOI)</td>
                    <td style="width: 338px">
                        <input class="InputText" id="txtHldrDOB" style="width: 85px; height: 20px" tabindex="2"
                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtDOB" runat="server"></td>
                </tr>
                <tr>
                    <td class="auto-style12">Add Phone No</td>
                    <td class="auto-style8">
                        <input class="InputText" id="txtHldrAddPhone" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="17" size="14" name="txtAddPhone" runat="server"></td>
                    <td></td>
                    <td></td>
                     <%--//byp--%>

                        <td class="auto-style8">Bonafide Flag</td>
                        <td class="auto-style8">
								<select id="lstBonafideFlag" style="WIDTH: 144px" tabindex="16" name="lstBonafideFlag" runat="server">
									<option value="N" selected>Not Submitted</option>
									<option value="P">Physical Bonafide</option>
									<option value="E">Electronic Bonafide</option>
                                    <option value="A">Online throught DP Bonafide</option>
								</select></td>
                       <%-- //end--%>
                </tr>
                <tr>
                    <td class="auto-style9">SMS Flag</td>
                    <td class="auto-style7">
                        <input id="chkSMSFlag" onclick="chkSmsFlag();" tabindex="1" type="checkbox" name="chkGetChargeBankDetails"
                            runat="server"><input id="hdnPriPhone" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnPriPhone"><input id="hdnAltPhone" style="width: 16px; height: 19px" type="hidden" size="1" name="Hidden1"></td>
                    <td style="display: none">Education</td>
                    <td style="width: 108px; display: none">
                        <select id="lstHldrEducation" style="width: 144px" tabindex="1" name="lstEducation" runat="server">
                        </select></td>
                    <td>BO Settlement Flag</td>
                    <td style="width: 338px">
                        <input id="chkBoSettFlag" type="checkbox" name="chkBoSettFlag" tabindex="2" runat="server"></td>
                </tr>
                <tr>
                    <td class="auto-style9"></td>
                    <td class="auto-style7"></td>
                    <td></td>
                    <td style="width: 108px"></td>
                    <td>Language Code</td>
                    <td style="width: 338px">
                        <select id="lstLanguageCode" style="width: 144px" tabindex="2" name="lstLanguageCode" runat="server">
                            <option value="0" selected>-- Select --</option>
                            <option value="1">Assamese</option>
                            <option value="2">Bengali</option>
                            <option value="3">English</option>
                            <option value="4">Gujarati</option>
                            <option value="5">Hindi</option>
                            <option value="6">Kannada</option>
                            <option value="7">Kashmiri</option>
                            <option value="8">Malayalam</option>
                            <option value="9">Marathi</option>
                            <option value="10">Oriya</option>
                            <option value="11">Punjabi</option>
                            <option value="12">Sanskrit</option>
                            <option value="13">Sindhi</option>
                            <option value="14">Tamil</option>
                            <option value="15">Telugu</option>
                            <option value="16">Urdu</option>
                        </select></td>
                </tr>
                <tr id="pnlCDASInfo" runat="server">
                    <td class="auto-style9">Status</td>
                    <td colspan="2">
                        <input class="InputText" id="txtStatus" style="height: 20px" readonly name="txtStatus"
                            runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; A/c Open Date</td>
                    <td style="width: 108px">
                        <input class="InputText" id="txtAcOpenDate" style="width: 85px; height: 20px" tabindex="13"
                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtAcOpenDate" runat="server"></td>
                    <td>A/C Close Date</td>
                    <td style="width: 338px">
                        <input class="InputText" id="txtAcCloseDate" style="width: 85px; height: 20px" tabindex="13"
                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtAcCloseDate" runat="server"></td>
                </tr>
                <tr>
                    <td style="display: none" colspan="2">
                        <input id="chkBSDA" tabindex="1" type="checkbox" value="" name="chkBSDA" runat="server">Basic 
							Service Demat Account
                    </td>
                    <td style="display: none" colspan="2">
                        <input id="chkRGESS" tabindex="1" type="checkbox" value="" name="chkRGESS" runat="server">Rajiv 
							Gandhi Equity Savings Scheme
                    </td>
                    <td style="visibility: hidden">Aadhar Id (1st Holder)</td>
                    <td>
                        <input id="txtAadharIdFirstHolder" tabindex="2" maxlength="12" name="txtAadharIdFirstHolder"
                            runat="server" style="visibility: hidden"></td>
                </tr>
                 <%-- //byp--%>
                <tr>
                    <td colspan="2"></td>
                    <td colspan="2"></td>
                    

                              <td>Ann Income</td>
							<td>
								<select id="lstHldrAnnualIncome" style="WIDTH: 144px" tabindex="12" name="lstAnnualIncome"
									runat="server">
								</select><font color="red">*</font></td>
                </tr>
                <tr>

                   
                     <td colspan="2">
                        BO Account Opening Source</td>
						<td colspan="2"><INPUT id="optOnlineAccountOpening" tabIndex="0" type="radio" value="1" name="optAcct"
								runat="server">&nbsp;Online Account Opening </td>
                             <td colspan="2"><INPUT id="optAcctPhysicaldoc" tabIndex="0" type="radio" value="2" name="optAcct"
								runat="server">&nbsp;Account Opening Physical documents&nbsp;&nbsp;&nbsp;</td>

              
                       </tr>
                 <%--//byp End--%>
                <tr>
                    <td colspan="2" style="display: none">
                        <input id="chkStandingPledge" tabindex="1" type="checkbox" value="" name="chkStandingPledge"
                            runat="server">Standing Instruction For Pledge</td>
                    <td colspan="2">
                        <input id="chkEmailRTA" tabindex="1" type="checkbox" value="" name="chkEmailRTA" runat="server">Email 
							Id Download To RTA</td>
                    <td>Annual Report Flag</td>
                    <td>
                        <select id="lstAnnualReportFlag" style="width: 144px" tabindex="2" name="lstAnnualReportFlag"
                            runat="server">
                            <option value=" " selected>-- Select --</option>
                            <option value="1">Physical Annual Report</option>
                            <option value="2">Electronic Annual Report</option>
                            <option value="3">Both</option>
                        </select></td>
                </tr>
                <tr>
                    <td colspan="2"></td>
                    <td colspan="2"><%--<input id="chkNominationOptOut" tabindex="9" type="checkbox" value="" name="chkNominationOptOut" runat="server">Nomination Opt Out--%></td>
                    <td>Communication Preference</td>
                    <td><select id="lstCommunPreference" style="WIDTH: 144px" tabindex="16" name="lstCommunPreference" runat="server">
									<option value="0" selected>--Select--</option>
									<option value="1">First Holder</option>
									<option value="2">All Holders</option>
								</select></td>
                </tr>
            </table>
            <!-- Holder Details tab -->
            <table id="tabContent" cellspacing="0" cellpadding="0" width="100%" border="0">
                <tr>
                    <td width="10%">&nbsp;</td>
                    <td width="20%">&nbsp;</td>
                    <td width="15%">&nbsp;</td>
                    <td width="10%"></td>
                    <td width="15%">&nbsp;</td>
                    <td width="30%"></td>
                </tr>
                <tr>
                    <td><strong></strong></td>
                    <td colspan="2"><strong>Second Holder</strong>&nbsp;</td>
                    <td></td>
                    <td><strong>Third&nbsp;Holder</strong>&nbsp;</td>
                    <td></td>
                </tr>
                <tr>
                    <td>Title &amp; Name</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrTitle" style="width: 41px; height: 20px" tabindex="3"
                            readonly maxlength="10" size="1" name="txtSecHldrTitle" runat="server">&nbsp;
							<input class="InputText" id="txtSecHldrName" style="width: 262px; height: 20px" tabindex="3"
                                readonly maxlength="100" size="38" name="txtSecHldrName" runat="server">&nbsp;</td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrTitle" style="width: 41px; height: 20px" tabindex="4"
                            readonly maxlength="10" size="1" name="txtTrdHldrTitle" runat="server">&nbsp;
							<input class="InputText" id="txtTrdHldrName" style="width: 262px; height: 20px" tabindex="4"
                                readonly maxlength="100" size="38" name="Text36" runat="server">&nbsp;</td>
                </tr>
                <tr>
                    <td>Middle Name</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrMidName" style="width: 262px; height: 20px" tabindex="3"
                            readonly maxlength="20" size="38" name="txtSecHldrMidName" runat="server">&nbsp;</td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrMidName" style="width: 262px; height: 20px" tabindex="4"
                            readonly maxlength="20" size="38" name="Text37" runat="server"></td>
                </tr>
                <tr>
                    <td>Last Name &amp; Suffix</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrLstName" style="width: 234px; height: 20px" tabindex="3"
                            readonly maxlength="20" size="33" name="txtSecHldrLstName" runat="server">
                        <input class="InputText" id="txtSecHldrSuffx" style="width: 69px; height: 20px" tabindex="3"
                            readonly maxlength="10" size="6" name="txtSecHldrSuffx" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrLstName" style="width: 234px; height: 20px" tabindex="4"
                            readonly maxlength="20" size="33" name="Text38" runat="server">&nbsp;
                        <input class="InputText" id="txtTrdHldrSuffx" style="width: 69px; height: 20px" tabindex="4"
                            maxlength="10" size="6" name="txtTrdHldrSuffx" runat="server"></td>
                </tr>
                <tr>
                    <td>Father/Hus Name</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrFHName" style="width: 262px; height: 20px" tabindex="3"
                            readonly maxlength="50" size="38" name="Text29" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrFHName" style="width: 262px; height: 20px" tabindex="4"
                            readonly maxlength="50" size="38" name="Text39" runat="server"></td>
                </tr>
                <%-- IBL Pan--%>
                <%--<tr id="trchkHolder">                    
                    <td></td>
                    <td colspan="3">
                        <input id="chkSecondHolder" tabindex="33" onclick="CopySecondHldrName()" 
                         type="checkbox" name="chkSecondHolder" runat="server" readonly><font size="1">Same as Holder Name</font>
                    </td>
                    <td>
                        <input id="chkThirdHolder" tabindex="33" onclick="CopyThirdHldrName()" 
                         type="checkbox" name="chkThirdHolder" runat="server" readonly><font size="1">Same as Holder Name</font>
                    </td>
                </tr>
                <tr id="trtxtHolder">                    
                    <td>Name on Pan Card</td>
                    <td colspan="3">
                        <asp:TextBox ID="txtSecondHldrNamePan" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="100" Height="20px" readonly></asp:TextBox></td>
                    <td>
                        <asp:TextBox ID="txtThirdHldrNamePan" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="100" Height="20px" readonly></asp:TextBox>
                    </td>
                </tr>--%>
                <%-- IBL Pan--%>
                <tr>
                    <td>PAN/GIR<br>
                        <span id="spnSecHldrPanKraStatus" style="color: red"></span>
                    </td>                   
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrPAN" style="width: 99px; height: 20px" tabindex="3"
                            readonly maxlength="10" onchange="txtPAN_onChange(this)" onblur="GetKRAStatus('txtSecHldrPAN','spnSecHldrPanKraStatus');"
                            size="11" name="txtSecHldrPAN" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANSec" style="width: 40px; height: 20px" disabled
                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="7" type="button" value="Verify" name="cmdVerifyPANSec">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							PAN Exemption
                        <input id="ChkSecHldrPanExemption" onclick="chkPANExemption_onChange('SEC')" tabindex="3"
                            readonly type="checkbox" name="ChkSecHldrPanExemption" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrPAN" style="width: 99px; height: 20px" tabindex="4"
                            readonly maxlength="10" onchange="txtPAN_onChange(this)" onblur="GetKRAStatus('txtTrdHldrPAN','spnThirdHldrPanKraStatus');"
                            size="11" name="txtTrdHldrPAN" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANTrd" style="width: 40px; height: 20px" disabled
                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="7" type="button" value="Verify" name="cmdVerifyPANTrd">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							PAN Exemption
                        <input id="ChkThirdHldrPanExemption" onclick="chkPANExemption_onChange('THIRD')" tabindex="3"
                            readonly type="checkbox" name="ChkThirdHldrPanExemption" runat="server"><br>
                        <span id="spnThirdHldrPanKraStatus" style="color: red"></span>
                    </td>
                </tr>
                 <%-- //byp--%>
                                     <tr>
                                      
                                          <td style="width: 166px" height="24" width="166">PAN Flag</td>
                                        <td colspan="3"><asp:DropDownList Style="heigth: 20px" ID="ddlPANFlag2ndholder" TabIndex="7" Width="300" runat="server">
                                          </asp:DropDownList></td>

                                         <td><asp:DropDownList Style="heigth: 20px" ID="ddlPANFlag3rdholder" TabIndex="7" Width="300" runat="server">
                                          </asp:DropDownList></td>

                                    </tr>
                <tr>
                    <td>Circle/Ward</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrCW" style="width: 99px; height: 20px" tabindex="3"
                            readonly maxlength="15" size="11" name="txtSecHldrCW" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrCW" style="width: 99px; height: 20px" tabindex="4"
                            readonly maxlength="25" size="11" name="Text40" runat="server"></td>
                </tr>
                <tr>
                    <td>Mode of Operation</td>
                    <td><SELECT id="lstModeOfOpr" style="WIDTH: 156px;heigth: 20px" name="lstModeOfOpr" runat="server">
						                        <OPTION value="0" selected>Sole Holder</OPTION>
							                    <OPTION value="1">Jointly</OPTION>
							                    <OPTION value="2">Anyone or Survivor</OPTION>
						                    </SELECT></td>
                    <td></td>
                    <td></td>
                    <td></td>
                    <td></td>
                </tr>
                <tr>
                    <td></td>
                    <td></td>
                    <td></td>
                    <td></td>
                    <td></td>
                    <td></td>
                </tr>
            </table>
            <!-- Addresses -->
            <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                cellspacing="0" cellpadding="0" width="95%" border="0" runat="server">
                <tr>
                    <td class="clsTab" style="height: 13px; cursor: hand" onclick="Tab_onclick(true,false,false)"
                        align="center" width="15%" colspan="2">Permanent Address<strong> </strong>
                    </td>
                </tr>
                <tr>
                    <td style="width: 587px" align="center" width="587" colspan="6">
                        <table id="pnlCrrAddress" cellspacing="1" cellpadding="1" width="100%" border="0">
                            <tr>
                                <td></td>
                                <td><strong>Permanent Address</strong></td>
                                <td>
                                    <input id="chkCorrAddress" onclick="chkCorrAddress_onclick()" tabindex="4" type="checkbox"
                                        name="chkCorrAddress"></td>
                                <td>Same as Address</td>
                            </tr>
                            <tr>
                                <td>Contact Person</td>
                                <td>
                                    <input class="InputText" id="txtCCntPerson" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="4" maxlength="135" size="38" name="Text60" runat="server"><font color="red">*</font><font color="red"></font></td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Building/Street</td>
                                <td>
                                    <input class="InputText" id="txtCAddress1" style="width: 262px; height: 20px" tabindex="4"
                                        maxlength="30" size="38" name="Text60" runat="server"><font color="red">*</font></td>
                                <td>Phone&nbsp;
                                </td>
                                <td>
                                    <input class="InputText" id="txtCPhone" style="width: 99px; height: 20px" tabindex="5"
                                        maxlength="24" size="11" name="Text51" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td>
                                    <input class="InputText" id="txtCAddress2" style="width: 262px; height: 20px" tabindex="4"
                                        maxlength="30" size="38" name="Text61" runat="server"></td>
                                <td>FAX</td>
                                <td>
                                    <input class="InputText" id="txtCFAX" style="width: 99px; height: 20px" tabindex="5" maxlength="24"
                                        size="11" name="Text63" runat="server"></td>
                            </tr>
                            <tr>
                                <td class="auto-style1">City</td>
                                <td class="auto-style1">
                                    <input class="auto-style5" id="txtCAddress3" tabindex="4" maxlength="30" size="38" name="Text62"
                                        runat="server">
                                    <input class="InputButton" id="btnNRILCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtCPIN,txtCAddress3,hdnNRILCitySeqNo,hdnNRILStateIsoCode')"
                                        tabindex="5" type="button" value="..." name="btnNRILCity" runat="server"><font color="red">*</font></td>
                                <td class="auto-style1">E mail</td>
                                <td class="auto-style1">
                                    <input class="InputText" id="txtCE_mail" style="width: 192px; height: 20px" tabindex="5"
                                        maxlength="50" size="26" name="Text74" runat="server"></td>
                            </tr>
                            <tr>
                                <td>State</td>
                                <td style="width: 285px">
                                    <div id="divddlNRILState" style="display: none">
                                        <asp:DropDownList ID="ddlNRILState" runat="server"></asp:DropDownList>
                                    </div>
                                    <input class="InputText" id="txtNRILState" style="width: 180px; display: none; height: 20px"
                                        tabindex="2" maxlength="50" size="27" name="txtNRILState" runat="server"><font color="red">*</font></td>
                                <td>Country</td>
                                <td>
                                    <input class="auto-style3" id="txtCAddress5" tabindex="4" value="India" maxlength="30"
                                        size="38" name="Text62" runat="server">
                                    <input class="InputButton" id="btnNRILCountryHlist" style="width: 20px; height: 20px" onclick="btnNRILCountryHlist_onclick()"
                                        tabindex="13" type="button" value="..." name="btnNRILCountryHlist" runat="server"><font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Pin</td>
                                <td>
                                    <input class="InputText" id="txtCPIN" style="width: 99px; height: 20px" onblur="PIN_onBlur('FHLADD');"
                                        tabindex="4" maxlength="6" size="11" name="Text71" runat="server"><font color="red">*</font></td>
                                <td></td>
                                <td></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td style="width: 587px" align="center" width="587" colspan="6"></td>
                </tr>
                <tr>
                    <td style="width: 587px" align="center" width="587" colspan="6"></td>
                </tr>
            </table>
            <!-- Financial details -->
            <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                cellspacing="0" cellpadding="0" width="95%" border="0">
                <tr>
                    <td width="15%">&nbsp;</td>
                    <td width="35%">&nbsp;</td>
                    <td width="20%">&nbsp;</td>
                    <td width="30%">&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2"><strong>Financial Details</strong></td>
                    <td></td>
                    <td></td>
                </tr>
                <tr>
                    <td colspan="3"><strong></strong></td>
                    <td></td>
                </tr>
                <%-- IBL Pan--%>
                <tr id="trchkFirstHolder">                    
                    <td></td>
                    <td>
                        <input id="chkFirstHolder" tabindex="33" onclick="CopyFirstHldrName()" 
                         type="checkbox" name="chkFirstHolder" runat="server"><font size="1">Same as Holder Name</font>
                    </td>
                    <td></td>
                    <td></td>
                </tr>
                <tr id="trtxtFirstHolder">                    
                    <td>Name on Pan Card</td>
                    <td>
                        <asp:TextBox ID="txtFirstHldrNamePan" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="100" Height="20px"></asp:TextBox></td>
                    <td></td>
                    <td></td>
                </tr>
                <%-- IBL Pan--%>
                <tr>
                    <td>PAN/GIR<br>
                        <span id="spnFirstHldrPanKraStatus" style="color: red"></span>
                    </td>
                    <td>
                        <input class="InputText" id="txtHldrPAN" style="width: 99px; height: 20px" tabindex="2"
                            maxlength="25" onchange="txtPAN_onChange(this)" size="11" onblur="GetKRAStatus('txtHldrPAN','spnFirstHldrPanKraStatus');"
                            name="Text77" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANFst" style="width: 40px; height: 20px" disabled
                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="3" type="button" value="Verify" name="cmdVerifyPANFst">&nbsp;<font color="red">*</font></td>
                    <td>SEBI Reg. No.</td>
                    <td>
                        <input class="InputText" id="txtHldrSEBIRegNo" style="width: 99px; height: 20px" tabindex="4"
                            maxlength="24" size="11" name="txtHldrSEBIRegNo" runat="server">&nbsp;<font color="red">*</font><font color="red"></font></td>
                </tr>
                <tr>
                    <td>PAN Exemption</td>
                    <td>
                        <input id="ChkFirstHldrPanExemption" onclick="chkPANExemption_onChange('FIRST')" tabindex="5"
                            type="checkbox" name="ChkFirstHldrPanExemption" runat="server"></td>
                    <td></td>
                    <td></td>
                </tr>
                     <%--  //byp--%>
                

                   
                <tr>
                    
                    <td style="width: 166px" height="24" width="166">PAN Flag</td>
                    <td colspan="3"><asp:DropDownList Style="heigth: 20px" ID="ddlPANFlag1stholder" TabIndex="7" Width="300" runat="server">
                                          </asp:DropDownList><font color="red">*</font></td></tr>
                <tr>
                    <td>IT Circle/Ward</td>
                    <td>
                        <input class="InputText" id="txtHldrITCrclPAN" style="width: 99px; height: 20px" tabindex="5"
                            maxlength="15" size="11" name="Text78" runat="server"></td>
                    <td>Tax deduct status</td>
                    <td>
                        <select id="lstHldrTaxDedStat" style="width: 125px" tabindex="6" name="Select11" runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td colspan="3"><strong>Dividend Bank</strong> &nbsp;&nbsp;&nbsp;&nbsp; ECS ?<input id="chkDivBankECS" onclick="chkDivBankECS_onClick()" tabindex="7" type="checkbox"
                        checked name="Checkbox2" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<input id="chkCopyFinBnkDetails" style="display: none" tabindex="8" type="checkbox" name="chkCopyFinBnkDetails"
                                runat="server">
                        <asp:Label ID="lblSameAsFnDtl" runat="server" Visible="False">Same as Financial details Bank </asp:Label></td>
                    <td></td>
                </tr>
                <tr>
                    <td>IFSC</td>
                    <td colspan="2">
                        <input class="InputText" id="txtIFSC" style="width: 145px; height: 20px" tabindex="9" maxlength="15"
                            size="18" name="txtIFSC" runat="server"></td>
                    <td></td>
                </tr>
                <tr>
                    <td>Div Bank</td>
                    <td colspan="2">
                        <input class="inputtext" id="txtDivBankName" style="width: 262px; height: 20px" tabindex="10"
                            onblur="return validate_FinancialTab_BankDetails();" readonly size="38" name="Text75"
                            runat="server">
                        <input class="InputButton" id="cmdDivBankSearch" style="width: 20px; height: 20px" onclick="CDSLBankSearch()"
                            tabindex="11" type="button" value="..." name="cmdDivBankSearch" runat="server"></td>
                    <td>
                        <input class="InputText" id="txtDivBankCode" style="width: 99px; height: 20px" tabindex="12"
                            maxlength="9" size="11" name="txtDivBankCode" runat="server"></td>
                </tr>
                <tr>
                    <td>Acct No.</td>
                    <td>
                        <input class="InputText" id="txtDivBankAccntNo" style="width: 145px; height: 20px" tabindex="13"
                            maxlength="20" size="19" name="Text76" runat="server"></td>
                    <td>Acct Type</td>
                    <td>
                        <select id="lstDivBankAcctType" style="width: 125px" tabindex="14" name="Select13" runat="server"
                            onchange="return validate_FinancialTab_BankDetails();">
                        </select></td>
                </tr>
                <tr>
                    <td style="height: 20px">GSTIN No</td>
                    <td style="height: 20px">
                        <input class="InputText" id="txtGSTINNo" style="width: 145px; height: 20px" tabindex="13"
                            maxlength="20" size="19" name="txtGSTINNo" runat="server"></td>
                    <td style="height: 20px">Currency</td>
                    <td style="height: 20px">
                        <select id="lstDivBankCurrency" style="width: 125px" tabindex="15" name="lstDivBankCurrency"
                            runat="server">
                        </select>&nbsp;</td>
                </tr>
                <tr>
                    <td></td>
                    <td></td>
                    <td></td>
                    <td></td>
                </tr>
            </table>
            <!-- Signature -->
            <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                cellspacing="0" cellpadding="0" width="95%" border="0">
                <tr>
                    <td width="20%"></td>
                    <td width="40%"></td>
                    <td width="20%"></td>
                    <td width="20%"></td>
                </tr>
                <tr>
                    <td colspan="2"><strong>&nbsp;POA Details</strong></td>
                    <td></td>
                    <td></td>
                </tr>
                <tr>
                    <td><span id="spnOldPOADetails" style="display: none">
                        <table style="display: none">
                            <tr>
                                <td colspan="2"><strong>
                                    <input id="optPOAGPA" tabindex="7" type="radio" value="Radio2" name="optGPABPA" runat="server"></strong>General POA
                                    <input id="optPOABPA" tabindex="7" type="radio" checked value="Radio1" name="optGPABPA" runat="server">Bank POA
                                    <input id="optPOASPA" tabindex="1" type="radio" value="Radio3" name="optPOASPA" runat="server">Settlement
                                    <input id="optPOAPPA" tabindex="1" type="radio" value="Radio4" name="optPOAPPA" runat="server">Margin Pledge
                                    <%--<input id="optPOAAPA" tabindex="1" type="radio" value="Radio5" name="optPOAAPA" runat="server">Both Settlement & Margin Pledge--%>
                                    <input id="optPOAMPA" tabindex="1" type="radio" value="Radio6" name="optPOAMPA" runat="server">Mutual Fund
                                    <input id="optPOATPA" tabindex="1" type="radio" value="Radio7" name="optPOATPA" runat="server">Tender Offers
                                </td>
                                <td colspan="2">
                                    <input id="chkPOAOperateAcct" tabindex="7" type="checkbox" name="Checkbox1" runat="server">&nbsp;POA 
											to operate Account&nbsp;&nbsp;&nbsp;</td>
                            </tr>
                            <tr>
                                <td>Effective From</td>
                                <td>
                                    <input class="InputText" id="txtPOAFromDate" style="width: 85px; height: 20px" tabindex="7"
                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server">&nbsp;to
											<input class="InputText" id="txtPOAToDate" style="width: 85px; height: 20px" tabindex="7"
                                                maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAToDate" runat="server">
                                </td>
                                <td>Setup&nbsp; Date</td>
                                <td>
                                    <input class="InputText" id="txtPOASetUpdate" style="width: 85px; height: 20px" tabindex="9"
                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server"></td>
                            </tr>
                            <tr>
                                <td>
                                    <p>Title &amp; Name</p>
                                </td>
                                <td>
                                    <input class="InputText" id="txtPOATitle" style="width: 41px; height: 20px" tabindex="7"
                                        maxlength="10" size="1" name="Text56" runat="server">&nbsp;&nbsp;
                                    <input class="InputText" id="txtPOAFirstName" onblur="NameTxtOnChange(this);" style="width: 248px; height: 20px"
                                        tabindex="7" maxlength="100" size="36" name="Text55" runat="server"></td>
                                <td>Primary Phone</td>
                                <td>
                                    <select id="lstPOAPriPhInd" style="width: 53px" tabindex="9" name="lstSecPhoneInd" runat="server">
                                    </select>&nbsp;
                                    <input class="InputText" id="txtPOAPriPh" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="24" size="11" name="Text51" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Middle Name</td>
                                <td>
                                    <input class="InputText" id="txtPOAMiddleName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="7" maxlength="20" size="38" name="Text54" runat="server"></td>
                                <td align="left">Alt Phone&nbsp;&nbsp;</td>
                                <td>
                                    <select id="lstPOAAltPhInd" style="width: 53px" tabindex="9" name="lstSecPhoneInd" runat="server">
                                    </select>&nbsp;
                                    <input class="InputText" id="txtPOAAltPh" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="24" size="11" name="Text51" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Last Name &amp; Suffix</td>
                                <td>
                                    <input class="InputText" id="txtPOALastName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="7" maxlength="20" size="38" name="Text57" runat="server">&nbsp;
                                    <input class="InputText" id="txtPOASuffix" style="width: 48px; height: 20px" tabindex="7"
                                        maxlength="10" size="2" name="Text58" runat="server"></td>
                                <td align="left">Fax</td>
                                <td>
                                    <input class="InputText" id="txtPOAFAX" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="24" size="11" name="Text63" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Father /Husb Name</td>
                                <td>
                                    <input class="InputText" id="txtPOAFHName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="7" maxlength="50" size="38" name="Text57" runat="server"></td>
                                <td>E mail</td>
                                <td>
                                    <input class="InputText" id="txtPOAEmail" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="50" size="11" name="Text64" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Building</td>
                                <td>
                                    <input class="InputText" id="txtPOAAddesss1" style="width: 262px; height: 20px" tabindex="7"
                                        maxlength="30" size="38" name="Text60" runat="server"></td>
                                <td>PAN/GIR</td>
                                <td>
                                    <input class="InputText" id="txtPOAPANGIR" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="10" size="11" name="Text66" runat="server"></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td>
                                    <input class="InputText" id="txtPOAAddesss2" style="width: 262px; height: 20px" tabindex="7"
                                        maxlength="30" size="38" name="Text60" runat="server"></td>
                                <td>IT Circle/Ward</td>
                                <td>
                                    <input class="InputText" id="txtPOAITCrWard" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="15" size="11" name="Text66" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td>
                                    <input class="InputText" id="txtPOAAddesss3" style="width: 262px; height: 20px" tabindex="7"
                                        maxlength="30" size="38" name="Text60" runat="server"></td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>City</td>
                                <td>
                                    <input class="InputText" id="txtPOACity" style="width: 99px; height: 20px" tabindex="7"
                                        maxlength="25" size="11" name="Text69" runat="server">&nbsp;PIN
                                    <input class="InputText" id="txtPOAPIN" style="width: 99px; height: 20px" tabindex="7"
                                        maxlength="6" size="11" name="Text69" runat="server"></td>
                                <td>User Text 1</td>
                                <td>
                                    <input class="InputText" id="txtPOAUsrTxt1" style="width: 198px; height: 20px" tabindex="9"
                                        maxlength="50" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>State</td>
                                <td>
                                    <input class="InputText" id="txtPOAState" style="width: 99px; height: 20px" tabindex="7"
                                        maxlength="25" size="11" name="Text69" runat="server"></td>
                                <td>User Text 2</td>
                                <td>
                                    <input class="InputText" id="txtPOAUsrTxt2" style="width: 198px; height: 20px" tabindex="9"
                                        maxlength="50" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Country</td>
                                <td>
                                    <input class="InputText" id="txtPOACountry" style="width: 99px; height: 20px" tabindex="7"
                                        maxlength="25" size="11" name="Text69" runat="server"></td>
                                <td>User Text 3</td>
                                <td>
                                    <input class="InputText" id="txtPOAUsrTxt3" style="width: 198px; height: 20px" tabindex="9"
                                        maxlength="9" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Remark</td>
                                <td colspan="3">
                                    <input class="InputText" id="txtPOARemark" style="width: 490px; height: 20px" tabindex="10"
                                        maxlength="50" size="76" name="Text57" runat="server"></td>
                            </tr>
                        </table>
                    </span>
                    </td>
                </tr>
                <tr>
                    <td colspan="4">
                        <table width="100%">
                            <tr>
                                <td valign="top" colspan="3">
                                    <table id="tblSignatories" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                        border="0" runat="server">
                                        <tr>
                                            <th>Holder</th>
                                            <th>POA Type</th>
                                            <th>POA ID</th>
                                            <th>From</th>
                                            <th>To</th>
                                            <th>User Text 1</th>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top">&nbsp;
                                    <input class="inputButton" id="cmdAddSignatory" onclick="cmdAddSignatory_onClick('', '')"
                                        type="button" value="+" name="cmdAddSignatory" runat="server">&nbsp;<input id="hdnRefNo" type="hidden" name="hdnRefNo" runat="server">
                                </td>
                                <td>&nbsp;</td>
                                <td></td>
                            </tr>
                        </table>
                    </td>
                </tr>

                <%--Added by Abhilash for UCC --%>
                <tr>
                    <td colspan="2"><strong>&nbsp;UCC Details</strong></td>
                    <td></td>
                    <td></td>
                </tr>

                <tr>
                    <td colspan="4">
                        <table width="100%">
                            <tr>
                                <td valign="top" colspan="3">
                                    <table id="tblUCC" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                        border="0" runat="server">
                                        <tr>
                                            <th>Consent flag</th>
                                            <th>Exchange Id</th>
                                            <th>Unique Client Code</th>
                                            <th>Segment code</th>
                                            <th>CM ID</th>
                                            <th>TM Code</th>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top">&nbsp;
                                    <input class="inputButton" id="btnaddUCC" onclick="cmdAddClientUCC_onClick('')"
                                        type="button" value="+" name="btnaddUCC" runat="server">&nbsp;<input id="hdnUccRefNo" type="hidden" name="hdnUccRefNo" runat="server">
                                    <input id="hdnUccRefUccId" type="hidden" name="hdnUccRefUccId" runat="server">
                                </td>
                                <td>&nbsp;</td>
                                <td></td>
                            </tr>
                        </table>
                    </td>
                </tr>

                <%--end Abhilash--%>
            </table>
            <p>
                <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                    cellspacing="0" cellpadding="0" width="95%" border="0">
                    <tr>
                        <td valign="top" colspan="3">
                            <table id="tblSignatoriesDtls" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                border="0" runat="server">
                                <tr>
                                    <th>Reference</th>
                                    <th>Signatory Name</th>
                                    <th>Signatory MidName</th>
                                    <th>Signatory LastName</th>
                                    <th>Category</th>
                                    <th>Aadhar Id</th>
                                    <th>Is Aadhar Verified</th>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td valign="top">&nbsp;
                            <input class="inputButton" id="cmdAddClientSignatory" onclick="cmdAddClientSignatory_onClick('', '', '', '')"
                                type="button" value="+" name="cmdAddClientSignatory" runat="server">&nbsp;<input id="hdnRefNoSign" type="hidden" name="hdnRefNoSign" runat="server">
                        </td>
                        <td>&nbsp;</td>
                        <td></td>
                    </tr>
                    <tr>
                        <td><strong>Signature </strong>
                        </td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td width="40%"><strong>Client Signature</strong></td>
                        <td width="50%"><strong>POA&nbsp;Signature</strong></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td style="height: 30px">Total Number Of Signature Images :&nbsp;
                            <input class="InputText" id="txtTotalNoOfImages" style="width: 40px; height: 20px" tabindex="1"
                                readonly maxlength="25" size="1" name="Text69" runat="server">
                        </td>
                        <td style="height: 30px">Available POA's
								<select id="lstPOANumber" style="width: 215px" tabindex="1" onchange="lstPOANumber_OnClick();"
                                    name="lstImageNoClient" runat="server">
                                    <option value="0" selected>-- Select POA --</option>
                                </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Signature Image No
								<select id="lstImageNoClient" style="width: 139px" tabindex="1" onchange="lstImageNoClient_OnClick();"
                                    name="lstImageNoClient" runat="server">
                                    <option value="1" selected>Client Signature1</option>
                                    <option value="2">Client Signature2</option>
                                    <option value="3">Client Signature3</option>
                                    <option value="4">Client Signature4</option>
                                    <option value="5">Client Signature5</option>
                                    <option value="6">Client Signature6</option>
                                    <option value="7">Client Signature7</option>
                                    <option value="8">Client Signature8</option>
                                    <option value="9">Client Signature9</option>
                                </select>
                        </td>
                        <td>Signature Image
								<select id="lstImageSrc" style="width: 139px" tabindex="1" onchange="lstImageSrc_OnClick();"
                                    name="lstImageSrc" runat="server">
                                    <option value="1" selected>POA Signature1</option>
                                    <option value="2">POA Signature2</option>
                                    <option value="3">POA Signature3</option>
                                    <option value="4">POA Signature4</option>
                                    <option value="5">POA Signature5</option>
                                    <option value="6">POA Signature6</option>
                                    <option value="7">POA Signature7</option>
                                    <option value="8">POA Signature8</option>
                                    <option value="9">POA Signature9</option>
                                </select><input id="hdnImageSrcNo" style="width: 19px; height: 19px" type="hidden" size="1" value="1"
                                    name="hdnImageSrcNo" runat="server"></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>
                            <div style="border-bottom: 1px solid; border-left: 1px solid; background-color: white; width: 200px; height: 200px; border-top: 1px solid; border-right: 1px solid">
                                <img height="200" width="200" id="imgClientSign" alt="Scan Signature " runat="server">
                            </div>
                        </td>
                        <td>
                            <div style="border-bottom: 1px solid; border-left: 1px solid; background-color: white; width: 200px; height: 200px; border-top: 1px solid; border-right: 1px solid">
                                <img height="200" width="200" id="imgPoaSign" alt="Scan Signature " runat="server">
                            </div>
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td style="width: 252px" width="252">
                            <input class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
                                type="button" value="Scan" name="btnScanClientImage">
                            <input class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
                                type="button" value="Attach" name="btnAttachClientImage">
                            <input class="inputbutton" id="cmdDelete" onclick="cmdDelete_OnClick();" type="button"
                                value="Delete " name="cmdDelete">
                            <asp:Label ID="lblSigFilePath" runat="server" Font-Bold="True" Font-Size="XX-Small" ForeColor="Black"
                                Width="416px"></asp:Label></td>
                        <td style="display: none" valign="top">
                            <input class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
                                value="Scan" name="btnScanPOAImage">
                            <input class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
                                type="button" value="Attach" name="btnAttachPOAImage">
                        </td>
                    </tr>
                </table>
            </p>
            <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                cellspacing="0" cellpadding="0" width="95%" border="0">
                <tr valign="top">
                    <td style="width: 96px">Bill Scheme</td>
                    <td>
                        <input class="inputtext" id="txtBillScheme" style="width: 40px; height: 20px" readonly
                            maxlength="2" size="1" name="Text81" runat="server">&nbsp;
                        <input class="inputtext" id="txtBillSchemeName" style="width: 160px; height: 20px" readonly
                            maxlength="2" size="21" name="Text81" runat="server">
                        <input class="InputButton" id="cmdBillScheme" style="width: 20px; height: 20px" onclick="cmdBillScheme_onclick();"
                            tabindex="1" type="button" value="..." name="cmdBillScheme" runat="server"></td>
                    <td>Statement Frequency
                    </td>
                    <td>
                        <select id="lstStmtFreq" style="width: 125px" tabindex="10" name="lstStnmtFrq" runat="server">
                        </select><font color="red">*</font></td>
                </tr>
                <tr>
                    <td style="width: 96px">Franchise Code</td>
                    <td>
                        <input class="InputText" id="txtFranchiseCode" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="15" size="11" name="txtFranchiseCode" runat="server">&nbsp;<input class="InputButton" id="cmdFranchise" style="width: 20px; height: 20px" onclick="cmdSearchFranchise_onclick();"
                                tabindex="1" type="button" value="..." name="cmdFranchise" runat="server"></td>
                    <td style="display: none">Trading Id</td>
                    <td>
                        <input class="InputText" id="Text1" style="width: 123px; display: none; height: 20px" tabindex="1"
                            maxlength="8" size="11" name="txtTradingId" runat="server"></td>
                </tr>
                <tr>
                    <td colspan="2"><strong>Charges Bank Details</strong></td>
                    <td>
                        <input id="hdnRelation" style="display: none" type="hidden" size="1" name="hdnRelation"
                            runat="server"></td>
                    <td>
                        <input class="InputText" id="txtRelationId" style="display: none; height: 20px" tabindex="10"
                            size="11" name="Text82" runat="server">
                        <input class="InputButton" id="cmdRelSearch" style="display: none" tabindex="10" type="button"
                            value="..." name="cmdRelSearch" runat="server"></td>
                </tr>
                <tr>
                    <td style="width: 96px">Bank Acct No</td>
                    <td>
                        <input class="InputText" id="txtChrBankAccntNo" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="20" size="11" name="Text83" runat="server"></td>
                    <td>Account Type</td>
                    <td>
                        <select id="lstChrBankAccntType" style="width: 123px" tabindex="1" name="Select15" runat="server"
                            onchange="return validate_OtherDetailTab_BankDetails();">
                        </select></td>
                </tr>
                <tr>
                    <td style="width: 96px">Bank Name
                        <input id="hdnChrBank" style="width: 19px; height: 19px" type="hidden" size="1" name="Hidden1"
                            runat="server"></td>
                    <td>
                        <input class="inputtext" id="txtChrBankName" style="width: 200px; height: 20px" tabindex="-1"
                            onblur="return validate_OtherDetailTab_BankDetails();" readonly size="28" name="Text84"
                            runat="server">
                        <input class="InputButton" id="cmdChrgsBnkSearch" style="width: 20px; height: 20px" onclick="cmdChrgsBnkSearch_onclick()"
                            tabindex="1" type="button" value="..." name="cmdChrgsBnkSearch" runat="server">
                    </td>
                    <td>Branch Name</td>
                    <td>
                        <input class="inputText" id="txtCBnkBranchName" style="width: 123px; height: 20px" tabindex="-1"
                            readonly name="txtCBnkBranchName" runat="server"></td>
                </tr>
                <tr>
                    <td style="width: 96px">Bank Code</td>
                    <td>
                        <input class="inputtext" id="txtChrBankCode" style="width: 99px; height: 20px" tabindex="11"
                            readonly maxlength="12" size="11" name="Text85" runat="server"></td>
                    <td>MICR No.</td>
                    <td>
                        <input class="inputtext" id="txtChrBankMICR" style="width: 99px; height: 20px" tabindex="-1"
                            maxlength="9" size="11" name="Text86" runat="server"></td>
                </tr>
                <tr>
                    <td>1st Holder Customer Id</td>
                    <td colspan="3">
                        <input id="txtCustIdFirstHolder" class="inputtext" style="height: 20px" maxlength="15"
                            name="txtCustIdFirstHolder" tabindex="1" runat="server"></td>
                </tr>
                <tr style="display: none">
                    <td style="width: 96px"><strong>
                        <input class="InputButton" id="cmdPaymentDetails" style="width: 20px; height: 20px" onclick="cmdShowPayment_Click(this.value)"
                            type="button" value="+">&nbsp;Payment&nbsp;Details</strong></td>
                    <td></td>
                    <td></td>
                    <td></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 96px; height: 24px">Membership fees (Rs)</td>
                    <td style="height: 24px">
                        <input class="InputText" id="txtFees" style="width: 99px; height: 20px" tabindex="12" maxlength="9"
                            size="11" name="Text87" runat="server"></td>
                    <td style="height: 24px">Deposit Amount (Rs)</td>
                    <td style="height: 24px">
                        <input class="InputText" id="txtDepositAmt" style="width: 99px; height: 20px" tabindex="13"
                            maxlength="9" size="11" name="Text92" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 96px">Receipt No.</td>
                    <td>
                        <input class="InputText" id="txtRcptNo" style="width: 99px; height: 20px" tabindex="12"
                            maxlength="10" size="11" name="Text88" runat="server"></td>
                    <td>Deposit Receipt No.</td>
                    <td>
                        <input class="InputText" id="txtDepositRcpt" style="width: 99px; height: 20px" tabindex="13"
                            maxlength="15" size="11" name="Text93" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 96px">Payment Mode</td>
                    <td>
                        <input id="optBoth" onclick="optBoth_onclick()" tabindex="12" type="radio" value="Radio2"
                            name="optPaymentMode" runat="server">&nbsp;Both
                        <input id="optCash" onclick="optCash_onclick()" tabindex="12" type="radio" checked value="Radio1"
                            name="optPaymentMode" runat="server">&nbsp;Cash
                        <input id="optCheque" onclick="optCheque_onclick()" tabindex="12" type="radio" value="Radio3"
                            name="optPaymentMode" runat="server">&nbsp;Cheque</td>
                    <td>Cash Amount</td>
                    <td>
                        <input class="InputText" id="txtCash" style="width: 99px; height: 20px" tabindex="13" maxlength="9"
                            size="11" name="Text90" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 96px">Cheque Amount</td>
                    <td>
                        <input class="InputText" id="txtChequeAmt" style="width: 99px; height: 20px" tabindex="12"
                            size="11" name="txtChequeAmt" runat="server"></td>
                    <td>Cheque No.</td>
                    <td>
                        <input class="InputText" id="txtChequeNo" style="width: 99px; height: 20px" tabindex="13"
                            maxlength="15" size="11" name="Text89" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 96px">Bank Name
                        <input id="hdnPaymentBank" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnPaymentBank"
                            runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtPaymentBankName" style="width: 262px; height: 20px" tabindex="12"
                            maxlength="50" size="38" name="Text91" runat="server">&nbsp;</td>
                    <td>&nbsp;<input id="hdnProductType" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnProductType"
                        runat="server">
                        <input id="hdnBoCategory" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnBoCategory"
                            runat="server">
                    </td>
                </tr>
                <tr>
                    <td colspan="3"><strong>
                        <input id="chkWaiver" tabindex="1" type="checkbox" checked name="chkWaiver" runat="server">&nbsp;</strong>Standing 
							Instruction for credit</td>
                    <td>
                        <input id="chkFaxIndemnity" tabindex="1" type="checkbox" name="chkFaxIndemnity" runat="server">&nbsp;&nbsp;Fax 
							Indemnity</td>
                </tr>
                <tr>
                    <td colspan="3" id="tdKYCRefNo" style="display: none"><b>KYC Ref No </b>
                        <br>
                        Holder KYC Ref No &nbsp;<input id="txtKYCRefNo1" class="InputText" tabindex="13" maxlength="16" name="txtKYCRefNo1"
                            runat="server"><br>
                    </td>
                </tr>
                <tr>
                    <td colspan="3"><strong>Documents Received</strong></td>
                    <td>
                        <input class="inputbutton" id="cmdKYCCompliance" style="width: 104px; height: 20px" accesskey="c"
                            onclick="cmdKYCCompliance_click()" tabindex="1" type="button" value="KYC Compliance"
                            name="cmdKYCCompliance" runat="server"></td>
                </tr>
                <tr>
                    <td colspan="4">
                        <asp:CheckBoxList ID="ChklstDocumentRecieved" TabIndex="15" runat="server" Width="653px" BorderStyle="Solid" BorderWidth="1px" BorderColor="#000040" DESIGNTIMEDRAGDROP="1083" RepeatDirection="Horizontal" RepeatColumns="4" DataSource="<%# oDVRequiredDocuments %>" DataValueField="DOC_CODE" DataTextField="DOC_DESCRIPTION" Height="37px">
                        </asp:CheckBoxList></td>
                </tr>
                <tr>
                    <td style="height: 13px" colspan="4"><strong>In-Person Verification Details</strong></td>
                </tr>
                <tr>
                    <td>
                        <input id="chkIPVPerformed" onclick="return EnableIPVDetails();" tabindex="16" type="checkbox"
                            name="chkIPVPerformed" runat="server">&nbsp; IPV Performed</td>
                    <td>IPV Type&nbsp;&nbsp;&nbsp;&nbsp;
                        <input id="optActualIPV" title="Entry" style="width: 16px; height: 16px" onclick="" tabindex="17"
                            type="radio" checked value="optActualIPV" name="optIPV" runat="server">&nbsp;Actual&nbsp;&nbsp;<input id="optWebCamIPV" style="width: 20px; height: 16px" onclick="" tabindex="18" type="radio"
                                value="optWebCamIPV" name="optIPV" runat="server">Web-cam</td>
                    <td>
                        <input class="inputbutton" id="cmdViewIPV" style="width: 104px; height: 20px" onclick="return ViewIPVDetails();"
                            tabindex="19" type="button" value="View IPV" name="cmdViewIPV" runat="server"></td>
                    <td></td>
                </tr>
                <tr>
                    <td colspan="4">
                        <table id="tblPMLA" runat="server">
                            <tr>
                                <td colspan="4"><strong>PMLA Account Category Details<strong></strong></strong></td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <input id="chkStaffAcct" tabindex="33" type="checkbox" name="chkStaffAcct" runat="server">&nbsp;Staff 
										Accounts</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <input id="chkHouseAcct" tabindex="34" type="checkbox" name="chkHouseAcct" runat="server">&nbsp;House 
										Accounts</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <input id="chkSuspBackground" tabindex="35" type="checkbox" name="chkSuspBackground" runat="server">&nbsp;Accounts 
										with Suspicious background</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <input id="chkCircTrading" tabindex="36" type="checkbox" name="chkCircTrading" runat="server">&nbsp;Accounts 
										used for Circular Trading</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <input id="chkAcctClosetoEstablishEntities" tabindex="37" type="checkbox" name="chkAcctClosetoEstablishEntities"
                                        runat="server">&nbsp;Accounts with names very close to established business 
										entities</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="2">
                                    <input id="chkOthers" tabindex="38" type="checkbox" name="chkOthers" runat="server">&nbsp;Others</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td valign="top" colspan="3">Remarks
                                    <textarea id="txtPMLARemarks" style="width: 376px" tabindex="39" name="txtPMLARemarks" cols="44"
                                        runat="server"></textarea></td>
                                <td></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td colspan="4">
                        <table id="tbEmailDetails" style="width: 776px; height: 40px" width="776" runat="server">
                            <tr>
                                <td style="width: 198px; height: 15px" valign="top"><strong>Email Details </strong>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 198px; height: 20px" valign="top">Group Name</td>
                                <td style="height: 20px" colspan="2">
                                    <select id="lstGroup" style="width: 176px" tabindex="40" onchange="" name="lstGroup" runat="server">
                                        <option selected></option>
                                    </select></td>
                            </tr>
                            <tr>
                                <td style="width: 198px" valign="top">Compression</td>
                                <td>
                                    <select id="lstCompression" style="width: 95px" tabindex="41" name="lstCompression" runat="server">
                                        <option value="N" selected>No</option>
                                        <option value="Y">Yes</option>
                                    </select></td>
                                <td>
                                    <input id="chkSignPDFDigitally" tabindex="43" type="checkbox" name="chkCopyDivBank" runat="server">&nbsp;Sign 
										PDF Digitally</td>
                            </tr>
                            <tr>
                                <td style="width: 198px" valign="top">Report Format</td>
                                <td>
                                    <select id="lstReportFormat" style="width: 95px" tabindex="42" onchange="lstReportFormatOnClick();"
                                        name="lstReportFormat" runat="server">
                                        <option value="0" selected>-- Select --</option>
                                        <option value="P">PDF</option>
                                        <option value="H">HTML</option>
                                        <option value="T">TEXT</option>
                                    </select></td>
                                <td>
                                    <input id="chkEncPDFWithPWD" tabindex="44" type="checkbox" name="chkEncPDFWithPWD" runat="server">&nbsp;Encrypt 
										PDF with Password</td>
                            </tr>
                            <tr>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <p>
                <table class="clsTab" id="Table1" cellspacing="1" cellpadding="1" width="100%" border="0">
                    <tr>
                        <td align="left">
                            <asp:Button ID="cmdUserAccount" AccessKey="B" TabIndex="200" runat="server" Width="90px" Height="20px"
                                CssClass="inputButton" Text=" Back"></asp:Button><asp:Label ID="lblStatus" runat="server" Font-Size="X-Small" ForeColor="WhiteSmoke" Width="136px"
                                    Height="10px" EnableViewState="False"></asp:Label><asp:Label ID="lblMsg" runat="server" ForeColor="White" Width="176px"></asp:Label><asp:Label ID="lblClient" runat="server" Font-Bold="True" Font-Size="XX-Small" ForeColor="White"
                                        Width="126px" EnableViewState="False"></asp:Label><input id="chkRegisterOnly" type="checkbox" checked name="chkRegisterOnly" runat="server">&nbsp;Register 
								Only
                        </td>
                        <td align="right">
                            <input id="hdnClientMode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnClientMode"
                                runat="server"><input id="hdnBankAcctNoChkMsg" style="width: 18px; height: 22px" type="hidden" size="1"
                                    name="hdnBankAcctNoChkMsg" runat="server"><input id="hdnDefaultValuesXml" style="width: 18px; height: 22px" type="hidden" size="1"
                                        name="hdnDefaultValues" runat="server">
                            <input class="inputbutton" id="cmdClr" style="width: 80px; display: none; height: 20px"
                                accesskey="c" onclick="clearDefaultValues(document.all);" type="button" value="Clear" name="cmdClr" runat="server">
                            <input class="inputbutton" id="cmdSaveDefaultValues" style="width: 80px; height: 20px"
                                accesskey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
                                runat="server">
                            <input id="hdnFirstHoldCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                                name="hdnFirstHoldCitySeqNo" runat="server">
                            <input id="hdnHldrCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCity"
                                runat="server"><input id="hdnFirstHoldStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                                    name="hdnFirstHoldStateIsoCode" runat="server">
                            <input id="hdnNRILCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnNRILCitySeqNo"
                                runat="server">
                            <input id="hdnNRILStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                                name="hdnNRILStateIsoCode" runat="server">
                            <input id="Hidden1" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCity"
                                runat="server"><input id="hdnFirstHolderCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                                    value="IN" name="hdnFirstHolderCountryISOCode" runat="server">
                            <input id="hdnNRILocalCountryISOCode" style="width: 8px; height: 22px" type="hidden" value="IN"
                                name="hdnNRILocalCountryISOCode" runat="server">
                            <input id="hdnNRILCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnNRILCity"
                                runat="server">
                            <input class="inputButton" id="cmdSaveCopy" style="width: 90px; height: 20px" accesskey="S"
                                onclick="return cmdSave_onClick();" tabindex="201" type="submit" value="Save" name="cmdSaveCopy" runat="server">
                            <asp:Button ID="cmdAddNew" AccessKey="N" TabIndex="202" runat="server" Width="90px" Height="20px"
                                CssClass="inputButton" Text="New "></asp:Button></td>
                    </tr>
                    <tr>
                        <td>
                            <input id="chkWarnings" type="checkbox" name="chkWarnings" runat="server"><asp:Label ID="lblWarnigs" runat="server" Font-Bold="True" Font-Size="XX-Small" ForeColor="White"
                                Width="88px" EnableViewState="False">Warnings</asp:Label>
                        </td>
                    </tr>
                </table>
            </p>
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
    <div id="IsAadharverifyDialog" onmouseleave="IsAadharverifyDialog_onmouseleave();" style="z-index: 100; position: absolute; background-color: gainsboro; visibility: hidden; top: 10px; left: 100px">
        <table id="tblIsAadharverify">
            <tr>
                <th>
                    <font color="#00000">Select IsAadharVerified </font>
                </th>
            </tr>
        </table>
    </div>
    &nbsp;
		<p align="center">
            <input id="hdnHelpFileName" style="width: 105px; height: 19px" type="hidden" size="12"
                value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
        </p>
</body>
</html>
