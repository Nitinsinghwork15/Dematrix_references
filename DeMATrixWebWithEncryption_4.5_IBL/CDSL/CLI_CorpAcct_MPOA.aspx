<%@ Page Language="c#" CodeBehind="CLI_CorpAcct_MPOA.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CLI_CorpAcct_MPOA" %>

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
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="script/util.js"></script>
    <script language="Javascript" src="../Core/scripts/menu.js"></script>
    <script language="Javascript" src="../Core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/CLI_CorpAcct.js"></script>
    <script language="Javascript" src="../core/scripts/DefaultValues.js"> </script>
    <script>		

        var refNo = 0;
        var refNoSign = 0;
        var FI = "22";
        var FII = "23";
        var NRI = "24";
        var Corporate = "25";
        var Foreigner = "27";
        var Mfund = "28";
        var Trust = "29";
        var Bank = "30";
        var clearingHouse = "31";
        var OtherDepositoryAccnt = "32";

        var accntType = "";
        var accntSubType = "";
        var product = ""
        var occupationCode = "";
        var TdsCode = "";
        var ProductCode = "";

        var XMLAccountTypes = "";
        var selectedCategoryTextBox;
        var selectedCategoryHidden;
        var bServerError = false;
        var bLoadDefaults;
        var priPhone;
        var altPhone;
        var priPhoneValue;
        var altPhoneValue;

        function LoadCitySeqNo(srcCtl, destCtlId) {
            //destCtlId.value = srcCtl;
            //document.all(destCtlId).value = mVal;
            document.getElementById(destCtlId).value = srcCtl.value;
            //document.getElementById(destCtlId).value = srcCtl;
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
        }
        function btnCountryHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtHldrCountry").value = retVal.CountryName;
                document.getElementById("txtISDCode").value = retVal.ISDCode;
                document.getElementById("hdnFirstHolderCountryISOCode").value = retVal.CountryCodeIso;
            }

            if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';  
            } else {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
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
        function btnNRIFCountry_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtNRIFCountry").value = retVal.CountryName;
                document.getElementById("hdnFirstHolderForeAddCountryISOCode").value = retVal.CountryCodeIso;
            }
        }
        function btnRegCountryHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtRegCountry").value = retVal.CountryName;
                document.getElementById("hdnFirstHolderRegAddCountryISOCode").value = retVal.CountryCodeIso;
            }
        }
        function btnCCountryHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtCCountry").value = retVal.CountryName;
                document.getElementById("hdnFirstHolderPermAddCountryISOCode").value = retVal.CountryCodeIso;
            }
            if (document.all("txtCCountry").value.toUpperCase() == "INDIA") {
                document.all("txtNRICState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
                
               
            } else {
                document.all("txtNRICState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
               
               
            }
        }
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
                    if (document.getElementById("txtSecHldrPAN").value != "" && !document.getElementById("cmdVerifyPANSec").disabled)
                        msgPAN += "Holder/Nominee Details: Second holder PAN No\r\n";
                    if (document.getElementById("txtTrdHldrPAN").value != "" && !document.getElementById("cmdVerifyPANTrd").disabled)
                        msgPAN += "Holder/Nominee Details: Third holder PAN No\r\n";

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
                //PANHlderName = "txtHldrName";
                PANHlderName = "txtFirstHldrNamePan";
                PANHlderDOB = "txtHldrDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANSec") {
                PANCtrl = "txtSecHldrPAN";
                //PANHlderName = "txtSecHldrName";
                PANHlderName = "txtSecondHldrNamePan";
                PANHlderDOB = "txtHldrDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANTrd") {
                PANCtrl = "txtTrdHldrPAN";
                //PANHlderName = "txtTrdHldrName";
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

        function cmdBusinessNatureHelp_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = 'ACTIVE';
            retVal = window.showModalDialog("../NSDL/Frame_CLI_BusinessNature.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtNatureOfBusiness").value = retVal.sInstReason;
            }
            return;
        }

        function cmdSearchFranchise_onclick() {
            var oArg = new Object();
            var retVal;
            retVal = window.showModalDialog("FrameFranchiseHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtFranchiseCode").value = retVal.FranchiseCode;
            }
        }

        function NameTxtOnChange(ctrl) {
            //alert(ctrl.value);
            //return;
            if (ctrl.value != "") {
                if (!ValidateName(ctrl.value)) {
                    alert("Invalid Name");
                    ctrl.value = "";

                    if ((ctrl.style.visibility != "hidden") && (ctrl.style.display != "none") && (!ctrl.disabled))
                        ctrl.focus();
                }
            }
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

            //var retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
            var retVal = window.showModalDialog("frameSignFileUpload.htm", oArg);
            //window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test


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

        //function for adding ucc

        function cmdAddClientUCC_onClick() {

            var oTable;
            var newRow;
            var newCell;
            var refNo;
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
            newCell.innerHTML = "<select name='lstConsentflag' style='WIDTH: 200px; HEIGHT: 20px' id='lstConsentflag'><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' maxLength='2' id='txtExchangeId" + refNo + "' name = 'txtExchangeId'  style='WIDTH: 150px; HEIGHT: 20px' type='text' >"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' style='WIDTH: 115px; HEIGHT: 20px' id='txtUniqueClientCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' maxLength='11'   style='HEIGHT: 20px' tabIndex='17' type='text'  name='txtUniqueClientCode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtSegmentcode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'    tabIndex='17' type='text' style='WIDTH: 115px; HEIGHT: 20px' maxLength='2' name='txtSegmentcode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtCM_ID' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' type='text' maxLength='8' size='8' name='txtCM_ID'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtTMCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='8' name='txtTMCode'>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveUCC' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + id + ")' type='button' value='-' name='cmdRemoveUCC'>";

        }


        function cmdRemoveUCC_onClick(targetRow) {
            oTable = document.all("tblUCC");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }

            //end ucc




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
        function lstImageSrc_OnClick() {
            document.all("hdnImageSrcNo").value = document.all("lstImageSrc").value;

            var iImageNo = document.all("hdnImageSrcNo").value;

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
            var sMessage;
            var sAcctIdLen = AcctId.length;
            if (sAcctIdLen == 1) {
                alert("Signature deletion is allowed only after registration of Account.\nAnd account has signature details. ");
                return;
            }
            sMessage = "Do you want to delete the signature number [" + iImageNo + "] for this client?";
            bConfirm = confirm(sMessage);
            if (bConfirm) {
                document.all("imgClientSign").src = "../CDSL/signature.aspx?reqId=DELETE&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + ClientId + "&IMAGE_NO= " + iImageNo;
            }
            else
            { return false; }
        }

        function chkDivBankECS_onClick() {
            /*var bChecked = document.all("chkDivBankECS").checked;
            document.all("txtDivBankName").value = ""
            document.all("txtDivBankCode").value = ""
            document.all("txtDivBankAccntNo").value = ""
            document.all("lstDivBankAcctType").value = -1 ;
            document.all("lstDivBankCurrency").value = -1 ;				
            if (!bChecked)*/
            //document.all("chkCopyFinBnkDetails").checked = bChecked;

            //document.all("chkCopyFinBnkDetails").disabled = (!bChecked) 
            /*document.all("cmdDivBankSearch").disabled = (!bChecked)
            document.all("txtDivBankName").disabled = (!bChecked)
            document.all("txtDivBankCode").disabled = (!bChecked)
            document.all("txtDivBankAccntNo").disabled = (!bChecked) 
            document.all("lstDivBankAcctType").disabled = (!bChecked) 
            document.all("lstDivBankCurrency").disabled = (!bChecked) */

        }
        /*function chkCopyFinBnkDetails_onclick()
        {
            if (document.all("chkCopyFinBnkDetails").checked)
                    {
                        document.all("txtDivBankName").value = document.all("txtBankName").value;				
                        document.all("txtDivBankCode").value = document.all("txtBankCode").value;
                        document.all("lstDivBankAcctType").value = document.all("lstBankAcctType").value;
                        document.all("txtDivBankAccntNo").value  = document.all("txtBankAcctNo").value;
                        document.all("lstDivBankCurrency").value  = document.all("lstBankCurrency").value;
                    }
        }*/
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
                    /*if (document.all("chkCopyFinBnkDetails").checked)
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

        function Onclick_products() {
            var selectedProduct = document.getElementById("lstProduct").value;
           /* if (selectedProduct == "5" || selectedProduct == "7" || selectedProduct == "54" || selectedProduct == "56" || selectedProduct == "60") {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
                document.all("txtNRICState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
            }
            else {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
                document.all("txtNRICState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            }*/
            setAcctSubType();
        }
        function optNomineeGuardian_onclick() {
            if (event.srcElement.id == 'optGuardian') {
                document.all("pnlGuardian").style.display = "inline";
                document.all("pnlNominee").style.display = "none";
            }
            else if (event.srcElement.id == 'optNominee') {
                document.all("pnlGuardian").style.display = "none";
                document.all("pnlNominee").style.display = "inline";
            }
        }
        function Tab_onclick(crrAddress, regAddress, nriLocalAddess, nriFrgnAddress) {


            if (crrAddress) {
                //onclick="this.blur();			
                document.all("ForeignAddress").className = "clsTab";
                document.all("Registered").className = "clsTab";
                document.all("Correspondance").className = "clsTabSelected";
                document.all("LocalAddress").className = "clsTab";

                document.all("pnlCrrAddress").style.display = "inline";
                document.all("pnlRegAddress").style.display = "none";
                document.all("pnlNRILocalAddess").style.display = "none";
                document.all("pnlNRIFrgnAddress").style.display = "none";
            }
            if (regAddress) {

                document.all("ForeignAddress").className = "clsTab";
                document.all("Registered").className = "clsTabSelected";
                document.all("Correspondance").className = "clsTab";
                document.all("LocalAddress").className = "clsTab";

                document.all("pnlCrrAddress").style.display = "none";
                document.all("pnlRegAddress").style.display = "inline";
                document.all("pnlNRILocalAddess").style.display = "none";
                document.all("pnlNRIFrgnAddress").style.display = "none";

            }
            if (nriLocalAddess) {
                document.all("ForeignAddress").className = "clsTab";
                document.all("Registered").className = "clsTab";
                document.all("Correspondance").className = "clsTab";
                document.all("LocalAddress").className = "clsTabSelected ";

                document.all("pnlCrrAddress").style.display = "none";
                document.all("pnlRegAddress").style.display = "none";
                document.all("pnlNRILocalAddess").style.display = "inline";
                document.all("pnlNRIFrgnAddress").style.display = "none";
            }
            if (nriFrgnAddress) {
                document.all("ForeignAddress").className = "clsTabSelected";
                document.all("Registered").className = "clsTab";
                document.all("Correspondance").className = "clsTab";
                document.all("LocalAddress").className = "clsTab";

                document.all("pnlCrrAddress").style.display = "none";
                document.all("pnlRegAddress").style.display = "none";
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
        // POA Details.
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
            newCell.innerHTML = "<INPUT class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + category + "' >"
                + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='" + CategoryVal(category) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + Aadhar + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtIsAadharverifyText' style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + IsAadharverify + "' />"
                + "<input  type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + IsAadharverifyVal(IsAadharverify) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveClientSignatory'>";

        }

        function CategoryVal(CategoryVal) {

            if (CategoryVal == "1st Holder")
                return 1;
            /* if(CategoryVal == "2nd Holder")
               return 2;
             if(CategoryVal == "3rd Holder")
               return 3;*/
            if (CategoryVal == "1st Holder Authorised signaroty")
                return 11;
            /* else if(CategoryVal == "2nd Holder Authorised signaroty") 
              return 12;
             else if(CategoryVal == "3rd Holder Authorised signaroty")
               return 13;	       
             else 
               return 11;  */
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
                //1st Holder Authorised signaroty 		
                newRow = oTableSig.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "1st Holder Authorised signaroty";
                newCell = newRow.insertCell();
                newCell.innerHTML = "11";

            }

            if (document.all("txtSecHldrName").value.toString() != "") {
                //2nd  Holder Authorised signaroty 
                newRow = oTableSig.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "2nd  Holder Authorised signaroty ";
                newCell = newRow.insertCell();
                newCell.innerHTML = "12";
            }

            if (document.all("txtTrdHldrName").value.toString() != "") {
                //3rd Holder Authorised signaroty 
                newRow = oTableSig.insertRow();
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
                document.getElementById("txtBranch").title = retVal.BranchName.trim();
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
            //document.all("hdnFirstHolderCountryISOCode").Value = "IN";
            // document.all("hdnFirstHolderPermAddCountryISOCode").Value = "IN";
            // document.all("hdnFirstHolderRegAddCountryISOCode").Value = "IN";
            // document.all("hdnFirstHolderForeAddCountryISOCode").Value = "IN";

            fnTabClick('0');
            /// simulate click 
            /// needs review 
            try {
                document.all("hdnBranch").focus();
            } catch (e) { }

            lstReportFormatOnClick();
            EnableIPVDetails();
            document.all("cmdVerifyPANSec").disabled = true;
            document.all("cmdVerifyPANTrd").disabled = true;

            //CDSL DP - 119
            var AcType = document.all("hdnAcctType").value;
            var AcSubType = document.all("hdnAcctSubType").value;

            if((((AcType == 25) && (AcSubType == 76 || AcSubType == 91 || AcSubType == 156))
                    || (AcType == 30 && AcSubType == 157)
                    || (AcType == 29 && AcSubType == 77)
                    || (AcType == 22)))
            {
                document.all("trPMS1").style.display = "inline";   
                document.all("trPMS2").style.display = "inline";   
                document.all("trPMS3").style.display = "inline";                
            }
            else{
                    document.all("trPMS1").style.display = "none";  
                    document.all("trPMS2").style.display = "none";  
                    document.all("trPMS3").style.display = "none";  
                }
            //End

            if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
             
           
            } else {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
               
            }

            if (document.all("txtCCountry").value.toUpperCase() == "INDIA") {
                document.all("txtNRICState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
               
            } else {
                document.all("txtNRICState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
             
            }




            if (document.all("hdnCommand").value == "VIEW") {
                document.all("chkCorrAddress").disabled = true;
                document.all("cmdDelete").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;

                document.all("cmdCopyDetails").disabled = true;
                document.all("Button1").disabled = true;
                document.all("cmdBusinessNatureHelp").disabled = true;
                document.all("cmdSearchGroup").disabled = true;
                document.all("cmdBankSearch").disabled = true;
                document.all("cmdDivBankSearch").disabled = true;
                document.all("cmdBillScheme").disabled = true;
                document.all("cmdChrgsBnkSearch").disabled = true;
                document.all("cmdRelSearch").disabled = true;

                document.all("chkGetChargeBankDetails").disabled = true;
                document.all("chkSMSFlag").disabled = true;
                //document.all("chkSmartCityFlag").disabled = true;
                document.all("txtCUserText1").disabled = true;
                document.all("txtCUserText2").disabled = true;
                document.all("txtCUserText3").disabled = true;
                document.all("ChkFirstHldrPanExemption").disabled = true;
                document.all("cmdAddSignatory").disabled = true;
                document.all("cmdAddClientSignatory").disabled = true;
                //document.all("lstPOANumber").disabled = true;
                //document.all("lstImageNoClient").disabled = true;
                //document.all("lstImageSrc").disabled = true;
                document.all("ChklstDocumentRecieved").disabled = true;
                document.all("chkIPVPerformed").disabled = true;
                document.all("optActualIPV").disabled = true;
                document.all("optWebCamIPV").disabled = true;
                document.all("cmdKYCCompliance").disabled = true;
                document.all("cmdFranchise").disabled = true;
            }
            if (document.all("hdnStatusCode").value != 0) {
                document.all("cmdDelete").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;
                document.all("Button1").disabled = true;
                document.all("cmdBusinessNatureHelp").disabled = true;
                document.all("cmdSearchGroup").disabled = true;
            }
            document.all("pnlCrrAddress").style.display = "inline";
            document.all("pnlRegAddress").style.display = "none";
            document.all("pnlNRILocalAddess").style.display = "none";
            document.all("pnlNRIFrgnAddress").style.display = "none";
            try { InitializeMenuArea(); } catch (e) { }
            populatelstAccntType();
            if (bLoadDefaults) {
                loadDefaultValues();
            }


            if (document.all("hdnClientId").value != "" && document.all("hdnClientMode").value != "VIEW_EXST") {
                document.all("cmdViewreport").disabled = false;
                LoadControlDetails(document.all("hdnClientId").value);
            }

            addhandlers(document.forms[0].all);
            if (bServerError) {
                var errDlg = document.getElementById('errorDialog');
                cmd_DisplayErrDialog_onclick();
                errDlg.style.visibility = "visible";
            }
            document.getElementById("cmdPaymentDetails").value = "+";
            cmdShowPayment_Click("+");
            EnableDisablePayment();
            lstImageNoClient_OnClick();
            lstPOANumber_OnClick();
            //document.all("chkCopyFinBnkDetails").style.display="none";
            document.all("tbBeneBankDetails").style.display = "none";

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


            /*if(document.all("txtSecHldrPAN").value== "EXMPT1234E")
            {
                document.all("ChkSecHldrPanExemption").checked= true;
                document.all("txtSecHldrPAN").readOnly=true;
            }
            if(document.all("txtTrdHldrPAN").value== "EXMPT1234E")
            {
                document.all("ChkThirdHldrPanExemption").checked= true;
                document.all("txtTrdHldrPAN").readOnly=true;
            }*/

            GetKRAStatus('txtHldrPAN', 'spnFirstHldrPanKraStatus');
            GetKRAStatus('txtSecHldrPAN', 'spnSecHldrPanKraStatus');
            GetKRAStatus('txtTrdHldrPAN', 'spnThirdHldrPanKraStatus');

            if (document.all("hdnAcctType").value == "")
                lstAccntType_onchange();
            else {
                document.getElementById("lstAccntType").value = document.all("hdnAcctType").value;
                lstAccntType_onchange();
                document.getElementById("lstProduct").value = document.all("hdnProductCode").value;
                document.getElementById("lstAcctSubType").value = document.all("hdnAcctSubType").value;
                document.getElementById("lstHldrOccupation").value = document.all("hdnOccupationCode").value;
            }
            try {
                if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText == '13029500') {
                    document.getElementById("tblDISFATCA").style.display = "";
                    document.getElementById("tblfatcainfo").style.display = "";
                    document.getElementById("tdKYCRefNo").style.display = "inline";
                }
                if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText == '13014200') {
                    document.getElementById("tblfatcainfo").style.display = "";
                }
            }
            catch (ex) {
            }
            FatcaDetailsShowHide(document.all("chkFATCAIncome").checked);
            var selectedAcctSubHolder = document.getElementById("lstAcctSubType").value;
            var selectedProduct = document.getElementById("lstProduct").value;
            var AcctType = document.getElementById("lstAccntType").value;
           /* if (selectedAcctSubHolder == "83" || selectedAcctSubHolder == "22" || selectedAcctSubHolder == "85" || selectedAcctSubHolder == "28" || selectedAcctSubHolder == "98" || selectedAcctSubHolder == "9" || selectedAcctSubHolder == "8" || selectedAcctSubHolder == "34" || selectedAcctSubHolder == "95" || selectedAcctSubHolder == "96" || selectedAcctSubHolder == "97" || selectedProduct == "5" || selectedProduct == "54" || selectedProduct == "56" || selectedProduct == "60" || AcctType == "23") {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
                document.all("txtNRICState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
            }
            else {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
                document.all("txtNRICState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            } 
            PIN_onBlur("FH");
            PIN_onBlur("FHCADD");
            PIN_onBlur("FHRADD");
            PIN_onBlur("FHLADD");*/
            if (document.all("hdnClientMode").value == "NEW") {
                if (document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FH");
                }
                if (document.getElementById("txtCCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FHCADD");
                }
                if (document.getElementById("txtRegCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FHRADD");
                }
                if (document.getElementById("txtNRILCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FHLADD");
                }
            }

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
            var selectedAcctHolder = document.getElementById("lstAccntType").value;

            if (selectedAcctHolder == "23" || selectedAcctHolder == "30") {
                document.all("lblRbiRefNo").style.display = "inline";
                document.all("lblRbiRefNo").visible = true;

                document.all("lblRbiApprDate").style.display = "inline";
            }
            else {
                document.all("lblRbiRefNo").style.display = "none";
                document.all("lblRbiRefNo").visible = false;
                document.all("lblRbiApprDate").style.display = "none";
            }
            if (selectedAcctHolder == FII) {
                document.all("chkForeigner").checked = true;
                document.all("chkMfund").checked = false;
                document.all("chkTrust").checked = false;
                document.all("chkBank").checked = false;
            }
            else if (selectedAcctHolder == Trust) {
                document.all("lstHldrNationality").style.display = "none";
                document.all("lblNationality").style.display = "none";
                document.all("chkForeigner").checked = false;
                document.all("chkMfund").checked = false;
                document.all("chkTrust").checked = true;
                document.all("chkBank").checked = false;
                if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText == '12063900') {
                    document.all("txtHldrSEBIRegNo").disabled = true;
                    document.all("txtHldrSEBIRegNo").value = "";
                }
            }
            else if (selectedAcctHolder == Corporate) {
                document.all("lstHldrNationality").style.display = "none";
                document.all("lblNationality").style.display = "none";
            }
            else if (selectedAcctHolder == Bank) {
                document.all("chkForeigner").checked = false;
                document.all("chkMfund").checked = false;
                document.all("chkTrust").checked = false;
                document.all("chkBank").checked = true;
            }
            else if (selectedAcctHolder == Mfund) {
                document.all("chkForeigner").checked = false;
                document.all("chkMfund").checked = true;
                document.all("chkTrust").checked = false;
                document.all("chkBank").checked = false;
            }
            else {
                document.all("chkForeigner").checked = false;
                document.all("chkMfund").checked = false;
                document.all("chkTrust").checked = false;
                document.all("chkBank").checked = false;
                document.all("txtHldrSEBIRegNo").disabled = false;

            }
            if (selectedAcctHolder == FII) {
                document.all("txtNRIFAddress1").readOnly = false;
                document.all("txtNRIFAddress2").readOnly = false;
                document.all("txtNRIFAddress3").readOnly = false;
                document.all("txtNRIFCity").readOnly = false;
                document.all("txtNRIFState").readOnly = false;
                document.all("txtNRIFCountry").readOnly = false;
                //document.all("lstNRIFPhoneInd").disabled = false;
                document.all("txtNRIFPhone").readOnly = false;
                //document.all("lstNRIFAltPhoneInd").disabled = false;
                document.all("txtNRIFAltPhone").readOnly = false;
                document.all("txtNRIFPIN").readOnly = false;
                document.all("txtNRIFFax").readOnly = false;
                document.all("txtNRIFUserTxt1").readOnly = false;
                document.all("txtNRIFUserTxt2").readOnly = false;
                document.all("txtNRIFUserTxt3").readOnly = false;

            }
            else {
                document.all("txtNRIFAddress1").value = "";
                document.all("txtNRIFAddress2").value = "";
                document.all("txtNRIFAddress3").value = "";
                document.all("txtNRIFCity").value = "";
                document.all("txtNRIFState").value = "";
                document.all("txtNRIFCountry").value = "";
                //document.all("lstNRIFPhoneInd").value = "";
                document.all("txtNRIFPhone").value = "";
                //document.all("lstNRIFAltPhoneInd").value = "";
                document.all("txtNRIFAltPhone").value = "";
                document.all("txtNRIFPIN").value = "";
                document.all("txtNRIFFax").value = "";
                document.all("txtNRIFUserTxt1").value = "";
                document.all("txtNRIFUserTxt2").value = "";
                document.all("txtNRIFUserTxt3").value = "";

                document.all("txtNRIFAddress1").readOnly = true;
                document.all("txtNRIFAddress2").readOnly = true;
                document.all("txtNRIFAddress3").readOnly = true;
                document.all("txtNRIFCity").readOnly = true;
                document.all("txtNRIFState").readOnly = true;
                document.all("txtNRIFCountry").readOnly = true;
                //document.all("lstNRIFPhoneInd").disabled = true;
                document.all("txtNRIFPhone").readOnly = true;
                //document.all("lstNRIFAltPhoneInd").disabled = true;
                document.all("txtNRIFAltPhone").readOnly = true;
                document.all("txtNRIFPIN").readOnly = true;
                document.all("txtNRIFFax").readOnly = true;
                document.all("txtNRIFUserTxt1").readOnly = true;
                document.all("txtNRIFUserTxt2").readOnly = true;
                document.all("txtNRIFUserTxt3").readOnly = true;
            }
            /*
            if (selectedAcctHolder == Bank || selectedAcctHolder == FII) {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
                document.all("txtNRICState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
            } else {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
                document.all("txtNRICState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            }*/

            setProdtType();
            setAcctSubType();
            setTaxDeductionStatus();
            setOccupationCode();

            //CDSL DP - 119

           // if(() && document.all("lstAcctSubType").value == 73 || document.all("lstAcctSubType").value == 74 || document.all("lstAcctSubType").value == 75 || document.all("lstAcctSubType").value == 76
            //|| document.all("lstAcctSubType").value == 77 || document.all("lstAcctSubType").value == 81 || document.all("lstAcctSubType").value == 82 || document.all("lstAcctSubType").value == 91 || document.all("lstAcctSubType").value == 156
            //|| document.all("lstAcctSubType").value == 157 || document.all("lstAcctSubType").value == 170 || document.all("lstAcctSubType").value == 176 || document.all("lstAcctSubType").value == 177 || document.all("lstAcctSubType").value == 178)

            if((((document.all("lstAccntType").value == 25) && (document.all("lstAcctSubType").value == 76 || document.all("lstAcctSubType").value == 91 || document.all("lstAcctSubType").value == 156))
                || (document.all("lstAccntType").value == 30 && document.all("lstAcctSubType").value == 157)
                || (document.all("lstAccntType").value == 29 && document.all("lstAcctSubType").value == 77)
                || (document.all("lstAccntType").value == 22)))
            {
                document.all("trPMS1").style.display = "inline";   
                document.all("trPMS2").style.display = "inline";   
                document.all("trPMS3").style.display = "inline";                
            }
            else{
                    document.all("trPMS1").style.display = "none";  
                    document.all("trPMS2").style.display = "none";  
                    document.all("trPMS3").style.display = "none";  
                }
        }

        function lstAcctSubType_onchange() {
            var selectedAcctSubHolder = document.getElementById("lstAcctSubType").value;
            if (selectedAcctSubHolder == "83") {
                document.all("txtNRIFAddress1").readOnly = false;
                document.all("txtNRIFAddress2").readOnly = false;
                document.all("txtNRIFAddress3").readOnly = false;
                document.all("txtNRIFCity").readOnly = false;
                document.all("txtNRIFState").readOnly = false;
                document.all("txtNRIFCountry").readOnly = false;
                //document.all("lstNRIFPhoneInd").disabled = false;
                document.all("txtNRIFPhone").readOnly = false;
                //document.all("lstNRIFAltPhoneInd").disabled = false;
                document.all("txtNRIFAltPhone").readOnly = false;
                document.all("txtNRIFPIN").readOnly = false;
                document.all("txtNRIFFax").readOnly = false;
                document.all("txtNRIFUserTxt1").readOnly = false;
                document.all("txtNRIFUserTxt2").readOnly = false;
                document.all("txtNRIFUserTxt3").readOnly = false;
            }/*
            if (selectedAcctSubHolder == "83" || selectedAcctSubHolder == "22" || selectedAcctSubHolder == "85" || selectedAcctSubHolder == "28" || selectedAcctSubHolder == "98" || selectedAcctSubHolder == "9" || selectedAcctSubHolder == "8" || selectedAcctSubHolder == "34" || selectedAcctSubHolder == "95" || selectedAcctSubHolder == "96" || selectedAcctSubHolder == "97") {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
                document.all("txtNRICState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';

            }
            else {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
                document.all("txtNRICState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';

            }*/

            //CDSL DP - 119
            if((((document.all("lstAccntType").value == 25) && (document.all("lstAcctSubType").value == 76 || document.all("lstAcctSubType").value == 91 || document.all("lstAcctSubType").value == 156))
                || (document.all("lstAccntType").value == 30 && document.all("lstAcctSubType").value == 157)
                || (document.all("lstAccntType").value == 29 && document.all("lstAcctSubType").value == 77)
                || (document.all("lstAccntType").value == 22)))
            {
                document.all("trPMS1").style.display = "inline";   
                document.all("trPMS2").style.display = "inline";   
                document.all("trPMS3").style.display = "inline";                
            }
            else{
                    document.all("trPMS1").style.display = "none";  
                    document.all("trPMS2").style.display = "none";  
                    document.all("trPMS3").style.display = "none";  
                }
        }

        var occupationCode = "";
        var TdsCode = "";

        var sXMLValidTaxDedCombination = "<MAIN>   <ACCT_TYPE CODE= '22' DESC = 'FI' >	<TDS>   	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS><TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '23' DESC = 'FII' >	<TDS>   	 <TAX_DED_STATUS CODE = '7'>FORIEGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CORPORATE' >	<TDS>  <TAX_DED_STATUS CODE='0'>--select--</TAX_DED_STATUS>  	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'MUTUAL FUNDS' >	<TDS>   	 <TAX_DED_STATUS CODE = '8'>MUTUAL FUND</TAX_DED_STATUS>   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'TRUSTS' >	<TDS>   <TAX_DED_STATUS CODE='0'>--select--</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '11'>TRUST</TAX_DED_STATUS>	   	</TDS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '30' DESC= 'BANK'><TDS><TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>   	 <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>      </TDS>     </ACCT_TYPE>  <ACCT_TYPE CODE= '31' DESC = 'CLEARING HOUSE'>	<TDS>	  <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS> <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   	</TDS>    	    </ACCT_TYPE> 	      <ACCT_TYPE CODE= '32' DESC = 'OTHER DP ACCOUNT'>	<TDS>	  <TAX_DED_STATUS CODE = '5'>DOMESTIC COMPANIES</TAX_DED_STATUS>   	  <TAX_DED_STATUS CODE = '6'>OVERSEAS CORPORATE BODIES</TAX_DED_STATUS>	  <TAX_DED_STATUS CODE = '7'>FOREIGN COMPANIES</TAX_DED_STATUS>	  <TAX_DED_STATUS CODE = '9'>DOUBLE TAXATION TREATY</TAX_DED_STATUS></TDS></ACCT_TYPE> </MAIN>";


        // Added on 07-11	
        function setTaxDeductionStatus() {
            var lstElement = document.getElementById("lstAccntType")
            var selectedItem = lstElement.value;
            //alert(selectedItem);
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstHldrTaxDedStat").options.length - 1;
            // remove all items 		
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstHldrTaxDedStat").remove(i);
            if (!objTypesXMLDOM.loadXML(sXMLValidTaxDedCombination)) {
                alert("1:");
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

        var sXMLOccupationCode = "<MAIN><ACCT_TYPE CODE= '22' DESC = 'FI' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '23' DESC = 'FII' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '25' DESC = 'CORPORATE' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '28' DESC = 'MUTUAL FUNDS' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE>   <ACCT_TYPE CODE= '29' DESC = 'TRUSTS' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE>   </OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '31' DESC = 'CLEARING HOUSE'><OCCUPATION> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE>  </OCCUPATION> </ACCT_TYPE>   <ACCT_TYPE CODE= '32' DESC = 'OTHER DP ACCOUNT'><OCCUPATION><OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE></OCCUPATION> </ACCT_TYPE> <ACCT_TYPE CODE= '30' DESC = 'BANK'> <OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE> </OCCUPATION> </ACCT_TYPE> </MAIN> ";
        function setOccupationCode() {
            var lstElement = document.getElementById("lstAccntType");
            var selectedItem = lstElement.value;
            //alert(selectedItem);

            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstHldrOccupation").options.length - 1;
            // remove all items 		
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstHldrOccupation").remove(i);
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
        var sXMLValidProductCode = "<MAIN> <beneficiary_type_master><ACCT_TYPE_CODE>22</ACCT_TYPE_CODE><ACCT_TYPE_DESC>FI</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>4</PRODUCT_CODE>  <ACCT_TYPE_CODE>22</ACCT_TYPE_CODE>  <PRODUCT_DESC>INDIAN FINANCIAL INSTITUTION</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>23</ACCT_TYPE_CODE><ACCT_TYPE_DESC>FII</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>5</PRODUCT_CODE>  <ACCT_TYPE_CODE>23</ACCT_TYPE_CODE>  <PRODUCT_DESC>FOREIGN INSTITUTIONAL INVESTOR</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>25</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Corporate</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>2</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>37</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE-MARGIN TRADING A/C (MANTRA)</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>40</PRODUCT_CODE>  <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE>  <PRODUCT_DESC>CORPORATE-COMMODITY</PRODUCT_DESC> </Product_master> <Product_master> <PRODUCT_CODE>54</PRODUCT_CODE> <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE> <PRODUCT_DESC>Corporate Foreign</PRODUCT_DESC> </Product_master>  <Product_master> <PRODUCT_CODE>56</PRODUCT_CODE> <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE> <PRODUCT_DESC>Foreign Corporate QFI (MF)</PRODUCT_DESC> </Product_master>  <Product_master> <PRODUCT_CODE>60</PRODUCT_CODE> <ACCT_TYPE_CODE>25</ACCT_TYPE_CODE> <PRODUCT_DESC>Foreign Portfolio Investor-Corporate</PRODUCT_DESC> </Product_master></beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>28</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Mutual Funds</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>6</PRODUCT_CODE>  <ACCT_TYPE_CODE>28</ACCT_TYPE_CODE>  <PRODUCT_DESC>MUTUAL FUNDS</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>29</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Trusts</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>24</PRODUCT_CODE>  <ACCT_TYPE_CODE>29</ACCT_TYPE_CODE>  <PRODUCT_DESC>TRUST</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>30</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Bank</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>7</PRODUCT_CODE>  <ACCT_TYPE_CODE>30</ACCT_TYPE_CODE>  <PRODUCT_DESC>BANK</PRODUCT_DESC></Product_master><Product_master>  <PRODUCT_CODE>41</PRODUCT_CODE>  <ACCT_TYPE_CODE>30</ACCT_TYPE_CODE>  <PRODUCT_DESC>BANK-COMMODITY</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>31</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Clearing House</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>20</PRODUCT_CODE>  <ACCT_TYPE_CODE>31</ACCT_TYPE_CODE>  <PRODUCT_DESC>CH/CC HOUSE ACCOUNT</PRODUCT_DESC></Product_master> </beneficiary_type_master> <beneficiary_type_master><ACCT_TYPE_CODE>32</ACCT_TYPE_CODE><ACCT_TYPE_DESC>Other Depository Account</ACCT_TYPE_DESC><ACCT_CATEGORY>01</ACCT_CATEGORY><Product_master>  <PRODUCT_CODE>0</PRODUCT_CODE>  <ACCT_TYPE_CODE>32</ACCT_TYPE_CODE>  <PRODUCT_DESC>OTHERS</PRODUCT_DESC></Product_master> </beneficiary_type_master> </MAIN>"
        function setProdtType() {
            var lstElement = document.getElementById("lstAccntType")
            var selectedItem = lstElement.value;
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("lstProduct").options.length - 1;
            // remove all items 		
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("lstProduct").remove(i);
            //if(!objTypesXMLDOM.loadXML(XMLProductsDetails.xml ))

            if (!objTypesXMLDOM.loadXML(sXMLValidProductCode)) {
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/Product_master");
                var listsize = document.getElementById("lstProduct").options.length - 1
                for (var i = 0; i < nodes.length; i++) {
                    if (nodes.item(i).childNodes.item(1).text == selectedItem) {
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


        }
        function chkCorrAddress_onclick() {
            if (document.all("chkCorrAddress").checked) {
                var selectedAcctSubHolder = document.getElementById("lstAcctSubType").value;
                var selectedProduct = document.getElementById("lstProduct").value;
                var AcctType = document.getElementById("lstAccntType").value;

                document.getElementById("txtCAddress1").value = document.getElementById("txtHldrAddress1").value;
                document.getElementById("txtCStreet").value = document.getElementById("txtHldrAddress2").value;
                document.getElementById("txtCAddress2").value = document.getElementById("txtHldrAddress3").value;
                document.getElementById("txtCAddress3").value = document.getElementById("txtHldrCity").value;
                document.getElementById("hdnCCitySeqNo").value = document.getElementById("hdnHldrCitySeqNo").value;
                document.getElementById("hdnCStateIsoCode").value = document.getElementById("hdnHldrStateIsoCode").value;

                document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value;
                document.getElementById("txtCCountry").value = document.getElementById("txtHldrCountry").value;
                //document.getElementById("lstCPhoneInd").value = document.getElementById("lstHldrPriPhoneInd").value;
                //document.getElementById("lstCSecPhoneInd").value = document.getElementById("lstHldrSecPhoneInd").value;

                document.getElementById("txtCE_mail").value = document.getElementById("txtHldrEmail").value;
                document.getElementById("txtCFAX").value = document.getElementById("txtHldrFAX").value;
                document.getElementById("txtCPhone").value = document.getElementById("txtHldrPriPhone").value;
                document.getElementById("txtCAltPhone").value = document.getElementById("txtHldrSecPhone").value;
                document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value;

                if (selectedAcctSubHolder == "83" || selectedAcctSubHolder == "22" || selectedAcctSubHolder == "85" || selectedAcctSubHolder == "28" || selectedAcctSubHolder == "98" || selectedAcctSubHolder == "9" || selectedAcctSubHolder == "8" || selectedAcctSubHolder == "34" || selectedAcctSubHolder == "95" || selectedAcctSubHolder == "96" || selectedAcctSubHolder == "97" || selectedProduct == "5" || selectedProduct == "54" || selectedProduct == "56" || selectedProduct == "60" || AcctType == "23") {
                    document.getElementById("txtNRICState").value = document.getElementById("txtState").value;
                }
                else {
                    document.getElementById("ddlNRILState").value = document.getElementById("ddlState").value;
                }


            }

            else {
                // do notthing 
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
                        optBoth_onclick();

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

        function setFocusOnControl(name) {
            if (name.style.visibility == "")
                return;
            if (name != "undefined") {
                if ((name.style.visibility != "hidden") && (name.style.display != "none") && (!name.disabled) && (name))
                    name.focus();
            }
        }

        function cmdCopyDetails_onclick(mType) {
            var oArg = new Object();
            oArg.operation = "COPY_DETAILS_CORP";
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
                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/ACCT_TYPE") != null) {
                        document.getElementById("lstAccntType").value
                            = node.getElementsByTagName("ACCT_TYPE").item(0).text;

                        lstAccntType_onchange();
                    }

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/ACCT_SUBTYPE") != null)
                        document.getElementById("lstAcctSubType").value
                            = node.getElementsByTagName("ACCT_SUBTYPE").item(0).text;

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/PRODUCT_CODE") != null)
                        document.getElementById("lstProduct").value
                            = node.getElementsByTagName("PRODUCT_CODE").item(0).text;

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/BILL_SCHEME") != null)
                        document.getElementById("lstGeograph").value
                            = node.getElementsByTagName("BILL_SCHEME").item(0).text;


                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/BILL_SCHEME") != null)
                        document.getElementById("txtBillScheme").value
                            = node.getElementsByTagName("BILL_SCHEME").item(0).text;

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/FAX_INDEMNITY") != null)
                        if (node.getElementsByTagName("FAX_INDEMNITY").item(0).text == 'True')
                            document.getElementById("chkFaxIndemnity").checked = true;
                        else
                            document.getElementById("chkFaxIndemnity").checked = false;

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
                    if (node.getElementsByTagName("DOB").item(0).text != "") {
                        document.getElementById("txtHldrDOB").value =
                            node.getElementsByTagName("DOB").item(0).text
                    }
                    else {
                        document.getElementById("txtHldrDOB").value = "dd/mm/yyyy";

                    }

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
                    //PHONE_IND
                    document.getElementById("txtHldrPriPhone").value =
                        node.getElementsByTagName("PHONE").item(0).text
                    if (node.getElementsByTagName("RBI_APP_DATE").item(0).text != "") {
                        document.getElementById("txtHldrRBIAppDate").value =
                            node.getElementsByTagName("RBI_APP_DATE").item(0).text
                    }
                    else {
                        document.getElementById("txtHldrRBIAppDate").value = "dd/mm/yyyy";
                    }

                    document.getElementById("txtHldrRBIRefNo").value =
                        node.getElementsByTagName("RBI_REF_NO").item(0).text
                    //ALT_PHONE_IND
                    document.getElementById("txtHldrSecPhone").value =
                        node.getElementsByTagName("ALT_PHONE").item(0).text
                    document.getElementById("ddlState").value =
                        node.getElementsByTagName("STATE").item(0).text
                    document.getElementById("txtHldrSuffx").value =
                        node.getElementsByTagName("SUFFIX").item(0).text
                    document.getElementById("txtHldrTitle").value =
                        node.getElementsByTagName("TITLE").item(0).text

                    ///if (node.getElementsByTagName("MINOR").item(0).text== "True")						
                    ///	document.getElementById("chkNomineeIsMinor").checked = "true" ;					
                    ///else 		
                    ///	document.getElementById("chkNomineeIsMinor").checked = "false" ;				

                    ///if (node.getElementsByTagName("RELATIONSHIP").item(0).text!="")
                    ///	document.getElementById("lstNomineeRelation").value 
                    ///	= node.getElementsByTagName("RELATIONSHIP").item(0).text ;		 
                }


                // NOMINEE  DETAILS  		
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");
                if (node != null)
                { }
                // GUARDIAN DETAILS 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/GUARDIAN");
                if (node != null)
                { }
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
                    if (node.getElementsByTagName("ECS").item(0).text == "True")
                        document.getElementById("chkDivBankECS").checked = true;
                    else
                        document.getElementById("chkDivBankECS").checked = false;
                    document.getElementById("txtDivBankAccntNo").value = node.getElementsByTagName("ACCT_NUMBER").item(0).text;
                    document.getElementById("lstDivBankAcctType").value = node.getElementsByTagName("ACCT_TYPE").item(0).text;
                    document.getElementById("lstDivBankCurrency").value = node.getElementsByTagName("CURRENCY").item(0).text;
                    document.getElementById("txtDivBankName").value = node.getElementsByTagName("NAME").item(0).text;
                    document.getElementById("txtDivBankCode").value = node.getElementsByTagName("BANK_CODE").item(0).text;
                }
                //CORRESPONDANCE 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/CORR_ADDRESS");
                if (node != null) {
                    document.getElementById("txtCAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtCAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtCAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("ddlNRILState").value = node.getElementsByTagName("ADDRESS4").item(0).text
                    document.getElementById("txtCCntPerson").value = node.getElementsByTagName("CONTACT_PERSON").item(0).text
                    document.getElementById("txtCE_mail").value = node.getElementsByTagName("EMAIL").item(0).text
                    document.getElementById("txtCFAX").value = node.getElementsByTagName("FAX").item(0).text
                    document.getElementById("txtCPhone").value = node.getElementsByTagName("PHONE").item(0).text
                    document.getElementById("txtCPIN").value = node.getElementsByTagName("PIN").item(0).text
                }
                //LOCAL ADDRESS
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/LOCAL_ADDRESS");
                if (node != null) {
                    document.getElementById("txtNRILPhone").value = node.getElementsByTagName("PHONE").item(0).text
                    document.getElementById("lstNRILPhnInd").value = node.getElementsByTagName("PHONE_IND").item(0).text
                    document.getElementById("txtNRILAltPhone").value = node.getElementsByTagName("ALT_PHONE").item(0).text
                    document.getElementById("lstNRILAltPhnInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
                    document.getElementById("txtNRILAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtNRILAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtNRILAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtNRILCity").value = node.getElementsByTagName("CITY").item(0).text
                    document.getElementById("txtNRILCountry").value = node.getElementsByTagName("COUNTRY").item(0).text
                    document.getElementById("txtNRILFax").value = node.getElementsByTagName("FAX").item(0).text
                    document.getElementById("txtNRILPin").value = node.getElementsByTagName("PIN").item(0).text
                    document.getElementById("txtNRILState").value = node.getElementsByTagName("STATE").item(0).text
                    document.getElementById("txtNRILUsrTxt1").value = node.getElementsByTagName("UT1").item(0).text
                    document.getElementById("txtNRILUsrTxt2").value = node.getElementsByTagName("UT2").item(0).text
                    document.getElementById("txtNRILUsrTxt3").value = node.getElementsByTagName("UT3").item(0).text
                }

                //FOREIGN ADDRESS
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/FOREIGN_ADDRESS");
                if (node != null) {
                    document.getElementById("txtNRIFPhone").value = node.getElementsByTagName("PHONE").item(0).text
                    document.getElementById("lstNRIFPhoneInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
                    document.getElementById("txtNRIFAltPhone").value = node.getElementsByTagName("ALT_PHONE").item(0).text
                    document.getElementById("lstNRIFAltPhoneInd").value = node.getElementsByTagName("ALT_PHONE_IND").item(0).text
                    document.getElementById("txtNRIFAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtNRIFAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtNRIFAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtNRIFCity").value = node.getElementsByTagName("CITY").item(0).text
                    document.getElementById("txtNRIFCountry").value = node.getElementsByTagName("COUNTRY").item(0).text
                    document.getElementById("txtNRIFFax").value = node.getElementsByTagName("FAX").item(0).text
                    document.getElementById("txtNRIFPIN").value = node.getElementsByTagName("PIN").item(0).text
                    document.getElementById("txtNRIFState").value = node.getElementsByTagName("STATE").item(0).text
                    document.getElementById("txtNRIFUserTxt1").value = node.getElementsByTagName("UT1").item(0).text
                    document.getElementById("txtNRIFUserTxt2").value = node.getElementsByTagName("UT2").item(0).text
                    document.getElementById("txtNRIFUserTxt3").value = node.getElementsByTagName("UT3").item(0).text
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

        function hdnBranch_onChange() {
            document.all("txtBranch").value = "";
        }
        function chkSmsFlag() {
            priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
            //altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
            priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
            altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
            document.getElementById("hdnPriPhone").value = priPhone;
            //document.getElementById("hdnAltPhonetxtHldrAddPhone").value = altPhone;
            if (priPhone != "M") {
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
              /*  else if (altPhone == "M") {
                    if (altPhoneValue.length != 10) {
                        alert("To Select SMS Flag, Mobile No must be 10 digits");
                        document.all("chkSMSFlag").checked = false;
                    }
                }*/
            }
            /*if(document.getElementById("txtTotalNoOfImages").value == 0 || document.getElementById("txtTotalNoOfImages").value=="")
            {
                alert("SMS Flag is not allowed if signatures are not attached.Please attach signatures to select SMS Flag.");
                document.all("chkSMSFlag").checked = false;
            }*/

        }
        function priPhoneOnChange() {

            if (document.all("chkSMSFlag").checked) {
                var confirmed = window.confirm("SMS Flag will be UnChecked, if you change the selected Phone Number");
                if (confirmed) {
                    document.all("chkSMSFlag").checked = false;
                }
                else {
                    //document.all("lstHldrPriPhoneInd").value = document.getElementById("hdnPriPhone").value.trim();
                    //document.all("lstHldrSecPhoneInd").value = document.getElementById("hdnAltPhone").value.trim();
                    //priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
                    //altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();

                    if (priPhone == "" && altPhone == "") {
                        alert("To Select SMS Flag, Select one of the primary or alternate Phone.");
                        document.all("chkSMSFlag").checked = false;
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
        function GetKRAStatus(sourcectrlname, targetctrlname) {
            if (document.all(sourcectrlname).value != "") {
                var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');
                //if (KeyValue.toUpperCase() == "TRUE")
                    if (KeyValue == "TRUE" || KeyValue == "true")
                    GET_DECRIPTION_FOR_CODE('', 'GETKYCSTATUS', document.all(sourcectrlname).value, targetctrlname + ',null,null');
            }
        }

        function PIN_onBlur(Holder_ID) {
            switch (Holder_ID) {
                case "FH"://1st holder
                    if (document.getElementById("txtHldrPIN").value.length == 6) {
                        document.getElementById("txtHldrCity").value = "";
                        document.getElementById("txtState").value = "";
                        document.getElementById("hdnHldrCitySeqNo").value = "";
                        document.getElementById("hdnHldrStateIsoCode").value = "";
                        document.getElementById("hdnHldrCity").value = "";

                        if (document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA")
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtHldrPIN").value, 'hdnHldrCity,ddlState,hdnHldrCitySeqNo,hdnHldrStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnHldrCity").value, document.getElementById("btnCityHlist"), document.getElementById("txtHldrCity"));
                        }
                        else
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtHldrPIN").value, 'hdnHldrCity,txtState,hdnHldrCitySeqNo,hdnHldrStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnHldrCity").value, document.getElementById("btnCityHlist"), document.getElementById("txtHldrCity"));
                        }
                    }
                    else {
                        document.getElementById("txtHldrCity").value = "";
                        document.getElementById("txtState").value = "";
                        document.getElementById("hdnHldrCitySeqNo").value = "";
                        document.getElementById("hdnHldrStateIsoCode").value = "";
                        document.getElementById("hdnHldrCity").value = "";
                        //return;
                    }
                    break;
                case "FHCADD":   // Correspondence address
                    if (document.getElementById("txtCPIN").value.length == 6)
                    {
                        document.getElementById("txtCAddress3").value = "";
                        document.getElementById("txtNRICState").value = "";
                        document.getElementById("hdnCCitySeqNo").value = "";
                        document.getElementById("hdnCStateIsoCode").value = "";
                        document.getElementById("hdnCAddress3").value = "";

                        if (document.getElementById("txtCCountry").value.toUpperCase() == "INDIA")
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtCPIN").value, 'hdnCAddress3,ddlNRILState,hdnCCitySeqNo,hdnCStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnCAddress3").value, document.getElementById("btnCAddress3Hlist"), document.getElementById("txtCAddress3"));
                        } else
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtCPIN").value, 'hdnCAddress3,txtNRICState,hdnCCitySeqNo,hdnCStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnCAddress3").value, document.getElementById("btnCAddress3Hlist"), document.getElementById("txtCAddress3"));
                        }
                    } else {
                        document.getElementById("txtCAddress3").value = "";
                        document.getElementById("txtNRICState").value = "";
                        document.getElementById("hdnCCitySeqNo").value = "";
                        document.getElementById("hdnCStateIsoCode").value = "";
                        document.getElementById("hdnCAddress3").value = "";
                        //return;
                    }
                    break;

                case "FHRADD":   // Registered address

                    document.getElementById("txtRegCity").value = "";
                    document.getElementById("txtRegState").value = "";
                    document.getElementById("hdnRegCitySeqNo").value = "";
                    document.getElementById("hdnRegStateIsoCode").value = "";
                    document.getElementById("hdnRegCity").value = "";

                  
                    if (document.getElementById("txtRegPIN").value.length == 6) {
                        if (document.getElementById("txtRegCountry").value.toUpperCase() == "INDIA")
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtRegPIN").value, 'hdnRegCity,txtRegState,hdnRegCitySeqNo,hdnRegStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnRegCity").value, document.getElementById("btnRegCityHlist"), document.getElementById("txtRegCity"));
                        }
                        else
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtRegPIN").value, 'hdnRegCity,txtRegState,hdnRegCitySeqNo,hdnRegStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnRegCity").value, document.getElementById("btnRegCityHlist"), document.getElementById("txtRegCity"));
                        }
                    } else {
                        document.getElementById("txtRegCity").value = "";
                        document.getElementById("txtRegState").value = "";
                        document.getElementById("hdnRegCitySeqNo").value = "";
                        document.getElementById("hdnRegStateIsoCode").value = "";
                        document.getElementById("hdnRegCity").value = "";
                        //return;
                    }
                    break;

                case "FHLADD":  // Local address
                 
                    if (document.getElementById("txtNRILPin").value.length == 6)
                    {

                        document.getElementById("txtNRILCity").value = "";
                        document.getElementById("txtNRILState").value = "";
                        document.getElementById("hdnLCitySeqNo").value = "";
                        document.getElementById("hdnLStateIsoCode").value = "";
                        document.getElementById("hdnNRILCity").value = "";

                        if (document.getElementById("txtNRILCountry").value.toUpperCase() == "INDIA")
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtCPIN").value, 'hdnCAddress3,ddlNRILState,hdnCCitySeqNo,hdnCStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnCAddress3").value, document.getElementById("btnCAddress3Hlist"), document.getElementById("txtCAddress3"));

                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtNRILPin").value, 'txtNRILCity,txtNRILState,hdnLCitySeqNo,hdnLStateIsoCode');
                        }
                        else
                        {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtNRILPin").value, 'dllNRILCity,txtNRILState,hdnLCitySeqNo,hdnLStateIsoCode');  
                            FillCitiDropdownForPin(document.getElementById("hdnRegCity").value, document.getElementById("btnRegCityHlist"), document.getElementById("txtRegCity"));
                        }

                    } else {
                        document.getElementById("txtNRILCity").value = "";
                        document.getElementById("txtNRILState").value = "";
                        document.getElementById("hdnLCitySeqNo").value = "";
                        document.getElementById("hdnLStateIsoCode").value = "";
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
                }
            } else {
                alert("Please enter Pincode");
            }
        }
    </script>
</head>
<body class="body" leftmargin="0" topmargin="0" onload="body_onload();">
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
                    <td align="center"><span id="lblTitle">Corporate Account</span></td>
                </tr>
            </table>
            <table class="clsTabSelected" id="idTabs" style="display: inline; color: #ffffff" cellspacing="0"
                cellpadding="0" width="95%" border="0">
                <tr class="pageTitle" align="center">
                </tr>
                <tr valign="middle">
                    <td class="clsTab" id="tabs" onclick="fnTabClick('0');setFocusOnControl(hdnBranch)">General&nbsp; 
							<!--<A class="clsTabLink" onclick="this.blur(); return fnTabClick('0');" href="javscript:void();"><FONT face="Verdana">&nbsp;</FONT></A>-->
                        <input style="width: 0px; height: 0px" accesskey="1" onclick="this.blur(); fnTabClick('0'); setFocusOnControl(cmdBranchSearch);"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('1');setFocusOnControl(txtSecHldrTitle)">&nbsp;Holder 
							Details <font face="Verdana"></font>
                        <input style="width: 0px; height: 0px" accesskey="2" onclick="this.blur(); fnTabClick('1'); setFocusOnControl(txtSecHldrTitle)"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('2')">&nbsp;Addresses<a class="clsTabLink" onclick="this.blur(); fnTabClick('2');" href="javscript:void();"><font face="Verdana">&nbsp;</font></a>
                        <font face="Verdana"></font>
                        <input style="width: 0px; height: 0px" accesskey="3" onclick="this.blur(); return fnTabClick('2')"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" style="width: 103px" onclick="fnTabClick('3');setFocusOnControl(cmdBankSearch)">Financial&nbsp;
							<font face="Verdana"></font>
                        <input style="width: 0px; height: 0px" accesskey="4" onclick="this.blur(); fnTabClick('3'); setFocusOnControl(cmdBankSearch)"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('4');setFocusOnControl(optPOAGPA)">&nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Signatories</nobr></font>
                        <input style="width: 0px; height: 0px" accesskey="5" onclick="this.blur(); fnTabClick('4');"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('5');">&nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Signature</nobr></font>
                        <input style="width: 0px; height: 0px" accesskey="6" onclick="this.blur(); return fnTabClick('5')"
                            type="button">
                    </td>
                    <td class="clsTab" id="tabs" onclick="fnTabClick('6');setFocusOnControl(cmdBillScheme)"
                        width="25%"><font face="Verdana">Other&nbsp;Details</font>&nbsp;<a class="clsTabLink" onclick="this.blur();fnTabClick('5');" href="javscript:void();"><font face="Verdana">&nbsp;</font></a>
                        <input style="width: 0px; height: 0px" accesskey="7" onclick="this.blur(); fnTabClick('6'); setFocusOnControl(cmdBillScheme)"
                            type="button">
                    </td>
                    <td class="clsTab" width="0%">&nbsp;
                    </td>
                </tr>
                <tr>
                    <td class="clsTab" width="15%"></td>
                    <td class="clsTab" width="25%">
                        <input id="hdnCommand" style="width: 56px; height: 16px" type="hidden" size="4" name="hdnCommand"
                            runat="server">&nbsp;<input id="hdbBoStatus" style="width: 48px; height: 16px" type="hidden" size="2" name="hdnCommand"
                                runat="server"></td>
                    <td class="clsTab" width="15%">
                        <input id="hdnSelectedItem" style="width: 40px; height: 19px" type="hidden" size="1" name="hdnSelectedItem"
                            runat="server"></td>
                    <td class="clsTab" style="width: 103px" width="105">
                        <input id="hdnPreviousTimeStamp" style="width: 36px; height: 19px" type="hidden" size="1"
                            name="hdnPreviousTimeStamp" runat="server"></td>
                    <td class="clsTab" width="15%">
                        <input id="hdnClientId" style="width: 36px; height: 19px" type="hidden" size="1" name="hdnClientId"
                            runat="server"></td>
                    <td class="clsTab" width="15%">
                        <input id="ExportType" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                            value="PDF" name="ExportType" runat="server"><input id="RptXml" style="width: 32px; height: 19px" type="hidden" size="1" name="RptXml"
                                runat="server"></td>
                    <td class="clsTab" width="20%"></td>
                    <td class="clsTab"></td>
                </tr>
            </table>
            <table id="tabContent" style="width: 916px; height: 381px" tabindex="2" width="684" border="0">
                <tr>
                    <td style="height: 38px" width="15%"></td>
                    <td style="height: 38px" width="35%" colspan="2">
                        <input id="chkGetChargeBankDetails" tabindex="1" type="checkbox" checked name="chkGetChargeBankDetails"
                            runat="server">&nbsp;Get Charge Bank details
                        <input id="hdnAcctType" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnAcctType"
                            runat="server"><input id="hdnAcctSubType" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnAcctSubType"
                                runat="server"><input id="hdnProductCode" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnProductCode"
                                    runat="server"><input id="hdnOccupationCode" style="width: 16px; height: 19px" type="hidden" size="1"
                                        name="hdnOccupationCode" runat="server">
                        <input id="hdnStatusCode" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                            name="hdnStatusCode" runat="server"><input id="hdnMappedPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                name="hdnMappedPOAId" runat="server">
                    </td>
                    <td style="width: 140px; height: 38px" width="140">
                        <input class="InputButton" id="cmdViewreport" style="width: 110px; height: 20px" onclick="return cmdView_Onclick();"
                            tabindex="22" type="submit" value="Modified Details" name="cmdViewreport" runat="server"></td>
                    <td style="width: 130px; height: 38px" width="130">
                        <input class="inputButton" id="cmdCopyDetails" style="width: 128px; height: 20px" onclick="cmdCopyDetails_onclick()"
                            tabindex="0" type="button" value="Copy Details(CDAS)" name="cmdCopyDetails" runat="server">&nbsp;</td>
                    <td style="width: 341px; height: 38px" width="341">
                        <input class="inputButton" id="Button1" style="width: 120px; height: 20px" accesskey="G"
                            onclick="cmdCopyDetails_onclick('BO')" tabindex="7" type="button" value="Copy Details(BO)" name="cmdCopyDetails" runat="server"></td>
                </tr>
                <tr>
                    <td width="15%">Branch</td>
                    <td style="width: 373px" width="373" colspan="3">
                        <input class="inputText" id="hdnBranch" style="width: 48px; height: 20px" tabindex="-1"
                            maxlength="6" size="2" value="000000" name="hdnDPMBranch" runat="server" readonly>&nbsp;<input class="inputtext" id="txtBranch" style="width: 158px; height: 20px" tabindex="-1"
                                readonly size="21" name="txtBranch" runat="server" value="HEAD OFFICE">&nbsp;<font color="red">
                                    <input class="InputButton" id="cmdBranchSearch" style="width: 20px; height: 20px" onclick="cmdBranchSearch_onclick()"
                                        tabindex="1" type="button" value="..." name="cmdBranchSearch" runat="server">&nbsp;<font color="red">*</font></font>
                    </td>
                    <td style="width: 130px" width="130">Appl No.</td>
                    <td style="width: 341px" width="341">
                        <input class="InputText" id="txtApplicationNumber" title="-1" style="width: 99px; height: 20px"
                            tabindex="2" maxlength="20" size="11" name="txtApplicationNumber" runat="server"></td>
                </tr>
                <tr>
                    <td>Title &amp; Name</td>
                    <td style="width: 373px" colspan="3">
                        <input class="InputText" id="txtHldrTitle" style="width: 41px; height: 20px" tabindex="1"
                            maxlength="10" size="1" name="txtHldrTitle" runat="server">&nbsp;
                        <input class="InputText" id="txtHldrName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="1" maxlength="99" size="38" name="txtHldrName" runat="server">&nbsp;<font color="red">*</font></td>
                    <td style="width: 130px">Acct Type</td>
                    <td style="width: 341px">
                        <select id="lstAccntType" title="-1" style="width: 168px" tabindex="2" onchange="lstAccntType_onchange()"
                            name="lstAccntType" runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td>Middle Name</td>
                    <td style="width: 373px" colspan="3">
                        <input class="InputText" id="txtHldrMiddleName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="1" maxlength="20" size="38" name="txtMiddleName" runat="server">&nbsp;</td>
                    <td style="width: 130px">Product</td>
                    <td style="width: 341px">
                        <select id="lstProduct" title="-1" style="width: 282px" tabindex="2" onchange="Onclick_products();"
                            name="Select3" runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td>Search/Last&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Name &amp; Suffix</td>
                    <td style="width: 373px" colspan="3">
                        <input class="InputText" id="txtHldrLastName" onblur="NameTxtOnChange(this);" style="width: 234px; height: 20px"
                            tabindex="1" maxlength="20" size="33" name="txtLastName" runat="server"><font color="red">*</font>
                        <input class="InputText" id="txtHldrSuffx" style="width: 69px; height: 20px" tabindex="1"
                            maxlength="10" size="6" name="Text6" runat="server"></td>
                    <td style="width: 130px">Acct Sub Type</td>
                    <td style="width: 341px">
                        <select id="lstAcctSubType" title="-1" style="width: 280px" tabindex="2" name="lstAcctSubType"
                            onchange="lstAcctSubType_onchange()" runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td style="height: 29px">Father/Hus Name</td>
                    <td style="width: 373px; height: 29px" colspan="3">
                        <input class="InputText" id="txtHldrFthrHsbName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="1" maxlength="50" size="38" name="txtFthrHsbName" runat="server"></td>
                    <td style="width: 130px; height: 29px">Occupation</td>
                    <td style="width: 341px; height: 29px">
                        <select id="lstHldrOccupation" title="-1" style="width: 168px" tabindex="2" name="lstOccupation"
                            runat="server">
                            <option value="" selected></option>
                        </select>&nbsp;
							<asp:Label ID="lblOccupation" runat="server" Visible="False" EnableViewState="False" ForeColor="Red">*</asp:Label></td>
                </tr>
                <tr>
                    <td>Receipt Date</td>
                    <td colspan="3">
                        <input class="InputText" id="txtReceiptDate" style="width: 99px; height: 19px" tabindex="1"
                            maxlength="10" size="8" name="txtReceiptDate" runat="server" value="dd/mm/yyyy">
                        &nbsp;<font color="red">*</font>&nbsp;</td>
                    <td>Custodian/PMS Email Id</td>
                    <td>
                        <input class="InputText" id="txtCustodianEmailId" style="width: 160px; height: 19px" tabindex="2"
                            maxlength="50" size="25" name="txtCustodianEmailId" runat="server"></td>
                </tr>
                <tr>
                    <td></td>
                    <td style="width: 373px" colspan="3"><strong>Correspondence&nbsp; Address</strong></td>
                    <td style="width: 130px">Nature Of Business&nbsp;</td>
                    <td style="width: 341px">
                        <input class="InputText" id="txtNatureOfBusiness" style="width: 224px; height: 20px" tabindex="2"
                            maxlength="100" size="32" name="txtNatureOfBusiness" runat="server">&nbsp;<font color="red">*</font>
                        <button class="InputButton" id="cmdBusinessNatureHelp" style="width: 20px; height: 20px"
                            onclick="cmdBusinessNatureHelp_Onclick();" tabindex="2" name="cmd" runat="server" value="...">
                            ...</button></td>
                </tr>
                <tr>
                    <td>Building</td>
                    <td style="width: 373px" colspan="3">
                        <input class="InputText" id="txtHldrAddress1" style="width: 262px; height: 20px" tabindex="1"
                            maxlength="55" size="38" name="txtAddress1" runat="server">&nbsp;<font color="red">*</font></td>
                    <td style="width: 130px">Ann Income</td>
                    <td style="width: 341px">
                        <select id="lstHldrAnnualIncome" title="-1" style="width: 168px" tabindex="2" name="lstAnnualIncome"
                            runat="server">
                        </select><font color="red">*</font></td>
                </tr>
                <tr>
                    <td style="height: 23px">Street</td>
                    <td style="width: 373px; height: 23px" colspan="3">
                        <input class="InputText" id="txtHldrAddress2" style="width: 262px; height: 20px" tabindex="1"
                            maxlength="55" size="38" name="txtAddress2" runat="server"></td>
                    <td>
                        <label id="lblNationality">Nationality</label></td>
                    <td style="width: 341px; height: 23px">
                        <select id="lstHldrNationality" title="-1" style="width: 168px" tabindex="2" name="lstNationality"
                            runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td>Area/Locality</td>
                    <td style="width: 373px" colspan="3">
                        <input class="InputText" id="txtHldrAddress3" style="width: 262px; height: 20px" tabindex="1"
                            maxlength="55" size="38" name="txtAddress3" runat="server"></td>
                    <td style="width: 130px">Geograph</td>
                    <td style="width: 341px">
                        <select id="lstGeograph" title="-1" style="width: 168px" tabindex="2" name="lstGeograph"
                            runat="server">
                        </select></td>
                </tr>
                <tr>
                    <td>Country</td>
                    <td style="width: 140px">
                        <input class="InputText" id="txtHldrCountry" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="25" size="11" name="txtCountry" value="India" runat="server">&nbsp;<font color="red">*</font>
                        <!-- Added by chandni -->
                        <input class="InputButton" id="btnCountryHlist" style="width: 20px; height: 20px" onclick="btnCountryHlist_onclick()"
                            tabindex="13" type="button" value="..." name="btnCountryHlist" runat="server">
                        <!-- End -->
                    </td>
                    <td>Pin Code&nbsp;</td>
                    <td style="width: 140px">
                        <input class="InputText" id="txtHldrPIN" onblur="PIN_onBlur('FH')" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="6" size="11" name="txtPIN" runat="server">&nbsp;<font color="red">*</font>&nbsp;</td>
                    <td style="width: 130px">Inception date(DOI)</td>
                    <td style="width: 341px">
                        <input class="InputText" id="txtHldrDOB" style="width: 85px; height: 20px" tabindex="2"
                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtDOB" runat="server">&nbsp;<font color="red">*</font></td>
                </tr>
                <tr>
                    <td>State</td>
                    <td style="width: 120px">
                        <div id="dvddlState" style="display: none">
                            <asp:DropDownList ID="ddlState" runat="server"></asp:DropDownList>
                        </div>
                        <input class="InputText" id="txtState" runat="server" type="text" style="width: 99px; height: 20px; display: none" />
                        <font color="red">*</font> &nbsp;</td>
                    <td>City</td>
                    <td style="width: 150px">
                        <input class="InputText" id="txtHldrCity" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="25" size="11" name="txtCity" runat="server">
                        <input class="InputButton" id="btnCityHlist" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtHldrPIN,txtHldrCity,hdnHldrCitySeqNo')"
                                tabindex="5" type="button" value="..." name="btnCityHlist" runat="server">&nbsp;<font color="red">*</font></td>
                    <td style="width: 130px">Group</td>
                    <td style="width: 341px">
                        <input class="inputtext" id="hdnGroup" style="width: 86px; height: 20px" tabindex="-1"
                            maxlength="4" size="9" name="hdnGroup" runat="server">&nbsp;
                         <%--readonly--%>
                        <input class="inputtext" id="txtGroup" style="width: 80px; height: 20px" tabindex="-1"
                                maxlength="9" size="8" name="txtGroup" runat="server">&nbsp;
                        <%--readonly--%>
                        <input class="InputButton" id="cmdSearchGroup" title="-1" style="width: 20px; height: 20px"
                            onclick="cmdSearchGroup_onclick()" tabindex="2" type="button" value="..." name="cmdSearchGroup" runat="server"></td>
                </tr>
                <tr>
                    <td>ISD Code
                    </td>
                    <td>
                        <input class="InputText" id="txtISDCode" style="width: 40px; height: 20px" tabindex="7" value="91"
                            name="txtISDCode" runat="server">&nbsp;                               
                        <input class="InputButton" id="btnISDHlist" style="width: 20px; height: 20px" onclick="btnISDHlist_onclick()"
                            tabindex="13" type="button" value="..." name="btnISDHlist" runat="server">
                    </td>
                    <td>Pri Ph <%--Ind &amp;--%> No.</td>
                    <td style="width: 120px">
                        <div style="display: none">
                            <select id="lstHldrPriPhoneInd" style="width: 96px" tabindex="1" onchange="priPhoneOnChange();"
                                name="lstPriPhoneInd" runat="server">
                            </select>
                        </div>
                        <input class="InputText" id="txtHldrPriPhone" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="17" size="11" name="txtHldrPriPhone" runat="server"><font color="red">*</font></td>
                </tr>
                <tr>
                   <td>ISD Code
                    </td>
                    <td>
                        <input class="InputText" id="txtSecPhISDCode" style="width: 40px; height: 20px" tabindex="7" value="91"
                            name="txtSecPhISDCode" runat="server">&nbsp;                               
                        <input class="InputButton" id="btnSecPhISDHlist" style="width: 20px; height: 20px" onclick="btnSecPhISDHlist_onclick()"
                            tabindex="13" type="button" value="..." name="btnSecPhISDHlist" runat="server">
                    </td>
                    <td>Sec Ph <%--Ind &amp;--%> No.</td>
                    <td style="width: 120px"><%--<SELECT id="lstHldrSecPhoneInd" style="WIDTH: 96px" tabIndex="1" onchange="priPhoneOnChange();"
								name="lstSecPhoneInd" runat="server"></SELECT>--%>
                        <input class="InputText" id="txtHldrSecPhone" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="17" size="11" name="txtSecPhone" runat="server"></td>
                    
                    <td style="width: 130px; display: none">Education</td>
                    <td style="width: 341px; display: none">
                        <select id="lstHldrEducation" style="width: 144px" tabindex="2" name="lstEducation" runat="server"></select></td>
                </tr>
                <tr><td>Fax</td>
                    <td style="width: 140px">
                        <input class="InputText" id="txtHldrFAX" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="17" size="11" name="txtFAX" runat="server">
                    </td>
                    <td></td>
                    <td></td>
                    <%--Sanju Start--%>
                    <td style="width: 130px">BO Account Opening Source</td>
                    <td style="width: 341px">
                        <input type="radio" runat="server" id="optOnlineAccountOpening" value="1" name="optBoAC">
                        <label for="optOnlineAccountOpening">Online Account opening by the BO</label><br/>
                        <input type="radio" runat="server" id="optAcctPhysicaldoc" value="2" name="optBoAC">
                        <label for="optAcctPhysicaldoc">Account Opening based on submission of Physical documents</label>
                    </td>
                    <%--Sanju End--%></tr>
                <tr>
                    
                    <td>Email</td>
                    <td style="width: 140px">
                        <input class="InputText" id="txtHldrEmail" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="50" size="11" name="Text18" runat="server">&nbsp;<font color="red">*</font></td>
                    <td style="width: 130px">Language Code</td>
                    <td style="width: 341px">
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
                     <%--Sanju Start--%>
                   <td class="auto-style8">Bonafide Flag</td>
                   <td class="auto-style8">
								<select id="lstBonafideFlag" style="WIDTH: 144px" tabindex="16" name="lstBonafideFlag" runat="server">
									<option value="N" selected>Not Submitted</option>
									<option value="P">Physical Bonafide</option>
									<option value="E">Electronic Bonafide</option>
                                    <option value="A">Online throught DP Bonafide</option>
								</select></td>
                    <%--Sanju End--%>
                </tr>
                <tr>
                    <%--<td style="height: 19px">Add Phone No</td>
                    <td style="width: 175px; height: 19px">
                        <input class="InputText" id="txtHldrAddPhone" style="width: 96px; height: 20px" tabindex="1"
                            maxlength="17" size="10" name="txtAddPhone" runat="server"></td>--%>
                    <td>Secondary Email</td>
                    <td style="width: 140px">
                        <input class="InputText" id="txtSecondaryEmail" style="width: 99px; height: 20px" tabindex="1"
                            maxlength="50" size="11" name="txtSecondaryEmail" runat="server"></td>
                    <td>Risk Category</td>
                    <td colspan="4">
                        <input type="radio" runat="server" id="optHighRisk" value="1" name="optRisk">
                        <label for="optHighRisk">
                            High</label>
                        <input type="radio" runat="server" id="optMediumRisk" value="2" name="optRisk">
                        <label for="optMediumRisk">Medium</label>
                        <input type="radio" runat="server" id="optLowRisk" value="3" name="optRisk">
                        <label for="optMediumRisk">Low</label>
                    </td>
                </tr>
                <tr>
                    <td>Smart Registration Indicator</td>
                    <td style="width: 120px">
                        <input id="chkSMSFlag" onclick="chkSmsFlag();" tabindex="1" type="checkbox" name="chkGetChargeBankDetails"
                            runat="server"><input id="hdnPriPhone" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnPriPhone"><input id="hdnAltPhone" style="width: 16px; height: 19px" type="hidden" size="1" name="Hidden1"></td>
                   <%-- <td>Smart City Registration</td>
                    <td>
                        <input id="chkSmartCityFlag" tabindex="7" type="checkbox" name="chkSmartCityFlag"
                            runat="server"></td>--%>
                    <td>BO Settlement Flag</td>
                    <td>
                        <input id="chkBoSettFlag" type="checkbox" name="chkBoSettFlag" tabindex="2" runat="server"></td>
                    <td>Legal Entity Identifire (LEI)</td>
                    <td><input class="InputText" maxlength="20" style="WIDTH: 170px; HEIGHT: 20px" id="txtLEINo"
									name="txtLEINo"  runat="server"></td>
                </tr>
                <tr id="pnlCDASInfo" runat="server">
                    <td>A/C Open Date</td>
                    <td style="width: 120px">
                        <input class="InputText" id="txtAcOpenDate" style="width: 85px; height: 20px" tabindex="13"
                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtAcOpenDate" runat="server"></td>
                    <td>Status</td>
                    <td style="width: 140px">
                        <input class="InputText" id="txtStatus" style="width: 100px; height: 20px" readonly size="11"
                            name="txtStatus" runat="server"></td>
                    <td style="width: 130px">A/C Close Date</td>
                    <td style="width: 341px">
                        <input class="InputText" id="txtAcCloseDate" style="width: 85px; height: 20px" tabindex="13"
                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtAcCloseDate" runat="server"></td>
                </tr>
                <tr>
                    <td style="display: none" colspan="2">
                        <input id="chkBSDA" tabindex="1" type="checkbox" value="" name="chkBSDA" runat="server">Basic 
							Service Demat Account
                    </td>
                    <td colspan="2" style="display: none">
                        <input id="chkRGESS" tabindex="1" type="checkbox" value="" name="chkRGESS" runat="server">Rajiv 
							Gandhi Equity Savings Scheme
                    </td>
                    <td colspan="2"></td>
                    <td style="visibility: hidden">Aadhar Id (1st Holder)</td>
                    <td>
                        <input id="txtAadharIdFirstHolder" tabindex="2" maxlength="12" name="txtAadharIdFirstHolder"
                            runat="server" style="visibility: hidden"></td>
                </tr>
                <tr>
                    <td colspan="2">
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
                    <td></td>
                    <td></td>
                    <%--CDSL New Circular 2023--%>
                    <td colspan ="2"><%--<input id="chkNominationOptOut" tabindex="9" type="checkbox" value="" name="chkNominationOptOut" runat="server">Nomination Opt Out--%></td>
                    <%--CDSL New Circular 2023--%>
                            <td style="HEIGHT: 18px">Communication Preference</td>
							<td style="HEIGHT: 18px"><select id="lstCommunPreference" style="WIDTH: 144px" tabindex="16" name="lstCommunPreference" runat="server">
									<option value="0" selected>--Select--</option>
									<option value="1">First Holder</option>
									<option value="2">All Holders</option>
								</select></td>
                </tr>
               <%-- CDSL DP - 119 Circular PMS Manager Details --%>
                <tr id="trPMS1" style="display:none">
                            <td style="HEIGHT: 18px" colspan="2"><strong>PMS Manager Details</strong></td>
                            <td></td>
                            <td></td>
                            <td></td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr id="trPMS2" style="display:none">
                            <td style="HEIGHT: 18px">PMS First Name</td>
                            <td style="HEIGHT: 18px"><input class="InputText" id="txtPMSFirstName" style="WIDTH: 262px; HEIGHT: 20px" tabindex="2" maxlength="99" size="38" name="txtPMSFirstName" runat="server"><font color="red">*</font></td>
                            <td style="HEIGHT: 18px">PMS Middle Name</td>
                            <td style="HEIGHT: 18px"><input class="InputText" id="txtPMSMiddleName" style="WIDTH: 262px; HEIGHT: 20px" tabindex="2" maxlength="20" size="38" name="txtPMSMiddleName" runat="server"><font color="red">*</font></td>
                            <td style="HEIGHT: 18px">PMS Last Name</td>
                            <td style="HEIGHT: 18px"><input id="txtPMSLastName" runat="server" class="InputText" maxlength="20" name="txtPMSLastName" size="33" style="WIDTH: 234px; HEIGHT: 20px" tabindex="2" /><font color="red">*</font></td>
                        </tr>
                        <tr id="trPMS3" style="display:none">                            
                            <td style="HEIGHT: 18px">Sebi Regestration Number Of PMS Manager</td>
                            <td style="HEIGHT: 18px"><input class="InputText" maxlength="12" style="WIDTH: 170px; HEIGHT: 20px" id="txtPMSSebiRegNo" name="txtPMSSebiRegNo" runat="server"><font color="red">*</font></td>
                            <td style="HEIGHT: 18px">Email</td>
                            <td style="HEIGHT: 18px"><input class="InputText" id="txtPMSEmail" style="WIDTH: 149px; HEIGHT: 20px" tabindex="1" maxlength="50" size="11" name="txtPMSEmail" runat="server"><font color="red">*</font></td>
                            <td style="HEIGHT: 18px">ISD Code</td>
                            <td style="HEIGHT: 18px"><input class="InputText" id="txtPMSISDCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
									value="91" name="txtPMSISDCode" runat="server">&nbsp; <input class="InputButton" id="btnPMSISDHlist" style="WIDTH: 20px; HEIGHT: 20px" onclick="btnPMSISDHlist_onclick()"
									tabindex="9" type="button" value="..." name="btnPMSISDHlist" runat="server"> Mob. No. 
								<input class="InputText" id="txtPMSMobNo" style="WIDTH: 120px; HEIGHT: 20px" tabindex="9"
									maxlength="10" size="14" name="txtPMSMobNo" runat="server"><font color="red">*</font></td>
                        </tr>
                <!-- Added By Chandani on 12-1-2017-->
                <tr>
                    <td colspan="6">
                        <div style="width: 100%">
                            <table id="tblfatcainfo" style="display: none">
                                <tr>
                                    <td colspan="6"><strong>FATCA Details</strong></td>
                                </tr>
                                <tr>

                                    <td colspan="2">
                                        <input id="chkFATCAIncome" tabindex="21" type="checkbox" name="chkFATCAIncome" runat="server" onclick="FatcaDetailsShowHide(this.checked)">
                                        <label for="lblFATCAIncome">Tax Resident of any country other than India?</label>
                                    </td>
                                </tr>
                            </table>
                        </div>
                </tr>

                <tr>
                    <td colspan="6">
                        <div style="width: 100%">
                            <table id="tblFirstHldrfatcainfo" style="display: none">
                                <%--  <tr>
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
                                        <asp:TextBox ID="txtTINCountry" TabIndex="24" runat="server" Width="128px" CssClass="InputText" runat="server"
                                            MaxLength="50" Height="20px"></asp:TextBox><font color="red">*</font>
                                    </td>
                                    <td>
                                        <label id="lblTINNo">TIN No.</label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtTINNo" TabIndex="25" runat="server" Width="128px" CssClass="InputText" runat="server"
                                            MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
                                    </td>
                                    <td>
                                        <label id="lblTINType">TIN Type</label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="txtTINType" TabIndex="26" runat="server" Width="128px" CssClass="InputText" runat="server"
                                            MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
                                    </td>
                                </tr>
                            </table>
                        </div>
                </tr>

                <!-- End -->
            </table>
            <!-- Holder Details tab -->
            <table id="tabContent" tabindex="-1" cellspacing="0" cellpadding="0" width="100%" border="0">
                <tr>
                    <td width="10%">&nbsp;
                        <input id="chkMfund" style="display: none" type="checkbox" runat="server">&nbsp;
							<input id="chkTrust" style="display: none" type="checkbox" runat="server">&nbsp;
							<input id="chkBank" style="display: none" type="checkbox" runat="server"></td>
                    <td width="20%">&nbsp;
                        <input id="chkForeigner" style="display: none" type="checkbox" name="chkForeigner" runat="server"></td>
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
							<input class="InputText" id="txtSecHldrName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="3" readonly maxlength="100" size="38" name="txtSecHldrName" runat="server">&nbsp;</td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrTitle" style="width: 41px; height: 20px" tabindex="4"
                            readonly maxlength="10" size="1" name="txtTrdHldrTitle" runat="server">&nbsp;
							<input class="InputText" id="txtTrdHldrName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="4" readonly maxlength="100" size="38" name="Text36" runat="server">&nbsp;</td>
                </tr>
                <tr>
                    <td>Middle Name</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrMidName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="3" readonly maxlength="20" size="38" name="txtSecHldrMidName" runat="server">&nbsp;</td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrMidName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="4" readonly maxlength="20" size="38" name="Text37" runat="server"></td>
                </tr>
                <tr>
                    <td>Last Name &amp; Suffix</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrLstName" onblur="NameTxtOnChange(this);" style="width: 234px; height: 20px"
                            tabindex="3" readonly maxlength="20" size="33" name="txtSecHldrLstName" runat="server">
                        <input class="InputText" id="txtSecHldrSuffx" style="width: 69px; height: 20px" tabindex="3"
                            readonly maxlength="10" size="6" name="txtSecHldrSuffx" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrLstName" onblur="NameTxtOnChange(this);" style="width: 234px; height: 20px"
                            tabindex="4" readonly maxlength="20" size="33" name="Text38" runat="server">&nbsp;
							<input class="InputText" id="txtTrdHldrSuffx" style="width: 69px; height: 20px" tabindex="4"
                                readonly maxlength="10" size="6" name="txtTrdHldrSuffx" runat="server"></td>
                </tr>
                <tr>
                    <td>Father/Hus Name</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrFHName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="3" readonly maxlength="50" size="38" name="Text29" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrFHName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                            tabindex="4" readonly maxlength="50" size="38" name="Text39" runat="server"></td>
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
                                                MaxLength="100" Height="20px" readonly></asp:TextBox>&nbsp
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
                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="7" type="button" value="Verify" name="cmdVerifyPANSec">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							PAN Exemption
                        <input id="ChkSecHldrPanExemption" onclick="chkPANExemption_onChange('SEC')" tabindex="3"
                            readonly type="checkbox" name="ChkSecHldrPanExemption" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrPAN" style="width: 99px; height: 20px" tabindex="4"
                            readonly maxlength="10" onchange="txtPAN_onChange(this)" onblur="GetKRAStatus('txtTrdHldrPAN','spnThirdHldrPanKraStatus');"
                            size="11" name="txtTrdHldrPAN" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANTrd" style="width: 40px; height: 20px" disabled
                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="7" type="button" value="Verify" name="cmdVerifyPANTrd">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							PAN Exemption
                        <input id="ChkThirdHldrPanExemption" onclick="chkPANExemption_onChange('THIRD')" tabindex="3"
                            readonly type="checkbox" name="ChkThirdHldrPanExemption" runat="server"><br>
                        <span id="spnThirdHldrPanKraStatus" style="color: red"></span>
                    </td>
                </tr>
                  <%--Sanju Start--%>
                <tr>
                    <td>Pan Flag</td>
                    <td colspan="3"><asp:DropDownList Style="heigth: 20px" ID="lst2ndPanFlag" TabIndex="7" Width="300" runat="server">
                                          </asp:DropDownList>
                    </td>
                    <td colspan="2"><asp:DropDownList Style="heigth: 20px" ID="lst3rdPanFlag" TabIndex="7" Width="300" runat="server">
                                          </asp:DropDownList>
                    </td></tr>
                <%--Sanju End--%>
                <tr>
                    <td>Circle/Ward</td>
                    <td colspan="3">
                        <input class="InputText" id="txtSecHldrCW" style="width: 99px; height: 20px" tabindex="3"
                            readonly maxlength="15" size="11" name="txtSecHldrCW" runat="server"></td>
                    <td colspan="2">
                        <input class="InputText" id="txtTrdHldrCW" style="width: 99px; height: 20px" tabindex="4"
                            readonly maxlength="15" size="11" name="Text40" runat="server"></td>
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
                cellspacing="0" cellpadding="0" width="100%" border="0" runat="server">
                <tr>
                    <td class="clsTab" id="Correspondance" style="height: 12px; cursor: hand" onclick="Tab_onclick(true,false,false,false)"
                        align="center" width="30%" colspan="2">Permanent Address<strong> </strong>
                    </td>
                    <td class="clsTab" id="Registered" style="height: 12px; cursor: hand" onclick="Tab_onclick(false,true,false,false)"
                        align="center" width="20%" colspan="2">&nbsp;Registered Address</td>
                    <td class="clsTab" id="LocalAddress" style="display: none; cursor: hand" onclick="Tab_onclick(false,false,true,false)"
                        align="center" width="20%" colspan="2">Local Address</td>
                    <td class="clsTab" id="ForeignAddress" style="height: 12px; cursor: hand" onclick="Tab_onclick(false,false,false,true)"
                        align="center" width="20%" colspan="2">&nbsp;Foreign Address</td>
                </tr>
                <tr>
                    <td align="center" width="594" colspan="7">
                        <table id="pnlCrrAddress" cellspacing="0" cellpadding="0" width="100%" border="0">
                            <tr>
                                <td></td>
                                <td style="width: 257px"><strong>Permanent&nbsp; Address</strong></td>
                                <td style="width: 62px">
                                    <input id="chkCorrAddress" onclick="chkCorrAddress_onclick()" type="checkbox" name="chkCorrAddress"></td>
                                <td>Same as Address</td>
                            </tr>
                            <tr>
                                <td>Contact Person</td>
                                <td style="width: 257px">
                                    <input class="InputText" id="txtCCntPerson" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="5" maxlength="100" size="38" name="Text60" runat="server"></td>
                                <td style="width: 62px"></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Building</td>
                                <td style="width: 257px">
                                    <input class="InputText" id="txtCAddress1" style="width: 262px; height: 20px" tabindex="5"
                                        maxlength="55" size="38" name="Text60" runat="server"><font color="red">*</font></td>
                                <td style="width: 62px; display: none;">Pri Phone
                                </td>
                                <td style="display: none">
                                    <select id="lstCPhoneInd" title="8" style="width: 88px" name="lstCPhoneInd" runat="server"></select><input class="InputText" id="txtCPhone" style="width: 99px; height: 20px" tabindex="5"
                                        maxlength="17" size="11" name="Text51" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td style="width: 257px">
                                    <input class="InputText" id="txtCStreet" title="7" style="width: 262px; height: 20px" tabindex="5"
                                        maxlength="55" size="38" name="txtCStreet" runat="server"><font color="red"></font></td>
                                <td style="width: 62px; display: none;">Alt Phone</td>
                                <td style="display: none">
                                    <select id="lstCSecPhoneInd" style="width: 88px" tabindex="1" name="lstCSecPhoneInd" runat="server"></select><input class="InputText" id="txtCAltPhone" title="8" style="width: 99px; height: 20px"
                                        tabindex="5" maxlength="17" size="11" name="txtCAltPhone" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td style="width: 257px">
                                    <input class="InputText" id="txtCAddress2" style="width: 262px; height: 20px" tabindex="5"
                                        maxlength="55" size="38" name="Text61" runat="server"><font color="red"></font></td>
                                <td style="width: 62px">FAX</td>
                                <td>
                                    <input class="InputText" id="txtCFAX" style="width: 99px; height: 20px" tabindex="5" maxlength="17"
                                        size="11" name="Text63" runat="server"></td>
                            </tr>
                            <tr>
                               <td style="height: 22px">Country</td>
                                <td style="width: 257px; height: 22px">
                                    <input class="InputText" id="txtCCountry" style="width: 96px; height: 20px" tabindex="5"
                                        maxlength="25" size="10" name="txtCCountry" value="India" runat="server"><font color="red">*</font>
                                    <input class="InputButton" id="btnCCountryHlist" style="width: 20px; height: 20px" onclick="btnCCountryHlist_onclick()"
                                        tabindex="13" type="button" value="..." name="btnCCountryHlist" runat="server">
                                </td>
                                <td style="width: 62px; height: 23px">E mail</td>
                                <td style="height: 23px">
                                    <input class="InputText" id="txtCE_mail" style="width: 192px; height: 20px" tabindex="5"
                                        maxlength="50" size="26" name="Text74" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Pin</td>
                                <td style="width: 257px">
                                    <input class="InputText" id="txtCPIN" onblur="PIN_onBlur('FHCADD')" style="width: 99px; height: 20px" tabindex="5" maxlength="6"
                                        size="11" name="Text71" runat="server"><font color="red">*</font></td>
                               
                                <td style="width: 62px; height: 22px">UserTxt1</td>
                                <td style="height: 22px">
                                    <input class="InputText" id="txtCUserText1" title="8" style="width: 198px; height: 20px"
                                        tabindex="5" maxlength="50" size="27" name="txtCUserText1" runat="server"></td>
                            </tr>
                            <tr>
                                  <td style="height: 22px">State</td>
                                <td style="width: 257px; height: 22px">
                                    <div id="divddlNRILState" style="display: none">
                                        <asp:DropDownList ID="ddlNRILState" runat="server"></asp:DropDownList>
                                    </div>
                                    <input class="InputText" id="txtNRICState" style="width: 180px; height: 20px; display: none" tabindex="2"
                                        maxlength="50" size="27" name="txtNRICState" runat="server"><font color="red">*</font></td>
                                
                                <td style="width: 62px; height: 22px">UserTxt2</td>
                                <td style="height: 22px">
                                    <input class="InputText" id="txtCUserText2" title="8" style="width: 198px; height: 20px"
                                        tabindex="5" maxlength="50" size="27" name="txtCUserText2" runat="server"></td>
                            </tr>
                            <tr>
                                <td style="height: 23px">City</td>
                                <td style="width: 257px; height: 23px">
                                    <input class="InputText" id="txtCAddress3" style="width: 96px; height: 20px" tabindex="5"
                                        maxlength="25" size="38" name="Text62" runat="server">
                                    <input class="InputButton" id="btnCAddress3Hlist" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtCPIN,txtCAddress3,hdnCCitySeqNo')" tabindex="5" type="button" value="..." name="btnCAddress3Hlist" runat="server">
                                    <font color="red">*</font></td>

                                <td style="width: 62px">UserTxt3</td>
                                <td>
                                    <input class="InputText" id="txtCUserText3" title="8" style="width: 198px; height: 20px"
                                        tabindex="5" maxlength="4" size="28" name="txtCUserText3" runat="server"></td>
                            </tr>
                        </table>
                        <table id="pnlRegAddress" cellspacing="0" cellpadding="0" width="100%" border="0">
                            <tr>
                                <td style="height: 12px"></td>
                                <td style="height: 12px"><strong>Registered Address</strong></td>
                                <td style="width: 14px; height: 12px"></td>
                                <td style="width: 197px; height: 12px"></td>
                            </tr>
                            <tr>
                                <td>Building</td>
                                <td>
                                    <input class="InputText" id="txtRegAddress1" title="7" style="width: 262px; height: 20px"
                                        maxlength="55" size="38" name="Text60" runat="server"></td>
                                <td style="width: 14px; display: none;">Pri Phone&nbsp;
                                </td>
                                <td style="width: 197px; display: none;">
                                    <select id="lstRegPriPhInd" title="8" style="width: 88px" name="lstSecPhoneInd" runat="server"></select>
                                    <input class="InputText" id="txtRegPriPhn" title="8" style="width: 99px; height: 20px"
                                        maxlength="17" size="11" name="Text51" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td>
                                    <input class="InputText" id="txtRegAddress2" title="7" style="width: 262px; height: 20px"
                                        maxlength="55" size="38" name="Text61" runat="server"></td>
                                <td style="width: 31px; display: none;">Alt Phone</td>
                                <td style="width: 197px; display: none;">
                                    <select id="lstRegAltPhInd" title="8" style="width: 88px" name="lstSecPhoneInd" runat="server"></select>
                                    <input class="InputText" id="txtRegAltPhn" title="8" style="width: 99px; height: 20px"
                                        maxlength="17" size="11" name="Text52" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td>
                                    <input class="InputText" id="txtRegAddress3" title="7" style="width: 262px; height: 20px"
                                        maxlength="55" size="38" name="Text62" runat="server"></td>
                                <td style="width: 31px">FAX</td>
                                <td style="width: 197px">
                                    <input class="InputText" id="txtRegFax" title="8" style="width: 99px; height: 20px" maxlength="17"
                                        size="11" name="Text63" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Country</td>
                                <td>
                                    <input class="InputText" id="txtRegCountry" title="7" style="width: 99px; height: 20px"
                                        maxlength="25" size="11" name="Text72" value="India" runat="server">
                                    <input class="InputButton" id="btnRegCountryHlist" style="width: 20px; height: 20px" onclick="btnRegCountryHlist_onclick()"
                                        tabindex="13" type="button" value="..." name="btnRegCountryHlist" runat="server">
                                </td>

                                <td style="width: 31px">UserTxt1</td>
                                <td style="width: 197px">
                                    <input class="InputText" id="txtRegUserText1" title="8" style="width: 198px; height: 20px"
                                        maxlength="50" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Pin</td>
                                <td>
                                    <input class="InputText" id="txtRegPIN"  onblur="PIN_onBlur('FHRADD')" title="7" style="width: 99px; height: 20px" maxlength="6"
                                       size="11" name="Text71" runat="server"></td>

                                <td style="width: 31px">UserTxt2
                                </td>
                                <td style="width: 197px">
                                    <input class="InputText" id="txtRegUserText2" title="8" style="width: 198px; height: 20px"
                                        maxlength="50" size="27" name="Text73" runat="server"></td>
                            </tr>
                            <tr>
                                <td>State</td>
                                <td>
                                    <input class="InputText" id="txtRegState" title="7" style="width: 99px; height: 20px" maxlength="25"
                                        size="11" name="Text70" runat="server"></td>

                                <td style="width: 31px">UserTxt3</td>
                                <td style="width: 197px">
                                    <input class="InputText" id="txtRegUserText3" title="8" style="width: 198px; height: 20px"
                                        maxlength="4" size="27" name="Text74" runat="server"></td>
                            </tr>
                            <tr>
                                <td>City</td>
                                <td>
                                    <input class="InputText" id="txtRegCity" title="7" style="width: 99px; height: 20px" maxlength="25"
                                        size="11" name="Text69" runat="server">
                                    <input class="InputButton" id="btnRegCityHlist" style="width: 20px; height: 20px" 
                                        onclick="btnCityHlist_onclick1('txtRegPIN,txtRegCity,hdnRegCitySeqNo')" tabindex="5" type="button" value="..." name="btnRegCityHlist" runat="server">
                                </td>
                                <td style="width: 31px"></td>
                                <td style="width: 197px"></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="7">
                        <table id="pnlNRILocalAddess" cellspacing="0" cellpadding="0" width="100%" border="0" runat="server">
                            <tr>
                                <td></td>
                                <td><strong>Local Address</strong></td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Building</td>
                                <td>
                                    <input class="InputText" id="txtNRILAddress1" style="width: 262px; height: 20px" tabindex="9"
                                        maxlength="55" size="38" name="Text60" runat="server"></td>
                                <td style="display: none;">Pri Phone
                                </td>
                                <td style="display: none;">
                                    <select id="lstNRILPhnInd" style="width: 88px" tabindex="10" name="lstSecPhoneInd" runat="server"></select>&nbsp;<input class="InputText" id="txtNRILPhone" style="width: 99px; height: 20px" tabindex="10"
                                        maxlength="17" size="11" name="Text51" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td>
                                    <input class="InputText" id="txtNRILAddress2" style="width: 262px; height: 20px" tabindex="9"
                                        maxlength="55" size="38" name="Text61" runat="server"></td>
                                <td style="display: none;">Alt Phone</td>
                                <td style="display: none;">
                                    <select id="lstNRILAltPhnInd" style="width: 88px" tabindex="10" name="lstSecPhoneInd" runat="server"></select>&nbsp;<input class="InputText" id="txtNRILAltPhone" style="width: 99px; height: 20px" tabindex="10"
                                        maxlength="17" size="11" name="Text52" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td>
                                    <input class="InputText" id="txtNRILAddress3" style="width: 262px; height: 20px" tabindex="9"
                                        maxlength="55" size="38" name="Text62" runat="server"></td>
                                <td>Fax</td>
                                <td>
                                    <input class="InputText" id="txtNRILFax" style="width: 99px; height: 20px" tabindex="10"
                                        maxlength="17" size="11" name="Text63" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Country</td>
                                <td>
                                    <input class="InputText" id="txtNRILCountry" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="25" size="11" name="Text72" runat="server">&nbsp;PIN
                                    <input class="InputText" id="txtNRILPin" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="6" size="11" name="Text71" onblur="PIN_onBlur('FHLADD')" runat="server"></td>
                                <td>Usr Txt 1</td>
                                <td>
                                    <input class="InputText" id="txtNRILUsrTxt1" style="width: 198px; height: 20px" tabindex="10"
                                        maxlength="50" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>State</td>
                                <td>
                                    <input class="InputText" id="txtNRILState" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="25" size="11" name="Text70" runat="server"></td>
                                <td>Usr&nbsp;Txt 2</td>
                                <td>
                                    <input class="InputText" id="txtNRILUsrTxt2" style="width: 198px; height: 20px" tabindex="10"
                                        maxlength="50" size="27" name="Text73" runat="server"></td>
                            </tr>
                            <tr>
                                <td>City</td>
                                <td>
                                    <input class="InputText" id="txtNRILCity" style="width: 99px; height: 20px" tabindex="9"
                                        maxlength="25" size="11" name="Text69" runat="server">
                                </td>
                                <td>Usr&nbsp;Txt 3</td>
                                <td>
                                    <input class="InputText" id="txtNRILUsrTxt3" style="width: 198px; height: 20px" tabindex="10"
                                        maxlength="4" size="27" name="Text73" runat="server"></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="7">
                        <table id="pnlNRIFrgnAddress" cellspacing="0" cellpadding="0" width="100%" border="0" runat="server">
                            <tr>
                                <td></td>
                                <td><strong>Foreign Address </strong>
                                </td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Building&nbsp;
                                </td>
                                <td>
                                    <input class="InputText" id="txtNRIFAddress1" title="11" style="width: 262px; height: 20px"
                                        maxlength="55" size="38" name="Text60" runat="server"></td>
                                <td style="display: none;">Pri Phone
                                </td>
                                <td style="display: none;">
                                    <select id="lstNRIFPhoneInd" title="12" style="width: 53px" name="lstSecPhoneInd" runat="server"></select>
                                    <input class="InputText" id="txtNRIFPhone" title="12" style="width: 99px; height: 20px"
                                        maxlength="17" size="11" name="Text51" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td>
                                    <input class="InputText" id="txtNRIFAddress2" title="11" style="width: 262px; height: 20px"
                                        maxlength="55" size="38" name="Text61" runat="server"></td>
                                <td style="display: none;">Alt Phone</td>
                                <td style="display: none;">
                                    <select id="lstNRIFAltPhoneInd" title="12" style="width: 53px" name="lstSecPhoneInd" runat="server"></select>
                                    <input class="InputText" id="txtNRIFAltPhone" title="12" style="width: 99px; height: 20px"
                                        maxlength="17" size="11" name="Text52" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td>
                                    <input class="InputText" id="txtNRIFAddress3" title="11" style="width: 262px; height: 20px"
                                        maxlength="55" size="38" name="Text62" runat="server"></td>
                                <td>Fax</td>
                                <td>
                                    <input class="InputText" id="txtNRIFFax" title="12" style="width: 99px; height: 20px" maxlength="17"
                                        size="11" name="Text63" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Country</td>
                                <td>
                                    <input class="InputText" id="txtNRIFCountry" title="11" style="width: 99px; height: 20px"
                                        maxlength="25" size="11" name="Text72" value="India" runat="server">
                                    <input class="InputButton" id="btnNRIFCountry" style="width: 20px; height: 20px" onclick="btnNRIFCountry_onclick()"
                                        tabindex="13" type="button" value="..." name="btnNRIFCountry" runat="server">&nbsp;PIN
                                    <input class="InputText" id="txtNRIFPIN" title="11" style="width: 99px; height: 20px" maxlength="6"
                                        size="11" name="Text71" runat="server"></td>
                                <td>Usr Txt 1</td>
                                <td>
                                    <input class="InputText" id="txtNRIFUserTxt1" title="12" style="width: 198px; height: 20px"
                                        maxlength="50" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>State</td>
                                <td>
                                    <input class="InputText" id="txtNRIFState" title="11" style="width: 99px; height: 20px"
                                        maxlength="25" size="11" name="Text70" runat="server"></td>
                                <td>Usr Txt 2</td>
                                <td>
                                    <input class="InputText" id="txtNRIFUserTxt2" title="12" style="width: 198px; height: 20px"
                                        maxlength="50" size="27" name="Text73" runat="server"></td>
                            </tr>
                            <tr>
                                <td>City</td>
                                <td>
                                    <input class="InputText" id="txtNRIFCity" title="11" style="width: 99px; height: 20px"
                                        maxlength="25" size="11" name="Text69" runat="server"></td>
                                <td>Usr Txt 3</td>
                                <td>
                                    <input class="InputText" id="txtNRIFUserTxt3" title="12" style="width: 198px; height: 20px"
                                        maxlength="4" size="27" name="Text67" runat="server"></td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
            <!-- Financial details -->
            <table id="tbBeneBankDetails" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                width="95%">
                <tr>
                    <td style="width: 549px" colspan="2"><strong>Financial Details</strong></td>
                    <td style="width: 147px"></td>
                    <td></td>
                </tr>
                <tr>
                    <td style="width: 549px" colspan="2"><strong>Bank </strong>
                    </td>
                    <td style="width: 147px"></td>
                    <td></td>
                </tr>
                <tr>
                    <td style="width: 121px">Bank
                    </td>
                    <td style="width: 426px">
                        <input class="inputtext" id="txtBankName" style="width: 262px; height: 20px" readonly size="38"
                            name="Text75" runat="server">&nbsp;
                        <input class="InputButton" id="cmdBankSearch" style="width: 20px; height: 20px" onclick="CDSLBankSearch()"
                            tabindex="13" type="button" value="..." name="cmdBankSearch" runat="server"></td>
                    <td style="width: 147px">Bank&nbsp;Code</td>
                    <td>
                        <input class="InputText" id="txtBankCode" style="width: 99px; height: 20px" tabindex="13"
                            readonly maxlength="9" size="11" name="txtDivBankCode" runat="server"></td>
                </tr>
                <tr>
                    <td style="width: 121px">Acct No.</td>
                    <td style="width: 426px">
                        <input class="InputText" id="txtBankAcctNo" style="width: 145px; height: 20px" tabindex="13"
                            maxlength="20" size="11" name="Text76" runat="server"></td>
                    <td style="width: 147px">Acct Type</td>
                    <td>
                        <select id="lstBankAcctType" style="width: 125px" tabindex="13" name="lstBankAcctType" runat="server"></select></td>
                </tr>
                <tr>
                    <td style="width: 121px"></td>
                    <td style="width: 426px"></td>
                    <td style="width: 147px">Currency</td>
                    <td>
                        <select id="lstBankCurrency" style="width: 125px" tabindex="13" name="lstDivBankCurrency"
                            runat="server">
                        </select></td>
                </tr>
            </table>
            <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                cellspacing="0" cellpadding="0" width="95%" border="0">
                <tr>
                    <td colspan="3"><strong>Dividend Bank</strong> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;ECS?&nbsp;
							<input id="chkDivBankECS" onclick="chkDivBankECS_onClick()" tabindex="14" type="checkbox"
                                checked name="Checkbox2" runat="server">&nbsp;<!--<INPUT id="chkCopyFinBnkDetails" onclick="chkCopyFinBnkDetails_onclick()" tabIndex="14"
								type="checkbox" style="DISPLAY:none" name="chkCopyFinBnkDetails" runat="server">&nbsp;Same&nbsp;as 
							Financial details Bank &nbsp;-->
                    </td>
                    <td></td>
                </tr>
                <tr>
                    <td>IFSC</td>
                    <td>
                        <input class="InputText" id="txtIFSC" style="width: 145px; height: 20px" tabindex="15"
                            maxlength="11" size="18" name="txtIFSC" runat="server"></td>
                    <td></td>
                    <td></td>
                </tr>
                <tr>
                    <td>Div Bank</td>
                    <td>
                        <input class="inputtext" id="txtDivBankName" style="width: 262px; height: 20px" tabindex="16"
                            onblur="return validate_FinancialTab_BankDetails();" readonly size="38" name="Text75"
                            runat="server">&nbsp;
                        <input class="InputButton" id="cmdDivBankSearch" style="width: 20px; height: 20px" onclick="CDSLBankSearch()"
                            tabindex="17" type="button" value="..." name="cmdDivBankSearch" runat="server"></td>
                    <td>Bank&nbsp;Code</td>
                    <td>
                        <input class="InputText" id="txtDivBankCode" style="width: 99px; height: 20px" tabindex="18"
                            maxlength="9" size="11" name="txtDivBankCode" runat="server"></td>
                </tr>
                <tr>
                    <td>Acct No.</td>
                    <td>
                        <input class="InputText" id="txtDivBankAccntNo" style="width: 144px; height: 20px" tabindex="19"
                            maxlength="20" size="18" name="Text76" runat="server"></td>
                    <td>Acct type</td>
                    <td>
                        <select id="lstDivBankAcctType" style="width: 125px" tabindex="20" name="Select13" runat="server"
                            onchange="return validate_FinancialTab_BankDetails();">
                        </select></td>
                </tr>
                <tr>
                    <td style="height: 21px">GSTIN No</td>
                    <td style="height: 21px">
                        <input class="InputText" id="txtGSTINNo" style="width: 144px; height: 20px" tabindex="19"
                            maxlength="16" size="18" name="txtGSTINNo" runat="server"></td>
                    <td style="height: 21px">Currency</td>
                    <td style="height: 21px">
                        <select id="lstDivBankCurrency" style="width: 125px" tabindex="21" name="lstDivBankCurrency"
                            runat="server">
                        </select>&nbsp;</td>
                </tr>
                <tr>
                    <td><strong>Misc</strong></td>
                    <td></td>
                    <td></td>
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
                    <td>1st Holder PAN<br>
                        <span id="spnFirstHldrPanKraStatus" style="color: red"></span>
                    </td>
                    <td>
                        <input class="InputText" id="txtHldrPAN" style="width: 99px; height: 20px" tabindex="22"
                            maxlength="25" onchange="txtPAN_onChange(this)" onblur="GetKRAStatus('txtHldrPAN','spnFirstHldrPanKraStatus');"
                            size="11" name="Text77" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANFst" style="width: 40px; height: 20px" disabled
                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="23" type="button" value="Verify" name="cmdVerifyPANFst">&nbsp;<font color="red">*</font></td>
                    <td>Tax deduct status</td>
                    <td>
                        <select id="lstHldrTaxDedStat" style="width: 125px" tabindex="24" name="Select11" runat="server"></select></td>
                </tr>
                <tr>
                    <td>PAN Exemption</td>
                    <td>
                        <input id="ChkFirstHldrPanExemption" onclick="chkPANExemption_onChange('FIRST')" tabindex="25"
                            type="checkbox" name="ChkFirstHldrPanExemption" runat="server"></td>
                    <td></td>
                    <td></td>
                </tr>
                 <%--Sanju Start--%>
                <tr>
                    <td>Pan Flag</td>
                    <td><asp:DropDownList Style="heigth: 20px" ID="lstPanFlag" TabIndex="7" Width="300" runat="server">
                                          </asp:DropDownList><font color="red">*</font></td>
                    <td></td>
                    <td></td>
                </tr>
                <%--Sanju End--%>
                <tr>
                    <td>IT Circle/Ward</td>
                    <td>
                        <input class="InputText" id="txtHldrITCrclPAN" style="width: 99px; height: 20px" tabindex="25"
                            maxlength="15" size="11" name="Text78" runat="server"></td>
                    <td></td>
                    <td></td>
                </tr>
                <tr>
                    <td><strong>For NRI</strong></td>
                    <td></td>
                    <td></td>
                    <td></td>
                </tr>
                <tr>
                    <td>RBI Ref No.</td>
                    <td>
                        <input class="InputText" id="txtHldrRBIRefNo" style="width: 99px; height: 20px" tabindex="26"
                            maxlength="30" size="11" name="Text79" runat="server">&nbsp;
							<asp:Label ID="lblRbiRefNo" runat="server" EnableViewState="False" ForeColor="Red">*</asp:Label></td>
                    <td>RBI Appr Date</td>
                    <td>
                        <input class="InputText" id="txtHldrRBIAppDate" style="width: 85px; height: 20px" tabindex="27"
                            maxlength="10" size="8" value="dd/mm/yyyy" name="Text80" runat="server">&nbsp;
							<asp:Label ID="lblRbiApprDate" runat="server" EnableViewState="False" ForeColor="Red">*</asp:Label></td>
                </tr>
                <tr>
                    <td>SEBI Reg. No.</td>
                    <td>
                        <input class="InputText" id="txtHldrSEBIRegNo" style="width: 99px; height: 20px" tabindex="28"
                            maxlength="24" size="11" name="txtHldrSEBIRegNo" runat="server"></td>
                    <td></td>
                    <td></td>
                </tr>
            </table>
            <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                cellspacing="0" cellpadding="0" width="95%" border="0">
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
                                    <input id="optPOAGPA" tabindex="17" type="radio" value="Radio2" name="optGPABPA" runat="server"></strong>Genral 
											POA
                                    <input id="optPOABPA" tabindex="17" type="radio" checked value="Radio1" name="optGPABPA" runat="server">Bank POA
                                    <input id="optPOASPA" tabindex="1" type="radio" value="Radio3" name="optPOASPA" runat="server">Settlement
                                    <input id="optPOAPPA" tabindex="1" type="radio" value="Radio4" name="optPOAPPA" runat="server">Margin Pledge
                                    <%--<input id="optPOAAPA" tabindex="1" type="radio" value="Radio5" name="optPOAAPA" runat="server">Both Settlement & Margin Pledge--%>
                                    <input id="optPOAMPA" tabindex="1" type="radio" value="Radio6" name="optPOAMPA" runat="server">Mutual Fund
                                    <input id="optPOATPA" tabindex="1" type="radio" value="Radio7" name="optPOATPA" runat="server">Tender Offers&nbsp;</td>
                                <td colspan="2">
                                    <input id="chkPOAOperateAcct" tabindex="17" type="checkbox" name="Checkbox1" runat="server">&nbsp;POA 
											to operate Account&nbsp;&nbsp;&nbsp;&nbsp;</td>
                            </tr>
                            <tr>
                                <td>Effective From</td>
                                <td>
                                    <input class="InputText" id="txtPOAFromDate" style="width: 85px; height: 20px" tabindex="17"
                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server">&nbsp;to
											<input class="InputText" id="txtPOAToDate" style="width: 85px; height: 20px" tabindex="17"
                                                maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAToDate" runat="server">
                                </td>
                                <td>Setup&nbsp; Date</td>
                                <td>
                                    <input class="InputText" id="txtPOASetUpdate" style="width: 85px; height: 20px" tabindex="18"
                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server"></td>
                            </tr>
                            <tr>
                                <td>
                                    <p>Title &amp; Name&nbsp;</p>
                                </td>
                                <td>
                                    <input class="InputText" id="txtPOATitle" style="width: 41px; height: 20px" tabindex="17"
                                        maxlength="10" size="1" name="Text56" runat="server">&nbsp;
                                    <input class="InputText" id="txtPOAFirstName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="17" maxlength="99" size="38" name="Text55" runat="server"></td>
                                <td>Pri Phone</td>
                                <td>
                                    <select id="lstPOAPriPhInd" style="width: 88px" tabindex="18" name="lstSecPhoneInd" runat="server"></select>&nbsp;
											<input class="InputText" id="txtPOAPriPh" style="width: 99px; height: 20px" tabindex="18"
                                                maxlength="17" size="11" name="Text51" runat="server"></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Middle Name</td>
                                <td>
                                    <input class="InputText" id="txtPOAMiddleName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="17" maxlength="20" size="38" name="Text54" runat="server"></td>
                                <td>Alt Phone</td>
                                <td>
                                    <select id="lstPOAAltPhInd" style="width: 88px" tabindex="18" name="lstSecPhoneInd" runat="server"></select>&nbsp;
											<input class="InputText" id="txtPOAAltPh" style="width: 99px; height: 20px" tabindex="18"
                                                maxlength="17" size="11" name="Text51" runat="server"></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>Last Name &amp; Suffix</td>
                                <td>
                                    <input class="InputText" id="txtPOALastName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="17" maxlength="20" size="38" name="Text57" runat="server">&nbsp;
                                    <input class="InputText" id="txtPOASuffix" style="width: 52px; height: 20px" tabindex="17"
                                        maxlength="10" size="3" name="Text58" runat="server"></td>
                                <td>Fax</td>
                                <td>
                                    <input class="InputText" id="txtPOAFAX" style="width: 99px; height: 20px" tabindex="18"
                                        maxlength="17" size="11" name="Text63" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Father Husband Name</td>
                                <td>
                                    <input class="InputText" id="txtPOAFHName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="17" maxlength="50" size="38" name="Text57" runat="server"></td>
                                <td>Email</td>
                                <td>
                                    <input class="InputText" id="txtPOAEmail" style="width: 99px; height: 20px" tabindex="18"
                                        maxlength="50" size="11" name="Text64" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Building</td>
                                <td>
                                    <input class="InputText" id="txtPOAAddesss1" style="width: 262px; height: 20px" tabindex="17"
                                        maxlength="30" size="38" name="Text60" runat="server"></td>
                                <td>PAN/GIR</td>
                                <td>
                                    <input class="InputText" id="txtPOAPANGIR" style="width: 99px; height: 20px" tabindex="18"
                                        maxlength="10" size="11" name="Text66" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td>
                                    <input class="InputText" id="txtPOAAddesss2" style="width: 262px; height: 20px" tabindex="17"
                                        maxlength="30" size="38" name="Text60" runat="server"></td>
                                <td>IT Circle/Ward</td>
                                <td>
                                    <input class="InputText" id="txtPOAITCrWard" style="width: 99px; height: 20px" tabindex="18"
                                        maxlength="15" size="11" name="Text66" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td>
                                    <input class="InputText" id="txtPOAAddesss3" style="width: 262px; height: 20px" tabindex="17"
                                        maxlength="30" size="38" name="Text60" runat="server"></td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td>City</td>
                                <td>
                                    <input class="InputText" id="txtPOACity" style="width: 99px; height: 20px" tabindex="17"
                                        maxlength="25" size="11" name="Text69" runat="server">&nbsp;PIN
                                    <input class="InputText" id="txtPOAPIN" style="width: 99px; height: 20px" tabindex="17"
                                        maxlength="6" size="11" name="Text69" runat="server"></td>
                                <td>Usr Text 1</td>
                                <td>
                                    <input class="InputText" id="txtPOAUsrTxt1" style="width: 198px; height: 20px" tabindex="18"
                                        maxlength="50" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>State</td>
                                <td>
                                    <input class="InputText" id="txtPOAState" style="width: 99px; height: 20px" tabindex="17"
                                        maxlength="25" size="11" name="Text69" runat="server"></td>
                                <td>Usr Text 2</td>
                                <td>
                                    <input class="InputText" id="txtPOAUsrTxt2" style="width: 198px; height: 20px" tabindex="18"
                                        maxlength="50" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Country</td>
                                <td>
                                    <input class="InputText" id="txtPOACountry" style="width: 99px; height: 20px" tabindex="17"
                                        maxlength="25" size="11" name="Text69" runat="server"></td>
                                <td>Usr Text 3</td>
                                <td>
                                    <input class="InputText" id="txtPOAUsrTxt3" style="width: 198px; height: 20px" tabindex="18"
                                        maxlength="4" size="27" name="Text67" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Remark</td>
                                <td colspan="3">
                                    <input class="InputText" id="txtPOARemark" style="width: 490px; height: 20px" tabindex="19"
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
                                    <input id="hdnRefPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                        name="hdnRefPOAId" runat="server">
                                </td>
                                <td>&nbsp;</td>
                                <td></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                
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
										<th>
											Consent flag</th>
										<th>
											Exchange Id</th>
										<th>
											Unique Client Code</th>
										<th>
											Segment code</th>
										<th>
											CM ID</th>
										<th>
											TM Code</th>
									</tr>
								</table>
							</td>
						</tr>
						<tr>
							<td valign="top">&nbsp; <input class="inputButton" id="btnaddUCC" onclick="cmdAddClientUCC_onClick()"
									type="button" value="+" name="btnaddUCC" runat="server">&nbsp;<input id="hdnUccRefNo" type="hidden" name="hdnUccRefNo" runat="server">
                                <input id="hdnUccRefUccId" type="hidden" name="hdnUccRefUccId" runat="server">
							</td>
							<td>&nbsp;</td>
							<td></td>
						</tr>
					</table>
				</td>
			</tr>
                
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

                                    <th>
                                        Signatory midname
                                        </th>
                                    <th>
                                        Signatory LastName 
                                        </th>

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
                        <td>Total Number Of Signature Images :&nbsp;
                            <input class="inputtext" id="txtTotalNoOfImages" style="width: 40px; height: 19px" readonly
                                size="1" runat="server">
                        </td>
                        <td>Available POA's
								<select id="lstPOANumber" style="width: 215px" tabindex="1" onchange="lstPOANumber_OnClick();"
                                    name="lstImageNoClient" runat="server">
                                    <option value="0" selected>-- Select POA --</option>
                                </select></td>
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
                            <asp:Label ID="lblSigFilePath" runat="server" ForeColor="Black" Font-Bold="True" Font-Size="XX-Small"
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
                    <td style="width: 131px">Bill Scheme</td>
                    <td>
                        <input class="inputtext" id="txtBillScheme" style="width: 35px; height: 20px" tabindex="-1"
                            maxlength="2" size="1" name="Text81" runat="server">&nbsp;
                        <input class="inputtext" id="txtBillSchemeName" style="width: 160px; height: 20px" readonly
                            maxlength="2" size="21" name="Text81" tabindex="-1" runat="server">&nbsp;
                        <input class="InputButton" id="cmdBillScheme" style="width: 20px; height: 20px" onclick="cmdBillScheme_onclick();"
                            type="button" value="..." name="cmdBillScheme" runat="server"></td>
                    <td style="width: 116px">Statement Frequency
                    </td>
                    <td>
                        <select id="lstStmtFreq" style="width: 125px" name="lstStnmtFrq" runat="server"></select></td>
                </tr>
                <tr>
                    <td style="width: 131px">Franchise Code</td>
                    <td>
                        <input class="InputText" id="txtFranchiseCode" style="width: 99px; height: 20px" maxlength="15"
                            size="11" name="txtFranchiseCode" runat="server">&nbsp;<input class="InputButton" id="cmdFranchise" style="width: 20px; height: 20px" onclick="cmdSearchFranchise_onclick();"
                                type="button" value="..." name="cmdFranchise" runat="server"></td>
                    <td>Trading Id</td>
                    <td>
                        <input class="InputText" id="txtTradingId" style="width: 123px; height: 20px" tabindex="1"
                            maxlength="15" size="11" name="txtTradingId" runat="server"></td>
                </tr>
                <tr>
                    <td colspan="2"><strong>Charges Bank Details</strong></td>
                    <td style="width: 116px">
                        <input id="hdnRelation" style="display: none" type="hidden" size="1" name="hdnRelation"
                            runat="server"></td>
                    <td>
                        <input class="InputText" id="txtRelationId" style="display: none; height: 20px" tabindex="-1"
                            readonly size="11" name="Text82" runat="server">&nbsp;
                        <input class="InputButton" id="cmdRelSearch" style="display: none" tabindex="-1" type="button"
                            value="..." name="cmdRelSearch" runat="server"></td>
                </tr>
                <tr>
                    <td style="width: 131px">Bank Acct No.</td>
                    <td>
                        <input class="InputText" id="txtChrBankAccntNo" title="21" style="width: 99px; height: 20px"
                            maxlength="20" size="11" name="Text83" runat="server"></td>
                    <td style="width: 116px">Account Type</td>
                    <td>
                        <select id="lstChrBankAccntType" title="21" style="width: 123px" name="Select15" runat="server"
                            onchange="return validate_OtherDetailTab_BankDetails();">
                        </select></td>
                </tr>
                <tr>
                    <td style="width: 131px">Bank Name
                        <input id="hdnChrBank" style="width: 19px; height: 19px" type="hidden" size="1" name="Hidden1"
                            runat="server"></td>
                    <td style="height: 22px">
                        <input class="inputtext" id="txtChrBankName" style="width: 200px; height: 20px" readonly
                            onblur="return validate_OtherDetailTab_BankDetails();" size="38" name="Text84" runat="server">&nbsp;
							<input class="InputButton" id="cmdChrgsBnkSearch" style="width: 20px; height: 20px" onclick="cmdChrgsBnkSearch_onclick()"
                                type="button" value="..." name="cmdChrgsBnkSearch" runat="server">
                    </td>
                    <td style="width: 116px; height: 22px">Branch name</td>
                    <td style="height: 22px">
                        <input class="inputText" id="txtCBnkBranchName" style="width: 123px; height: 20px" readonly
                            name="txtCBnkBranchName" runat="server"></td>
                </tr>
                <tr>
                    <td style="width: 131px">Bank Code</td>
                    <td>
                        <input class="inputtext" id="txtChrBankCode" style="width: 99px; height: 20px" size="11"
                            name="Text85" runat="server"></td>
                    <td style="width: 116px">MICR No.</td>
                    <td>
                        <input class="inputtext" id="txtChrBankMICR" style="width: 99px; height: 20px" maxlength="9"
                            size="11" name="Text86" runat="server"></td>
                </tr>
                <tr>
                    <td>1st Holder Customer Id</td>
                    <td colspan="3">
                        <input id="txtCustIdFirstHolder" class="inputtext" style="height: 20px" maxlength="15"
                            name="txtCustIdFirstHolder" runat="server"></td>
                </tr>
                <tr style="display: none">
                    <td style="width: 131px"><strong>
                        <input class="InputButton" id="cmdPaymentDetails" style="width: 20px; height: 20px" onclick="cmdShowPayment_Click(this.value)"
                            type="button" value="+">&nbsp;Payment&nbsp;Details</strong></td>
                    <td></td>
                    <td style="width: 116px"></td>
                    <td></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 131px">Membership fees (Rs)</td>
                    <td>
                        <input class="InputText" id="txtFees" title="0" style="width: 99px; height: 20px" maxlength="9"
                            size="11" name="Text87" runat="server"></td>
                    <td style="width: 116px">Deposit Amount (Rs)</td>
                    <td>
                        <input class="InputText" id="txtDepositAmt" style="width: 99px; height: 20px" maxlength="9"
                            size="11" name="Text92" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 131px">Receipt No.</td>
                    <td>
                        <input class="InputText" id="txtRcptNo" style="width: 99px; height: 20px" maxlength="10"
                            size="11" name="Text88" runat="server"></td>
                    <td style="width: 116px">Deposit Receipt No.</td>
                    <td>
                        <input class="InputText" id="txtDepositRcpt" title="0" style="width: 99px; height: 20px"
                            maxlength="15" size="11" name="Text93" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 131px">Payment Mode</td>
                    <td>
                        <input id="optBoth" title="22" onclick="optBoth_onclick()" type="radio" value="Radio2"
                            name="optPaymentMode" runat="server">&nbsp;Both
                        <input id="optCash" title="22" onclick="optCash_onclick()" type="radio" checked value="Radio1"
                            name="optPaymentMode" runat="server">&nbsp;Cash
                        <input id="optCheque" title="22" onclick="optCheque_onclick()" type="radio" value="Radio3"
                            name="optPaymentMode" runat="server">&nbsp;Cheque</td>
                    <td style="width: 116px">Cash Amount</td>
                    <td>
                        <input class="InputText" id="txtCash" title="0" style="width: 99px; height: 20px" maxlength="9"
                            size="11" name="Text90" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 131px">Cheque Amount</td>
                    <td>
                        <input class="InputText" id="txtChequeAmt" title="0" style="width: 99px; height: 20px"
                            maxlength="9" size="11" name="txtChequeAmt" runat="server"></td>
                    <td style="width: 116px">Cheque No.</td>
                    <td>
                        <input class="InputText" id="txtChequeNo" title="0" style="width: 99px; height: 20px" maxlength="15"
                            size="11" name="Text89" runat="server"></td>
                </tr>
                <tr name="paydet" style="display: none">
                    <td style="width: 131px">Bank Name
                        <input id="hdnPaymentBank" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnPaymentBank"
                            runat="server"></td>
                    <td style="width: 371px" colspan="2">
                        <input class="InputText" id="txtPaymentBankName" title="0" style="width: 262px; height: 20px"
                            size="38" name="Text91" runat="server">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2"><strong>
                        <input id="chkWaiver" type="checkbox" checked name="chkWaiver" runat="server">&nbsp;</strong>Standing 
							Instruction for credit</td>
                    <td style="width: 116px"></td>
                    <td>
                        <input id="chkFaxIndemnity" type="checkbox" name="chkFaxIndemnity" runat="server">&nbsp;Fax 
							Indemnity</td>
                </tr>
                <tr id="tdKYCRefNo" style="display: none">
                    <td><b>KYC Ref No </b>
                        <br />
                        Holder KYC Ref No &nbsp;<br>
                    </td>
                    <td colspan="10">
                        <br />
                        <input id="txtKYCRefNo1" class="InputText" tabindex="13" maxlength="16" name="txtKYCRefNo1"
                            runat="server"></td>
                </tr>
                <tr>
                    <td colspan="2"><strong>Documents Received</strong></td>
                    <td style="width: 116px"></td>
                    <td>
                        <input class="inputbutton" id="cmdKYCCompliance" style="width: 104px; height: 20px" accesskey="c"
                            onclick="cmdKYCCompliance_click()" type="button" value="KYC Compliance" name="cmdKYCCompliance"
                            runat="server"></td>
                </tr>
                <tr>
                    <td colspan="4">
                        <asp:CheckBoxList ID="ChklstDocumentRecieved" runat="server" Width="653px" BorderColor="#000040" BorderStyle="Solid" BorderWidth="1px" Height="37px" DataTextField="DOC_DESCRIPTION" DataValueField="DOC_CODE" DataSource="<%# oDVRequiredDocuments %>" RepeatColumns="4" RepeatDirection="Horizontal" DESIGNTIMEDRAGDROP="1083"></asp:CheckBoxList></td>
                </tr>
                <tr>
                    <td style="height: 13px" colspan="4"><strong>In-Person Verification Details</strong></td>
                </tr>
                <tr>
                    <td style="width: 131px">
                        <input id="chkIPVPerformed" onclick="return EnableIPVDetails();" type="checkbox" name="chkIPVPerformed"
                            runat="server">&nbsp; IPV Performed</td>
                    <td>IPV Type&nbsp;&nbsp;&nbsp;&nbsp;
                        <input id="optActualIPV" title="Entry" style="width: 16px; height: 16px" onclick="" type="radio"
                            checked value="optActualIPV" name="optIPV" runat="server">&nbsp;Actual&nbsp;&nbsp;<input id="optWebCamIPV" style="width: 20px; height: 16px" onclick="" type="radio" value="optWebCamIPV"
                                name="optIPV" runat="server">Web-cam</td>
                    <td style="width: 116px">
                        <input class="inputbutton" id="cmdViewIPV" style="width: 104px; height: 20px" onclick="return ViewIPVDetails();"
                            type="button" value="View IPV" name="cmdViewIPV" runat="server"></td>
                    <td></td>
                </tr>
                <tr>
                    <td style="height: 11px" colspan="4">
                        <div style="width: 100%">
                            <table id="tblPMLA" runat="server" style="width: 49%; float: left">
                                <tr>
                                    <td colspan="4"><strong>PMLA Account Category Details<strong></strong></strong></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <input id="chkStaffAcct" type="checkbox" name="chkStaffAcct" runat="server">&nbsp;Staff 
											Accounts</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <input id="chkHouseAcct" type="checkbox" name="chkHouseAcct" runat="server">&nbsp;House 
											Accounts</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <input id="chkSuspBackground" type="checkbox" name="chkSuspBackground" runat="server">&nbsp;Accounts 
											with Suspicious background</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <input id="chkCircTrading" type="checkbox" name="chkCircTrading" runat="server">&nbsp;Accounts 
											used for Circular Trading</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <input id="chkAcctClosetoEstablishEntities" type="checkbox" name="chkAcctClosetoEstablishEntities"
                                            runat="server">&nbsp;Accounts with names very close to established business 
											entities</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <input id="chkOthers" type="checkbox" name="chkOthers" runat="server">&nbsp;Others</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td valign="top" colspan="3">Remarks
                                        <textarea id="txtPMLARemarks" style="width: 376px" name="txtPMLARemarks" cols="44" runat="server"></textarea></td>
                                    <td></td>
                                </tr>
                            </table>
                            <table id="tblDISFATCA" style="width: 50%; display: none; float: right">
                                <tr>
                                    <td colspan="4">
                                        <strong>DIS issuance</strong>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="chkDisBookLater" name="chkDisBook" type="radio" value="N" tabindex="1" runat="server">
                                    </td>
                                    <td colspan="3">
                                        <label for="chkDisBookLater">
                                            I/we do not wish to receive DIS booklet with account 
												opening. However, the DIS booklet should be issued me/us on my/our request at 
												any letter date</label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="chkDisBookNow" name="chkDisBook" type="radio" value="Y" tabindex="1" runat="server">
                                    </td>
                                    <td colspan="3">
                                        <label for="chkDisBookNow">I/we wish to receive DIS booklet with account opening</label>
                                    </td>
                                </tr>
                                <%--	<tr>
										<td colspan="4">
											<strong>FATCA Details</strong>
										</td>
									</tr>
									<tr>
										<td>
											<input id="chkFATCACountry" name="chkFATCADetails" type="checkbox" value="1" tabIndex="1"
												runat="server" onclick="chkFATCACountry_Changed(this)">
										</td>
										<td>
											<label for="chkFATCACountry">Please confirm the country of incorporation of your 
												organization</label>
										</td>
										<td>
											<input id="txtFATCACountry" name="txtFATCACountry" runat="server" tabindex="1" style="WIDTH:70px;DISPLAY:none"
												maxlength="50">
										</td>
									</tr>
									<tr>
										<td>
											<input id="chkFATCAPlace" name="chkFATCADetails" type="checkbox" value="2" tabIndex="1"
												runat="server" onclick="chkFATCAPlace_changed(this)">
										</td>
										<td>
											<label for="chkFATCAPlace">Please confirm the place of business/es of your 
												organization</label>
										</td>
										<td>
											<input id="txtFATCAPlace" name="txtFATCAPlace" runat="server" tabindex="1" style="WIDTH:70px;DISPLAY:none"
												maxlength="50">
										</td>
									</tr>
									<tr>
										<td>
											<input id="chkFATCAIncome" name="chkFATCADetails" type="checkbox" value="3" tabIndex="1"
												runat="server">
										</td>
										<td>
											<label for="chkFATCAIncome">Are you a Tax Resident of any country other than India?</label>
										</td>
									</tr>--%>
                            </table>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td colspan="4">
                        <table id="tbEmailDetails" style="width: 752px; height: 94px" runat="server">
                            <tr>
                                <td style="width: 190px" valign="top"><strong>Email Details </strong>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 190px; height: 20px" valign="top">Group Name</td>
                                <td style="height: 20px">
                                    <select id="lstGroup" style="width: 176px" onchange="" name="lstGroup" runat="server">
                                        <option selected></option>
                                    </select></td>
                                <td>
                                    <input type="checkbox" runat="server" id="ChkEStatement" name="ChkEStatement">
                                    <label for="ChkEStatement">
                                        Subscribe for Estatement</label>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 190px" valign="top">Compression</td>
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
                                <td style="width: 190px" valign="top">Report Format</td>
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
                            <asp:Button ID="cmdUserAccount" AccessKey="B" TabIndex="200" runat="server" Width="80px" Height="20px"
                                Text=" Back" CssClass="inputButton"></asp:Button><asp:Label ID="lblStatus" runat="server" EnableViewState="False" ForeColor="WhiteSmoke" Font-Size="XX-Small"
                                    Width="136px"></asp:Label><asp:Label ID="lblMsg" runat="server" ForeColor="White" Width="152px"></asp:Label><asp:Label ID="lblClient" runat="server" EnableViewState="False" ForeColor="White" Font-Bold="True"
                                        Font-Size="XX-Small" Width="112px"></asp:Label><input id="chkRegisterOnly" type="checkbox" name="chkRegisterOnly" runat="server">&nbsp;Register 
								Only
                        </td>
                        <td align="right">
                            <input id="hdnClientMode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnClientMode"
                                runat="server"><input id="hdnBankAcctNoChkMsg" style="width: 18px; height: 22px" type="hidden" size="1"
                                    name="hdnBankAcctNoChkMsg" runat="server"><input id="hdnDefaultValuesXml" style="width: 18px; height: 22px" type="hidden" size="1"
                                        name="hdnDefaultValues" runat="server">
                            <!-- Added by chandni for storing Country ISO Code -->
                            <input id="hdnFirstHolderCountryISOCode" style="width: 8px; height: 22px" type="hidden" value="IN" name="hdnFirstHolderCountryISOCode" runat="server">
                            <input id="hdnFirstHolderPermAddCountryISOCode" style="width: 8px; height: 22px" type="hidden" value="IN" name="hdnFirstHolderPermAddCountryISOCode" runat="server">
                            <input id="hdnFirstHolderRegAddCountryISOCode" style="width: 8px; height: 22px" type="hidden" value="IN" name="hdnFirstHolderRegAddCountryISOCode" runat="server">
                            <input id="hdnFirstHolderForeAddCountryISOCode" style="width: 8px; height: 22px" type="hidden" name="hdnFirstHolderForeAddCountryISOCode" runat="server">
                            <input id="hdnHldrCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCity" runat="server">
                            <input id="hdnCAddress3" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnCAddress3" runat="server">
                            <input id="hdnNRILCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnNRILCity" runat="server">
                            <input id="hdnRegCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnRegCity" runat="server">

                            <!-- End -->
                            
                            <input id="hdnHldrCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySeqNo" runat="server">
                            <input id="hdnHldrStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrStateIsoCode" runat="server">
                            <input id="hdnCCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnCCitySeqNo" runat="server">
                            <input id="hdnCStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnCStateIsoCode" runat="server">
                            <input id="hdnLCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnLCitySeqNo" runat="server">
                            <input id="hdnLStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnLStateIsoCode" runat="server">
                            <input id="hdnRegCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnRegCitySeqNo" runat="server">
                            <input id="hdnRegStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnRegStateIsoCode" runat="server">

                            <input class="inputbutton" id="cmdClr" style="width: 80px; display: none; height: 20px"
                                accesskey="c" onclick="clearDefaultValues(document.all);" type="button" value="Clear" name="cmdClr" runat="server">&nbsp;
								<input class="inputbutton" id="cmdSaveDefaultValues" style="width: 80px; height: 20px"
                                    accesskey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
                                    runat="server"><input class="inputButton" id="cmdSaveCopy" style="width: 80px; height: 20px" accesskey="S"
                                        onclick="return cmdSave_onClick();" tabindex="201" type="submit" value="Save" name="cmdSaveCopy" runat="server">
                            <asp:Button ID="cmdAddNew" AccessKey="N" TabIndex="200" runat="server" Width="90px" Height="20px"
                                Text="New " CssClass="inputButton"></asp:Button></td>
                    </tr>
                    <tr>
                        <td>
                            <input id="chkWarnings" type="checkbox" name="chkWarnings" runat="server"><asp:Label ID="lblWarnigs" runat="server" EnableViewState="False" ForeColor="White" Font-Bold="True"
                                Font-Size="XX-Small" Width="88px">Warnings</asp:Label>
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
		<input id="hdnHelpFileName" style="width: 105px; height: 19px" type="hidden" size="12"
            value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
</body>
</html>
