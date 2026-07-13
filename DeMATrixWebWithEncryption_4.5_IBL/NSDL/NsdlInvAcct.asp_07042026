<%@ Page Language="c#" CodeBehind="NsdlInvAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.NsdlInvAcct" %>

<%@ Reference Page="ClientAccounts.aspx" %>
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
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../Core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="Scripts/IndividualAccnt.js"></script>
    <script language="Javascript" src="scripts/validations.js"></script>
    <script language="Javascript"> 	

        var accntType = "";
        var accntSubType = "";
        var sDateErrors = "";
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

        function opttblNomineeList_onclick(nNomineeSrNo) {
            document.all("tblnominee1").style.display = "none";
            document.all("tblnominee2").style.display = "none";
            document.all("tblnominee3").style.display = "none";
            document.all("btnSecondNomineeChange").style.display = "none";
            document.all("btnThirdNomineeChange").style.display = "none";
            document.all("optNomineeTable" + nNomineeSrNo).checked = "true";
            if (nNomineeSrNo == 1) {
                document.all("tblnominee1").style.display = "block";
                //IBL Pan
                document.all("trchkfirstnominee").style.display = "inline";
                document.all("trtxtfirstnominee").style.display = "inline";
                document.all("trtxtfirstnomineeDOB").style.display = "inline";
            }
            if (nNomineeSrNo == 2) {
                document.all("tblnominee2").style.display = "block";

            }
            if (nNomineeSrNo == 3) {
                document.all("tblnominee3").style.display = "block";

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

        function getSignatureClientId() {
            var SigClientId = document.all("lblClient").innerText;
            if (SigClientId.length > 16)
                return SigClientId.substring(8, 16);
            else
                return "";

        }
        function getAccountId() {
            //alert('Account No : '+document.all("hdnSelectedItem").value);
            var AcctId = document.all("hdnSelectedItem").value;
            if (AcctId == '' || AcctId == '0')
                return '';
            else
                return AcctId + '~NDML';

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

        function imposeMaxLength(Object, MaxLen) {
            return (Object.value.length <= MaxLen);
        }

        function chkThirdHolderAuthFlag_Onclick() {

            if (document.all("txtTrdHolderName").value == "") {
                alert("Third Holder details missing.");
                document.all("chkThirdHolderAuthFlag").checked = false;

            }
        }

        function chkFourthHolderAuthFlag_Onclick() {

           
        }

        function chkFifthHolderAuthFlag_Onclick() {

        }

        function chkSixthHolderAuthFlag_Onclick() {

        }

        function chkSeventhHolderAuthFlag_Onclick() {

        }

        function chkEigthHolderAuthFlag_Onclick() {

        }

        function chkNinthHolderAuthFlag_Onclick() {

        }

        function chkTenthHolderAuthFlag_Onclick() {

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
                }
                catch (e) { }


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
            //SBI CAP
            var PANCtrl = "";
            var PANChkCtrl = "";
            if (mCtrl.name == "txtITPANo") {
                PANCtrl = "cmdVerifyPANFst";
                PANChkCtrl = "chkFirstHolderPanNo";
            }
            else if (mCtrl.name == "txtITPANo1") {
                PANCtrl = "cmdVerifyPANFst1";
                PANChkCtrl = "chkFirstHolderPanNo1";
            }
            else if (mCtrl.name == "txtSecPAN") {
                PANCtrl = "cmdVerifyPANSec";
                PANChkCtrl = "chkSecondHolderPanNo";
            }
            else if (mCtrl.name == "txtTrdPAN") {
                PANCtrl = "cmdVerifyPANTrd";
                PANChkCtrl = "chkThirdHolderPanNo";
            }
            // Added by Chandani

            else if (mCtrl.name == "txtFirstNomineePan") {
                PANCtrl = "cmdVerifyPANFirstNominee";
                PANChkCtrl = "ChkFirstNomineePan";
            }
            else if (mCtrl.name == "txtFirstMinorNomineeGuardianPan") {
                PANCtrl = "cmdVerifyPANFirstNomineegrd";
                PANChkCtrl = "ChkFirstNomineeGrdPan";
            }
            else if (mCtrl.name == "txtSecondNomineePan") {
                PANCtrl = "cmdVerifyPANSecNominee";
                PANChkCtrl = "ChkSecondNomineePan";
            }
            else if (mCtrl.name == "txtSecondMinorNomineeGuardianPan") {
                PANCtrl = "cmdVerifyPANSecNomineegrd";
                PANChkCtrl = "ChkSecNomineeGrdPan";
            }
            else if (mCtrl.name == "txtThirdNomineePan") {
                PANCtrl = "cmdVerifyPANThrdNominee";
                PANChkCtrl = "chkThirdNomineePanNo";
            }
            else if (mCtrl.name == "txtThirdMinorNomineeGuardianPan") {
                PANCtrl = "cmdVerifyPANThrdNomineegrd";
                PANChkCtrl = "ChkThrdNomineeGrdPan";
            }

            document.getElementById(PANCtrl).disabled = false;
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
            if (ValidatePANOnline == "Y") {
                document.getElementById(PANChkCtrl).checked = false;
                document.getElementById(PANChkCtrl).disabled = true;
            }
        }

        // Verify PAN
        function cmdVerifyPAN_onclick(mCtrl) {
            //SBI CAP
            var PANCtrl = "";
            var PANHlderName = "";
            var PANChkCtrl = "";
            var ValidPAN = false;
            var PANDOBCtrl = "";

            //IBL PAN
            //1st Holder
            if (mCtrl.name == "cmdVerifyPANFst") {
                if (document.all("txtFstHolderName").value.trim() == "") {
                    alert("First Holder name on Pan Card required");
                    return false;
                }
                //18th March 2025 | ManojK | Issue fixation for Incorrect validation while PAN verification of HUF account - DOB is not considered for HUF account instead date of formattion is validated with PAN no and Name on PAN
                if (document.all("lstAccntType").value != 16) {
                    if (document.all("txtHolderDOB").value.trim() == "dd/mm/yyyy") {
                        alert("First Holder DOB required");
                        return false;
                    }
                }
                else
                {
                    if (document.all("txtRBIApprovalDate").value.trim() == "dd/mm/yyyy") {
                        alert("Date of Formation required");
                        return false;
                    }
                }

                
                
            }            

            //2nd Holder
            if (mCtrl.name == "cmdVerifyPANSec") {
                if (document.all("txtSecHldrName").value.trim() == "") {
                    alert("Second Holder name on Pan Card required");
                    return false;
                } 

                if (document.all("txtSecHldrDOB").value.trim() == "dd/mm/yyyy") {
                     alert("Second Holder DOB required");
                     return false;
                }
            }

            //3rd Holder
            if (mCtrl.name == "cmdVerifyPANTrd") {
                if (document.all("txtThirdHldrName").value.trim() == "") {
                    alert("Third Holder name on Pan Card required");
                    return false;
                }

                if (document.all("txtTrdHldrDOB").value.trim() == "dd/mm/yyyy") {
                     alert("Third Holder DOB required");
                     return false;
                }
            }

            //IT Pan
            //if (mCtrl.name == "cmdVerifyPANFst1") {
            //    if (document.all("txttxtITPAN").value.trim() == "") {
            //        alert("Name on Pan Card required");
            //        return false;
            //    }
            //}

            //1st Nominee
            if (mCtrl.name == "cmdVerifyPANFirstNominee") {
                if (document.all("txtfirstnominee").value.trim() == "") {
                    alert("Nominee 1 Name on Pan Card required");
                    return false;
                } 

                if (document.all("txtFirstNomineePanDOB").value.trim() == "dd/mm/yyyy") {
                     alert("Nominee 1 DOB required");
                     return false;
                }
            }

            //2nd Nominee
            if (mCtrl.name == "cmdVerifyPANSecNominee") {
                if (document.all("txtsecondnominee").value.trim() == "") {
                    alert("Nominee 2 Name on Pan Card required");
                    return false;
                }

                if (document.all("txtSecondNomineePanDOB").value.trim() == "dd/mm/yyyy") {
                     alert("Nominee 2 DOB required");
                     return false;
                }
            }

            //3rd Nominee
            if (mCtrl.name == "cmdVerifyPANThrdNominee") {
                if (document.all("txtThirdNominee").value.trim() == "") {
                    alert("Nominee 3 Name on Pan Card required");
                    return false;
                }

                if (document.all("txtThirdNomineePanDOB").value.trim() == "dd/mm/yyyy") {
                     alert("Nominee 3 DOB required");
                     return false;
                }
            }

            //1st Guardian
            if (mCtrl.name == "cmdVerifyPANFirstNomineegrd") {
                if (document.all("txtfirstNamenomineegrd").value.trim() == "") {
                    alert("Guardian Name on Pan Card required");
                    return false;
                } 

                if (document.all("txtfirstDOBnomineegrd").value.trim() == "dd/mm/yyyy") {
                     alert("Guardian DOB required");
                     return false;
                }
            }

            //2nd Guardian
            if (mCtrl.name == "cmdVerifyPANSecNomineegrd") {
                if (document.all("txtsecondNamenomineegrd").value.trim() == "") {
                    alert("Guardian Name on Pan Card required");
                    return false;
                }

                if (document.all("txtsecondDOBnomineegrd").value.trim() == "dd/mm/yyyy") {
                     alert("Guardian DOB required");
                     return false;
                }
            }

            //3rd Guardian
            if (mCtrl.name == "cmdVerifyPANThrdNomineegrd") {
                if (document.all("txtthirdNamenomineegrd").value.trim() == "") {
                    alert("Guardian Name on Pan Card required");
                    return false;
                }

                if (document.all("txtthirdDOBnomineegrd").value.trim() == "dd/mm/yyyy") {
                     alert("Guardian DOB required");
                     return false;
                }
            }
            //IBL PAN


            if (mCtrl.name == "cmdVerifyPANFst") {
                PANCtrl = "txtITPANo";
                //PANHlderName = "txtName";
                PANHlderName = "txtFstHolderName";
                PANChkCtrl = "chkFirstHolderPanNo";
                PANDOBCtrl = "txtHolderDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANFst1") {
                PANCtrl = "txtITPANo1";
                PANHlderName = "txtName";
                PANChkCtrl = "chkFirstHolderPanNo1";
            }
            else if (mCtrl.name == "cmdVerifyPANSec") {
                PANCtrl = "txtSecPAN";
                //PANHlderName = "txtSecHolderName";
                PANHlderName = "txtSecHldrName";
                PANChkCtrl = "chkSecondHolderPanNo";                
                PANDOBCtrl = "txtSecHldrDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANTrd") {
                PANCtrl = "txtTrdPAN";
                //PANHlderName = "txtTrdHolderName";
                PANHlderName = "txtThirdHldrName";
                PANChkCtrl = "chkThirdHolderPanNo";
                PANDOBCtrl = "txtTrdHldrDOB";
            }
            // Added By Chadnani

            else if (mCtrl.name == "cmdVerifyPANFirstNominee") {
                PANCtrl = "txtFirstNomineePan";
                PANHlderName = "txtfirstnominee";
                PANChkCtrl = "ChkFirstNomineePan";
                PANDOBCtrl = "txtFirstNomineePanDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANSecNominee") {
                PANCtrl = "txtSecondNomineePan";
                PANHlderName = "txtsecondnominee";
                PANChkCtrl = "ChkSecondNomineePan";
                PANDOBCtrl = "txtSecondNomineePanDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANThrdNominee") {
                PANCtrl = "txtThirdNomineePan";
                PANHlderName = "txtThirdNominee";
                PANChkCtrl = "chkThirdNomineePanNo";
                PANDOBCtrl = "txtThirdNomineePanDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANFirstNomineegrd") {
                PANCtrl = "txtFirstMinorNomineeGuardianPan";
                //PANHlderName = "txtMinorNomGrdName";
                PANChkCtrl = "ChkFirstNomineeGrdPan";
                PANHlderName = "txtfirstNamenomineegrd";
                PANDOBCtrl = "txtfirstDOBnomineegrd";
                
            }
            else if (mCtrl.name == "cmdVerifyPANSecNomineegrd") {
                PANCtrl = "txtSecondMinorNomineeGuardianPan";
                //PANHlderName = "txtSecondMinorNomineeGuardianName";
                PANChkCtrl = "ChkSecNomineeGrdPan";
                PANHlderName = "txtsecondNamenomineegrd";
                PANDOBCtrl = "txtsecondDOBnomineegrd";
            }
            else if (mCtrl.name == "cmdVerifyPANThrdNomineegrd") {
                PANCtrl = "txtThirdMinorNomineeGuardianPan";
                //PANHlderName = "txtThirdMinorNomineeGuardianName";
                PANChkCtrl = "ChkThrdNomineeGrdPan";
                PANHlderName = "txtthirdNamenomineegrd";
                PANDOBCtrl = "txtthirdDOBnomineegrd";
            }
            //End

            var PANNo = document.getElementById(PANCtrl).value;
            var PANHldrName = document.getElementById(PANHlderName).value;
            var PANDOB = document.getElementById(PANDOBCtrl).value;

            if (PANNo != "" && PANNo.length == 10) {
                ValidPAN = ValidatePANOnline(PANNo, 'NSDL', PANHldrName,PANDOB);
                document.getElementById(PANChkCtrl).checked = ValidPAN;
            }
            else {
                alert("Invalid PAN Number, Enter valid PAN Number.");
                document.getElementById(PANCtrl).value = "";
                if (!document.getElementById(PANCtrl).disabled)
                    document.getElementById(PANCtrl).focus();
            }
            //alert("Unable to verify PAN online due to Digital Certificate details are not configured.");	

            mCtrl.disabled = ValidPAN;
        }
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
        //////////////////Added By kajal 0n 13-10-2016

        function OnFirstNomineePanCheck_Click() {
            // jazz
            if (document.all("txtFirstNomineePan").readOnly == true) {
                if (document.all("ChkFirstNomineePan").checked)
                    document.all("ChkFirstNomineePan").checked = false;
                else
                    document.all("ChkFirstNomineePan").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

            if (document.all("txtNGName").value.length == 0) {
                alert("Please Enter Nominee Name.");
                document.all("txtFirstNomineePan").disabled = false;
                return false;
            }
            else {

                if (document.all("ChkFirstNomineePan").checked == true) {
                    document.all("txtFirstNomineePan").disabled = false;
                }
                else {
                    document.all("txtFirstNomineePan").value = "";
                    document.all("txtFirstNomineePan").disabled = true;
                }
                return true;
            }

        }

        function OnSecNomineePanCheck_Click() {
            if (document.all("txtSecondNomineePan").readOnly == true) {
                if (document.all("ChkSecondNomineePan").checked)
                    document.all("ChkSecondNomineePan").checked = false;
                else
                    document.all("ChkSecondNomineePan").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

            if (document.all("txtSecondNomineeName").value.length == 0) {
                alert("Please Enter Nominee Name.");
                document.all("txtSecondNomineePan").disabled = false;
                return false;
            }
            else {

                if (document.all("ChkSecondNomineePan").checked == true) {
                    document.all("txtSecondNomineePan").disabled = false;
                }
                else {
                    document.all("txtSecondNomineePan").value = "";
                    document.all("txtSecondNomineePan").disabled = true;
                }
                return true;
            }

        }
        function OnThrdNomineePanCheck_Click() {
            if (document.all("txtThirdNomineePan").readOnly == true) {
                if (document.all("chkThirdNomineePanNo").checked)
                    document.all("chkThirdNomineePanNo").checked = false;
                else
                    document.all("chkThirdNomineePanNo").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

            if (document.all("txtThirdNomineeName").value.length == 0) {
                alert("Please Enter Nominee Name.");
                document.all("txtThirdNomineePan").disabled = false;
                return false;
            }
            else {

                if (document.all("chkThirdNomineePanNo").checked == true) {
                    document.all("txtThirdNomineePan").disabled = false;
                }
                else {
                    document.all("txtThirdNomineePan").value = "";
                    document.all("txtThirdNomineePan").disabled = true;
                }
                return true;
            }

        }

        function OnFirstNomineeGrdPanCheck_Click() {
            if (document.all("txtFirstMinorNomineeGuardianPan").readOnly == true) {
                if (document.all("ChkFirstNomineeGrdPan").checked)
                    document.all("ChkFirstNomineeGrdPan").checked = false;
                else
                    document.all("ChkFirstNomineeGrdPan").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

            if (document.all("txtMinorNomGrdName").value.length == 0) {
                alert("Please Enter Minor Nominee Guardian Name.");
                document.all("txtFirstMinorNomineeGuardianPan").disabled = false;
                return false;
            }
            else {
                if (document.all("ChkFirstNomineeGrdPan").checked == true) {
                    document.all("txtFirstMinorNomineeGuardianPan").disabled = false;
                }
                else {
                    document.all("txtFirstMinorNomineeGuardianPan").value = "";
                    document.all("txtFirstMinorNomineeGuardianPan").disabled = true;
                }
                return true;
            }

        }

        function OnSecNomineeGrdPanCheck_Click() {
            if (document.all("txtSecondMinorNomineeGuardianPan").readOnly == true) {
                if (document.all("ChkSecNomineeGrdPan").checked)
                    document.all("ChkSecNomineeGrdPan").checked = false;
                else
                    document.all("ChkSecNomineeGrdPan").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

            if (document.all("txtSecondMinorNomineeGuardianName").value.length == 0) {
                alert("Please Enter Minor Nominee Guardian Name.");
                document.all("txtSecondMinorNomineeGuardianPan").disabled = false;
                return false;
            }
            else {

                if (document.all("ChkSecNomineeGrdPan").checked == true) {
                    document.all("txtSecondMinorNomineeGuardianPan").disabled = false;
                }
                else {
                    document.all("txtSecondMinorNomineeGuardianPan").value = "";
                    document.all("txtSecondMinorNomineeGuardianPan").disabled = true;
                }
                return true;
            }

        }

        function OnThrdNomineegrdPanCheck_Click() {
            if (document.all("txtThirdMinorNomineeGuardianPan").readOnly == true) {
                if (document.all("ChkThrdNomineeGrdPan").checked)
                    document.all("ChkThrdNomineeGrdPan").checked = false;
                else
                    document.all("ChkThrdNomineeGrdPan").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

            if (document.all("txtThirdMinorNomineeGuardianName").value.length == 0) {
                alert("Please Enter Minor Nominee Guardian Name.");
                document.all("txtThirdMinorNomineeGuardianPan").disabled = false;
                return false;
            }
            else {

                if (document.all("ChkThrdNomineeGrdPan").checked == true) {
                    document.all("txtThirdMinorNomineeGuardianPan").disabled = false;
                }
                else {
                    document.all("txtThirdMinorNomineeGuardianPan").value = "";
                    document.all("txtThirdMinorNomineeGuardianPan").disabled = true;
                }
                return true;
            }

        }
        function ckhSecGetParAddress_Click() {
            if (document.all("ckhSecGetParAddress").checked) {
                document.all("chkSecHldrGetCoAddress").checked = false;
                document.all("txtSecAddrBuild").value
                    = document.all("txtLAddress1").value;
                document.all("txtSecStreet").value
                    = document.all("txtLAddress2").value;
                document.all("txtSecLocality").value
                    = document.all("txtLAddress3").value;
                document.all("txtSecCity").value
                    = document.all("txtLAddress4").value;

                //SBI CAP
                SetValueForDropDown("ddlSecCity", document.getElementById("ddlLAddress4").value);
                //PMLA
                SetValueForDropDown("ddlSecCountry", document.getElementById("ddlLCountry").value);

                document.all("txtSecPin").value
                    = document.all("txtLPIN").value;

                document.all("txtSecPhone").value
                    = document.all("txtLPhone").value;
                document.all("chkSecSMSFlag").checked
                    = document.all("chkFstSMSFlag").checked;
                //Added by Chandani
                document.all("txtSecMobileNo").value
                    = document.all("txtFstMobileNo").value;
                document.all("txtSecEmailId").value
                    = document.all("txtEmail").value;
                document.all("txtAlternateSecondHolderEmail").value
                    = document.all("txtAlternateFirstHolderEmail").value;

            }
            else {
                document.all("txtSecAddrBuild").value = "";
                document.all("txtSecStreet").value = "";
                document.all("txtSecLocality").value = "";
                document.all("txtSecCity").value = "";
                document.all("txtSecPin").value = "";
                document.all("txtSecPhone").value = "";
                document.all("txtSecMobileNo").value = "";
                SetValueForDropDown("ddlSecCity", "");
                document.all("ddlSecCountry").value = "";
                document.all("chkSecSMSFlag").checked = false;
                document.all("txtSecEmailId").value = "";
                document.all("txtAlternateSecondHolderEmail").value = "";
            }
        }

        function chkSecHldrGetCoAddress_Click() {
            if (document.all("chkSecHldrGetCoAddress").checked) {
                document.all("ckhSecGetParAddress").checked = false;
                document.all("txtSecAddrBuild").value
                    = document.all("txtFAddress1").value;
                document.all("txtSecStreet").value
                    = document.all("txtFAddress2").value;
                document.all("txtSecLocality").value
                    = document.all("txtFAddress3").value;
                document.all("txtSecCity").value
                    = document.all("txtFAddress4").value;
                document.all("txtSecPin").value
                    = document.all("txtFZIP").value;

                document.all("txtSecPhone").value
                    = document.all("txtFPhone").value;

                //SBI CAP
                SetValueForDropDown("ddlSecCity", document.getElementById("ddlFAddress4").value);
                //PMLA
                SetValueForDropDown("ddlSecCountry", document.getElementById("ddlFCountry").value);

            }
            else {
                document.all("txtSecAddrBuild").value = "";
                document.all("txtSecStreet").value = "";
                document.all("txtSecLocality").value = "";
                document.all("txtSecCity").value = "";
                document.all("txtSecPin").value = "";
                document.all("txtSecPhone").value = "";
                document.all("txtSecMobileNo").value = "";
                document.all("ddlSecCountry").value = "";
                SetValueForDropDown("ddlSecCity", "");
                document.all("chkSecSMSFlag").checked = false;
            }
        }

        function chkThrdHldrGetCoAddress_Click() {
            if (document.all("chkThrdHldrGetCoAddress").checked) {
                document.all("ckhThrdGetParAddress").checked = false;
                document.all("txtThrdAddrBuild").value
                    = document.all("txtFAddress1").value;
                document.all("txtThrdStreet").value
                    = document.all("txtFAddress2").value;
                document.all("txtThrdlocality").value
                    = document.all("txtFAddress3").value;
                document.all("txtThrdCity").value
                    = document.all("txtFAddress4").value;
                document.all("txtThrdPin").value
                    = document.all("txtFZIP").value;

                //SBI CAP
                SetValueForDropDown("ddlThrdCity", document.getElementById("ddlFAddress4").value);
                //PMLA
                SetValueForDropDown("ddlThrdCountry", document.getElementById("ddlFCountry").value);

                document.all("txtThrdPhone").value
                    = document.all("txtFPhone").value;


            }
            else {
                document.all("txtThrdAddrBuild").value = "";
                document.all("txtThrdStreet").value = "";
                document.all("txtThrdlocality").value = "";
                document.all("txtThrdCity").value = "";
                document.all("txtThrdPin").value = "";
                document.all("txtThrdPhone").value = "";
                document.all("txtTrdMobileNo").value = "";
                document.all("ddlThrdCountry").value = "";
                SetValueForDropDown("ddlThrdCity", "");
                document.all("chkTrdSMSFlag").checked = false;
            }
        }

        function ckhThrdGetParAddress_Click() {
            if (document.all("ckhThrdGetParAddress").checked) {
                document.all("chkThrdHldrGetCoAddress").checked = false;
                document.all("txtThrdAddrBuild").value
                    = document.all("txtLAddress1").value;
                document.all("txtThrdStreet").value
                    = document.all("txtLAddress2").value;
                document.all("txtThrdlocality").value
                    = document.all("txtLAddress3").value;
                document.all("txtThrdCity").value
                    = document.all("txtLAddress4").value;

                //SBI CAP
                SetValueForDropDown("ddlThrdCity", document.getElementById("ddlLAddress4").value);
                //PMLA
                SetValueForDropDown("ddlThrdCountry", document.getElementById("ddlLCountry").value);

                document.all("txtThrdPin").value
                    = document.all("txtLPIN").value;

                document.all("txtThrdPhone").value
                    = document.all("txtLPhone").value;

                document.all("chkTrdSMSFlag").checked
                    = document.all("chkFstSMSFlag").checked;


                document.all("txtTrdMobileNo").value
                    = document.all("txtFstMobileNo").value;
                document.all("txtTrdEmailId").value
                    = document.all("txtEmail").value;
                document.all("txtAlternateThirdHolderEmail").value
                    = document.all("txtAlternateFirstHolderEmail").value;

            }
            else {
                document.all("txtThrdAddrBuild").value = "";
                document.all("txtThrdStreet").value = "";
                document.all("txtThrdlocality").value = "";
                document.all("txtThrdCity").value = "";
                document.all("txtThrdPin").value = "";
                document.all("txtThrdPhone").value = "";
                document.all("txtTrdMobileNo").value = "";
                document.all("ddlThrdCountry").value = "";
                SetValueForDropDown("ddlThrdCity", "");
                document.all("chkTrdSMSFlag").checked = false;
                document.all("txtTrdEmailId").value = "";
                document.all("txtAlternateThirdHolderEmail").value = "";
            }
        }

        //If optGuardian checked 
        function optMinorGuardian_Click() {

            document.all("txtSecHolderName").value = "";
            document.all("txtSecFHName").value = "";
            document.all("txtSecAddrBuild").value = "";
            document.all("txtSecStreet").value = "";
            document.all("txtSecLocality").value = "";
            document.all("txtSecCity").value = "";
            document.all("txtSecPin").value = "";
            document.all("txtSecPhone").value = "";
            document.all("txtSecMobileNo").value = "";

            document.all("txtAadharIdSecondHolder").value = "";
            document.all("txtAadharVaultRefSecHolder").value = "";
            document.all("txtNameAsAadharSecHolder").value = "";
            document.all("txtSecHldrDOB").value = "dd/mm/yyyy";
            document.all("ddlSecCountry").value = "";

            document.all("chkSecSMSFlag").checked = false;

            document.all("txtTrdHolderName").value = "";
            document.all("txtTrdFHName").value = "";
            document.all("txtThrdAddrBuild").value = "";
            document.all("txtThrdStreet").value = "";
            document.all("txtThrdlocality").value = "";
            document.all("txtThrdCity").value = "";
            document.all("txtThrdPin").value = "";
            document.all("txtThrdPhone").value = "";

            document.all("txtAadharIdThirdHolder").value = "";
            document.all("txtAadharVaultRefThrdHolder").value = "";
            document.all("txtNameAsAadharThrdHolder").value = "";
            document.all("txtTrdHldrDOB").value = "dd/mm/yyyy";
            document.all("ddlThrdCountry").value = "";

            document.all("txtTrdMobileNo").value = "";
            document.all("chkTrdSMSFlag").checked = false;
        }


        function cmdKYCCompliance_click() {

            var OArg = new Object();

            var strClientId = document.all("lblClient").innerText;
            var obj = new String();

            //alert(document.all("hdnSelectedItem").value);
            if (document.all("hdnSelectedItem").value == 0) {
                alert("KYC Compliance is allowed only for registered accounts.");
                return;
            }
            strClientId = strClientId.substring(8, 16);

            OArg.ClientId = strClientId;
            OArg.AcctId = document.all("hdnSelectedItem").value;
            OArg.FirstHolderName = document.all("txtName").value;
            OArg.SecondHolderName = document.all("txtSecHolderName").value;
            OArg.ThirdHolderName = document.all("txtTrdHolderName").value;
            OArg.AcctType = "INDI";

            window.showModalDialog("FrameKYCComplianceDetails.htm", OArg, "dialogHeight:550px;dialogWidth:600px");

        }

        function lstRelation_onChange() {
            if (document.all("lstRelation").value == "1" || document.all("lstRelation").value == "2" ||
                document.all("lstRelation").value == "3" || document.all("lstRelation").value == "4" ||
                document.all("lstRelation").value == "16" || document.all("lstRelation").value == "17" ||
                document.all("lstRelation").value == "20" || document.all("lstRelation").value == "21"

            ) {
                document.all("chkMinor").checked = false;
                document.all("chkMinor").disabled = true;
                //ManojK | 2nd Dec 2025 | 10Nom - For minor nominee incapacitation flag cannot be marked
                document.all("ChkFirstNomineeIncapacitationFlag").disabled = false;
                document.all("pnlMinorNomineeGuardianDetails").style.display = "none";
            }
            else {
                document.all("chkMinor").disabled = false;
            }
        }
        // Added by Chandani 
        function ddlSecondNomineeRelationshipCode_onChange() {
            if (document.all("ddlSecondNomineeRelationshipCode").value == "1" || document.all("ddlSecondNomineeRelationshipCode").value == "2" ||
                document.all("ddlSecondNomineeRelationshipCode").value == "3" || document.all("ddlSecondNomineeRelationshipCode").value == "4" ||
                document.all("ddlSecondNomineeRelationshipCode").value == "16" || document.all("ddlSecondNomineeRelationshipCode").value == "17" ||
                document.all("ddlSecondNomineeRelationshipCode").value == "20" || document.all("ddlSecondNomineeRelationshipCode").value == "21") {
                document.all("chkSecondNomineeIsMinor").checked = false;
                document.all("chkSecondNomineeIsMinor").disabled = true;
                document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
                //ManojK | 2nd Dec 2025 | 10Nom - For minor nominee incapacitation flag cannot be marked
                document.all("ChkSecNomineeIncapacitationFlag").disabled = false;
            }
            else {
                document.all("chkSecondNomineeIsMinor").disabled = false;
            }

        }
        function ddlThirdNomineeRelationshipCode_onChange() {
            if (document.all("ddlThirdNomineeRelationshipCode").value == "1" || document.all("ddlThirdNomineeRelationshipCode").value == "2" ||
                document.all("ddlThirdNomineeRelationshipCode").value == "3" || document.all("ddlThirdNomineeRelationshipCode").value == "4" ||
                document.all("ddlThirdNomineeRelationshipCode").value == "16" || document.all("ddlThirdNomineeRelationshipCode").value == "17" ||
                document.all("ddlThirdNomineeRelationshipCode").value == "20" || document.all("ddlThirdNomineeRelationshipCode").value == "21") {
                document.all("chkThirdNomineeIsMinor").checked = false;
                document.all("chkThirdNomineeIsMinor").disabled = true;
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
                //ManojK | 2nd Dec 2025 | 10Nom - For minor nominee incapacitation flag cannot be marked
                document.all("ChkThirdNomineeIncapacitationFlag").disabled = false;
            }
            else {
                document.all("chkThirdNomineeIsMinor").disabled = false;
            }

        }
        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
        function ddlpanflag_onChange() {
            if (document.all("ddlpanflag").value == "N" || document.all("ddlPANFlag2ndholder").value == "N" || document.all("ddlPANFlag3rdholder").value == "N" ) {
                alert("Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.");
            }
          
        }
        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END

        function txtName_OnChange() {
            if (trim(document.all("txtName").value) == "") {
                document.all("chkFirstHolderAuthFlag").checked = false;
            }
            if (!ValidateName(document.all("txtName").value)) {
                alert("Invalid Name");
                document.all("txtName").value = "";
                document.all("txtName").focus();
            }

        }
        function txtShortName_OnChange() {
            if (!ValidateName(document.all("txtShortName").value)) {
                alert("Invalid Short Name");
                document.all("txtShortName").value = "";
                document.all("txtShortName").focus();
            }

        }

        function txtHolderFHName_OnChange() {
            if (!ValidateName(document.all("txtHolderFHName").value)) {
                alert("Invalid Name");
                document.all("txtHolderFHName").value = "";
                document.all("txtHolderFHName").focus();
            }
            //ValidateName(document.all("txtHolderFHName").value);
        }
        function txtContactPerson_OnChange() {
            if (!ValidateName(document.all("txtContactPerson").value)) {
                alert("Invalid Name");
                document.all("txtContactPerson").value = "";
                document.all("txtContactPerson").focus();
            }
            //ValidateName(document.all("txtContactPerson").value);
        }
        function txtSecHolderName_OnChange() {
            if (trim(document.all("txtSecHolderName").value) == "") {
                document.all("chkSecondHolderAuthFlag").checked = false;
                document.all("txtCustIdSecondHolder").readOnly = "readOnly";
                document.all("txtCustIdSecondHolder").value = "";
            }
            if (!ValidateName(document.all("txtSecHolderName").value)) {
                alert("Invalid Name");
                document.all("txtSecHolderName").value = "";
                document.all("txtSecHolderName").focus();
            }
            else {
                document.all("txtCustIdSecondHolder").readOnly = false;
            }
            //ValidateName(document.all("txtSecHolderName").value);
        }
        function txtSecFHName_OnChange() {
            if (!ValidateName(document.all("txtSecFHName").value)) {
                alert("Invalid Name");
                document.all("txtSecFHName").value = "";
                document.all("txtSecFHName").focus();
            }
            //ValidateName(document.all("txtSecFHName").value);
        }
        function txtTrdHolderName_OnChange() {
            if (trim(document.all("txtTrdHolderName").value) == "") {
                document.all("chkThirdHolderAuthFlag").checked = false;
                document.all("txtCustIdThirdHolder").readOnly = "readOnly";
                document.all("txtCustIdThirdHolder").value = "";
            }
            if (!ValidateName(document.all("txtTrdHolderName").value)) {
                alert("Invalid Name");
                document.all("txtTrdHolderName").value = "";
                document.all("txtTrdHolderName").focus();
            }
            else {
                document.all("txtCustIdThirdHolder").readOnly = false;
            }
            //ValidateName(document.all("txtTrdHolderName").value);
        }
        function txtTrdFHName_OnChange() {
            if (!ValidateName(document.all("txtTrdFHName").value)) {
                alert("Invalid Name");
                document.all("txtTrdFHName").value = "";
                document.all("txtTrdFHName").focus();
            }
            //ValidateName(document.all("txtTrdFHName").value);
        }
        function txtBnkName_OnChange() {
            if (!ValidateName(document.all("txtBnkName").value)) {
                alert("Invalid Bank Name");
                document.all("txtBnkName").value = "";
                document.all("txtBnkName").focus();
            }
            //ValidateName(document.all("txtBnkName").value);
        }

        function txtMinorNomGrdName_onChange() {
            if (!ValidateName(document.all("txtMinorNomGrdName").value)) {
                alert("Invalid Guardian Name");
                document.all("txtMinorNomGrdName").value = "";
                document.all("txtMinorNomGrdName").focus();
            }
        }

        function txtMinorNomGrdAdd4_onChange() {
            if (!ValidateName(document.all("txtMinorNomGrdAdd4").value)) {
                alert("Invalid Guardian City");
                document.all("txtMinorNomGrdAdd4").value = "";
                document.all("txtMinorNomGrdAdd4").focus();
            }
        }

        function txtMinorHldrNomAdd4_onChange() {
            if (!ValidateName(document.all("txtMinorHldrNomAdd4").value)) {
                alert("Invalid Minor Holder's Nominee City");
                document.all("txtMinorHldrNomAdd4").value = "";
                document.all("txtMinorHldrNomAdd4").focus();
            }
        }

        function txtNGName_onChange() {
            if (!ValidateName(document.all("txtNGName").value)) {
                alert("Invalid Nominee Name");
                document.getElementById("txtNGName").value = "";
                document.getElementById("txtNGName").focus();
            }
        }

        function txtNGAddress4_onChange() {
            if (!ValidateName(document.all("txtNGAddress4").value)) {
                alert("Invalid Nominee City");
                document.all("txtNGAddress4").value = "";
                document.all("txtNGAddress4").focus();
            }
        }

        function txtAadharIdFirstHolder_OnChange() {
            if (document.all("txtAadharIdFirstHolder").value != "") {
                document.all("txtNameAsAadharFirstHolder").disabled = false;
                if (document.all("hdnCommand").value != "VIEW") {
                    document.all("chkShareAadharDetailsFrstHolder").disabled = false;
                    document.all("chkFrstHldrAadharAuthUIDAI").disabled = false;
                }
                document.all("txtAadharVaultRefFirstHolder").disabled = false;
                document.all("ddlFrstHldrReasonofAdhrNonupdate").disabled = true;
            }
            else {
                document.all("txtNameAsAadharFirstHolder").disabled = true;
                if (document.all("hdnCommand").value != "VIEW") {
                    document.all("chkShareAadharDetailsFrstHolder").disabled = true;
                    document.all("chkFrstHldrAadharAuthUIDAI").disabled = true;
                }
                document.all("txtAadharVaultRefFirstHolder").disabled = true;
                document.all("ddlFrstHldrReasonofAdhrNonupdate").disabled = false;
            }
        }
        function txtAadharIdSecondHolder_OnChange() {
            if (document.all("txtAadharIdSecondHolder").value != "") {
                if (document.all("hdnCommand").value == "VIEW") {
                    document.all("txtNameAsAadharSecHolder").disabled = true;
                    document.all("chkShareAadharDetailsSecHolder").disabled = true;
                    //document.all("txtAadharVaultRefSecHolder").disabled = true;
                    document.all("chkSecHldrAadharAuthUIDAI").disabled = true;
                    document.all("ddlSecHldrReasonofAdhrNonupdate").disabled = false;
                }
                else {
                    document.all("txtNameAsAadharSecHolder").disabled = false;
                    document.all("chkShareAadharDetailsSecHolder").disabled = false;
                    document.all("txtAadharVaultRefSecHolder").disabled = false;
                    document.all("chkSecHldrAadharAuthUIDAI").disabled = false;
                    document.all("ddlSecHldrReasonofAdhrNonupdate").disabled = true;
                }

            }
            else {
                document.all("txtNameAsAadharSecHolder").disabled = true;
                document.all("chkShareAadharDetailsSecHolder").disabled = true;
                //document.all("txtAadharVaultRefSecHolder").disabled = true;
                document.all("chkSecHldrAadharAuthUIDAI").disabled = true;
                document.all("ddlSecHldrReasonofAdhrNonupdate").disabled = false;
            }
        }

        function txtAadharIdThirdHolder_OnChange() {
            if (document.all("txtAadharIdThirdHolder").value != "") {
                if (document.all("hdnCommand").value == "VIEW") {
                    document.all("txtNameAsAadharThrdHolder").disabled = true;
                    document.all("chkShareAadharDetailsThrdHolder").disabled = true;
                    document.all("txtAadharVaultRefThrdHolder").disabled = true;
                    document.all("chkThrdHldrAadharAuthUIDAI").disabled = true;
                    document.all("ddlthrdHldrReasonofAdhrNonupdate").disabled = true;
                }
                else {
                    document.all("txtNameAsAadharThrdHolder").disabled = false;
                    document.all("chkShareAadharDetailsThrdHolder").disabled = false;
                    document.all("txtAadharVaultRefThrdHolder").disabled = false;
                    document.all("chkThrdHldrAadharAuthUIDAI").disabled = false;
                    document.all("ddlthrdHldrReasonofAdhrNonupdate").disabled = true;
                }
            }
            else {
                document.all("txtNameAsAadharThrdHolder").disabled = true;
                document.all("chkShareAadharDetailsThrdHolder").disabled = true;
                //document.all("txtAadharVaultRefThrdHolder").disabled = true;
                document.all("chkThrdHldrAadharAuthUIDAI").disabled = true;
                document.all("ddlthrdHldrReasonofAdhrNonupdate").disabled = false;
            }
        }
        // Start Validation For Second Nominee & Guardian Added By Balaji on 01/10/2016
        function DisableSharePercentEqualityFlag_onChange() {
            if ((document.all("txtFirstNomineeSharePercentage").value != "") || (document.all("txtSecondNomineeSharePercentage").value != "") || (document.all("txtThirdNomineeSharePercentage").value != "")) {
                document.all("chkSharePercentageEqualityFlag").disabled = true;

            }
            else {
                document.all("chkSharePercentageEqualityFlag").disabled = false;
            }
        }

        function ddlLCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlLCountry").value != "356") {
                    document.all("ddlLState").value = " ";
                    document.all("ddlLState").disabled = true;
                }
                else {
                    document.all("ddlLState").value = "27";
                    document.all("ddlLState").disabled = false;
                }
            }
        }
        function ddlFCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlFCountry").value != "356") {
                    document.all("ddlCState").value = " ";
                    document.all("ddlCState").disabled = true;
                }
                else {
                    document.all("ddlCState").value = "27";
                    document.all("ddlCState").disabled = false;
                }
            }
        }
  function ddlFNMCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlFNMCountry").value != "356") {
                    document.all("ddlFNMState").value = " ";
                    document.all("ddlFNMState").disabled = true;
                }
                else {
                    document.all("ddlFNMState").value = "27";
                    document.all("ddlFNMState").disabled = false;
                }
            }
        }
        function ddlSeconfNomineeCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlSeconfNomineeCountry").value != "356") {
                    document.all("ddlSecondfNomineeState").value = " ";
                    document.all("ddlSecondfNomineeState").disabled = true;
                }
                else {
                    document.all("ddlSecondfNomineeState").value = "27";
                    document.all("ddlSecondfNomineeState").disabled = false;
                }
            }
        }
        function ddlThirdfNomineeCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlThirdfNomineeCountry").value != "356") {
                    document.all("ddlThirdfNomineeState").value = " ";
                    document.all("ddlThirdfNomineeState").disabled = true;
                }
                else {
                    document.all("ddlThirdfNomineeState").value = "27";
                    document.all("ddlThirdfNomineeState").disabled = false;
                }
            }
        }
         // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
        function ddlFNMGaCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlFNMGaCountry").value != "356") {
                    document.all("ddlFNMGaState").value = " ";
                    document.all("ddlFNMGaState").disabled = true;
                }
                else {
                    document.all("ddlFNMGaState").value = "27";
                    document.all("ddlFNMGaState").disabled = false;
                }
            }
        }

        function ddlSecNomineeGrdCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlSecNomineeGrdCountry").value != "356") {
                    document.all("ddlSecNomineeGrdState").value = " ";
                    document.all("ddlSecNomineeGrdState").disabled = true;
                }
                else {
                    document.all("ddlSecNomineeGrdState").value = "27";
                    document.all("ddlSecNomineeGrdState").disabled = false;
                }
            }
        }

        function ddlThrdNomineeGrdCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlThrdNomineeGrdCountry").value != "356") {
                    document.all("ddlThrdNomineeGrdState").value = " ";
                    document.all("ddlThrdNomineeGrdState").disabled = true;
                }
                else {
                    document.all("ddlThrdNomineeGrdState").value = "27";
                    document.all("ddlThrdNomineeGrdState").disabled = false;
                }
            }
        }

        function ddlNGCountry_onchange() {
            if (document.all("hdnCommand").value == "ADD" || document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlNGCountry").value != "356") {
                    document.all("ddlNGState").value = " ";
                    document.all("ddlNGState").disabled = true;
                }
                else {
                    document.all("ddlNGState").value = "27";
                    document.all("ddlNGState").disabled = false;
                }
            }
        }
         // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
        function txtSecondNomineeName_onChange() {

            if (!ValidateName(document.all("txtSecondNomineeName").value)) {
                alert("Invalid Nominee Name");
                document.getElementById("txtSecondNomineeName").value = "";
                document.getElementById("txtSecondNomineeName").focus();

            }
        }
        function txtSecondNomineeAddress1_onChange() {
            if (!ValidateName(document.all("txtSecondNomineeAddress1").value)) {
                alert("Invalid Nominee Address 1");
                document.getElementById("txtSecondNomineeAddress1").value = "";
                document.getElementById("txtSecondNomineeAddress1").focus();
            }
        }
        function txtSecondNomineeAddress2_onChange() {
            if (!ValidateName(document.all("txtSecondNomineeAddress2").value)) {
                alert("Invalid Nominee Address 2");
                document.getElementById("txtSecondNomineeAddress2").value = "";
                document.getElementById("txtSecondNomineeAddress2").focus();
            }
        }
        function txtSecondNomineeAddress3_onChange() {
            if (!ValidateName(document.all("txtSecondNomineeAddress3").value)) {
                alert("Invalid Nominee Address 3");
                document.getElementById("txtSecondNomineeAddress3").value = "";
                document.getElementById("txtSecondNomineeAddress3").focus();
            }
        }
        function txtSecondNomineeAddress4_onChange() {
            if (!ValidateName(document.all("txtSecondNomineeAddress4").value)) {
                alert("Invalid Nominee City");
                document.getElementById("txtSecondNomineeAddress4").value = "";
                document.getElementById("txtSecondNomineeAddress4").focus();
            }
        }

        function txtSecondMinorNomineeGuardianName_onChange() {
            if (!ValidateName(document.all("txtSecondMinorNomineeGuardianName").value)) {
                alert("Invalid Guardian Name");
                document.getElementById("txtSecondMinorNomineeGuardianName").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianName").focus();
            }
        }
        function txtSecondMinorNomineeGuardianAddr1_onChange() {
            if (!ValidateName(document.all("txtSecondMinorNomineeGuardianAddr1").value)) {
                alert("Invalid Nominee Address 1");
                document.getElementById("txtSecondMinorNomineeGuardianAddr1").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianAddr1").focus();
            }
        }
        function txtSecondMinorNomineeGuardianAddr2_onChange() {
            if (!ValidateName(document.all("txtSecondMinorNomineeGuardianAddr2").value)) {
                alert("Invalid Nominee Address 2");
                document.getElementById("txtSecondMinorNomineeGuardianAddr2").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianAddr2").focus();
            }
        }
        function txtSecondMinorNomineeGuardianAddr3_onChange() {
            if (!ValidateName(document.all("txtSecondMinorNomineeGuardianAddr3").value)) {
                alert("Invalid Nominee Address 3");
                document.getElementById("txtSecondMinorNomineeGuardianAddr3").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianAddr3").focus();
            }
        }
        function txtSecondMinorNomineeGuardianAddr4_onChange() {
            if (!ValidateName(document.all("txtSecondMinorNomineeGuardianAddr4").value)) {
                alert("Invalid Guardian City");
                document.getElementById("txtSecondMinorNomineeGuardianAddr4").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianAddr4").focus();
            }
        }
        // Validation For Third Nominee & Guardian Added By Balaji on 03/10/2016
        function txtThirdNomineeName_onChange() {
            if (!ValidateName(document.all("txtThirdNomineeName").value)) {
                alert("Invalid Nominee Name");
                document.getElementById("txtThirdNomineeName").value = "";
                document.getElementById("txtThirdNomineeName").focus();
            }
        }
        function txtThirdNomineeAddress1_onChange() {
            if (!ValidateName(document.all("txtThirdNomineeAddress1").value)) {
                alert("Invalid Nominee Address 1");
                document.getElementById("txtThirdNomineeAddress1").value = "";
                document.getElementById("txtThirdNomineeAddress1").focus();
            }
        }
        function txtThirdNomineeAddress2_onChange() {
            if (!ValidateName(document.all("txtThirdNomineeAddress2").value)) {
                alert("Invalid Nominee Address 2");
                document.getElementById("txtThirdNomineeAddress2").value = "";
                document.getElementById("txtThirdNomineeAddress2").focus();
            }
        }
        function txtThirdNomineeAddress3_onChange() {
            if (!ValidateName(document.all("txtThirdNomineeAddress3").value)) {
                alert("Invalid Nominee Address 3");
                document.getElementById("txtThirdNomineeAddress3").value = "";
                document.getElementById("txtThirdNomineeAddress3").focus();
            }
        }
        function txtThirdNomineeAddress4_onChange() {
            if (!ValidateName(document.all("txtThirdNomineeAddress4").value)) {
                alert("Invalid Nominee City");
                document.getElementById("txtThirdNomineeAddress4").value = "";
                document.getElementById("txtThirdNomineeAddress4").focus();
            }
        }

        function txtThirdMinorNomineeGuardianName_onChange() {
            if (!ValidateName(document.all("txtThirdMinorNomineeGuardianName").value)) {
                alert("Invalid Guardian Name");
                document.getElementById("txtThirdMinorNomineeGuardianName").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianName").focus();
            }
        }
        function txtThirdMinorNomineeGuardianAddr1_onChange() {
            if (!ValidateName(document.all("txtThirdMinorNomineeGuardianAddr1").value)) {
                alert("Invalid Nominee Address 1");
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").focus();
            }
        }
        function txtThirdMinorNomineeGuardianAddr2_onChange() {
            if (!ValidateName(document.all("txtThirdMinorNomineeGuardianAddr2").value)) {
                alert("Invalid Nominee Address 2");
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").focus();
            }
        }
        function txtThirdMinorNomineeGuardianAddr3_onChange() {
            if (!ValidateName(document.all("txtThirdMinorNomineeGuardianAddr3").value)) {
                alert("Invalid Nominee Address 3");
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").focus();
            }
        }
        function txtThirdMinorNomineeGuardianAddr4_onChange() {
            if (!ValidateName(document.all("txtThirdMinorNomineeGuardianAddr4").value)) {
                alert("Invalid Guardian City");
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").focus();
            }
        }

        function chkSharePercentageEqualityFlag_onClick() {
            if (document.all("chkSharePercentageEqualityFlag").checked) {
                document.all("txtFirstNomineeSharePercentage").value = "";
                document.all("txtSecondNomineeSharePercentage").value = "";
                document.all("txtThirdNomineeSharePercentage").value = "";
                document.all("txtFirstNomineeSharePercentage").disabled = true;
                document.all("txtSecondNomineeSharePercentage").disabled = true;
                document.all("txtThirdNomineeSharePercentage").disabled = true;
            }
            else {
                document.all("txtFirstNomineeSharePercentage").disabled = false;
                document.all("txtSecondNomineeSharePercentage").disabled = false;
                document.all("txtThirdNomineeSharePercentage").disabled = false;
            }
        }
        //End
        function txtFAddress4_onChange() {
            if (!ValidateName(document.all("txtFAddress4").value)) {
                alert("Invalid City");
                document.all("txtFAddress4").value = "";
                document.all("txtFAddress4").focus();
            }
        }

        function txtLAddress4_onChange() {
            if (!ValidateName(document.all("txtLAddress4").value)) {
                alert("Invalid City");
                document.all("txtLAddress4").value = "";
                document.all("txtLAddress4").focus();
            }
        }

        function txtSecCity_onChange() {
            if (!ValidateName(document.all("txtSecCity").value)) {
                alert("Invalid City");
                document.all("txtSecCity").value = "";
                document.all("txtSecCity").focus();
            }
        }

        function txtThrdCity_onChange() {
            if (!ValidateName(document.all("txtThrdCity").value)) {
                alert("Invalid City");
                document.all("txtThrdCity").value = "";
                document.all("txtThrdCity").focus();
            }
        }
        function txtNameAsAadharFirstHolder_OnChange() {
            if (!ValidateName(document.all("txtNameAsAadharFirstHolder").value)) {
                alert("Invalid Name");
                document.all("txtNameAsAadharFirstHolder").value = "";
                document.all("txtNameAsAadharFirstHolder").focus();
            }
        }

        function txtNameAsAadharSecHolder_OnChange() {
            if (!ValidateName(document.all("txtNameAsAadharSecHolder").value)) {
                alert("Invalid Name");
                document.all("txtNameAsAadharSecHolder").value = "";
                document.all("txtNameAsAadharSecHolder").focus();
            }
        }

        function txtNameAsAadharThrdHolder_OnChange() {
            if (!ValidateName(document.all("txtNameAsAadharThrdHolder").value)) {
                alert("Invalid Name");
                document.all("txtNameAsAadharThrdHolder").value = "";
                document.all("txtNameAsAadharThrdHolder").focus();
            }
        }

        function chkMinor_onclick(isMinorFlag) {
            if (isMinorFlag == true) {
                document.all("pnlMinorNomineeGuardianDetails").style.display = "inline";
                document.all("txtNomineeDOB").disabled = false;
                //ManojK | 2nd Dec 2025 | 10Nom - For minor nominee incapacitation flag cannot be marked
                document.all("ChkFirstNomineeIncapacitationFlag").disabled = true;
                document.all("ChkFirstNomineeIncapacitationFlag").checked = false;

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails").style.display = "none";
                document.all("txtNomineeDOB").disabled = true;
                document.all("ChkFirstNomineeIncapacitationFlag").disabled = false;
            }
        }
        // Added By Chandani for Second and Third Nominee Minor
        function chkSecondNomineeIsMinor_onclick(isMinorFlagSec) {
            if (isMinorFlagSec == true) {
                document.all("pnlMinorNomineeGuardianDetails2").style.display = "inline";
                document.all("txtSecondNomineeDob").disabled = false;
                if (document.all("chkMinor").checked == true)
                    document.all("chkFirstSecondGuardianSameFlag").disabled = false;
                //ManojK | 2nd Dec 2025 | 10Nom - For minor nominee incapacitation flag cannot be marked
                document.all("ChkSecNomineeIncapacitationFlag").disabled = true;
                document.all("ChkSecNomineeIncapacitationFlag").checked = false;

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
                document.all("txtSecondNomineeDob").disabled = true;
                document.all("chkFirstSecondGuardianSameFlag").checked = false;
                document.all("chkFirstSecondGuardianSameFlag").disabled = true;
                document.all("ChkSecNomineeIncapacitationFlag").disabled = false;
            }
        }

        function chkThirdNomineeIsMinor_onclick(isMinorFlagthird) {
            if (isMinorFlagthird == true) {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";
                document.all("txtThirdNomineeDob").disabled = false;
                if (document.all("chkMinor").checked == true)
                    document.all("chkFirstThirdGuardianSameFlag").disabled = false;
                //ManojK | 2nd Dec 2025 | 10Nom - For minor nominee incapacitation flag cannot be marked
                document.all("ChkThirdNomineeIncapacitationFlag").disabled = true;
                document.all("ChkThirdNomineeIncapacitationFlag").checked = false;


            }
            else {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
                document.all("txtThirdNomineeDob").disabled = true;
                document.all("chkFirstThirdGuardianSameFlag").checked = false;
                document.all("chkFirstThirdGuardianSameFlag").disabled = true;
                document.all("ChkThirdNomineeIncapacitationFlag").disabled = false;
            }
        }
        //End
        function chkMinorHldrNominee_onclick(isNomineeFlag) {
            if (isNomineeFlag) {
                document.all("pnlMinorHolderNomineeDetails").style.display = "inline";
            }
            else {
                document.all("pnlMinorHolderNomineeDetails").style.display = "none";
                document.getElementById("txtMinorHldrNomName").value = "";
                document.getElementById("txtMinorHldrNomAdd1").value = "";
                document.getElementById("txtMinorHldrNomAdd2").value = "";
                document.getElementById("txtMinorHldrNomAdd3").value = "";
                document.getElementById("txtMinorHldrNomAdd4").value = "";
                document.getElementById("ddlMinorHldrNomAdd4").value = "";
                document.getElementById("txtMinorHldrNomPIN").value = "";
            }
        }
        function lstAcctSubType_onChange12() {
            // jaz
            // alert(document.all(lstAcctSubType).selectedIndex);
            //jzzz
            var AcctSubType = "";
            AcctSubType = document.all("lstAcctSubType").value;
            // alert("AcctSUBType: "+AcctSubType);
            if (AcctSubType == "HUF") {
                document.all("optNominee").disabled = true;
                document.all("optGuardian").disabled = true;
            }
            else {
                document.all("optNominee").disabled = false;
                document.all("optGuardian").disabled = false;;
            }



        }
        function ForeginNRIHandle() {
            var skillsSelect = document.getElementById("lstAcctSubType");

            var PINFlag = true;
            if (skillsSelect.options.length > 0) {
                var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
                if (selectedText.indexOf('NRI') >= 0 || selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0) {
                    hideStateDropDown();
                    FroreginMaskingAdd();
                }
                else {
                    hideStateDropDown();
                    FroreginMaskingRemove();
                    //Commented By Chandani on 18-11-2016 to Hide State DropDown
                    //showStateDropDown();	

                }
            }
        }
        function FroreginMaskingAdd() {

            //document.getElementById("txtBnkPIN").value = "";
            if (PostbackFlag) {
                document.getElementById("txtLPIN").value = "";
                document.getElementById("txtCPIN").value = "";
                document.getElementById("txtFZIP").value = "";
                document.getElementById("txtMinorHldrNomPIN").value = "";
                document.getElementById("txtMinorNomGrdPIN").value = "";
                document.getElementById("txtNGZIP").value = "";
                document.getElementById("txtThrdPin").value = "";
                document.getElementById("txtSecPin").value = "";
                document.getElementById("txtNGAadharNum").value = "";
                 // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                document.getElementById("ddlNGState").value = "";
                document.getElementById("ddlNGCountry").value = "";
                 // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
            }


            document.getElementById("txtCPIN").maxLength = 7;
            document.getElementById("txtLPIN").maxLength = 7;
            document.getElementById("txtFZIP").maxLength = 7;
            //document.getElementById("txtBnkPIN").maxLength = 7;
            document.getElementById("txtMinorHldrNomPIN").maxLength = 7;
            document.getElementById("txtMinorNomGrdPIN").maxLength = 7;
            document.getElementById("txtNGZIP").maxLength = 7;
            document.getElementById("txtThrdPin").maxLength = 7;
            document.getElementById("txtSecPin").maxLength = 7;
            document.getElementById("txtNGAadharNum").maxLength = 12;

            var genericMask = "!@#$%^&*_\\'{}\\\\[]<>?+=|\"";
            document.getElementById("txtLPIN").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            document.getElementById("txtCPIN").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            //document.getElementById("txtBnkPIN").onkeypress=new Function ("eventHandler('STRING','"+genericMask +"');") ;	
            document.getElementById("txtFZIP").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");

            document.getElementById("txtMinorNomGrdPIN").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            document.getElementById("txtMinorHldrNomPIN").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            document.getElementById("txtNGZIP").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            document.getElementById("txtThrdPin").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            document.getElementById("txtSecPin").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            document.getElementById("txtNGAadharNum").onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");

            document.all("txtRBIRefNo").readOnly = false;
            document.all("txtRBIApprovalDate").readOnly = false;


        }
        function FroreginMaskingRemove() {
            //document.getElementById("txtBnkPIN").value = "";
            if (PostbackFlag) {
                document.getElementById("txtLPIN").value = "";
                document.getElementById("txtCPIN").value = "";
                document.getElementById("txtFZIP").value = "";

                document.getElementById("txtMinorHldrNomPIN").value = "";
                document.getElementById("txtMinorNomGrdPIN").value = "";
                document.getElementById("txtNGZIP").value = "";
                document.getElementById("txtThrdPin").value = "";
                document.getElementById("txtSecPin").value = "";
                document.getElementById("txtNGAadharNum").value = "";
                // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                document.getElementById("ddlNGState").value = "";
                document.getElementById("ddlNGCountry").value = "";
                 // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
            }
            document.getElementById("txtCPIN").maxLength = 6;
            document.getElementById("txtLPIN").maxLength = 6;
            document.getElementById("txtFZIP").maxLength = 6;
            //document.getElementById("txtBnkPIN").maxLength = 6;
            document.getElementById("txtMinorNomGrdPIN").maxLength = 6;
            document.getElementById("txtMinorHldrNomPIN").maxLength = 6;
            document.getElementById("txtNGZIP").maxLength = 6;
            document.getElementById("txtThrdPin").maxLength = 6;
            document.getElementById("txtSecPin").maxLength = 6;
            document.getElementById("txtNGAadharNum").maxLength = 12;

            document.getElementById("txtLPIN").onkeypress = new Function("eventHandler('NUMBER','');");
            document.getElementById("txtCPIN").onkeypress = new Function("eventHandler('NUMBER','');");
            //document.getElementById("txtBnkPIN").onkeypress=new Function ("eventHandler('NUMBER','');") ;
            document.getElementById("txtFZIP").onkeypress = new Function("eventHandler('NUMBER','');");

            document.getElementById("txtMinorNomGrdPIN").onkeypress = new Function("eventHandler('NUMBER','');");
            document.getElementById("txtMinorHldrNomPIN").onkeypress = new Function("eventHandler('NUMBER','');");
            document.getElementById("txtNGZIP").onkeypress = new Function("eventHandler('NUMBER','');");
            document.getElementById("txtThrdPin").onkeypress = new Function("eventHandler('NUMBER','');");
            document.getElementById("txtSecPin").onkeypress = new Function("eventHandler('NUMBER','');");
            document.getElementById("txtNGAadharNum").onkeypress = new Function("eventHandler('NUMBER','');");
            document.all("txtRBIRefNo").readOnly = true;
            document.all("txtRBIApprovalDate").readOnly = true;
            document.all("txtRBIRefNo").value = "";
            document.all("txtRBIApprovalDate").value = "dd/mm/yyyy";
        }
        function OnSMSFlagChange(MobileNo, chkSMSflag) {

            if (chkSMSflag.checked == true) {
                if (document.all(MobileNo).value.length > 10) {
                    alert("Invalid Mobile No. Please Enter atleast 10 digit mobile no. \nSMS is allowed only on valid mobile number.");
                    chkSMSflag.checked = false;
                }
                else {
                    var sMobNo = document.all(MobileNo).value;
                    var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'NSDL');
                    var arr = new Array();
                    var iCnt = 0;
                    //alert(sMobNumbers)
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
                            chkSMSflag.checked = false;
                        }
                    }
                }
            }
        }

        function OnFirstHolderPanCheck_Click(txt, chk) {
            if (document.all(txt).readOnly == true) {
                if (document.all(chk).checked)
                    document.all(chk).checked = false;
                else
                    document.all(chk).checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

        }

        function OnSecHolderPanCheck_Click() {
            // jazz
            if (document.all("txtSecPAN").readOnly == true) {
                if (document.all("chkSecondHolderPanNo").checked)
                    document.all("chkSecondHolderPanNo").checked = false;
                else
                    document.all("chkSecondHolderPanNo").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }

            if (document.all("txtSecHolderName").value.length == 0) {
                alert("Please Enter Second Holder Name.");
                document.all("txtSecPAN").disabled = false;
                //document.all("chkSecondHolderPanNo").checked = false;		

                return false;
            }
            else {
                //alert(2);	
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

            if (document.all("txtTrdPAN").readOnly == true) {
                if (document.all("chkThirdHolderPanNo").checked)
                    document.all("chkThirdHolderPanNo").checked = false;
                else
                    document.all("chkThirdHolderPanNo").checked = true;

                alert("PAN Modification is not allowed");
                return;
            }
            // jagg
            //alert(document.all("txtTrdHolderName").value.length);
            if (document.all("txtTrdHolderName").value.length == 0)
            //if(document.all("txtTrdHolderName").length == 0)
            {
                //document.all("txtTrdHolderName").checked = false;		
                alert("Please Enter Third Holder Name.");
                document.all("txtTrdPAN").disabled = false;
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

        //Function added to disable right click function on signature IFrames
        function disableContextMenu() {
            window.frames["frmClientSignature"].document.oncontextmenu = function () { return false; };
            window.frames["frmPOASignature"].document.oncontextmenu = function () { return false; };
        }

        function body_onload() {
            var custid_maxlength = getKeyValueSetting('CBS_CUSTID_LENGTH', 'NSDL');
            document.all("txtCustIdFirstHolder").maxLength = custid_maxlength;
            document.all("txtCustIdSecondHolder").maxLength = custid_maxlength;
            document.all("txtCustIdThirdHolder").maxLength = custid_maxlength;
            //alert(document.all("hdnCommand").value);
            if (document.all("hdnCommand").value == "ADD") {
                document.all("ddlLCountry").value = "356";
                document.all("ddlFCountry").value = "356";
                document.all("ddlCState").value = "27";
                document.all("ddlLState").value = "27";
                document.all("ddlFNMCountry").value = "0";
                document.all("ddlSeconfNomineeCountry").value = "0";
                document.all("ddlThirdfNomineeCountry").value = "0";
                document.all("ddlFNMState").value = "-1";
                document.all("ddlSecondfNomineeState").value = "-1";
                document.all("ddlThirdfNomineeState").value = "-1";
                 // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                document.all("ddlFNMGaCountry").value = "0";
                document.all("ddlSecNomineeGrdCountry").value = "0";
                document.all("ddlThrdNomineeGrdCountry").value = "0";
                document.all("ddlFNMGaState").value = "-1";
                document.all("ddlSecNomineeGrdState").value = "-1";
                document.all("ddlThrdNomineeGrdState").value = "-1";
                 // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
            }
            if (document.all("hdnCommand").value == "MODIFY") {
                if (document.all("ddlLCountry").value != "356") {
                    document.all("ddlLState").disabled = true;
                }
                else {
                    document.all("ddlLState").disabled = false;
                }
                if (document.all("ddlFCountry").value != "356") {
                    document.all("ddlCState").disabled = true;
                }
                else {
                    document.all("ddlCState").disabled = false;
                }
            }
            if (document.all("hdnCommand").value != "MODIFY" && document.all("hdnCommand").value != "VIEW") {
                ddlLCountry_onchange();
                ddlFCountry_onchange();
                ddlFNMCountry_onchange();
                ddlSeconfNomineeCountry_onchange();
			    ddlThirdfNomineeCountry_onchange();
                 // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                ddlFNMGaCountry_onchange();
                ddlSecNomineeGrdCountry_onchange();
                ddlThrdNomineeGrdCountry_onchange();
                ddlNGCountry_onchange();
                 // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
            }
            //For aadhar details 
            txtAadharIdFirstHolder_OnChange();
            txtAadharIdSecondHolder_OnChange();
            txtAadharIdThirdHolder_OnChange();
            
            document.all("hdnVoluntaryNonBSDA").value = getKeyValueSetting('VoluntaryNonBSDA', 'SYS');
            if (document.all("hdnVoluntaryNonBSDA").value == "TRUE") {
                document.all("VoluntaryNonBSDA").style.display = 'inline';
            } else {
                document.all("VoluntaryNonBSDA").style.display = 'none';
            }

            var Aadhar_Details = getKeyValueSetting('SUPPORT_AADHAR_DETAILS_FIELDS', 'NSDL');
            if (Aadhar_Details == "Y") {
                document.all("NameAsAadharFirstHolder").style.display = 'inline';
                document.all("ShareAadharDetailsFrstHolder").style.display = 'inline';
                //document.all("AadharVaultRefFirstHolder").style.display = 'inline';
                document.all("NameAsAadharSecHolder").style.display = 'inline';
                document.all("ShareAadharDetailsSecHolder").style.display = 'inline';
                document.all("AadharVaultRefSecHolder").style.display = 'inline';
                document.all("NameAsAadharThrdHolder").style.display = 'inline';
                document.all("ShareAadharDetailsThrdHolder").style.display = 'inline';
                document.all("AadharVaultRefThrdHolder").style.display = 'inline';

                document.all("AadharVaultRefFirstHolder1").style.display = 'inline';
                document.all("AadharVaultRefFirstHolder2").style.display = 'inline';
                document.all("AadharVaultRefFirstHolder3").style.display = 'inline';


                document.all("lblFirstNomineeVaultRefNumber").style.display = "inline";
                document.all("tdFrstNomGuardVault").style.display = "inline";
                document.all("lblSecondNomineeVaultRefNumber").style.display = "inline";
                document.all("tdSecNomGuardVault").style.display = "inline";
                document.all("lblThirdNomineeVaultRefNumber").style.display = "inline";
                document.all("tdThrdNomGuardVault").style.display = "inline";
                document.all("txtFirstNomineeVaultRefNumber").style.display = "inline";
                document.all("txtSecondNomineeVaultRefNumber").style.display = "inline";
                document.all("txtThirdNomineeVaultRefNumber").style.display = "inline";
                document.all("txtFirstMinorNomineeGuardianVaultRefNo").style.display = "inline";
                document.all("txtSecondMinorNomineeGuardianVaultRefNo").style.display = "inline";
                document.all("txtThirdMinorNomineeGuardianVaultRefNo").style.display = "inline";


            }
            else {
                document.all("NameAsAadharFirstHolder").style.display = 'none';
                document.all("ShareAadharDetailsFrstHolder").style.display = 'none';
                //document.all("AadharVaultRefFirstHolder").style.display = 'none';
                document.all("NameAsAadharSecHolder").style.display = 'none';
                document.all("ShareAadharDetailsSecHolder").style.display = 'none';
                document.all("AadharVaultRefSecHolder").style.display = 'none';
                document.all("NameAsAadharThrdHolder").style.display = 'none';
                document.all("ShareAadharDetailsThrdHolder").style.display = 'none';
                document.all("AadharVaultRefThrdHolder").style.display = 'none';

                document.all("AadharVaultRefFirstHolder1").style.display = 'none';
                document.all("AadharVaultRefFirstHolder2").style.display = 'none';
                document.all("AadharVaultRefFirstHolder3").style.display = 'none';

                document.all("lblFirstNomineeVaultRefNumber").style.display = "none";
                document.all("tdFrstNomGuardVault").style.display = "none";
                document.all("lblSecondNomineeVaultRefNumber").style.display = "none";
                document.all("tdSecNomGuardVault").style.display = "none";
                document.all("lblThirdNomineeVaultRefNumber").style.display = "none";
                document.all("tdThrdNomGuardVault").style.display = "none";
                document.all("txtFirstNomineeVaultRefNumber").style.display = "none";
                document.all("txtSecondNomineeVaultRefNumber").style.display = "none";
                document.all("txtThirdNomineeVaultRefNumber").style.display = "none";
                document.all("txtFirstMinorNomineeGuardianVaultRefNo").style.display = "none";
                document.all("txtSecondMinorNomineeGuardianVaultRefNo").style.display = "none";
                document.all("txtThirdMinorNomineeGuardianVaultRefNo").style.display = "none";


            }

            var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'NSDL');

            if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
                document.all("btnGetTokenFirstHolder").style.display = 'inline';
                document.all("btnGetTokenSecondHolder").style.display = 'inline';
                document.all("btnGetTokenThirdHolder").style.display = 'inline';
                document.all("btnGetTokenFirstNominee").style.display = 'inline';
                document.all("btnGetTokenSecondNominee").style.display = 'inline';
                document.all("btnGetTokenThirdNominee").style.display = 'inline';
                document.all("btnGetTokenFirstMinorNomineeGur").style.display = 'inline';
                document.all("btnGetTokenSecondMinorNomineeGur").style.display = 'inline';
                document.all("btnGetTokenThirdMinorNomineeGuar").style.display = 'inline';

                document.all("btnGetAadharFirstHolder").style.display = 'inline';
                document.all("btnGetAadharSecondHolder").style.display = 'inline';
                document.all("btnGetAadharThirdHolder").style.display = 'inline';
                document.all("btnGetAadharFirstNominee").style.display = 'inline';
                document.all("btnGetAadharSecondNominee").style.display = 'inline';
                document.all("btnGetAadharThirdNominee").style.display = 'inline';
                document.all("btnGetAadharFirstMinorNomineeGur").style.display = 'inline';
                document.all("btnGetAadharSecondMinorNomineeGur").style.display = 'inline';
                document.all("btnGetAadharThirdMinorNomineeGuar").style.display = 'inline';

            }
            else {
                document.all("btnGetTokenFirstHolder").style.display = 'none';
                document.all("btnGetTokenSecondHolder").style.display = 'none';
                document.all("btnGetTokenThirdHolder").style.display = 'none';
                document.all("btnGetTokenFirstNominee").style.display = 'none';
                document.all("btnGetTokenSecondNominee").style.display = 'none';
                document.all("btnGetTokenThirdNominee").style.display = 'none';
                document.all("btnGetTokenFirstMinorNomineeGur").style.display = 'none';
                document.all("btnGetTokenSecondMinorNomineeGur").style.display = 'none';
                document.all("btnGetTokenThirdMinorNomineeGuar").style.display = 'none';

                document.all("btnGetAadharFirstHolder").style.display = 'none';
                document.all("btnGetAadharSecondHolder").style.display = 'none';
                document.all("btnGetAadharThirdHolder").style.display = 'none';
                document.all("btnGetAadharFirstNominee").style.display = 'none';
                document.all("btnGetAadharSecondNominee").style.display = 'none';
                document.all("btnGetAadharThirdNominee").style.display = 'none';
                document.all("btnGetAadharFirstMinorNomineeGur").style.display = 'none';
                document.all("btnGetAadharSecondMinorNomineeGur").style.display = 'none';
                document.all("btnGetAadharThirdMinorNomineeGuar").style.display = 'none';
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
                document.all("tabs")[5].style.display = "inline";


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
                document.all("tabs")[5].style.display = "none";
            }


            EnableIPVDetails();
            lstReportFormatOnClick();
            if (document.all("hdnCommand").value == "MODIFY") {
                var strALLVERIFIEDPANMOD = getKeyValueSetting('ALLVERIFIEDPANMOD', 'NSDL');

                if (strALLVERIFIEDPANMOD == 'N') {
                    if (document.all("hdnClientId").value.trim().length == 8) {
                        document.all("txtITPANo").readOnly = true;
                        document.all("chkFirstHolderPanNo").readOnly = true;
                        //SBI CAP
                        document.all("txtITPANo1").readOnly = true;
                        document.all("chkFirstHolderPanNo1").readOnly = true;

                        document.all("txtSecPAN").readOnly = true;
                        document.all("chkSecondHolderPanNo").readOnly = true;
                        document.all("txtTrdPAN").readOnly = true;
                        document.all("chkThirdHolderPanNo").readOnly = true;
                    }
                }
            }

            if (document.all("hdnCommand").value == "VIEW") {
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;
                // Name -: Nauman shaikh| 23/06/2025|CIRCULAR-0058/0025
                document.all("lblBSDAConsertDate").style.display = "inline";
                document.all("txtBSDAConsertDate").style.display = "inline";
                document.all("txtBSDAConsertDate").readOnly = "readonly";

                document.all("lblFrozenStatus").style.display = "inline";
                document.all("selFrozenStatus").style.display = "inline";
                document.all("selFrozenStatus").readOnly = "readonly";

                document.all("lblFrozenFor").style.display = "inline";
                document.all("selFrozenFor").style.display = "inline";
                document.all("selFrozenFor").readOnly = "readonly";
                
            }
            //alert(document.all("hdnCommand").value);
            if (document.all("hdnCommand").value == "VIEW") {
                debugger;
                /*ManojK | 10 Nominee | Show capacitation controls at the time of View only*/
               // document.all("tblHldIncapacitationDtls").style.display = "inline";
               // document.all("tblHldIncapacitationDtls").readOnly = "readonly";
            }

            document.all("txtContactPerson").value = "";
            document.all("txtCAddress1").value = "";
            document.all("txtCAddress2").value = "";
            document.all("txtCAddress3").value = "";
            document.all("txtCAddress4").value = "";
            document.all("txtCPIN").value = "";
            document.all("txtCPhone").value = "";


            try { InitializeMenuArea(); } catch (e) { }
            populatelstAccntType();
            if (bLoadDefaults) {
                loadDefaultValues();
                document.getElementById("chkCopyDivBank").checked = false;
            }
            if (document.all("hdnClientId").value != "" && document.all("hdnClientMode").value != "VIEW_EXST") {
                document.all("cmdViewreport").disabled = false;
                LoadControlDetails(document.all("hdnClientId").value);

            }
            addhandlers(document.forms[0].all);

            if (bServerError) {
                var errDlg = document.getElementById('errorDialog');
                errDlg.style.visibility = "visible";
            }
            if (document.all("optNominee").checked == true) {
                optNominee_onclick();
                chkMinor_onclick(document.all("chkMinor").checked);
                chkSecondNomineeIsMinor_onclick(document.all("chkSecondNomineeIsMinor").checked);
                chkThirdNomineeIsMinor_onclick(document.all("chkThirdNomineeIsMinor").checked);                
            }

            if (document.all("optGuardian").checked == true) {
                optGuardian_onclick();
            }
            if (document.all("optNone").checked == true)
                optNone_onclick();

            //chkSecondNomineeIsMinor_onclick(document.all("chkSecondNomineeIsMinor").checked = false);
            //chkThirdNomineeIsMinor_onclick(document.all("chkThirdNomineeIsMinor").checked = false);
            lstAccntType_onchange();
            
            if (document.getElementById("txtPMSSEBIRegNo").value.trim() == "") {

                document.getElementById("chkPMSClientAccFlage").checked = false;
            }
            else {
                document.getElementById("chkPMSClientAccFlage").checked = true;
            }
            PMSClientAccFlage_onchange();
            cmdShowPayment_Click("-");
            try {
                document.all("txtBranchCode").focus();
            }
            catch (e)
            { }


            //alert(document.all("lstAccntType").value);
            //alert(document.all("lstAcctSubType").value);
            // 02-01-2007

            if (document.all("lstAccntType").value == 4) {

                if (document.all("lstAcctSubType").value == 3) {
                    //removed Because it is removing Details of Second Holder for Sub Type NRI-DR Changes done by Nikunj
                    //disableNomineeGardianFields();
                }
            }

            if (document.all("lstAccntType").value == 1) {
                if (document.all("lstAcctSubType").value == 3 || document.all("lstAcctSubType").value == 6) {

                    document.all("txtSecHolderName").value = "";
                    document.all("txtSecFHName").value = "";
                    document.all("txtSecAddrBuild").value = "";
                    document.all("txtSecStreet").value = "";
                    document.all("txtSecLocality").value = "";
                    document.all("txtSecCity").value = "";
                    document.all("txtSecPin").value = "";
                    document.all("txtSecPhone").value = "";
                    document.all("txtSecPAN").value = "";
                    document.all("chkSecondHolderPanNo").checked = false;
                    document.all("chkSecondHolderPanNo").disabled = true;
                    document.all("txtSecMapinId").value = "";
                    document.all("txtSecMobileNo").value = "";

                    document.all("txtAadharIdSecondHolder").value = "";
                    document.all("txtSecHldrDOB").value = "dd/mm/yyyy";
                    document.all("ddlSecCountry").value = "";

                    document.all("txtSecEmailId").value = "";
                    document.all("txtAlternateSecondHolderEmail").value = "";
                    document.all("txtAadharIdSecondHolder").value = "";
                    document.all("txtAadharIdThirdHolder").value = "";
                    document.all("chkSecondEmailRTA").checked = false;
                    document.all("chkThirdEmailRTA").checked = false;


                    document.all("chkSecSMSFlag").checked = false;
                    document.all("chkSecSMSFlag").disabled = true;

                    document.all("txtTrdHolderName").value = "";
                    document.all("txtTrdFHName").value = "";

                    document.all("txtThrdAddrBuild").value = "";
                    document.all("txtThrdStreet").value = "";
                    document.all("txtThrdlocality").value = "";
                    document.all("txtThrdCity").value = "";
                    document.all("txtThrdPin").value = "";
                    document.all("txtThrdPhone").value = "";

                    document.all("txtAadharIdThirdHolder").value = "";
                    document.all("txtTrdHldrDOB").value = "dd/mm/yyyy";
                    document.all("ddlThrdCountry").value = "";


                    document.all("txtTrdPAN").value = "";
                    document.all("chkThirdHolderPanNo").checked = false;
                    document.all("chkThirdHolderPanNo").disabled = true;

                    document.all("txtTrdMapinId").value = "";
                    document.all("txtTrdMobileNo").value = "";
                    document.all("txtTrdEmailId").value = "";
                    document.all("txtAlternateThirdHolderEmail").value = "";

                    document.all("chkTrdSMSFlag").checked = false;
                    document.all("chkTrdSMSFlag").disabled = true;

                    document.all("txtSecHolderName").readOnly = "readOnly";

                    document.all("txtSecFHName").readOnly = "readOnly";

                    document.all("txtSecAddrBuild").readOnly = "readOnly";
                    document.all("txtSecStreet").readOnly = "readOnly";
                    document.all("txtSecLocality").readOnly = "readOnly";
                    document.all("txtSecCity").readOnly = "readOnly";
                    document.all("txtSecPin").readOnly = "readOnly";
                    document.all("txtSecPhone").readOnly = "readOnly";
                    document.all("txtSecPAN").readOnly = "readOnly";
                    document.all("txtSecMapinId").readOnly = "readOnly";
                    document.all("txtSecMobileNo").readOnly = "readOnly";

                    document.all("txtAadharIdThirdHolder").readOnly = "readOnly";
                    document.all("txtTrdHldrDOB").readOnly = "readOnly";
                    document.all("ddlThrdCountry").disabled = true;

                    document.all("txtAadharIdSecondHolder").readOnly = "readOnly";
                    document.all("txtSecHldrDOB").readOnly = "readOnly";
                    document.all("ddlSecCountry").disabled = true;


                    document.all("txtSecEmailId").readOnly = "readOnly";
                    document.all("txtAlternateSecondHolderEmail").readOnly = "readOnly";

                    document.all("txtTrdHolderName").readOnly = "readOnly";
                    document.all("txtTrdFHName").readOnly = "readOnly";
                    document.all("txtThrdAddrBuild").readOnly = "readOnly";
                    document.all("txtThrdStreet").readOnly = "readOnly";
                    document.all("txtThrdlocality").readOnly = "readOnly";
                    document.all("txtThrdCity").readOnly = "readOnly";
                    document.all("txtThrdPin").readOnly = "readOnly";
                    document.all("txtThrdPhone").readOnly = "readOnly";
                    document.all("txtTrdPAN").readOnly = "readOnly";
                    document.all("txtTrdMapinId").readOnly = "readOnly";
                    document.all("txtTrdMobileNo").readOnly = "readOnly";
                    document.all("txtTrdEmailId").readOnly = "readOnly";
                    document.all("txtAlternateThirdHolderEmail").readOnly = "readOnly";

                    document.all("optNone").checked = true;
                    document.all("optNominee").disabled = true;
                    document.all("optGuardian").disabled = true;

                    document.all("ckhSecGetParAddress").checked = false;
                    document.all("chkSecHldrGetCoAddress").checked = false;
                    document.all("ckhThrdGetParAddress").checked = false;
                    document.all("chkThrdHldrGetCoAddress").checked = false;

                    document.all("ckhSecGetParAddress").disabled = true;
                    document.all("chkSecHldrGetCoAddress").disabled = true;
                    document.all("ckhThrdGetParAddress").disabled = true;
                    document.all("chkThrdHldrGetCoAddress").disabled = true;
                }
            }
            else {
                document.all("chkNegativeNomination").disabled = false;
                document.all("txtNegativeNRemark").readOnly = false;
            }

            var sImgLink = "";
            if (document.all("hdnSelectedItem").value != "" && document.all("hdnSelectedItem").value != "0") {
                if (sImgLink == "") {
                    //sImgLink="signature.aspx?reqId=GET&ACCT_ID="+document.all("hdnSelectedItem").value+"&SIGTYPE=CLIENT";
                    ///document.all("imgClientSign").src=sImgLink;
                    sImgLink = "SignatureMPOA.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + document.all("hdnSelectedItem").value + "&ClientId=" + document.all("hdnClientId").value;

                }
            }
            //Change to show the signature to branches on the basis of key value settings
            //instead hardcoding 
            var ShowSignature = true;
            var ShowSignatureToBranches = false;
            var sHeadOfficeLocationId = '000000';
            ShowSignature = getKeyValueSetting('ShowSignature', 'NSDL');
            ShowSignatureToBranches = getKeyValueSetting('ShowSignatureToBranches', 'NSDL');
            //Naumans | 30 March 2026 | Phase 3 toggling add
            var NOMINEEPHASE3 = getKeyValueSetting('UDIFFDPM_SUPPORT_NOMINEEPHASE3', 'NSDL');

            if (NOMINEEPHASE3 == 'N') {
                document.all("trIncapacitationInd").style.display = "none";
                document.all("trIncapacitationDt").style.display = "none";
                document.all("trIncapacitationutl").style.display = "none";
                document.all("trIncapacitationLmt").style.display = "none";
                document.all("AddnHolders").style.display = "none";
                document.all("AddnNominees").style.display = "none";
                document.all("chkFourthHolderAuthFlag").style.display = "none";
                document.all("chkFifthHolderAuthFlag").style.display = "none";
                document.all("chkSixthHolderAuthFlag").style.display = "none";
                document.all("chkSeventhHolderAuthFlag").style.display = "none";
                document.all("chkEigthHolderAuthFlag").style.display = "none";
                document.all("chkNinthHolderAuthFlag").style.display = "none";
                document.all("chkTenthHolderAuthFlag").style.display = "none";
                document.all("lblchkFourthHolderAuthFlag").style.display = "none";
                document.all("lblchkFifthHolderAuthFlag").style.display = "none";
                document.all("lblchkSixthHolderAuthFlag").style.display = "none";
                document.all("lblchkSeventhHolderAuthFlag").style.display = "none";
                document.all("lblchkEigthHolderAuthFlag").style.display = "none";
                document.all("lblchkNinthHolderAuthFlag").style.display = "none";
                document.all("lblchkTenthHolderAuthFlag").style.display = "none";
                document.all("ChkFirstNomineeIncapacitationFlag").style.display = "none";
                document.all("ChkSecNomineeIncapacitationFlag").style.display = "none";
                document.all("ChkThirdNomineeIncapacitationFlag").style.display = "none";
                document.all("lblFirstNomineeIncapacitationFlag").style.display = "none";
                document.all("lblSecNomineeIncapacitationFlag").style.display = "none";
                document.all("lblThirdNomineeIncapacitationFlag").style.display = "none";
                document.all("ExtsNominees").style.display = "none";
            }
            //Naumans | 30 March 2026 | Phase 3 toggling add end
            //var CurrLocationId = window.parent.frames("Header").document.all("lblBranch").innerText;
            //if(CurrLocationId != sHeadOfficeLocationId && ShowSignatureToBranches == false)
            //{	
            //	try{document.all("imgClientSign").src="";}catch(e){}
            //try{document.all("imgPoaSign").src="";}catch(e){}
            //}
            var KYCKeyValue = getKeyValueSetting('SUPPORT_KYC_COMPLIANCE', 'NSDL');
            if (KYCKeyValue == "TRUE")
                document.all("cmdKYCCompliance").disabled = false;
            else
                document.all("cmdKYCCompliance").disabled = true;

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
            //Below line COmmented to view Email details to all clients
            //var strEmailSupport = getKeyValueSetting('EMAIL_SUPPORT','NSDL') ;
            var strEmailSupport = 'Y';
            if (strEmailSupport == 'Y') {
                document.all("tblEmailDetails").style.display = "inline";
            }
            else {
                document.all("tblEmailDetails").style.display = "none";

            }
            if (document.all("hdnSelectedItem").value != "" && document.all("hdnSelectedItem").value != "0") {
                document.all("frmClientSignature").src = "ViewSignature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + document.all("hdnSelectedItem").value;// +"&ClientId=" + ClientId;			
            }
            // Display all textboxes in readonly mode when VIEW is selected
            if (document.all("hdnCommand").value == "VIEW") {
                View_ReadOnly(document);
                if (document.all("txtSrchClientID") != null)
                    document.all("txtSrchClientID").readOnly = false;
            }
            if (document.all("txtSecHolderName").value != "")
                document.all("txtCustIdSecondHolder").readOnly = false;

            if (document.all("txtTrdHolderName").value != "")
                document.all("txtCustIdThirdHolder").readOnly = false;
            try {
                if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975')) {
                    document.getElementById("tblDISFATCA").style.display = "";
                    document.getElementById("tblfatcainfo").style.display = "";
                    document.getElementById("tblSecHldrfatcainfo").style.display = "";
                    document.getElementById("tblThirdHldrfatcainfo").style.display = "";
                }
                if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301975') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159')) {
                    document.getElementById("tdKYCRefNo").style.display = "inline";
                }
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300280') {
                    document.getElementById("tblfatcainfo").style.display = "";
                    document.getElementById("tblSecHldrfatcainfo").style.display = "";
                    document.getElementById("tblThirdHldrfatcainfo").style.display = "";
                }
            }
            catch (ex) {
                stoperror();
            }
            // Added By Chandani 11-1-2017
            FatcaDetailsShowHide(document.all("chkFATCAIncome").checked);
            SecHldrFatcaDetailsShowHide(document.all("chkSecHldrFATCAIncome").checked);
            ThirdHldrFatcaDetailsShowHide(document.all("chkTrdHldrFATCAIncome").checked);
            //End
            //Changes Start for SBI CAP

            chkMinorHldrNominee_onclick(document.getElementById("chkMinorHldrNominee").checked);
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

                    //document.getElementById("ddlLAddress4").value = document.getElementById("txtLAddress4").value;
                    //document.getElementById("ddlCAddress4").value = document.getElementById("txtCAddress4").value;
                    //document.getElementById("ddlFAddress4").value = document.getElementById("txtFAddress4").value;
                    //document.getElementById("ddlNGAddress4").value = document.getElementById("txtNGAddress4").value;
                    //document.getElementById("ddlBnkAddress4").value = document.getElementById("txtBnkAddress4").value;
                    //document.getElementById("ddlMinorNomGrdAdd4").value = document.getElementById("txtMinorNomGrdAdd4").value;
                    //document.getElementById("ddlSecCity").value = document.getElementById("txtSecCity").value;
                    //document.getElementById("ddlThrdCity").value = document.getElementById("txtThrdCity").value;

                    SetValueForDropDown("ddlLAddress4", document.getElementById("txtLAddress4").value);
                    SetValueForDropDown("ddlCAddress4", document.getElementById("txtCAddress4").value);
                    SetValueForDropDown("ddlFAddress4", document.getElementById("txtFAddress4").value);
                    SetValueForDropDown("ddlNGAddress4", document.getElementById("txtNGAddress4").value);
                    SetValueForDropDown("ddlBnkAddress4", document.getElementById("txtBnkAddress4").value);
                    SetValueForDropDown("ddlMinorNomGrdAdd4", document.getElementById("txtMinorNomGrdAdd4").value);
                    SetValueForDropDown("ddlSecCity", document.getElementById("txtSecCity").value);
                    SetValueForDropDown("ddlThrdCity", document.getElementById("txtThrdCity").value);
                    SetValueForDropDown("ddlMinorHldrNomAdd4", document.getElementById("txtMinorHldrNomAdd4").value);
                    document.getElementById("chkFirstHolderPanNo1").checked = document.getElementById("chkFirstHolderPanNo").checked;
                    document.getElementById("txtITPANo1").value = document.getElementById("txtITPANo").value;

                    document.getElementById("ddlLAddress4").disabled = document.getElementById("txtLAddress4").readOnly;
                    document.getElementById("ddlCAddress4").disabled = document.getElementById("txtCAddress4").readOnly;
                    document.getElementById("ddlFAddress4").disabled = document.getElementById("txtFAddress4").readOnly;
                    document.getElementById("ddlNGAddress4").disabled = document.getElementById("txtNGAddress4").readOnly;
                    document.getElementById("ddlBnkAddress4").disabled = document.getElementById("txtBnkAddress4").readOnly;
                    document.getElementById("ddlMinorNomGrdAdd4").disabled = document.getElementById("txtMinorNomGrdAdd4").readOnly;
                    document.getElementById("ddlMinorHldrNomAdd4").disabled = document.getElementById("txtMinorHldrNomAdd4").readOnly;
                    document.getElementById("ddlSecCity").disabled = document.getElementById("txtSecCity").readOnly;
                    document.getElementById("ddlThrdCity").disabled = document.getElementById("txtThrdCity").readOnly;
                    document.getElementById("chkFirstHolderPanNo1").disabled = document.getElementById("chkFirstHolderPanNo").disabled;
                    document.getElementById("txtITPANo1").readOnly = document.getElementById("txtITPANo").readOnly
                    document.getElementById("cmdVerifyPANFst1").disabled = document.getElementById("cmdVerifyPANFst").disabled
                    //showStateDropDown();
                    document.getElementById("tdPanMain").style["display"] = "none";
                    document.getElementById("tdPanMain1").style["display"] = "none";
                    document.getElementById("tdPanNew").style["display"] = "inline";
                    document.getElementById("tdPanNew1").style["display"] = "inline";
                    //IBL Pan
                    //document.all("trchktxtITPAN").style.display = "inline";
                    //document.all("trtxttxtITPAN").style.display = "inline";
                    //IBL Pan
                    GetKRAStatus('txtITPANo1', 'spnFirstHldrPanKraStatus1');
                }
            }
            catch (ex) {
                stoperror();
            }
            //Changes End for SBI CAP 	

            GetKRAStatus('txtITPANo', 'spnFirstHldrPanKraStatus');
            GetKRAStatus('txtSecPAN', 'spnSecHldrPanKraStatus');
            GetKRAStatus('txtTrdPAN', 'spnThirdHldrPanKraStatus');
            PostbackFlag = true;

            if (document.all("hdnCurrenttab").value.length == 0 || document.all("hdnCurrenttab").value == "") {
                document.all("hdnCurrenttab").value = 0;
            }
            fnTabClick1(document.all("hdnCurrenttab").value);
            if (document.all("hdnCurrentNominee").value.length == 0 || document.all("hdnCurrentNominee").value == "") {
                document.all("hdnCurrentNominee").value = 1;
            }
            opttblNomineeList_onclick(document.all("hdnCurrentNominee").value)
            document.getElementById("txtAadharVaultRefFirstHolder").style["display"] = "inline";
            document.all("txtAadharVaultRefFirstHolder").disabled = false;
            //IBL PAN
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
            if (ValidatePANOnline == "Y") {  
                
                document.all("trchkFirstHolder").style.display = "inline";
                document.all("trtxtFirstHolder").style.display = "inline";
                document.all("trchkSecondHolder").style.display = "inline";
                document.all("trtxtSecondHolder").style.display = "inline";
                document.all("trchkThirdHolder").style.display = "inline";
                document.all("trtxtThirdHolder").style.display = "inline";
                document.all("trchkfirstnominee").style.display = "inline";
                document.all("trtxtfirstnominee").style.display = "inline";
                document.all("trchksecondnominee").style.display = "inline";
                document.all("trtxtsecondnominee").style.display = "inline";
                document.all("trchkThirdNominee").style.display = "inline";
                document.all("trtxtThirdNominee").style.display = "inline"; 
                document.all("trtxtfirstnomineeDOB").style.display = "inline";
                document.all("trtxtsecondnomineeDOB").style.display = "inline";
                document.all("trtxtthirdnomineeDOB").style.display = "inline";
                document.all("trchkfirstnomineegrd").style.display = "inline";
                document.all("trtxtfirstnomineegrd").style.display = "inline";
                document.all("trtxtfirstnomineeDOBgrd").style.display = "inline";
                document.all("trchksecondnomineegrd").style.display = "inline";
                document.all("trtxtsecondnomineegrd").style.display = "inline";
                document.all("trtxtsecondnomineeDOBgrd").style.display = "inline";
                document.all("trchkthirdnomineegrd").style.display = "inline";
                document.all("trtxtthirdnomineegrd").style.display = "inline";
                document.all("trtxtthirdnomineeDOBgrd").style.display = "inline";
            }
            else {                
                document.all("trchkFirstHolder").style.display = "none";
                document.all("trtxtFirstHolder").style.display = "none";
                document.all("trchkSecondHolder").style.display = "none";
                document.all("trtxtSecondHolder").style.display = "none";
                document.all("trchkThirdHolder").style.display = "none";
                document.all("trtxtThirdHolder").style.display = "none"; 
                document.all("trchkfirstnominee").style.display = "none";
                document.all("trtxtfirstnominee").style.display = "none";
                document.all("trchksecondnominee").style.display = "none";
                document.all("trtxtsecondnominee").style.display = "none";
                document.all("trchkThirdNominee").style.display = "none";
                document.all("trtxtThirdNominee").style.display = "none";
                //document.all("trchktxtITPAN").style.display = "none";
                //document.all("trtxttxtITPAN").style.display = "none";
                document.all("trtxtfirstnomineeDOB").style.display = "none";
                document.all("trtxtsecondnomineeDOB").style.display = "none";
                document.all("trtxtthirdnomineeDOB").style.display = "none";
                document.all("trchkfirstnomineegrd").style.display = "none";
                document.all("trtxtfirstnomineegrd").style.display = "none";
                document.all("trtxtfirstnomineeDOBgrd").style.display = "none";
                document.all("trchksecondnomineegrd").style.display = "none";
                document.all("trtxtsecondnomineegrd").style.display = "none";
                document.all("trtxtsecondnomineeDOBgrd").style.display = "none";
                document.all("trchkthirdnomineegrd").style.display = "none";
                document.all("trtxtthirdnomineegrd").style.display = "none";
                document.all("trtxtthirdnomineeDOBgrd").style.display = "none";
            }
            //IBL PAN
        }
        function disableNomineeGardianFields() {
            document.all("txtSecHolderName").value = "";
            document.all("txtSecFHName").value = "";
            document.all("txtSecPAN").value = "";
            document.all("txtSecMapinId").value = "";
            document.all("txtSecMobileNo").value = "";

            document.all("txtAadharIdSecondHolder").value = "";
            document.all("txtSecHldrDOB").value = "dd/mm/yyyy";
            document.all("ddlSecCountry").value = "";

            document.all("txtSecEmailId").value = "";
            document.all("txtAlternateSecondHolderEmail").value = "";

            document.all("txtAadharIdSecondHolder").value = "";
            document.all("txtAadharIdThirdHolder").value = "";
            document.all("chkSecondEmailRTA").checked = false;
            document.all("chkThirdEmailRTA").checked = false;

            document.all("chkSecSMSFlag").checked = false;

            document.all("txtTrdHolderName").value = "";
            document.all("txtTrdFHName").value = "";
            document.all("txtTrdPAN").value = "";
            document.all("txtTrdMapinId").value = "";
            document.all("txtTrdMobileNo").value = "";

            document.all("txtAadharIdThirdHolder").value = "";
            document.all("txtTrdHldrDOB").value = "dd/mm/yyyy";
            document.all("ddlThrdCountry").value = "";

            document.all("txtTrdEmailId").value = "";
            document.all("txtAlternateThirdHolderEmail").value = "";

            document.all("chkTrdSMSFlag").checked = false;

            document.all("txtSecHolderName").readOnly = "readOnly";

            document.all("txtSecFHName").readOnly = "readOnly";
            document.all("txtSecPAN").readOnly = "readOnly";
            document.all("txtSecMapinId").readOnly = "readOnly";
            document.all("txtSecMobileNo").readOnly = "readOnly";
            document.all("txtSecEmailId").readOnly = "readOnly";
            document.all("txtAlternateSecondHolderEmail").readOnly = "readOnly";

            document.all("txtAadharIdThirdHolder").readOnly = "readOnly";
            document.all("txtTrdHldrDOB").readOnly = "readOnly";
            document.all("ddlThrdCountry").disabled = true;

            document.all("txtAadharIdSecondHolder").readOnly = "readOnly";
            document.all("txtSecHldrDOB").readOnly = "readOnly";
            document.all("ddlSecCountry").disabled = true;


            document.all("txtTrdHolderName").readOnly = "readOnly";
            document.all("txtTrdFHName").readOnly = "readOnly";
            document.all("txtTrdPAN").readOnly = "readOnly";
            document.all("txtTrdMapinId").readOnly = "readOnly";
            document.all("txtTrdMobileNo").readOnly = "readOnly";
            document.all("txtTrdEmailId").readOnly = "readOnly";
            document.all("txtAlternateThirdHolderEmail").readOnly = "readOnly";

            document.all("optNone").checked = true;
            document.all("optNominee").disabled = true;
            document.all("optGuardian").disabled = true;
            document.all("rowNegativeNDtls").style.display = "none";
        }

        //Shweta
        function btnfirstmobholder_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtISDCode").value = retVal.ISDCode;
            }
        }
        function loadDefaultValues2() {
            var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            if (!objXMLDOM.loadXML(XMLDefaultValues.xml)) {
                var Err = "Default value XML incorrect";
                alert(Err);
            }
            else {
                var nodes = objXMLDOM.getElementsByTagName("CONTROL");
                for (var i = 0; i < nodes.length; i++) {
                    var oElement;
                    var cntrlName = nodes.item(i).childNodes.item(0).text
                    oElement = document.all(nodes.item(i).childNodes.item(0).text);
                    if (oElement != null) {
                        switch (nodes.item(i).childNodes.item(2).text) {
                            case "TEXT":
                                oElement.value = nodes.item(i).childNodes.item(1).text
                                break;
                            case "SELECT":
                                oElement.selectedIndex = nodes.item(i).childNodes.item(1).text
                                break;
                            case "CHECKBOX":
                                if (nodes.item(i).childNodes.item(1).text == "TRUE") {
                                    oElement.checked = true;
                                }
                                else {
                                    oElement.checked = false;
                                }
                                break;
                        }
                        ///oElement.value = nodes.item(i).childNodes.item(1).text;				
                        ///alert("Value " + oElement.value);
                        ///alert("Name  " + oElement.name);
                    }
                }
            }
        }

        function show_hideAdharDetails() {
            // alert("HUF");
            if (document.all("lstAccntType").value == 1 && (document.all("lstAcctSubType").value == 3 || document.all("lstAcctSubType").value == 6)) {
                //Kajal:- now showing aadhar details for HUF as well
                //first holder
                //document.all("tdAdharFirstHeader").style.display = "none";
                //document.all("tdAdharFirstDetails").style.display = "none";
                //document.all("txtAadharIdFirstHolder").value="";
                //second holder
                document.all("tdAdharSecondHeader").style.display = "none";
                document.all("tdAdharSecondDetails").style.display = "none";
                document.all("txtAadharIdSecondHolder").value = "";
                //third holder
                document.all("tdAdharThirdHeader").style.display = "none";
                document.all("tdAdharThirdDetails").style.display = "none";
                document.all("txtAadharIdThirdHolder").value = "";

                // document.getElementById("tdHufNameHeader").style.display = "inline";
                //document.getElementById("tdHufNameDetails").style.display = "inline";
            }
            else {
                //first holder
                document.all("tdAdharFirstHeader").style.display = "inline";
                document.all("tdAdharFirstDetails").style.display = "inline";
                //second holder
                document.all("tdAdharSecondHeader").style.display = "inline";
                document.all("tdAdharSecondDetails").style.display = "inline";
                //third holder
                document.all("tdAdharThirdHeader").style.display = "inline";
                document.all("tdAdharThirdDetails").style.display = "inline";

                //document.getElementById("tdHufNameHeader").style.display = "none";
                //document.getElementById("tdHufNameDetails").style.display = "none";
            }
        }

        function show_HUFAadharFields() {
            if (document.all("lstAccntType").value == 16) {
                document.all("tdAncestralflg").style.display = "inline";
                //document.all("tdAncestralflgdet").style.display = "inline";
                document.all("trNoOfMembers").style.display = "inline";
                document.all("lblFormationDate").innerHTML = "Date of formation";
                document.all("trCoparcenerHeader").style.display = "inline";
                document.all("trCoparcenercontrols").style.display = "inline";

                //document.all("optNotApplicable").style.display = "none";  //commented byp

                    document.all("optNotApplicable").style.display = "inline";   //byp10




                document.all("spnntApplicable").style.display = "inline";
            }
            else {
                document.all("tdAncestralflg").style.display = "none";
                //document.all("tdAncestralflgdet").style.display = "none";
                document.all("trNoOfMembers").style.display = "none";
                document.all("lblFormationDate").innerHTML = "RBI/IRDA Approval Date";
                document.all("trCoparcenerHeader").style.display = "none";
                document.all("trCoparcenercontrols").style.display = "none";
                document.all("optNotApplicable").style.display = "inline";
                document.all("spnntApplicable").style.display = "inline";
            }
            if (document.all("lstAccntType").value == 16 || document.all("lstAccntType").value == 1 || document.all("lstAccntType").value == 4 || document.all("lstAccntType").value == 7 || document.all("lstAccntType").value == 13) {
                document.all("tdUPIID").style.display = "inline";
                //document.all("tdUPIIDdet").style.display = "inline";
            } else {
                document.all("tdUPIID").style.display = "none";
                //document.all("tdUPIIDdet").style.display = "none";
            }
            if (document.all("lstAccntType").value == 1 || document.all("lstAccntType").value == 4 || document.all("lstAccntType").value == 7 || document.all("lstAccntType").value == 13) {
                //document.all("trFrstHldrAadharAuthUIDAI").style.display = "inline";

                document.all("tdAdharauthenticatewithUID").style.display = "inline";
                document.all("tdAdharauthenticatewithUID1").style.display = "inline";

                document.all("trSecHldrAadharAuthUIDAI").style.display = "inline";
                document.all("trThrdHldrAadharAuthUIDAI").style.display = "inline";
            }
            else {
                //document.all("trFrstHldrAadharAuthUIDAI").style.display = "none";
                document.all("tdAdharauthenticatewithUID").style.display = "none";
                document.all("tdAdharauthenticatewithUID1").style.display = "none";
                document.all("trSecHldrAadharAuthUIDAI").style.display = "none";
                document.all("trThrdHldrAadharAuthUIDAI").style.display = "none";
            }
            if (document.all("lstAccntType").value == 1) {


                //document.all("trFrstHldrReasonofAdhrNonupdate").style.display = "inline";
                document.all("tdreasonfornonupdation").style.display = "inline";
                document.all("tdreasonfornonupdation1").style.display = "inline";
                document.all("trSecHldrReasonofAdhrNonupdate").style.display = "inline";
                document.all("trthrdHldrReasonofAdhrNonupdate").style.display = "inline";
            } else {
                //document.all("trFrstHldrReasonofAdhrNonupdate").style.display = "none";
                document.all("tdreasonfornonupdation").style.display = "none";
                document.all("tdreasonfornonupdation1").style.display = "none";
                document.all("trSecHldrReasonofAdhrNonupdate").style.display = "none";
                document.all("trthrdHldrReasonofAdhrNonupdate").style.display = "none";
            }
        }
        //Added by kiran to show karta fileds if account type is HUF
        function ShowKartaFields() {
            if (document.all("lstAccntType").value == 16) {
                document.all("txtNameOfKarta").style.display = "inline";
                document.all("txtkartaFathersName").style.display = "inline";
                document.all("optMaleKarta").style.display = "inline";
                document.all("optFemaleKarta").style.display = "inline";

                  //byp10
                    document.all("optnotAppalicableKrata").style.display = "inline";



                document.all("txtkartaDateofBirth").style.display = "inline";
                document.all("txtkartaPAN").style.display = "inline";
                document.all("txtkartaAdhar").style.display = "inline";

                document.all("lblNameofKarata").style.display = "inline";
                document.all("lblFathersnameofkarat").style.display = "inline";
                document.all("lblgenderkarta").style.display = "inline";
                document.all("lbldateofbirthofkarta").style.display = "inline";
                document.all("lblPAN").style.display = "inline";
                document.all("LblAdhar").style.display = "inline";

                document.all("lblkartaMale").style.display = "inline";
                document.all("lblKartaFeMale").style.display = "inline";

                document.all("lbladharvault").style.display = "inline";
                document.all("txtKartaAdharVaultno").style.display = "inline";
                document.all("lblVID").style.display = "inline";
                document.all("txtKartaVID").style.display = "inline";

                document.all("lblNameofkartaRequired").style.display = "inline";
                document.all("lblGenderofKaratReq").style.display = "inline";
                document.all("lbldateofBirthRequired").style.display = "inline";
                document.all("lblPANofKartaReq").style.display = "inline";

                document.all("btnGetTokenKarta").style.display = "inline";
                document.all("btnGetAadharKarta").style.display = "inline";


                document.all("tdFathersnameofKarta").style.display = "inline";
                document.all("tdFathersnameofKarta1").style.display = "inline";
                document.all("trFrstHldrAadharAuthUIDAI").style.display = "inline";
                document.all("trFrstHldrReasonofAdhrNonupdate").style.display = "inline";

                document.all("tdreasonfornonupdation").style.display = "none";
                document.all("tdreasonfornonupdation1").style.display = "none";
                var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'NSDL');

                if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
                    document.all("btnGetTokenKarta").style.display = 'inline';
                    document.all("btnGetAadharKarta").style.display = 'inline';
                }
                else {
                    document.all("btnGetTokenKarta").style.display = 'none';
                    document.all("btnGetAadharKarta").style.display = 'none';
                }

            }
            else {
                document.all("txtNameOfKarta").style.display = "none";
                document.all("txtkartaFathersName").style.display = "none";
                document.all("optMaleKarta").style.display = "none";
                document.all("optFemaleKarta").style.display = "none";

                 //byp10
                
                  document.all("optnotAppalicableKrata").style.display = "none";


                document.all("txtkartaDateofBirth").style.display = "none";
                document.all("txtkartaPAN").style.display = "none";
                document.all("txtkartaAdhar").style.display = "none";
                document.all("lblkartaMale").style.display = "none";
                document.all("lblKartaFeMale").style.display = "none";

                //byp10 
                
                 // document.all("").style.display = "none";


                document.all("lbladharvault").style.display = "none";
                document.all("txtKartaAdharVaultno").style.display = "none";
                document.all("lblVID").style.display = "none";
                document.all("txtKartaVID").style.display = "none";

                document.all("lblNameofkartaRequired").style.display = "none";
                document.all("lblGenderofKaratReq").style.display = "none";
                document.all("lbldateofBirthRequired").style.display = "none";
                document.all("lblPANofKartaReq").style.display = "none";

                document.all("btnGetTokenKarta").style.display = "none";
                document.all("btnGetAadharKarta").style.display = "none";

                document.all("lblNameofKarata").style.display = "none";
                document.all("lblFathersnameofkarat").style.display = "none";
                document.all("lblgenderkarta").style.display = "none";
                document.all("lbldateofbirthofkarta").style.display = "none";
                document.all("lblPAN").style.display = "none";
                document.all("LblAdhar").style.display = "none";;

                document.all("txtNameOfKarta").value = "";
                document.all("txtkartaFathersName").value = "";
                document.all("optMaleKarta").checked = false;
                document.all("optFemaleKarta").checked = false;
                  

                  //byp10
                

                 document.all("optnotAppalicableKrata").checked = false;
                  

                document.all("txtkartaDateofBirth").value = "dd/mm/yyyy";
                document.all("txtkartaPAN").value = "";
                document.all("txtkartaAdhar").value = "";
                document.all("txtKartaAdharVaultno").value = "";
                document.all("txtKartaVID").value = "";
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

        function cmdPaymentBankBtn_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtCBankCode").value = retVal.BranchCode;
                document.getElementById("txtCBankName").value = retVal.BankName;
                document.getElementById("txtCBranchName").value = retVal.BranchName;

                //				document.getElementById("txtCBankName").title = retVal.BankName 
                //					+ "(" +retVal.BranchName  + ")";
                document.getElementById("txtCMICR").value = retVal.MICR;
            }
            else {
				/*document.getElementById("txtCBankCode").value = "";
				document.getElementById("txtCBankName").value = "";
				document.getElementById("txtCBranchName").value = "";
				document.getElementById("txtCMICR").value = "";*/
            }
        }
        function cmdBillScheme_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../nsdl/frameBillSchemeHelpList.htm", oArg, "dialogHeight:400px");
            if (retVal != null) {
                document.getElementById("txtBillScheme").value = retVal.SchemeCode;
                document.getElementById("txtBillSchemeDesc").value = retVal.SchemeDesc;
                //document.all("lstStatementFrequency").focus();
            }
        }
        function txtBillScheme_onChange() {
            document.getElementById("txtBillSchemeDesc").value = "";
        }
        function cmdDivBankSearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
            if (retVal != null) {
                document.all("lstBnkAccntType").focus();
                if (trim(retVal.BankName) != "")
                    document.getElementById("txtBnkName").value = retVal.BankName;
                //	+ "(" +retVal.BranchName  + ")";
                if (trim(retVal.BankName) != "")
                    document.getElementById("txtBnkName").title = retVal.BankName
                        + "(" + retVal.BranchName + ")";

                //alert(retVal.Add1);	
                document.getElementById("txtBnkMICR").value = retVal.MICR;
                document.getElementById("txtBnkAddress").value = retVal.BranchName;
                document.getElementById("txtBnkAddress2").value = retVal.Add1;
                document.getElementById("txtBnkAddress3").value = retVal.Add2;
                document.getElementById("txtBnkAddress4").value = retVal.Add3;
                document.getElementById("txtBnkPIN").value = retVal.Pin;
                document.getElementById("hdnBnkBranchCode").value = retVal.BranchCode;
                document.getElementById("txtifsc").value = retVal.IFSC;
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
                document.getElementById("txtBnkMICR").value = retVal.MICR;
                document.getElementById("txtBnkPIN").value = retVal.Pin;
            }
        }
        // Chandani Start
        function cmdDivIFSCSearchFirstNominee_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("frameIFSCSearch.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtFirstNomineeBankCode").value = retVal.IFSC;
                document.getElementById("txtFirstNomineeBankAcctName").value = retVal.BankName;
            }
        }

        function cmdDivIFSCSearchSecondNominee_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("frameIFSCSearch.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecondNomineeBankCode").value = retVal.IFSC;
                document.getElementById("txtSecondNomineeBankAcctName").value = retVal.BankName;
            }
        }

        function cmdDivIFSCSearchThirdNominee_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("frameIFSCSearch.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdNomineeBankCode").value = retVal.IFSC;
                document.getElementById("txtThirdNomineeBankAcctName").value = retVal.BankName;
            }
        }
        function RequireBankAccNo() {
            if (document.all("txtFirstNomineeBankCode").value.toString() != "") {
                document.all("spnFirstNomineeBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnFirstNomineeBankAcctNo").style.display = "none";
            }

            if (document.all("txtSecondNomineeBankCode").value.toString() != "") {
                document.all("spnSecondNomineeBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnSecondNomineeBankAcctNo").style.display = "none";
            }

            if (document.all("txtThirdNomineeBankCode").value.toString() != "") {
                document.all("spnThirdNomineeBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnThirdNomineeBankAcctNo").style.display = "none";
            }
        }
        //END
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
        function PMSClientAccFlage_onchange() {
            
            if (document.all("chkPMSClientAccFlage").checked == false) {
                document.getElementById("txtPMSSEBIRegNo").value = "";
                document.getElementById("txtPMSSEBIRegNo").disabled = true;
            }
            if(document.all("chkPMSClientAccFlage").checked == true)
            { document.getElementById("txtPMSSEBIRegNo").disabled = false; }
        }
        //byp huf
        function lstAccntType_onchange() {
            try {
                
                //document.getElementById("txtPMSSEBIRegNo").disabled = true;
                //document.all("chkPMSClientAccFlage").disabled = true;
                document.all("chkPMSClientAccFlage").checked = false;
               
                
                if (document.all("lstAccntType").value == 16) {
                    document.getElementById("txtLEINo").style["display"] = "inline";
                    document.all("LblLEINo").style.display = "inline";    

                    document.all("txtLEINo").disabled = false;
                    //Change For HUF
                    document.getElementById("divInd").style["display"] = "none";
                    document.getElementById("divNonInd").style["display"] = "inline";
                }
                else {

                    document.getElementById("txtLEINo").style["display"] = "none";
                    document.all("LblLEINo").style.display = "none";    

                    document.all("txtLEINo").disabled = true;
                    //Change For HUF
                    document.getElementById("divNonInd").style["display"] = "none";
                    document.getElementById("divInd").style["display"] = "inline";
                }






                show_hideAdharDetails();
                show_HUFAadharFields();
                ShowKartaFields();
                var lstElement = document.getElementById("lstAccntType")
                document.all("hdnAcType").value = document.all("lstAccntType").value;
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
                // display hide foreign address field 
                var foreignAddressPanel = document.getElementById("pnlForeignAddress");
                foreignAddressPanel.style.visibility = "visible";
		        /*// if ( event.srcElement != null)
                 if ( lstElement != null)
                    {
                        //var selectedElement = event.srcElement.value ;			 
                        var selectedElement = lstElement.value ;			 
                        if (selectedElement==4 || selectedElement == 7 )			
                        foreignAddressPanel.style.visibility = "visible";						
                        else 		 						
                        foreignAddressPanel.style.visibility = "hidden";							
                    }
                    */
                if (document.all("lstAccntType").value == 1) {
                    document.all("txtRBIRefNo").readOnly = true;
                    document.all("txtRBIApprovalDate").readOnly = true;
                    document.all("txtRBIRefNo").value = "";
                    document.all("txtRBIApprovalDate").value = "dd/mm/yyyy";
                }
                else {
                    document.all("txtRBIRefNo").readOnly = false;
                    document.all("txtRBIApprovalDate").readOnly = false;
                }

                if (document.all("lstAccntType").value == 1 && (document.all("lstAcctSubType").value == 3 || document.all("lstAcctSubType").value == 6)) {
                    document.all("optNone").checked = true;
                    document.all("optNominee").disabled = true;
                    document.all("optGuardian").disabled = true;

                }
                else {
                    document.all("optNone").disabled = false;
                    document.all("optNominee").disabled = false;
                    document.all("optGuardian").disabled = false;
                }
		        /*document.all("optNone").checked = true;
                document.all("optNominee").disabled = false;
                document.all("optGuardian").disabled = false;*/

                // PIN code is allowed upto 10 digits for NRI and Foregein nationals
                if (document.all("lstAccntType").value == 4 || document.all("lstAccntType").value == 7) {
                    document.all("txtFZIP").maxLength = 7;
                    //SBI CAP Account Type
                    if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {
                        ForeginNRIHandle();
                    }
                }
                else {
                    if (document.all("txtFZIP").value != "") {
                        if (document.all("txtFZIP").value.length > 6) {
                            document.all("txtFZIP").value = "";
                        }
                    }
                    //SBI CAP Account Type
                    if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {

                        ForeginNRIHandle();
                    }
                    document.all("txtFZIP").maxLength = 6;
                }
                if (document.all("lstAccntType").value == 16) {
                    document.getElementById("txtHolderDOB").style.display = "none";
                    document.getElementById("lblDOB").style.display = "none";
                    document.getElementById("dvDOB").style.display = "none";
                    document.getElementById("txtHolderDOB").value = "dd/mm/yyyy";
                } else {
                    document.getElementById("txtHolderDOB").style.display = "inline";
                    document.getElementById("lblDOB").style.display = "inline";
                    document.getElementById("dvDOB").style.display = "inline";
                }

                addhandlers(document.forms[0].all);
		        /*if(document.all("txtFPhone").value !="" || document.all("txtFFax").value != "")	
                {
                    if(confirm("You have Changed the Account type,\nhence Correspondence Contact information will be lost.\nDo you want continue?"))
                    {
                        document.all("txtFPhone").value="";
                        document.all("txtFFax").value="";
                    }
                }*/
            }
            catch (ex) {
                stoperror();
            }

        }

        function stoperror() {
            return true;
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
                    e.type == "checkbox") {
                    var retval = isChanged(e);
                    if (retval == true) {
                        return true;
                    }
                }



                if (
                    e.name == "lstAddressPref" ||
                    e.name == "lstBnkAccntType" ||
                    e.name == "lstCBankAccntType" ||
                    e.name == "lstStatementFrequency" ||
                    e.name == "optNominee" ||
                    e.name == "lstRelation" ||
                    e.name == "ddlSecondNomineeRelationshipCode" ||
                    e.name == "ddlThirdNomineeRelationshipCode" ||
                    e.name == "optGuardian" ||
                    e.name == "optNone" ||
                    e.name == "lstFinancialStatus" ||
                    e.name == "lstFinancialStatusSecondHolder" ||
                    e.name == "lstFinancialStatusThirdHolder") {
                    var retval1 = isChanged(e);
                    if (retval1 == true) {
                        return true;
                    }
                }
            }

            return false;
        }
        function ValidatePANForAllHolders() {
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'NSDL');
            var Validations = "";
            if (ValidatePANOnline == "Y") {
                if (!document.getElementById("chkFirstHolderPanNo").checked) {
                    Validations += "Please Validate First Holder PAN. \n";
                }
                if (!document.getElementById("chkSecondHolderPanNo").checked && document.all("txtSecPAN").value != "" && document.all("txtSecHolderName").value != "") {
                    Validations += "Please Validate Second Holder PAN. \n";
                }
                if (!document.getElementById("chkThirdHolderPanNo").checked && document.all("txtTrdPAN").value != "" && document.all("txtTrdHolderName").value != "") {
                    Validations += "Please Validate Third Holder PAN. \n";
                }
                if (Validations.length > 0) {
                    alert(Validations);
                    return false;
                }
                return true;
            }
            return true;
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
            // Added By Chandni on 16-1-2017

            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300159' || window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300214') {
                document.all("hdnDPID").value = window.parent.frames("Header").document.all("lblNSDLDpId").innerText;
            }


            //End

            //Changes Start for SBI CAP

            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN306114') {

                if (document.all("lstAccntType").value != 4 && document.all("lstAccntType").value != 7) {
                    document.getElementById("txtLAddress4").value = document.getElementById("ddlLAddress4").value;
                    document.getElementById("txtCAddress4").value = document.getElementById("ddlCAddress4").value;
                    document.getElementById("txtFAddress4").value = document.getElementById("ddlFAddress4").value;
                    document.getElementById("txtNGAddress4").value = document.getElementById("ddlNGAddress4").value;

                    document.getElementById("txtBnkAddress4").value = document.getElementById("ddlBnkAddress4").value;

                    document.getElementById("txtMinorNomGrdAdd4").value = document.getElementById("ddlMinorNomGrdAdd4").value;
                    document.getElementById("txtSecCity").value = document.getElementById("ddlSecCity").value;
                    document.getElementById("txtThrdCity").value = document.getElementById("ddlThrdCity").value;
                    document.getElementById("txtMinorHldrNomAdd4").value = document.getElementById("ddlMinorHldrNomAdd4").value;
                }
                document.getElementById("chkFirstHolderPanNo").checked = document.getElementById("chkFirstHolderPanNo1").checked;
                document.getElementById("txtITPANo").value = document.getElementById("txtITPANo1").value;
            }
            //Changes End for SBI CAP
            if (document.all("optGuardian").checked == true) {	//if option guardian checked.				
                document.all("ckhSecGetParAddress").checked = false;
                document.all("ckhThrdGetParAddress").checked = false;
                document.all("chkSecHldrGetCoAddress").checked = false;
                document.all("chkThrdHldrGetCoAddress").checked = false;
                optMinorGuardian_Click();
            }

            var retval = true;
            document.all("cmdSave").style.display = "None";

            if (document.all("lstAccntType").disabled != false)
                retval = CheckFor_Changes(document.forms[0].all);

            if (retval == false) {
                alert("No Details modified on the form,\nPlease update any of the allowed data before proceeding.");
                document.all("cmdSave").style.display = "inline";
                return false;
            }
            debugger;
            var isValid;
            var isDateValid;
            var isIFSCValid;
            var isOtherBankValid;
            var isFinancialBankValid;
            var isPanValidate;
            isValid = validateEntryForm();
            //alert(isValid);
            isDateValid = validateDates();
            //alert(isDateValid);
            isIFSCValid = Validate_IFSC();
            //alert(isIFSCValid);
            isOtherBankValid = validate_OtherDetailTab_BankDetails();
            //alert(isOtherBankValid);
            isFinancialBankValid = validate_FinancialTab_BankDetails();
            //alert(isFinancialBankValid);
            isPanValidate = ValidatePANForAllHolders();
            //alert(isPanValidate);
            
            if (isValid && isDateValid && isIFSCValid && IsValidEntryForm && isOtherBankValid && isFinancialBankValid && isPanValidate && ValidateInwardId()) {
                return true;
            }
            else {

                document.getElementById("errorDialog").style.visibility = "visible";
                cmd_DisplayErrDialog_onclick();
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
                if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText != 'IN300159') {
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
            //Holder 
            if (document.all("txtHolderDOB").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtHolderDOB").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {
                        sDateErrors = "Holder/Nominee:Applicant DOB Date must be less or equal to Business Date.";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
            //Nominee
            if (document.all("txtNomineeDOB").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtNomineeDOB").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {
                        sDateErrors = "FIRST NOMINEE :Nominee DOB must be less or equal to Business Date";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
            //Second Nominee
            if (document.all("txtSecondNomineeDob").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtSecondNomineeDob").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {
                        sDateErrors = "SECCOND NOMINEE :Nominee DOB must be less or equal to Business Date";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
            //Third Nominee
            if (document.all("txtThirdNomineeDob").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtThirdNomineeDob").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {
                        sDateErrors = "THIRD NOMINEE :Nominee DOB must be less or equal to Business Date";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
            //Second Holder
            if (document.all("txtSecHldrDOB").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtSecHldrDOB").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {
                        sDateErrors = "Second Holder : DOB must be less or equal to Business Date";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
            //Third Holder
            if (document.all("txtTrdHldrDOB").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtTrdHldrDOB").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {
                        sDateErrors = "Third Holder : DOB must be less or equal to Business Date";
                        populateErrorTable(sDateErrors);
                    }
                }
            }

            //End
            if (document.all("txtSIExecDate").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtSIExecDate").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(BusinessDate, ExecutionDate);
                    //alert(retValCompare);
                    if (!retValCompare) {
                        sDateErrors = "Other Details : SI Execution Date must be greater than Business Date.";
                        populateErrorTable(sDateErrors);
                    }
                }
            }
            if (sDateErrors.trim().length > 0) {
                return false;
            }
            else {
                return true;
            }
        }
        //-------------------------------------------------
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
            IsValidEntryForm = false;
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

            if ((targetRow.all("txtCategoryvalue").value * 1) <= (3))
                return;

            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);

            if ((oTable.rows.length) == rowIndex)
                document.all("hdnRefNo").value = (document.all("hdnRefNo").value * 1) - 1;

            if ((oTable.rows.length) == rowIndex)
                document.all("hdnSigRefNo").value = (document.all("hdnSigRefNo").value * 1) - 1;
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

            //alert(document.all("hdnRefNoPOA").value)	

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

            //POA Circular NSDL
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
        function cmdAddSignatory_onClick(signame, category) {
            //alert("inside cmdAddSignatory_onClick");
            var oTable;
            var newRow;
            var newCell;
            refNo = document.all("hdnRefNo").value;
            refNo = (refNo * 1) + 1;
            document.all("hdnRefNo").value = refNo;

            /*SigrefNo = document.all("hdnSigRefNo").value  ;
            SigrefNo = (SigrefNo*1) + 1 ;
            document.all("hdnSigRefNo").value = SigrefNo ;
            */
            oTable = document.all("tblSignatories");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();
            if (document.all("hdnDPMVersion").value == "12.0")
                newCell.innerHTML = "<input  MaxLength='9' onkeypress='eventHandler(\"NUMBER\",\"!*@{}.[]:-#$%^\")' ReadOnly='True' class = 'inputText'  id='txtReference" + refNo + "' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = ''>"
                    + "&nbsp; <input class='inputButton' id='cmdSignatoryHelpList" + refNo + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdSignatoryHelpList_onClick(" + refNo + ")' type='button' value='S' name='cmdSignatoryHelpList'>";
            else
                newCell.innerHTML = "<input  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + refNo + "'>"



            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName" + refNo + "' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + signame + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + category + "' >"
                + "<input  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='" + CategoryVal(category) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='15' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtSigReference' name= 'txtSigReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + SigrefNo + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveSignatory'>";


        }

        function CategoryVal(CategoryVal) {
            //alert("inside CategoryVal");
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
        //-------------------------------			
        function txtCategoryText_onclick() {

            //alert("inside txtCategoryText_onclick");	
            var oDialog;
            var oTable;
            var oSourceButton;
            var newRow;
            var newCell;
            //document.getElementById("categoryDialog").style.visibility = "visible"  ;	
            oTable = document.all("tblCategory");
            oDialog = document.all("categoryDialog");
            //oDialog.style.visibility = "visible";				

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

        //Added by kajal for Coparcener
        function cmdRemoveCoparcener_onClick(targetRow) {
            oTable = document.all("tblCoparcener");

            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
//byp
           refNo = document.all("hdnCorpRefNo").value;
            refNo = (refNo * 1) - 1;
            document.all("hdnCorpRefNo").value = refNo;

//end
            /*	
            if((oTable.rows.length) == rowIndex )
                document.all("hdnRefNo").value = rowIndex - 1 ;
                */
            //		
            //document.all("hdnRefPOAId").value = parseInt(document.all("hdnRefPOAId").value) - 1;		
        }
        function cmdAddCoparcener_onClick(CoparcenerName, RelwithKarta) {
            //alert("inside cmdAddCoparcener_onClick");
            var oTable;
            var newRow;
            var newCell;
            refNo = document.all("hdnCorpRefNo").value;
            refNo = (refNo * 1) + 1;
            document.all("hdnCorpRefNo").value = refNo;

            /*SigrefNo = document.all("hdnSigRefNo").value  ;
            SigrefNo = (SigrefNo*1) + 1 ;
            document.all("hdnSigRefNo").value = SigrefNo ;
            */
            oTable = document.all("tblCoparcener");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtCoparcenerName" + refNo + "' name = 'txtCoparcenerName' style='WIDTH: 250px; HEIGHT: 20px' type='text' size='19' value = '" + CoparcenerName + "'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<select name='lstGender' id='lstGender" + refNo + "'><option value='1' >Male</option><option value='2' >Female</option><option value='3' >TransGender</option></select>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' onblur='CheckInputDate(this)' class = 'inputText' id='txtDOB" + refNo + "' name = 'txtDOB' style='WIDTH: 100px; HEIGHT: 20px' type='text' size='15' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input  MaxLength='45'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' onblur='ValidateCoparecenerName(this)' class = 'inputText' id='txtRelationWithKarta" + refNo + "' name = 'txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='25' value = '" + RelwithKarta + "'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<select name='lsCoparorMember' id='lsCoparorMember" + refNo + "' style='WIDTH: 100px; HEIGHT: 20px'><option value='1' >Coparcener</option><option value='2' >Member</option></select>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveCoparcener' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCoparcener_onClick(" + id + ")' type='button' value='-' name='cmdRemoveCoparcener'>";


        }

        function GenderVal(GenderVal) {
            //alert("inside GenderVal");
            if (GenderVal == "Male")
                return "1";
            if (GenderVal == "Female")
                return "2";
             

          //bypo

              if (GenderVal == "Trans Gender")
                return "3";
        }
        //-------------------------------			
        function txtGender_onclick() {

            //alert("inside txtCategoryText_onclick");	
            var oDialog;
            var oTable;
            var oSourceButton;
            var newRow;
            var newCell;
            //document.getElementById("GenderDialog").style.visibility = "visible"  ;	
            oTable = document.all("tblGender");
            oDialog = document.all("GenderDialog");
            //oDialog.style.visibility = "visible";				

            oDialog.style.left = event.clientX;
            oDialog.style.top = event.clientY;

            selectedGenderTextBox = window.event.srcElement;
            selectedGenderHidden = window.event.srcElement.parentElement.children.item(1);

            // clear table 
            for (curr_row = oTable.rows.length - 1; curr_row >= 1; curr_row--) {
                oTable.deleteRow(curr_row);
            }

            newRow = oTable.insertRow();
            newRow.attachEvent("onclick", selectGender);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "Male";
            newCell = newRow.insertCell();
            newCell.innerHTML = "1";    //need to check byp

            newRow = oTable.insertRow();
            newRow.attachEvent("onclick", selectGender);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "Female ";
            newCell = newRow.insertCell();
            newCell.innerHTML = "2";  //need to check byp



           //byp10

             newRow = oTable.insertRow();
            newRow.attachEvent("onclick", selectGender);
            newRow.style.cursor = "HAND";
            newCell = newRow.insertCell();
            newCell.innerHTML = "Trans Gender";
            newCell = newRow.insertCell();
            newCell.innerHTML = "3";  


            document.all("GenderDialog").style.visibility = "visible";
        }

        function selectGender() {
            selectedGenderTextBox.value = window.event.srcElement.parentElement.children.item(0).innerHTML;
            selectedGenderHidden.value = window.event.srcElement.parentElement.children.item(1).innerHTML;
        }

        function GenderDialog_onmouseleave() {
            document.all("GenderDialog").style.visibility = "hidden";
        }

        //Shweta
        function btnsecondmobholder_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtisdcode2holder").value = retVal.ISDCode;
            }
        }

        //btnsecondmobholder_onclick()

        //End

        //----------- Toggle, display for error message table	
        var oPopup = window.createPopup();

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

        var tempName;
        var tempAddress1;
        var tempAddress2;
        var tempAddress3;
        var tempAddress4;
        var tempZip;
        var tempRelation;
        var tempIsMinor;
        var tempDob;
        var tempNGAadharNm;
         // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
        var tempNGState;
        var tempNGCountry;
         // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END


        function cmdNomineeChange_onclick() {
            //document.all("chkCopyToNGAddress").checked =false;
            document.all("chkCopyToNGAddress").disabled = false;
            //document.all("cmdNomineeDone").style.display ="inline" ;
            document.all("cmdNomineeCancel").style.display = "inline";
            document.all("cmdNomineeChange").style.display = "none"
            document.all("txtNGName").disabled = false;
            document.all("txtNGAddress1").disabled = false;
            document.all("txtNGAddress2").disabled = false;
            document.all("txtNGAddress3").disabled = false;
            document.all("txtNGAddress4").disabled = false;
            document.all("txtNGZIP").disabled = false;
            document.all("lstRelation").disabled = false;
            document.all("chkMinor").disabled = false;
            document.all("txtNomineeDOB").disabled = false;
            document.all("txtNGAadharNum").disabled = false;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            document.getElementById("ddlNGState").disabled = false;
            document.getElementById("ddlNGCountry").disabled = false;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END

            tempName = document.all("txtNGName").value;
            tempAddress1 = document.all("txtNGAddress1").value;
            tempAddress2 = document.all("txtNGAddress2").value;
            tempAddress3 = document.all("txtNGAddress3").value;
            tempAddress4 = document.all("txtNGAddress4").value;
            tempZip = document.all("txtNGZIP").value;
            tempRelation = document.all("lstRelation").value;
            tempIsMinor = document.all("chkMinor").checked;
            tempDob = document.all("txtNomineeDOB").value;
            tempNGAadharNm = document.all("txtNGAadharNum").value;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            tempNGState = document.all("ddlNGState").value;
            tempNGCountry = document.all("ddlNGCountry").value;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END



        }
        function cmdNomineeDone_onclick() {
            var account = document.all("hdnSelectedItem").value;
            var user = document.all("hdnSessionUser").value;
            var Name = document.all("txtNGName").value;
            var Address1 = document.all("txtNGAddress1").value;
            var Address2 = document.all("txtNGAddress2").value;
            var Address3 = document.all("txtNGAddress3").value;
            var Address4 = document.all("txtNGAddress4").value;
            var ZIP = document.all("txtNGZIP").value;
            var Relation = document.all("lstRelation").value;
            var isMinor = document.all("chkMinor").checked;
            var date = document.all("txtNomineeDOB").value;
            var AadharNm = document.all("txtNGAadharNum").value;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            var NGState = document.all("ddlNGState").value;
            var NGCountry = document.all("ddlNGCountry").value;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
            var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
            var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
            //NsdlInvAcct.aspx?op_id=CHANGE_NOMINEE
            var szRequest = "";
            szRequest = "&ACCT_ID=" + account
            szRequest += "&USER=" + user
            szRequest += "&NAME=" + Name
            szRequest += "&ADDRESS1=" + Address1
            szRequest += "&ADDRESS2=" + Address2
            szRequest += "&ADDRESS3=" + Address3
            szRequest += "&ADDRESS4=" + Address4
            szRequest += "&ZIP=" + ZIP
            szRequest += "&RELATION=" + Relation
            szRequest += "&DATE=" + date
            szRequest += "&ISMINOR=" + isMinor
            //alert('NsdlInvAcct.aspx?OP_ID=CHANGE_NOMINEE' + szRequest);
            var szURL = "NsdlInvAcct.aspx?OP_ID=CHANGE_NOMINEE" + szRequest
            var szHttpMethod = "POST";
            objHTTP.Open(szHttpMethod, szURL, false);
            objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            objHTTP.Send(2);
            var szReply = objHTTP.ResponseText;
            //alert(szReply);		
            document.all("cmdNomineeDone").style.display = "none";
            document.all("cmdNomineeCancel").style.display = "none";
            document.all("cmdNomineeChange").style.display = "inline"


            document.all("txtNGName").disabled = true;
            document.all("txtNGAddress1").disabled = true;
            document.all("txtNGAddress2").disabled = true;
            document.all("txtNGAddress3").disabled = true;
            document.all("txtNGAddress4").disabled = true;
            document.all("txtNGZIP").disabled = true;
            document.all("lstRelation").disabled = true;
            document.all("chkMinor").disabled = true;
            document.all("txtNomineeDOB").disabled = true;
            document.all("chkCopyToNGAddress").disabled = true;
            document.all("txtNGAadharNum").disabled = true;
             // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            document.all("ddlNGCountry").disabled = true;
            document.all("ddlNGState").disabled = true;
             // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END

        }
        function cmdNomineeCancel_onclick() {
            document.all("cmdNomineeDone").style.display = "none";
            document.all("cmdNomineeCancel").style.display = "none";
            document.all("cmdNomineeChange").style.display = "inline"


            document.all("txtNGName").disabled = true;
            document.all("txtNGAddress1").disabled = true;
            document.all("txtNGAddress2").disabled = true;
            document.all("txtNGAddress3").disabled = true;
            document.all("txtNGAddress4").disabled = true;
            document.all("txtNGZIP").disabled = true;
            document.all("lstRelation").disabled = true;
            document.all("chkMinor").disabled = true;
            document.all("txtNomineeDOB").disabled = true;
            //document.all("chkCopyToNGAddress").checked = false;
            document.all("chkCopyToNGAddress").disabled = true;
            document.all("txtNGAadharNum").disabled = true;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            document.all("ddlNGCountry").disabled = true;
            document.all("ddlNGState").disabled = true;
             // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END

            document.all("txtNGName").value = tempName;
            document.all("txtNGAddress1").value = tempAddress1;
            document.all("txtNGAddress2").value = tempAddress2;
            document.all("txtNGAddress3").value = tempAddress3;
            document.all("txtNGAddress4").value = tempAddress4;
            document.all("txtNGZIP").value = tempZip;
            document.all("lstRelation").value = tempRelation;
            document.all("chkMinor").checked = tempIsMinor;
            document.all("txtNomineeDOB").value = tempDob;
            document.all("txtNGAadharNum").value = tempNGAadharNm;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            document.all("ddlNGState").value = tempNGState;
            document.all("ddlNGCountry").value = tempNGCountry;
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END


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
                        //alert("status " + objHTTP.status);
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

                    if ((sBankBranchCode == null) || (sBankBranchCode == "")) {
                        alert("Default bank branch code is not selected for this branch");
                        return;

                    }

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
        function cmdClientSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null) {
                //retVal.ClientId ;

                document.getElementById("txtIntroducerRefID").value = retVal.ClientId;
            }

        }
        //ind
        function cmdCopyDetails_onclick(mType) {
            var oArg = new Object();
            oArg.operation = "COPY_DETAILS";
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

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/FHNAME") != null)
                        document.getElementById("txtHolderFHName").value
                            = node.getElementsByTagName("FHNAME").item(0).text;


                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/DOB") != null && node.getElementsByTagName("DOB").item(0).text != "")
                        if (node.getElementsByTagName("DOB").item(0).text.trim() == "")
                            document.getElementById("txtHolderDOB").value = "dd/mm/yyyy";
                        else
                            document.getElementById("txtHolderDOB").value
                                = node.getElementsByTagName("DOB").item(0).text;


                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/ITPA") != null) {
                        document.getElementById("txtITPANo").value
                            = node.getElementsByTagName("ITPA").item(0).text;

                        //SBI CAP
                        document.getElementById("txtITPANo1").value = node.getElementsByTagName("ITPA").item(0).text;
                    }

                    if (ResponseXMLDOM.selectSingleNode("RESPONSE/OCCUPATION") != null)
                        document.getElementById("lstOccupation").value
                            = node.getElementsByTagName("OCCUPATION").item(0).text;

                }

                // Nominee  details  		
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");
                if (node != null) {
                    document.all("optNominee").checked = "true";
                    optNominee_onclick();
                    document.getElementById("txtNGName").value
                        = node.getElementsByTagName("NAME").item(0).text

                    document.getElementById("txtNGAddress1").value
                        = node.getElementsByTagName("ADDRESS1").item(0).text

                    document.getElementById("txtNGAddress2").value
                        = node.getElementsByTagName("ADDRESS2").item(0).text

                    document.getElementById("txtNGAddress3").value
                        = node.getElementsByTagName("ADDRESS3").item(0).text

                    document.getElementById("txtNGAddress4").value
                        = node.getElementsByTagName("ADDRESS4").item(0).text

                    document.getElementById("txtNGZIP").value
                        = node.getElementsByTagName("PIN").item(0).text;

                    if (node.getElementsByTagName("DOB").item(0).text.trim() == "")
                        document.getElementById("txtNomineeDOB").value = "dd/mm/yyyy";
                    else
                        document.getElementById("txtNomineeDOB").value = node.getElementsByTagName("DOB").item(0).text;


                    if (node.getElementsByTagName("SECOND_NOMINEE_DOB").item(0).text.trim() == "")
                        document.getElementById("txtSecondNomineeDob").value = "dd/mm/yyyy";
                    else
                        document.getElementById("txtSecondNomineeDob").value = node.getElementsByTagName("SECOND_NOMINEE_DOB").item(0).text;

                    if (node.getElementsByTagName("THIRD_NOMINEE_DOB").item(0).text.trim() == "")
                        document.getElementById("txtThirdNomineeDob").value = "dd/mm/yyyy";
                    else
                        document.getElementById("txtThirdNomineeDob").value = node.getElementsByTagName("THIRD_NOMINEE_DOB").item(0).text;



                    if (node.getElementsByTagName("IS_MINOR").item(0).text == "True") {
                        document.getElementById("chkMinor").checked = "true";
                    }
                    else {
                        document.getElementById("chkMinor").checked = false;
                    }

                    //Added By Chandani 
                    if (node.getElementsByTagName("SECOND_NOMINEE_IS_MINOR").item(0).text == "True") {
                        document.getElementById("chkSecondNomineeIsMinor").checked = "true";
                    }
                    else {
                        document.getElementById("chkSecondNomineeIsMinor").checked = false;
                    }

                    if (node.getElementsByTagName("THIRD_NOMINEE_IS_MINOR").item(0).text == "True") {
                        document.getElementById("chkThirdNomineeIsMinor").checked = "true";
                    }
                    else {
                        document.getElementById("chkThirdNomineeIsMinor").checked = false;
                    }


                    if (node.getElementsByTagName("FIRST_NOMINEE_BANK_ACCT_TYPE").item(0).text != "")
                        document.getElementById("ddlFirstNomineeBankAcctType").value
                            = node.getElementsByTagName("FIRST_NOMINEE_BANK_ACCT_TYPE").item(0).text;

                    if (node.getElementsByTagName("SECOND_NOMINEE_BANK_ACCT_TYPE").item(0).text != "")
                        document.getElementById("ddlSecondNomineeBankAcctType").value
                            = node.getElementsByTagName("SECOND_NOMINEE_BANK_ACCT_TYPE").item(0).text;

                    if (node.getElementsByTagName("THIRD_NOMINEE_BANK_ACCT_TYPE").item(0).text != "")
                        document.getElementById("ddlThirdNomineeBankAcctType").value
                            = node.getElementsByTagName("THIRD_NOMINEE_BANK_ACCT_TYPE").item(0).text;


                    if (node.getElementsByTagName("RELATION").item(0).text != "")
                        document.getElementById("lstRelation").value
                            = node.getElementsByTagName("RELATION").item(0).text;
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
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/FADDRESS");
                if (node != null) {
                    document.getElementById("txtFAddress1").value
                        = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtFAddress2").value
                        = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtFAddress3").value
                        = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtFAddress4").value
                        = node.getElementsByTagName("ADDRESS4").item(0).text
                    document.getElementById("txtFPhone").value
                        = node.getElementsByTagName("PHONE").item(0).text;
                    document.getElementById("txtFZIP").value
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
                    //document.getElementById("txtBnkAddress").value 
                    //	= node.getElementsByTagName("BRANCH").item(0).text;	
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

                    //if (node.getElementsByTagName("SECOND_NOMINEE_BANK_ACCT_TYPE").item(0).text != "")
                    //    document.getElementById("ddlSecondNomineeBankAcctType").value
                    //       = node.getElementsByTagName("SECOND_NOMINEE_BANK_ACCT_TYPE").item(0).text;

                    //if (node.getElementsByTagName("THIRD_NOMINEE_BANK_ACCT_TYPE").item(0).text != "")
                    //    document.getElementById("ddlThirdNomineeBankAcctType").value
                    //       = node.getElementsByTagName("THIRD_NOMINEE_BANK_ACCT_TYPE").item(0).text; 
                }

                node = ResponseXMLDOM.selectSingleNode("RESPONSE/CBANK");
                if (node != null) {
                    //txtCBankName=			
                    //txtCBankAcctNumber=
                    //lstCBankAccntType=
                    //txtCBankCode
                    document.getElementById("txtCBankAcctNumber").value
                        = node.getElementsByTagName("ACCT_NUMBER").item(0).text;
                    document.getElementById("txtCBankName").value
                        = node.getElementsByTagName("NAME").item(0).text;
                    document.getElementById("txtCBranchName").value = node.getElementsByTagName("BRANCH").item(0).text;
                    //document.getElementById("txtBnkName").title += "(" +sBranchName  + ")";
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
                    document.getElementById("txtSecFHName").value
                        = node.getElementsByTagName("FHNAME").item(0).text;
                    document.getElementById("txtSecPAN").value
                        = node.getElementsByTagName("PAN").item(0).text;
                }

                node = ResponseXMLDOM.selectSingleNode("RESPONSE/THIRD_HOLDER");
                if (node != null) {
                    document.getElementById("txtTrdHolderName").value
                        = node.getElementsByTagName("NAME").item(0).text;
                    document.getElementById("txtTrdFHName").value
                        = node.getElementsByTagName("FHNAME").item(0).text;
                    document.getElementById("txtTrdPAN").value
                        = node.getElementsByTagName("PAN").item(0).text;
                }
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

        function cmdGroupSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameGroupHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtGroup").value = retVal.GroupName;
                document.getElementById("hdnGroupId").value = retVal.GroupId;
                document.getElementById("txtGroupId").value = retVal.GroupId;
            }
        }

        function optNominee_onclick() {
            opttblNomineeList_onclick('1');
            document.all("spnNominee1Title").innerText = "Nominee 1";
            document.all("optNomineeTable1").checked = "true";
            document.all("tblNomineeList").style.display = "block";
            document.all("pnlNGDetails").style.visibility = "visible";
            document.all("pnlNGDetails2").style.visibility = "visible";
            document.all("pnlNGDetails3").style.visibility = "visible";
            document.all("pnlNomineeDetails").style.visibility = "visible";
            document.all("pnlNomineeDetails2").style.visibility = "visible";
            document.all("pnlNomineeDetails3").style.visibility = "visible";
            document.all("pnlApplicantDetails").style.visibility = "hidden";
            document.all("pnlApplicantDetails2").style.visibility = "hidden";
            document.all("pnlApplicantDetails3").style.visibility = "hidden";
            document.all("pnlNomineeDetails").style.display = "block";
            document.all("pnlNomineeDetails2").style.display = "block";
            document.all("pnlNomineeDetails3").style.display = "block";
            document.all("pnlApplicantDetails").style.display = "none";
            document.all("pnlApplicantDetails2").style.display = "none";
            document.all("pnlApplicantDetails3").style.display = "none";
            document.all("pnlNGDetails").style.display = "block";
            document.all("pnlNGDetails2").style.display = "block";
            document.all("pnlNGDetails3").style.display = "block";
            //document.all("txtHolderDOB").value = "dd/mm/yyyy";  
            document.all("rowNegativeNDtls").style.display = "none";
            document.all("txtNegativeNRemark").value = "";
            document.all("chkMinorHldrNominee").checked = false;
            document.all("txtSecondNomineeDob").disabled = true;
            document.all("txtThirdNomineeDob").disabled = true;
            chkMinorHldrNominee_onclick(false);            

            lstRelation_onChange();
            ddlSecondNomineeRelationshipCode_onChange();
            ddlThirdNomineeRelationshipCode_onChange();
            //Chandani on 3-11-2016 bcz when Nominee Field should be displayed
            document.all("txtFirstNomineeMobileNo").style.visibility = "visible";
            document.all("txtFirstNomineePhoneNo").style.visibility = "visible";
            document.all("txtFirstNomineeFax").style.visibility = "visible";
            document.all("txtFirstNomineeEmailId").style.visibility = "visible";
            document.all("txtFirstNomineeAadhar").style.visibility = "visible";
            document.all("ChkFirstNomineePan").style.visibility = "visible";
            document.all("txtFirstNomineePan").style.visibility = "visible";
            document.all("txtFirstNomineeBankAcctNo").style.visibility = "visible";
            document.all("spnFirstNomineeBankAcctNo").style.visibility = "visible";
            document.all("txtFirstNomineeBankAcctName").style.visibility = "visible";
            document.all("txtFirstNomineeBankCode").style.visibility = "visible";
            document.all("ddlFirstNomineeBankAcctType").style.visibility = "visible";
            document.all("txtFirstNomineeClientId").style.visibility = "visible";
            document.all("txtFirstNomineeSharePercentage").style.visibility = "visible";
            document.all("chkSharePercentageEqualityFlag").style.visibility = "visible";
            document.all("lblFirstNomineeMobileNo").style.visibility = "visible";
            document.all("lblFirstNomineePhoneNo").style.visibility = "visible";
            document.all("lblFirstNomineeFax").style.visibility = "visible";
            document.all("lblFirstNomineeEmailId").style.visibility = "visible";
            document.all("lblFirstNomineeAadhar").style.visibility = "visible";
            document.all("lblFirstNomineePAN").style.visibility = "visible";
            document.all("lblFirstNomineeBankAcctNo").style.visibility = "visible";
            document.all("lblFirstNomineeBankAcctName").style.visibility = "visible";
            document.all("lblFirstNomineeBankCode").style.visibility = "visible";
            document.all("lblFirstNomineeBankAcctType").style.visibility = "visible";
            document.all("lblFirstNomineeClientId").style.visibility = "visible";
            document.all("lblFirstNomineeSharePercentage").style.visibility = "visible";
            document.all("chkSharePercentageEqualityFlag").style.visibility = "visible";
            document.all("cmdVerifyPANFirstNominee").style.visibility = "visible";
            document.all("lblSharePercentageEqualityFlag").style.visibility = "visible";
            document.all("cmdDivIFSCSearchFirstNominee").style.visibility = "visible";
            document.all("lblFirstNomineeVaultRefNumber").style.visibility = "visible";
            document.all("lblgardianVID").style.visibility = "visible";
            document.all("txtFirstNomineeVaultRefNumber").style.visibility = "visible";
            document.all("txtVIDfirstnominee").style.visibility = "visible";
            document.all("btnGetTokenFirstNominee").style.visibility = "visible";
            document.all("btnGetAadharFirstNominee").style.visibility = "visible";
            // Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058
            document.all("txtFirstNomineeDrivingLicense").style.visibility = "visible";
            document.all("txtFirstNomineePassport").style.visibility = "visible";
            document.all("ddlFNMCountry").style.visibility = "visible";
            document.all("ddlFNMState").style.visibility = "visible";
            document.all("lblFNMCountry").style.visibility = "visible";
            document.all("lblFNMState").style.visibility = "visible";
            document.all("colorids").style.visibility = "visible";
            document.all("coloride").style.visibility = "visible";
            document.all("colorid").style.visibility = "visible";
            document.all("coloridm").style.visibility = "visible";
            document.all("lblAadharId").style.display = "none";
            document.all("txtNGAadharNum").style.display = "none";
            //document.all("btnNGAadharNum").style.display = "none";
            document.all("lblFlgNMDeState").style.visibility = "visible";
            document.all("lstFlgNMDeState").style.visibility = "visible";
            document.all("lblpasspor").style.visibility = "visible";
            document.all("lbldiriving").style.visibility = "visible";
			document.all("trtxtfirstnominee").style.visibility = "visible";
			document.all("trtxtfirstnomineeDOB").style.visibility = "visible";
			// Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
			document.all("ddlNGCountry").style.display = "none";
			document.all("ddlNGState").style.display = "none";
			document.all("lblNGCountry").style.display = "none";
            document.all("lblNGState").style.display = "none";
             // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
            
        }
        function optNone_onclick() {
            document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
            document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
            document.all("tblNomineeList").style.display = "none";
            document.all("pnlNGDetails").style.visibility = "hidden";
            document.all("pnlNomineeDetails").style.visibility = "hidden";
            document.all("pnlApplicantDetails").style.visibility = "hidden";
            document.all("rowNegativeNDtls").style.display = "inline";
            document.all("pnlNGDetails").style.display = "none";
            document.all("pnlNomineeDetails").style.display = "none";
            document.all("pnlApplicantDetails").style.display = "none";

            document.all("pnlNGDetails2").style.visibility = "hidden";
            document.all("pnlNomineeDetails2").style.visibility = "hidden";
            document.all("pnlApplicantDetails2").style.visibility = "hidden";
            document.all("pnlNGDetails2").style.display = "none";
            document.all("pnlNomineeDetails2").style.display = "none";
            document.all("pnlApplicantDetails2").style.display = "none";

            document.all("pnlNGDetails3").style.visibility = "hidden";
            document.all("pnlNomineeDetails3").style.visibility = "hidden";
            document.all("pnlApplicantDetails3").style.visibility = "hidden";
            document.all("pnlNGDetails3").style.display = "none";
            document.all("pnlNomineeDetails3").style.display = "none";
            document.all("pnlApplicantDetails3").style.display = "none";

            


            document.all("txtNGName").value = "";
            document.all("txtNGAddress1").value = "";
            document.all("txtNGAddress2").value = "";
            document.all("txtNGAddress3").value = "";
            document.all("txtNGAddress4").value = "";
            document.all("txtNGZIP").value = "";
            document.all("txtNGAadharNum").value = "";
            document.all("txtNGAadharNum").value = "";
            document.all("chkMinor").checked = false;
            document.all("txtFirstNomineeMobileNo").value = "";
            document.all("txtFirstNomineePhoneNo").value = "";
            document.all("txtFirstNomineeFax").value = "";
            document.all("txtFirstNomineeEmailId").value = "";
            document.all("txtFirstNomineeAadhar").value = "";
            document.all("txtFirstNomineePan").value = "";
            document.all("ChkFirstNomineePan").checked = false;
            document.all("txtFirstNomineeBankAcctName").value = "";
            document.all("txtFirstNomineeBankAcctNo").value = "";
            document.all("ddlFirstNomineeBankAcctType").value = -1;
            document.all("txtFirstNomineeBankCode").value = "";
            document.all("txtFirstNomineeClientId").value = "";
            document.all("txtFirstNomineeSharePercentage").value = "";
            document.all("chkSharePercentageEqualityFlag").checked = false;
            document.all("txtFirstNomineeVaultRefNumber").value = "";
            document.all("txtVIDfirstnominee").value = "";
            chkMinor_onclick();
            chkSecondNomineeIsMinor_onclick();
            chkThirdNomineeIsMinor_onclick();
            document.all("chkMinorHldrNominee").checked = false;
            document.all("chkSecondNomineeIsMinor").checked = false;
            document.all("chkThirdNomineeIsMinor").checked = false;
            chkMinorHldrNominee_onclick(false);
            document.all("lstRelation").value = "-1";
            document.all("ddlSecondNomineeRelationshipCode").value = "-1";
            document.all("ddlThirdNomineeRelationshipCode").value = "-1";
            document.all("txtNomineeDOB").value = "dd/mm/yyyy";
            document.all("txtSecondNomineeDob").value = "dd/mm/yyyy";
            document.all("txtThirdNomineeDob").value = "dd/mm/yyyy";
            //document.all("txtHolderDOB").value = "dd/mm/yyyy";   

            document.all("txtMinorNomGrdName").value = "";
            document.all("txtMinorNomGrdAdd1").value = "";
            document.all("txtMinorNomGrdAdd2").value = "";
            document.all("txtMinorNomGrdAdd3").value = "";
            document.all("txtMinorNomGrdAdd4").value = "";
            document.all("txtMinorNomGrdPIN").value = "";
            document.all("txtFirstMinorNomineeGuardianMobile").value = "";
            document.all("txtFirstMinorNomineeGuardianPhone").value = "";
            document.all("txtFirstMinorNomineeGuardianFax").value = "";
            document.all("txtFirstMinorNomineeGuardianEmail").value = "";
            document.all("txtFirstMinorNomineeGuardianAadhar").value = "";
            document.all("txtFirstMinorNomineeGuardianPan").value = "";
            document.all("ChkFirstNomineeGrdPan").checked = false;
            //Second Nominee
            document.all("txtSecondNomineeName").value = "";
            document.all("txtSecondNomineeAddress1").value = "";
            document.all("txtSecondNomineeAddress2").value = "";
            document.all("txtSecondNomineeAddress3").value = "";
            document.all("txtSecondNomineeAddress4").value = "";
            document.all("txtSecondNomineePin").value = "";
            document.all("txtSecondNomineeMobileNo").value = "";
            document.all("txtSecondNomineePhoneNo").value = "";
            document.all("txtSecondNomineeFax").value = "";
            document.all("txtSecondNomineeEmailId").value = "";
            document.all("txtSecondNomineeAadhar").value = "";
            document.all("txtSecondNomineePan").value = "";
            document.all("ChkSecondNomineePan").checked = false;
            document.all("txtSecondNomineeBankAcctName").value = "";
            document.all("txtSecondNomineeBankAcctNo").value = "";
            document.all("ddlSecondNomineeBankAcctType").value = -1;
            document.all("txtSecondNomineeBankCode").value = "";
            document.all("txtSecondNomineeClientId").value = "";
            document.all("txtSecondNomineeSharePercentage").value = "";
            //document.all("chkFirstSecondGuardianSameFlag").checked = false;
            //Second Minor Nominee Gaurdian
            document.all("txtSecondMinorNomineeGuardianName").value = "";
            document.all("txtSecondMinorNomineeGuardianAddr1").value = "";
            document.all("txtSecondMinorNomineeGuardianAddr2").value = "";
            document.all("txtSecondMinorNomineeGuardianAddr3").value = "";
            document.all("txtSecondMinorNomineeGuardianAddr4").value = "";
            document.all("txtSecondMinorNomineeGuardianPin").value = "";
            document.all("txtSecondMinorNomineeGuardianMobile").value = "";
            document.all("txtSecondMinorNomineeGuardianPhone").value = "";
            document.all("txtSecondMinorNomineeGuardianFax").value = "";
            document.all("txtSecondMinorNomineeGuardianEmail").value = "";
            document.all("txtSecondMinorNomineeGuardianAadhar").value = "";
            document.all("txtSecondMinorNomineeGuardianPan").value = "";
            document.all("ChkSecNomineeGrdPan").checked = false;
            // Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058
            document.all("txtFirstNomineeDrivingLicense").value = "";
            document.all("txtFirstNomineePassport").value = "";
            //Third Nominee
            document.all("txtThirdNomineeName").value = "";
            document.all("txtThirdNomineeAddress1").value = "";
            document.all("txtThirdNomineeAddress2").value = "";
            document.all("txtThirdNomineeAddress3").value = "";
            document.all("txtThirdNomineeAddress4").value = "";
            document.all("txtThirdNomineePin").value = "";
            document.all("txtThirdNomineeMobileNo").value = "";
            document.all("txtThirdNomineePhoneNo").value = "";
            document.all("txtThirdNomineeFax").value = "";
            document.all("txtThirdNomineeEmailId").value = "";
            document.all("txtThirdNomineeAadhar").value = "";
            document.all("txtThirdNomineePan").value = "";
            document.all("chkThirdNomineePanNo").checked = false;
            document.all("txtThirdNomineeBankAcctName").value = "";
            document.all("txtThirdNomineeBankAcctNo").value = "";
            document.all("ddlThirdNomineeBankAcctType").value = -1;
            document.all("txtThirdNomineeBankCode").value = "";
            document.all("txtThirdNomineeClientId").value = "";
            document.all("txtThirdNomineeSharePercentage").value = "";
            //document.all("chkFirstThirdGuardianSameFlag").checked = false;
            //Third Minor Nominee Gaurdian
            document.all("txtThirdMinorNomineeGuardianName").value = "";
            document.all("txtThirdMinorNomineeGuardianAddr1").value = "";
            document.all("txtThirdMinorNomineeGuardianAddr2").value = "";
            document.all("txtThirdMinorNomineeGuardianAddr3").value = "";
            document.all("txtThirdMinorNomineeGuardianAddr4").value = "";
            document.all("txtThirdMinorNomineeGuardianPin").value = "";
            document.all("txtThirdMinorNomineeGuardianMobile").value = "";
            document.all("txtThirdMinorNomineeGuardianPhone").value = "";
            document.all("txtThirdMinorNomineeGuardianFax").value = "";
            document.all("txtThirdMinorNomineeGuardianEmail").value = "";
            document.all("txtThirdMinorNomineeGuardianAadhar").value = "";
            document.all("txtThirdMinorNomineeGuardianPan").value = "";
            document.all("ChkThrdNomineeGrdPan").checked = false;

            document.all("txtFirstNomineeVaultRefNumber").value = "";
            document.all("txtVIDfirstnominee").value = "";
            document.all("txtSecondNomineeVaultRefNumber").value = "";
            document.all("txtThirdNomineeVaultRefNumber").value = "";
            document.all("txtFirstMinorNomineeGuardianVaultRefNo").value = "";
            document.all("txtSecondMinorNomineeGuardianVaultRefNo").value = "";
            document.all("txtThirdMinorNomineeGuardianVaultRefNo").value = "";
             // Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058
            document.all("txtSecondNomineeDrivingLicense").value = "";
            document.all("txtSecondNomineePassport").value = "";
            document.all("lblFlgNMDeState").style.visibility = "hidden";
            document.all("lstFlgNMDeState").style.visibility = "hidden";
            document.all("lstFlgNMDeState").value = 1;
            document.all("txtThirdNomineeDrivingLicense").value = "";
            document.all("txtThirdNomineePassport").value = "";
            document.all("txtThirdNomineePassport").value = "";
            //ManojK | 3rd Dec 2025 | 10 Nom
            document.all("ChkFirstNomineeIncapacitationFlag").checked = false;
            document.all("ChkSecNomineeIncapacitationFlag").checked = false;
            document.all("ChkThirdNomineeIncapacitationFlag").checked = false;
        }

        function optGuardian_onclick() {
            opttblNomineeList_onclick('1');
            document.all("spnNominee1Title").innerText = "Guardian";
            document.all("tblNomineeList").style.display = "none";
            document.all("pnlNGDetails").style.visibility = "visible";
            document.all("pnlApplicantDetails").style.visibility = "visible";
            document.all("pnlNomineeDetails").style.visibility = "hidden";
            document.all("pnlNomineeDetails").style.display = "none";
            document.all("pnlApplicantDetails").style.display = "block";
            document.all("pnlNGDetails").style.display = "block";
            document.all("rowNegativeNDtls").style.display = "none";

            document.all("pnlNGDetails2").style.visibility = "visible";
            document.all("pnlApplicantDetails2").style.visibility = "visible";
            document.all("pnlNomineeDetails2").style.visibility = "hidden";
            document.all("pnlNomineeDetails2").style.display = "none";
            document.all("pnlApplicantDetails2").style.display = "block";
            document.all("pnlNGDetails2").style.display = "block";

            document.all("pnlNGDetails3").style.visibility = "visible";
            document.all("pnlApplicantDetails3").style.visibility = "visible";
            document.all("pnlNomineeDetails3").style.visibility = "hidden";
            document.all("pnlNomineeDetails3").style.display = "none";
            document.all("pnlApplicantDetails3").style.display = "block";
            document.all("pnlNGDetails3").style.display = "block";
             // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            document.all("ddlNGCountry").style["display"] = "inline";
            document.all("lblNGCountry").style["display"] = "inline";
            document.all("lblNGState").style["display"] = "inline";
            document.all("ddlNGState").style["display"] = "inline";
             // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END

            document.all("txtNegativeNRemark").value = "";

            document.all("chkMinor").checked = false;
            chkMinor_onclick();
            document.all("lstRelation").value = "-1";
            document.all("txtNomineeDOB").value = "dd/mm/yyyy";

            document.all("txtMinorNomGrdName").value = "";
            document.all("txtMinorNomGrdAdd1").value = "";
            document.all("txtMinorNomGrdAdd2").value = "";
            document.all("txtMinorNomGrdAdd3").value = "";
            document.all("txtMinorNomGrdAdd4").value = "";
            document.all("txtMinorNomGrdPIN").value = "";
            //Added By Chandani
            document.all("txtFirstNomineeMobileNo").style.visibility = "hidden";
            document.all("txtFirstNomineePhoneNo").style.visibility = "hidden";
            document.all("txtFirstNomineeFax").style.visibility = "hidden";
            document.all("txtFirstNomineeEmailId").style.visibility = "hidden";
            document.all("txtFirstNomineeAadhar").style.visibility = "hidden";
            document.all("ChkFirstNomineePan").style.visibility = "hidden";
            document.all("txtFirstNomineePan").style.visibility = "hidden";
            document.all("txtFirstNomineeBankAcctNo").style.visibility = "hidden";
            document.all("spnFirstNomineeBankAcctNo").style.visibility = "hidden";
            document.all("txtFirstNomineeBankAcctName").style.visibility = "hidden";
            document.all("txtFirstNomineeBankCode").style.visibility = "hidden";
            document.all("ddlFirstNomineeBankAcctType").style.visibility = "hidden";
            document.all("txtFirstNomineeClientId").style.visibility = "hidden";
            document.all("txtFirstNomineeSharePercentage").style.visibility = "hidden";
            document.all("chkSharePercentageEqualityFlag").style.visibility = "hidden";
            document.all("lblFirstNomineeMobileNo").style.visibility = "hidden";
            document.all("lblFirstNomineePhoneNo").style.visibility = "hidden";
            document.all("lblFirstNomineeFax").style.visibility = "hidden";
            document.all("lblFirstNomineeEmailId").style.visibility = "hidden";
            document.all("lblFirstNomineeAadhar").style.visibility = "hidden";
            document.all("lblFirstNomineePAN").style.visibility = "hidden";
            document.all("lblFirstNomineeBankAcctNo").style.visibility = "hidden";
            document.all("lblFirstNomineeBankAcctName").style.visibility = "hidden";
            document.all("lblFirstNomineeBankCode").style.visibility = "hidden";
            document.all("lblFirstNomineeBankAcctType").style.visibility = "hidden";
            document.all("lblFirstNomineeClientId").style.visibility = "hidden";
            document.all("lblFirstNomineeSharePercentage").style.visibility = "hidden";
            document.all("chkSharePercentageEqualityFlag").style.visibility = "hidden";
            document.all("cmdVerifyPANFirstNominee").style.visibility = "hidden";
            document.all("lblSharePercentageEqualityFlag").style.visibility = "hidden";
            document.all("cmdDivIFSCSearchFirstNominee").style.visibility = "hidden";
            document.all("lblFirstNomineeVaultRefNumber").style.visibility = "hidden";
            document.all("lblgardianVID").style.visibility = "hidden";
            document.all("txtFirstNomineeVaultRefNumber").style.visibility = "hidden";
            document.all("txtVIDfirstnominee").style.visibility = "hidden";
            document.all("btnGetTokenFirstNominee").style.visibility = "hidden";
            document.all("btnGetAadharFirstNominee").style.visibility = "hidden";
            document.all("lblAadharId").style["display"] = "inline";
            document.all("txtNGAadharNum").style["display"] = "inline";
            //IBL Pan
            document.all("trchkfirstnominee").style.display = "none";
            document.all("trtxtfirstnominee").style.display = "none";
            // Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058
            document.all("txtFirstNomineeDrivingLicense").style.visibility = "hidden";
            document.all("txtFirstNomineePassport").style.visibility = "hidden";
            document.all("ddlFNMCountry").style.visibility = "hidden";
            document.all("ddlFNMState").style.visibility = "hidden";
            document.all("lblFNMCountry").style.visibility = "hidden";
            document.all("lblFNMState").style.visibility = "hidden";
            document.all("colorids").style.visibility = "hidden";
            document.all("coloride").style.visibility = "hidden";
            document.all("colorid").style.visibility = "hidden";
            document.all("coloridm").style.visibility = "hidden";
            document.all("lblpasspor").style.visibility = "hidden";
            document.all("lbldiriving").style.visibility = "hidden";
            document.all("trtxtfirstnominee").style.visibility = "hidden";
            document.all("trtxtfirstnomineeDOB").style.visibility = "hidden";

            document.all("lblFlgNMDeState").style.visibility = "hidden";
            document.all("lstFlgNMDeState").style.visibility = "hidden";
            document.all("lstFlgNMDeState").value = 1;
            
        }

        function lstAcctSubType_onChange() {
            if (document.all("lstAccntType").value == 1 && document.all("lstAcctSubType").value == 3) {
                document.all("chkNegativeNomination").disabled = true;
                document.all("txtNegativeNRemark").readOnly = true;
            }
            else {
                document.all("chkNegativeNomination").disabled = false;
                document.all("txtNegativeNRemark").readOnly = false;
            }
            show_hideAdharDetails();
            show_HUFAadharFields();
            document.all("hdnAcSubType").value = document.all("lstAcctSubType").value;
            var acctSubType = document.all("lstAcctSubType");
            var acctType = document.getElementById("lstAccntType");
            var secondHolderPanel = document.getElementById("pnlSecondHolderDetails");
            var thirdHolderPanel = document.getElementById("pnlThirdHolderDetails");
            var bActivate = (acctType.value == 1 && acctSubType.value == 3)

            secondHolderPanel.enabled = false && (!bActivate)
            thirdHolderPanel.enabled = false && (!bActivate);

            document.getElementById("txtSecHolderName").enabled = false && (!bActivate);
            document.getElementById("txtSecHolderName").readOnly = true && (bActivate);

            document.getElementById("txtSecFHName").enabled = false && (!bActivate);
            document.getElementById("txtSecFHName").readOnly = true && (bActivate);

            document.getElementById("txtSecPAN").enabled = false && (!bActivate);
            document.getElementById("txtSecPAN").readOnly = true && (bActivate);

            document.getElementById("txtTrdHolderName").enabled = false && (!bActivate);
            document.getElementById("txtTrdHolderName").readOnly = true && (bActivate);

            document.getElementById("txtTrdFHName").enabled = false && (!bActivate);
            document.getElementById("txtTrdFHName").readOnly = true && (bActivate);

            document.getElementById("txtTrdPAN").enabled = false && (!bActivate);
            document.getElementById("txtTrdPAN").readOnly = true && (bActivate);

            var AcctSubType = "";
            AcctSubType = document.all("lstAcctSubType").value;

            var AcctType = "";
            AcctType = document.all("lstAccntType").value;
            // condition changed  add (AcctType==1) && it is only applicable to HUF Account 
            if ((AcctType == 1) && (AcctSubType == 3 || AcctSubType == 6)) {
                if (document.all("optNominee").checked == true || document.all("optGuardian").checked == true || document.all("txtSecHolderName").value != "" || document.all("txtTrdHolderName").value != "") {
                    if (confirm("You have selected the Account sub type as HUF,\nhence Nominee/Guardian/Holder/Information selected for the account will be lost \n POA/Signatories for 2nd and 3rd holder will be removed.\nDo you want continue?")) {
                        optNone_onclick();
                        chkMinor_onclick(false);
                    }
                    else {
                        document.all("lstAcctSubType").value = 1;
                        return;
                    }
                }

                var oTable = document.all("tblPOADetails");
                for (var i = 1, row; row = oTable.rows[i]; i++) {
                    if (row.cells[0].childNodes[0].value == 2 || row.cells[0].childNodes[0].value == 3) {
                        oTable.deleteRow(i);
                        i--;
                    }
                }

                var tblSign = document.all("tblSignatories");
                for (var i = 1, row; row = tblSign.rows[i]; i++) {
                    if (row.cells[2].childNodes[1].value == 12 || row.cells[2].childNodes[1].value == 13) {
                        tblSign.deleteRow(i);
                        i--;
                    }
                }
                document.all("chkSecondHolderAuthFlag").checked = false;
                document.all("chkThirdHolderAuthFlag").checked = false;

                document.all("txtSecHolderName").value = "";
                document.all("txtSecFHName").value = "";
                document.all("txtSecAddrBuild").value = "";
                document.all("txtSecStreet").value = "";
                document.all("txtSecLocality").value = "";
                document.all("txtSecCity").value = "";
                document.all("txtSecPin").value = "";
                document.all("txtSecPhone").value = "";
                document.all("txtSecPAN").value = "";
                document.all("chkSecondHolderPanNo").checked = false;
                document.all("chkSecondHolderPanNo").disabled = true;
                document.all("txtSecMapinId").value = "";
                document.all("txtSecMobileNo").value = "";
                document.all("txtSecEmailId").value = "";
                document.all("txtAlternateSecondHolderEmail").value = "";

                document.all("txtAadharIdSecondHolder").value = "";
                document.all("txtAadharIdThirdHolder").value = "";
                document.all("txtCustIdSecondHolder").value = "";
                document.all("txtCustIdThirdHolder").value = "";


                document.all("txtTrdHldrDOB").value = "dd/mm/yyyy";
                document.all("ddlThrdCountry").value = "";

                document.all("txtSecHldrDOB").value = "dd/mm/yyyy";
                document.all("ddlSecCountry").value = "";

                document.all("chkSecondEmailRTA").checked = false;
                document.all("chkThirdEmailRTA").checked = false;
                document.all("chkSecSMSFlag").checked = false;
                document.all("chkSecSMSFlag").disabled = true;


                document.all("txtTrdHolderName").value = "";
                document.all("txtTrdFHName").value = "";

                document.all("txtThrdAddrBuild").value = "";
                document.all("txtThrdStreet").value = "";
                document.all("txtThrdlocality").value = "";
                document.all("txtThrdCity").value = "";
                document.all("txtThrdPin").value = "";
                document.all("txtThrdPhone").value = "";

                document.all("txtTrdPAN").value = "";
                document.all("chkThirdHolderPanNo").checked = false;
                document.all("chkThirdHolderPanNo").disabled = true;

                document.all("txtTrdMapinId").value = "";
                document.all("txtTrdMobileNo").value = "";
                document.all("txtTrdEmailId").value = "";
                document.all("txtAlternateThirdHolderEmail").value = "";

                document.all("chkTrdSMSFlag").checked = false;
                document.all("chkTrdSMSFlag").disabled = true;

                document.all("txtSecHolderName").readOnly = "readOnly";

                document.all("txtSecFHName").readOnly = "readOnly";

                document.all("txtSecAddrBuild").readOnly = "readOnly";
                document.all("txtSecStreet").readOnly = "readOnly";
                document.all("txtSecLocality").readOnly = "readOnly";
                document.all("txtSecCity").readOnly = "readOnly";
                document.all("txtSecPin").readOnly = "readOnly";
                document.all("txtSecPhone").readOnly = "readOnly";
                document.all("txtSecPAN").readOnly = "readOnly";
                document.all("txtSecMapinId").readOnly = "readOnly";
                document.all("txtSecMobileNo").readOnly = "readOnly";
                document.all("txtSecEmailId").readOnly = "readOnly";
                document.all("txtAlternateSecondHolderEmail").readOnly = "readOnly";

                document.all("txtTrdHolderName").readOnly = "readOnly";
                document.all("txtTrdFHName").readOnly = "readOnly";
                document.all("txtThrdAddrBuild").readOnly = "readOnly";
                document.all("txtThrdStreet").readOnly = "readOnly";
                document.all("txtThrdlocality").readOnly = "readOnly";
                document.all("txtThrdCity").readOnly = "readOnly";
                document.all("txtThrdPin").readOnly = "readOnly";
                document.all("txtThrdPhone").readOnly = "readOnly";
                document.all("txtTrdPAN").readOnly = "readOnly";
                document.all("txtTrdMapinId").readOnly = "readOnly";
                document.all("txtTrdMobileNo").readOnly = "readOnly";
                document.all("txtTrdEmailId").readOnly = "readOnly";
                document.all("txtAlternateThirdHolderEmail").readOnly = "readOnly";

                document.all("txtAadharIdSecondHolder").readOnly = "readOnly";
                document.all("txtAadharIdThirdHolder").readOnly = "readOnly";
                document.all("txtCustIdSecondHolder").readOnly = "readOnly";
                document.all("txtCustIdThirdHolder").readOnly = "readOnly";


                document.all("txtTrdHldrDOB").readOnly = "readOnly";
                document.all("ddlThrdCountry").disabled = true;


                document.all("txtSecHldrDOB").readOnly = "readOnly";
                document.all("ddlSecCountry").disabled = true;

                document.all("optNone").checked = true;
                document.all("optNominee").disabled = true;
                document.all("optGuardian").disabled = true;

                document.all("ckhSecGetParAddress").checked = false;
                document.all("chkSecHldrGetCoAddress").checked = false;
                document.all("ckhThrdGetParAddress").checked = false;
                document.all("chkThrdHldrGetCoAddress").checked = false;

                document.all("ckhSecGetParAddress").disabled = true;
                document.all("chkSecHldrGetCoAddress").disabled = true;
                document.all("ckhThrdGetParAddress").disabled = true;
                document.all("chkThrdHldrGetCoAddress").disabled = true;

                document.all("chkNegativeNomination").checked = false;
                document.all("txtNegativeNRemark").value = "";
                document.all("txtNegativeNRemark").readOnly = "readOnly";

            }
            else {

                document.all("optNominee").disabled = false;
                document.all("optGuardian").disabled = false;;

                document.all("txtSecHolderName").readOnly = false;
                document.all("txtSecFHName").readOnly = false;

                document.all("txtSecAddrBuild").readOnly = false;
                document.all("txtSecStreet").readOnly = false;
                document.all("txtSecLocality").readOnly = false;
                document.all("txtSecCity").readOnly = false;
                document.all("txtSecPin").readOnly = false;
                document.all("txtSecPhone").readOnly = false;

                document.all("txtSecPAN").readOnly = false;
                document.all("chkSecondHolderPanNo").disabled = false;

                document.all("txtSecMapinId").readOnly = false;
                document.all("txtSecMobileNo").readOnly = false;
                document.all("txtSecEmailId").readOnly = false;
                document.all("txtAlternateSecondHolderEmail").readOnly = false;

                document.all("chkSecSMSFlag").disabled = false;

                document.all("txtTrdHldrDOB").readOnly = false;
                document.all("ddlThrdCountry").disabled = false;

                document.all("txtSecHldrDOB").readOnly = false;
                document.all("ddlSecCountry").disabled = false;

                document.all("txtTrdHolderName").readOnly = false;
                document.all("txtTrdFHName").readOnly = false;
                document.all("txtThrdAddrBuild").readOnly = false;
                document.all("txtThrdStreet").readOnly = false;
                document.all("txtThrdlocality").readOnly = false;
                document.all("txtThrdCity").readOnly = false;
                document.all("txtThrdPin").readOnly = false;
                document.all("txtThrdPhone").readOnly = false;


                document.all("txtTrdPAN").readOnly = false;
                document.all("chkThirdHolderPanNo").disabled = false;
                document.all("txtTrdMapinId").readOnly = false;
                document.all("txtTrdMobileNo").readOnly = false;
                document.all("txtTrdEmailId").readOnly = false;
                document.all("txtAlternateThirdHolderEmail").readOnly = false;

                document.all("chkTrdSMSFlag").disabled = false;

                document.all("ckhSecGetParAddress").disabled = false;
                document.all("chkSecHldrGetCoAddress").disabled = false;
                document.all("ckhThrdGetParAddress").disabled = false;
                document.all("chkThrdHldrGetCoAddress").disabled = false;

                document.all("txtAadharIdSecondHolder").readOnly = false;
                document.all("txtAadharIdThirdHolder").readOnly = false;
                document.all("txtCustIdSecondHolder").readOnly = false;
                document.all("txtCustIdThirdHolder").readOnly = false;

                document.all("txtNegativeNRemark").readOnly = false;
            }

            //for RBI Ref No. (For NRI Acct) and RBI Approval Date: Both fields should be disabled when an Resident – Ordinary Account is opened.
            //var mlstAccntType = document.all("lstAccntType").value ; 
            ForeginNRIHandle()
            /*if (mlstAccntType==1 && AcctSubType == 1) 
             {
                document.all("txtRBIRefNo").readOnly  = true;
                document.all("txtRBIApprovalDate").readOnly  = true;
                document.all("txtRBIRefNo").value = "";
                document.all("txtRBIApprovalDate").value = "dd/mm/yyyy";
             }
             else
             {
                document.all("txtRBIRefNo").readOnly  = false ;
                document.all("txtRBIApprovalDate").readOnly  = false ;
             }*/
        }

        function Signature_onclick(sSigType) {
            var sAcctId = document.all("hdnSelectedItem").value;
            var sAcctIdLen = sAcctId.length;
            if (sAcctIdLen == 0 || sAcctId == "0") {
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
            //	retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
            //else
            //	retVal = window.showModalDialog("Signature.aspx",oArg);

            retVal = window.showModalDialog("Signature.aspx", oArg);

            //var sImgLink = document.all("imgClientSign").src
            //alert(retVal.SigFilePath);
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

        //Shweta
        function btntrdmobholder_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtisdcode3holder").value = retVal.ISDCode;
            }
        }
         // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
        function btnFirstNomineeMobile_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtFirstNomineeMobileNoISDCode").value = retVal.ISDCode;
            }
        }

        function btnSecondfNomineeISDCode_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecondfNomineeISDCode").value = retVal.ISDCode;
            }
        }

        function btnThirdfNomineeISDCode_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdfNomineeISDCode").value = retVal.ISDCode;
            }
        }

        function btntxtFirstMinorNomineeGuardianIsdCode_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtFirstMinorNomineeGuardianIsdCode").value = retVal.ISDCode;
            }
        }
        function btntxtSecondMinorNomineeGuardianIsdCode_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecondMinorNomineeGuardianIsdCode").value = retVal.ISDCode;
            }
        }
        function btntxtThirdMinorNomineeGuardianIsdCode_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdMinorNomineeGuardianIsdCode").value = retVal.ISDCode;
            }
        }
        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end

        function SignatureFile_onclick(sSigType) {
            var sAcctId = document.all("hdnSelectedItem").value;
            var sAcctIdLen = sAcctId.length;
            if (sAcctIdLen == 0 || sAcctId == "0") {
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
            //retVal = window.showModalDialog("SignatureUploadtoIIS.aspx",oArg); // Test
            var retVal = window.showModalDialog("frameSignFileUpload.htm", oArg);
            //window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test

            if (retVal != null) {
                var sImgLink;
                if (sSigType == 'CLIENT') {
                    //alert(sSigType);
                    sImgLink = document.all("imgClientSign").src;
                    //if(sImgLink == "")
                    {
                        sImgLink = "signature.aspx?reqId=GET&ACCT_ID=" + document.all("hdnSelectedItem").value + "&SIGTYPE=CLIENT";
                    }
                    document.all("imgClientSign").src = sImgLink;
                }
                else if (sSigType == 'POA') {
                    //alert(sSigType);
                    sImgLink = document.all("imgPoaSign").src;
                    if (sImgLink == "") {
                        sImgLink = "signature.aspx?reqId=GET&ACCT_ID=" + document.all("hdnSelectedItem").value + "&SIGTYPE=POA";
                    }
                    document.all("imgPoaSign").src = sImgLink;
                }
            }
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
                document.all("txtPDCash").disabled = false;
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





        function CopyLocalAddress() {
            if (document.all("chkCopyToCorrAddress").checked) {
                document.all("txtFAddress1").value
                    = document.all("txtLAddress1").value;
                document.all("txtFAddress2").value
                    = document.all("txtLAddress2").value;
                document.all("txtFAddress3").value
                    = document.all("txtLAddress3").value;
                document.all("txtFAddress4").value
                    = document.all("txtLAddress4").value;
                //SBI CAP	
                SetValueForDropDown("ddlFAddress4", document.getElementById("ddlLAddress4").value);
                //PMLA
                SetValueForDropDown("ddlFCountry", document.getElementById("ddlLCountry").value);
                SetValueForDropDown("ddlFCountry", document.getElementById("ddlLCountry").value);
                SetValueForDropDown("ddlCState", document.getElementById("ddlLState").value);

                document.all("ddlCState").disabled = document.all("ddlLState").disabled;
                /*
                if (document.all("ddlFCountry").value != "356")
                {
                    document.all("ddlCState").disabled = true;
                }*/
                document.all("txtFZIP").value
                    = document.all("txtLPIN").value;

                document.all("txtFPhone").value
                    = document.all("txtLPhone").value;

                document.all("txtFFax").value
                    = document.all("txtLFax").value;
            }
            else {
                document.all("txtFAddress1").value = "";
                document.all("txtFAddress2").value = "";
                document.all("txtFAddress3").value = "";
                document.all("txtFAddress4").value = "";
                document.all("txtFZIP").value = "";
                document.all("txtFFax").value = "";
                document.all("txtFPhone").value = "";
                //SBI CAP	
                SetValueForDropDown("ddlFAddress4", "");
                //PMLA
                SetValueForDropDown("ddlFCountry", "");
                SetValueForDropDown("ddlCState", "");
                document.all("ddlCState").disabled = false;
            }
        }

        function CopyLocalAddressToNominee() {
            if (document.all("chkCopyToNGAddress").checked) {
                document.all("txtNGAddress1").value
                    = document.all("txtLAddress1").value;
                document.all("txtNGAddress2").value
                    = document.all("txtLAddress2").value;
                document.all("txtNGAddress3").value
                    = document.all("txtLAddress3").value;
                document.all("txtNGAddress4").value
                    = document.all("txtLAddress4").value;
                //SBI CAP 	
                SetValueForDropDown("ddlNGAddress4", document.getElementById("ddlLAddress4").value);
                //PMLA
                //	SetValueForDropDown("ddlNGCountry",document.getElementById("ddlLCountry").value);
                document.all("txtNGZIP").value
                    = document.all("txtLPIN").value;
                document.getElementById("txtFirstNomineeMobileNo").value = document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtFirstNomineeEmailId").value = document.getElementById("txtEmail").value;
                document.getElementById("txtFirstNomineeFax").value = document.getElementById("txtLFax").value;
                document.getElementById("txtFirstNomineePhoneNo").value = document.getElementById("txtLPhone").value;

            }
            else {
                document.all("txtNGAddress1").value = "";
                document.all("txtNGAddress2").value = "";
                document.all("txtNGAddress3").value = "";
                document.all("txtNGAddress4").value = "";
                document.all("txtNGZIP").value = "";
                SetValueForDropDown("ddlNGAddress4", "");
                document.getElementById("txtFirstNomineeMobileNo").value = "";
                document.getElementById("txtFirstNomineeEmailId").value = "";
                document.getElementById("txtFirstNomineeFax").value = "";
                document.getElementById("txtFirstNomineePhoneNo").value = "";
                //SetValueForDropDown("ddlNGCountry","");
            }
        }

        //IBL PAN
        //First Holder
        function CopyFirstHldrName() {
            if (document.all("chkFirstHolderName").checked) 
                document.all("txtFstHolderName").value = document.all("txtName").value;            
            else
                document.all("txtFstHolderName").value = "";                 
        }

        //Second Holder
        function CopySecondHldrName() {
            if (document.all("chkSecondHolderName").checked) 
                document.all("txtSecHldrName").value = document.all("txtSecHolderName").value;            
            else
                document.all("txtSecHldrName").value = "";
        }

        //Third Holder
        function CopyThirdHldrName() {
            if (document.all("chkThirdHolderName").checked) 
                document.all("txtThirdHldrName").value = document.all("txtTrdHolderName").value;            
            else
                document.all("txtThirdHldrName").value = "";
        }

        //1st Nominee or Guardian
        function Copyfirstnominee() {
            if (document.all("chkfirstnominee").checked) 
                document.all("txtfirstnominee").value = document.all("txtNGName").value;            
            else
                document.all("txtfirstnominee").value = "";
        }

        //2nd Nominee
        function Copysecondnominee() {
            if (document.all("chksecondnominee").checked) 
                document.all("txtsecondnominee").value = document.all("txtSecondNomineeName").value;            
            else
                document.all("txtsecondnominee").value = "";
        }

        //3rd Nominee
        function Copythirdnominee() {
            if (document.all("chkThirdNominee").checked) 
                document.all("txtThirdNominee").value = document.all("txtThirdNomineeName").value;            
            else
                document.all("txtThirdNominee").value = "";
        }

        //1st Guardian
        function Copyfirstnomineegrd() {
            if (document.all("chkfirstnomineegrd").checked) 
                document.all("txtfirstNamenomineegrd").value = document.all("txtMinorNomGrdName").value;            
            else
                document.all("txtfirstNamenomineegrd").value = "";
        }

        //2nd Guardian
        function Copysecondnomineegrd() {
            if (document.all("chksecondnomineegrd").checked) 
                document.all("txtsecondNamenomineegrd").value = document.all("txtSecondMinorNomineeGuardianName").value;            
            else
                document.all("txtsecondNamenomineegrd").value = "";
        }

        //3rd Guardian
        function Copythirdnomineegrd() {
            if (document.all("chkthirdnomineegrd").checked) 
                document.all("txtthirdNamenomineegrd").value = document.all("txtThirdMinorNomineeGuardianName").value;            
            else
                document.all("txtthirdNamenomineegrd").value = "";
        }

        //It Pan
        //function CopyItPAN() {
        //    if (document.all("chktxtITPAN").checked) 
        //        document.all("txttxtITPAN").value = document.all("txtName").value;            
        //    else
        //        document.all("txttxtITPAN").value = "";
        //}
        //IBL PAN 

        // For Second and Third Nominee Copy to Local Address
        function CopyLocalAddressToNominee2() {
            if (document.all("chkCopyToNG2Address").checked) {
                document.all("txtSecondNomineeAddress1").value
                    = document.all("txtLAddress1").value;
                document.all("txtSecondNomineeAddress2").value
                    = document.all("txtLAddress2").value;
                document.all("txtSecondNomineeAddress3").value
                    = document.all("txtLAddress3").value;
                document.all("txtSecondNomineeAddress4").value
                    = document.all("txtLAddress4").value;
                document.all("txtSecondNomineePin").value
                    = document.all("txtLPIN").value;
                document.getElementById("txtSecondNomineeMobileNo").value = document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtSecondNomineeEmailId").value = document.getElementById("txtEmail").value;
                document.getElementById("txtSecondNomineeFax").value = document.getElementById("txtLFax").value;
                document.getElementById("txtSecondNomineePhoneNo").value = document.getElementById("txtLPhone").value;

            }
            else {
                document.all("txtSecondNomineeAddress1").value = "";
                document.all("txtSecondNomineeAddress2").value = "";
                document.all("txtSecondNomineeAddress3").value = "";
                document.all("txtSecondNomineeAddress4").value = "";
                document.all("txtSecondNomineePin").value = "";
                document.getElementById("txtSecondNomineeMobileNo").value = "";
                document.getElementById("txtSecondNomineeEmailId").value = "";
                document.getElementById("txtSecondNomineeFax").value = "";
                document.getElementById("txtSecondNomineePhoneNo").value = "";
            }
        }

        //For First Second Gaurdian Same Flag
        function FirstSecondGaurdianSame() {
            if (document.all("chkFirstSecondGuardianSameFlag").checked) {
                document.all("chkSecondNomineeIsMinor").checked = true;
                document.all("txtSecondMinorNomineeGuardianName").value
                    = document.all("txtMinorNomGrdName").value;
                document.all("txtSecondMinorNomineeGuardianAddr1").value
                    = document.all("txtMinorNomGrdAdd1").value;
                document.all("txtSecondMinorNomineeGuardianAddr2").value
                    = document.all("txtMinorNomGrdAdd2").value;
                document.all("txtSecondMinorNomineeGuardianAddr3").value
                    = document.all("txtMinorNomGrdAdd3").value;
                document.all("txtSecondMinorNomineeGuardianAddr4").value
                    = document.all("txtMinorNomGrdAdd4").value;
                document.all("txtSecondMinorNomineeGuardianPin").value
                    = document.all("txtMinorNomGrdPIN").value;
                document.all("txtSecondMinorNomineeGuardianMobile").value
                    = document.all("txtFirstMinorNomineeGuardianMobile").value;
                document.all("txtSecondMinorNomineeGuardianPhone").value
                    = document.all("txtFirstMinorNomineeGuardianPhone").value;
                document.all("txtSecondMinorNomineeGuardianFax").value
                    = document.all("txtFirstMinorNomineeGuardianFax").value;
                document.all("txtSecondMinorNomineeGuardianEmail").value
                    = document.all("txtFirstMinorNomineeGuardianEmail").value;
                document.all("txtSecondMinorNomineeGuardianAadhar").value
                    = document.all("txtFirstMinorNomineeGuardianAadhar").value;
                document.all("txtSecondMinorNomineeGuardianPan").value
                    = document.all("txtFirstMinorNomineeGuardianPan").value;

                if (document.all("ChkFirstNomineeGrdPan").checked == true) {
                    document.all("ChkSecNomineeGrdPan").checked = true;
                }
                else {
                    document.all("ChkSecNomineeGrdPan").checked = false;
                }

                document.all("txtSecondMinorNomineeGuardianName").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianAddr1").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianAddr2").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianAddr3").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianAddr4").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianPin").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianMobile").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianPhone").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianFax").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianEmail").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianAadhar").readOnly = true;
                document.all("txtSecondMinorNomineeGuardianPan").readOnly = true;
                document.all("cmbAddressesSameAs2").readOnly = true;
                document.all("ChkSecNomineeGrdPan").readOnly = true;
                // document.all("chkSecondNomineeIsMinor").disabled = true;


            }
            else {

                document.all("txtSecondMinorNomineeGuardianName").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianAddr1").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianAddr2").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianAddr3").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianAddr4").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianPin").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianMobile").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianPhone").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianFax").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianEmail").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianAadhar").readOnly = false;
                document.all("txtSecondMinorNomineeGuardianPan").readOnly = false;
                document.all("cmbAddressesSameAs2").readOnly = false;
                document.all("ChkSecNomineeGrdPan").readOnly = false;
                //document.all("chkSecondNomineeIsMinor").disabled = false;
                document.all("txtSecondMinorNomineeGuardianName").value = "";
                document.all("txtSecondMinorNomineeGuardianAddr1").value = "";
                document.all("txtSecondMinorNomineeGuardianAddr2").value = "";
                document.all("txtSecondMinorNomineeGuardianAddr3").value = "";
                document.all("txtSecondMinorNomineeGuardianAddr4").value = "";
                document.all("txtSecondMinorNomineeGuardianPin").value = "";
                document.all("txtSecondMinorNomineeGuardianMobile").value = "";
                document.all("txtSecondMinorNomineeGuardianPhone").value = "";
                document.all("txtSecondMinorNomineeGuardianFax").value = "";
                document.all("txtSecondMinorNomineeGuardianEmail").value = "";
                document.all("txtSecondMinorNomineeGuardianAadhar").value = "";
                document.all("txtSecondMinorNomineeGuardianPan").value = "";
                document.all("ChkSecNomineeGrdPan").checked = false;
                // document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
                //document.all("txtSecondNomineeDob").disabled = true;

            }
        }
        function FirstThirdGaurdianSame() {
            if (document.all("chkFirstThirdGuardianSameFlag").checked) {
                document.all("chkThirdNomineeIsMinor").checked = true;
                document.all("txtThirdMinorNomineeGuardianName").value
                    = document.all("txtMinorNomGrdName").value;
                document.all("txtThirdMinorNomineeGuardianAddr1").value
                    = document.all("txtMinorNomGrdAdd1").value;
                document.all("txtThirdMinorNomineeGuardianAddr2").value
                    = document.all("txtMinorNomGrdAdd2").value;
                document.all("txtThirdMinorNomineeGuardianAddr3").value
                    = document.all("txtMinorNomGrdAdd3").value;
                document.all("txtThirdMinorNomineeGuardianAddr4").value
                    = document.all("txtMinorNomGrdAdd4").value;
                document.all("txtThirdMinorNomineeGuardianPin").value
                    = document.all("txtMinorNomGrdPIN").value;
                document.all("txtThirdMinorNomineeGuardianMobile").value
                    = document.all("txtFirstMinorNomineeGuardianMobile").value;
                document.all("txtThirdMinorNomineeGuardianPhone").value
                    = document.all("txtFirstMinorNomineeGuardianPhone").value;
                document.all("txtThirdMinorNomineeGuardianFax").value
                    = document.all("txtFirstMinorNomineeGuardianFax").value;
                document.all("txtThirdMinorNomineeGuardianEmail").value
                    = document.all("txtFirstMinorNomineeGuardianEmail").value;
                document.all("txtThirdMinorNomineeGuardianAadhar").value
                    = document.all("txtFirstMinorNomineeGuardianAadhar").value;
                document.all("txtThirdMinorNomineeGuardianPan").value
                    = document.all("txtFirstMinorNomineeGuardianPan").value;
                if (document.all("ChkFirstNomineeGrdPan").checked == true) {
                    document.all("ChkThrdNomineeGrdPan").checked = true;
                }
                else {
                    document.all("ChkThrdNomineeGrdPan").checked = false;
                }

                document.all("txtThirdMinorNomineeGuardianName").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianAddr1").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianAddr2").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianAddr3").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianAddr4").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianPin").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianMobile").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianPhone").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianFax").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianEmail").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianAadhar").readOnly = true;
                document.all("txtThirdMinorNomineeGuardianPan").readOnly = true;
                document.all("cmbAddressesSameAs3").readOnly = true;
                document.all("ChkThrdNomineeGrdPan").readOnly = true;
                //document.all("chkThirdNomineeIsMinor").disabled = true;


            }
            else {

                document.all("txtThirdMinorNomineeGuardianName").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianAddr1").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianAddr2").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianAddr3").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianAddr4").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianPin").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianMobile").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianPhone").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianFax").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianEmail").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianAadhar").readOnly = false;
                document.all("txtThirdMinorNomineeGuardianPan").readOnly = false;
                document.all("cmbAddressesSameAs3").readOnly = false;
                document.all("ChkThrdNomineeGrdPan").readOnly = false;
                //document.all("chkThirdNomineeIsMinor").disabled = false;

                document.all("txtThirdMinorNomineeGuardianName").value = "";
                document.all("txtThirdMinorNomineeGuardianAddr1").value = "";
                document.all("txtThirdMinorNomineeGuardianAddr2").value = "";
                document.all("txtThirdMinorNomineeGuardianAddr3").value = "";
                document.all("txtThirdMinorNomineeGuardianAddr4").value = "";
                document.all("txtThirdMinorNomineeGuardianPin").value = "";
                document.all("txtThirdMinorNomineeGuardianMobile").value = "";
                document.all("txtThirdMinorNomineeGuardianPhone").value = "";
                document.all("txtThirdMinorNomineeGuardianFax").value = "";
                document.all("txtThirdMinorNomineeGuardianEmail").value = "";
                document.all("txtThirdMinorNomineeGuardianAadhar").value = "";
                document.all("txtThirdMinorNomineeGuardianPan").value = "";
                document.all("ChkThrdNomineeGrdPan").checked = false;

                //  document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
                // document.all("txtThirdNomineeDob").disabled = true;
            }
        }
        function CopyLocalAddressToNominee3() {
            if (document.all("chkCopyToNG3Address").checked) {
                document.all("txtThirdNomineeAddress1").value
                    = document.all("txtLAddress1").value;
                document.all("txtThirdNomineeAddress2").value
                    = document.all("txtLAddress2").value;
                document.all("txtThirdNomineeAddress3").value
                    = document.all("txtLAddress3").value;
                document.all("txtThirdNomineeAddress4").value
                    = document.all("txtLAddress4").value;
                document.all("txtThirdNomineePin").value
                    = document.all("txtLPIN").value;
                document.getElementById("txtThirdNomineeMobileNo").value = document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtThirdNomineeEmailId").value = document.getElementById("txtEmail").value;
                document.getElementById("txtThirdNomineeFax").value = document.getElementById("txtLFax").value;
                document.getElementById("txtThirdNomineePhoneNo").value = document.getElementById("txtLPhone").value;

            }
            else {
                document.all("txtThirdNomineeAddress1").value = "";
                document.all("txtThirdNomineeAddress2").value = "";
                document.all("txtThirdNomineeAddress3").value = "";
                document.all("txtThirdNomineeAddress4").value = "";
                document.all("txtThirdNomineePin").value = "";
                document.getElementById("txtThirdNomineeMobileNo").value = "";
                document.getElementById("txtThirdNomineeEmailId").value = "";
                document.getElementById("txtThirdNomineeFax").value = "";
                document.getElementById("txtThirdNomineePhoneNo").value = "";

            }
        }
        //End

        //SBI CAP 
        function CopyLocalAddressToMinorHolderNominee() {
            if (document.all("chkCopyToMHNAddress").checked) {
                document.all("txtMinorHldrNomAdd1").value
                    = document.all("txtLAddress1").value;
                document.all("txtMinorHldrNomAdd2").value
                    = document.all("txtLAddress2").value;
                document.all("txtMinorHldrNomAdd3").value
                    = document.all("txtLAddress3").value;
                document.all("txtMinorHldrNomAdd4").value
                    = document.all("txtLAddress4").value;

                SetValueForDropDown("ddlMinorHldrNomAdd4", document.getElementById("ddlLAddress4").value);
                //PMLA
                //SetValueForDropDown("ddlMinorHldrNomCountry",document.getElementById("ddlLCountry").value);

                document.all("txtMinorHldrNomPIN").value
                    = document.all("txtLPIN").value;
            }
            else {
                document.all("txtMinorHldrNomAdd1").value = "";
                document.all("txtMinorHldrNomAdd2").value = "";
                document.all("txtMinorHldrNomAdd3").value = "";
                document.all("txtMinorHldrNomAdd4").value = "";
                document.all("txtMinorHldrNomPIN").value = "";
                SetValueForDropDown("ddlMinorHldrNomAdd4", "");
                //PMLA
                //SetValueForDropDown("ddlMinorHldrNomCountry","");
            }
        }


        function setFocusOnControl(name) {
            try {
                if (name != "undefined") {
                    if ((name.style.visibility != "hidden") && (name.style.display != "none") && (!name.disabled))
                        name.focus();
                }
            }
            catch (e) { }
        }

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

        function cmdValidateSrchClient() {
            if (document.all("txtSrchClientID").value == "") {
                alert("please Enter Valid Client ID");
                return false;
            }

            if (document.all("txtSrchClientID").value.length < 8) {
                alert("please Enter Valid 8 Digit Client ID");
                return false;
            }

            return true;
        }
        function ValidateMobNo() {
            alert();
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

        function GetKRAStatus(sourcectrlname, targetctrlname) {
            document.all(targetctrlname).value = "";
            if (document.all(sourcectrlname).value != "") {
                var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');
                if (KeyValue.toString().toUpperCase() == "TRUE")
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
        function showStateDropDown() {
            document.getElementById("txtLAddress4").style["display"] = "none";
            document.getElementById("txtCAddress4").style["display"] = "none";
            document.getElementById("txtFAddress4").style["display"] = "none";
            document.getElementById("txtNGAddress4").style["display"] = "none";
            document.getElementById("txtBnkAddress4").style["display"] = "none";
            document.getElementById("txtMinorNomGrdAdd4").style["display"] = "none";
            document.getElementById("txtSecCity").style["display"] = "none";
            document.getElementById("txtThrdCity").style["display"] = "none";
            document.getElementById("txtMinorHldrNomAdd4").style["display"] = "none";

            document.getElementById("ddlLAddress4").style["display"] = "inline";
            document.getElementById("ddlCAddress4").style["display"] = "inline";
            document.getElementById("ddlFAddress4").style["display"] = "inline";
            document.getElementById("ddlNGAddress4").style["display"] = "inline";
            document.getElementById("ddlBnkAddress4").style["display"] = "inline";
            document.getElementById("ddlMinorNomGrdAdd4").style["display"] = "inline";
            document.getElementById("ddlMinorHldrNomAdd4").style["display"] = "inline";
            document.getElementById("ddlSecCity").style["display"] = "inline";
            document.getElementById("ddlThrdCity").style["display"] = "inline";
        }
        function hideStateDropDown() {
            document.getElementById("ddlFAddress4").style["display"] = "none";
            document.getElementById("txtFAddress4").style["display"] = "inline";

            document.getElementById("ddlLAddress4").style["display"] = "none";
            document.getElementById("txtLAddress4").style["display"] = "inline";

            document.getElementById("ddlCAddress4").style["display"] = "none";
            document.getElementById("txtCAddress4").style["display"] = "inline";

            document.getElementById("ddlNGAddress4").style["display"] = "none";
            document.getElementById("txtNGAddress4").style["display"] = "inline";

            document.getElementById("ddlBnkAddress4").style["display"] = "none";
            document.getElementById("txtBnkAddress4").style["display"] = "inline";

            document.getElementById("ddlMinorNomGrdAdd4").style["display"] = "none";
            document.getElementById("txtMinorNomGrdAdd4").style["display"] = "inline";

            document.getElementById("ddlMinorHldrNomAdd4").style["display"] = "none";
            document.getElementById("txtMinorHldrNomAdd4").style["display"] = "inline";

            document.getElementById("ddlSecCity").style["display"] = "none";
            document.getElementById("txtSecCity").style["display"] = "inline";

            document.getElementById("ddlThrdCity").style["display"] = "none";
            document.getElementById("txtThrdCity").style["display"] = "inline";

        }
        /*Enable Diable for Address proof on Saral Flag Click 
        Address declaration flag can be set to Y, only if Saral flag is set to Y
        */
        function onCheckSaralFlag() {
            if (document.getElementById("chkSARALFlag").checked == true) {
                document.getElementById("chkAddressProofNotReceived").disabled = false
                document.getElementById("chkPositiveConfirmation").disabled = false
                document.getElementById("chkPositiveConfirmation").checked = false;
                document.getElementById("chkAddressProofNotReceived").checked = false;
            }
            else {
                document.getElementById("chkPositiveConfirmation").checked = false;
                document.getElementById("chkAddressProofNotReceived").checked = false;
                document.getElementById("chkAddressProofNotReceived").disabled = true
                document.getElementById("chkPositiveConfirmation").disabled = true
            }
        }
        /** Function Added for onclick FatcaDetails */

        function FatcaDetailsShowHide() {
            if (document.getElementById("chkFATCAIncome").checked == true) {
                document.getElementById("tblFirstHldrfatcainfo").style.display = "inline";


            }
            else {
                if ((document.all("txtFatcaCountryofBirth").value != "") || (document.all("txtFatcaPlaceofBirth").value != "") ||
                    (document.all("txtTINCountry").value != "") ||
                    (document.all("txtTINNo").value != "") || (document.all("txtTINType").value != "")) {

                    if (confirm("Do you want to clear the Fatca Details of Account Holder\n Changes will be lost?")) {
                        document.getElementById("tblFirstHldrfatcainfo").style.display = "none";
                        document.getElementById("txtFatcaCountryofBirth").value = "";
                        document.getElementById("txtFatcaPlaceofBirth").value = "";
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
        function SecHldrFatcaDetailsShowHide() {
            if (document.getElementById("chkSecHldrFATCAIncome").checked == true) {

                document.getElementById("tblSecHldrfatcaDetail").style.display = "inline";


            }
            else {


                if ((document.all("txtSecHldeFatcaCountryofBirth").value != "") || (document.all("txtSecHlderFatcaPlaceofBirth").value != "") ||
                    (document.all("txtSechlderTINCountry").value != "") ||
                    (document.all("txtSecHldrTINNo").value != "") || (document.all("txtSecHlderTINType").value != "")) {

                    if (confirm("Do you want to clear the Fatca Details of Second Holder\n Changes will be lost?")) {
                        document.getElementById("txtSecHldeFatcaCountryofBirth").value = "";
                        document.getElementById("txtSecHlderFatcaPlaceofBirth").value = "";
                        document.getElementById("txtSechlderTINCountry").value = "";
                        document.getElementById("txtSecHldrTINNo").value = "";
                        document.getElementById("txtSecHlderTINType").value = "";
                        document.getElementById("tblSecHldrfatcaDetail").style.display = "none";

                    }
                    else {

                        document.getElementById("chkSecHldrFATCAIncome").checked = true;
                        return;
                    }
                }
                else {
                    document.getElementById("tblSecHldrfatcaDetail").style.display = "none";
                }
            }
        }
        function ThirdHldrFatcaDetailsShowHide() {
            if (document.getElementById("chkTrdHldrFATCAIncome").checked == true) {

                document.getElementById("tblThirdHldrfatcaDetail").style.display = "inline";


            }
            else {



                if ((document.all("txtTrdHldrFatcaCountryofBirth").value != "") || (document.all("txtTrdHlderFatcaPlaceofBirth").value != "") ||
                    (document.all("txtTrdHldrTINCountry").value != "") ||
                    (document.all("txtTrdHldrTINNo").value != "") || (document.all("txtTrdHldrTINType").value != "")) {

                    if (confirm("Do you want to clear the Fatca Details of Third Holder\n Changes will be lost?")) {
                        document.getElementById("txtTrdHldrFatcaCountryofBirth").value = "";
                        document.getElementById("txtTrdHlderFatcaPlaceofBirth").value = "";
                        document.getElementById("txtTrdHldrTINCountry").value = "";
                        document.getElementById("txtTrdHldrTINNo").value = "";
                        document.getElementById("txtTrdHldrTINType").value = "";
                        document.getElementById("tblThirdHldrfatcaDetail").style.display = "none";
                    }
                    else {

                        document.getElementById("chkTrdHldrFATCAIncome").checked = true;
                        return;
                    }
                }
                else {
                    document.getElementById("tblThirdHldrfatcaDetail").style.display = "none";
                }
            }
        }
        /**Function added for onclick Negative Nomination copy text in remarks*/
        function OnClickchkNegativeNomination() {
            if (document.getElementById("chkNegativeNomination").checked == true) {
                document.getElementById("txtNegativeNRemark").value = "Client do not wish to nominate anyone to this Demat account";
            }
            else {
                document.getElementById("txtNegativeNRemark").value = "";
            }
        }

        function cmbAddressesSameAs1_onchange() {
            if (document.all("cmbAddressesSameAs1").selectedIndex == 0) {
                document.getElementById("txtMinorNomGrdAdd1").value = "";
                document.getElementById("txtMinorNomGrdAdd2").value = "";
                document.getElementById("txtMinorNomGrdAdd3").value = "";
                document.getElementById("txtMinorNomGrdAdd4").value = "";
                document.getElementById("txtMinorNomGrdPIN").value = "";
                document.getElementById("txtFirstMinorNomineeGuardianMobile").value = "";
                document.getElementById("txtFirstMinorNomineeGuardianEmail").value = "";
                document.getElementById("txtFirstMinorNomineeGuardianFax").value = "";
                document.getElementById("txtFirstMinorNomineeGuardianPhone").value = "";

            }
            else if (document.all("cmbAddressesSameAs1").selectedIndex == 1) {
                document.getElementById("txtMinorNomGrdAdd1").value = document.all("txtLAddress1").value;
                document.getElementById("txtMinorNomGrdAdd2").value = document.all("txtLAddress2").value;
                document.getElementById("txtMinorNomGrdAdd3").value = document.all("txtLAddress3").value;
                document.getElementById("txtMinorNomGrdAdd4").value = document.all("txtLAddress4").value;
                document.getElementById("txtMinorNomGrdPIN").value = document.all("txtLPIN").value;
                document.getElementById("txtFirstMinorNomineeGuardianMobile").value = document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtFirstMinorNomineeGuardianEmail").value = document.getElementById("txtEmail").value;
                document.getElementById("txtFirstMinorNomineeGuardianFax").value = document.getElementById("txtLFax").value;
                document.getElementById("txtFirstMinorNomineeGuardianPhone").value = document.getElementById("txtLPhone").value;

            }
            else if (document.all("cmbAddressesSameAs1").selectedIndex == 2) {
                document.getElementById("txtMinorNomGrdAdd1").value = document.all("txtFAddress1").value;
                document.getElementById("txtMinorNomGrdAdd2").value = document.all("txtFAddress2").value;
                document.getElementById("txtMinorNomGrdAdd3").value = document.all("txtFAddress3").value;
                document.getElementById("txtMinorNomGrdAdd4").value = document.all("txtFAddress4").value;
                document.getElementById("txtMinorNomGrdPIN").value = document.all("txtFZIP").value;
                document.getElementById("txtFirstMinorNomineeGuardianPhone").value = document.getElementById("txtFPhone").value;
                document.getElementById("txtFirstMinorNomineeGuardianFax").value = document.getElementById("txtFFax").value;
            }

        }
        function cmbAddressesSameAs2_onchange() {
            if (document.all("cmbAddressesSameAs2").selectedIndex == 0) {
                document.getElementById("txtSecondMinorNomineeGuardianAddr1").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianAddr2").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianAddr3").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianAddr4").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianPin").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianMobile").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianEmail").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianFax").value = "";
                document.getElementById("txtSecondMinorNomineeGuardianPhone").value = "";
            }
            else if (document.all("cmbAddressesSameAs2").selectedIndex == 1) {
                document.getElementById("txtSecondMinorNomineeGuardianAddr1").value = document.all("txtLAddress1").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr2").value = document.all("txtLAddress2").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr3").value = document.all("txtLAddress3").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr4").value = document.all("txtLAddress4").value;
                document.getElementById("txtSecondMinorNomineeGuardianPin").value = document.all("txtLPIN").value;
                document.getElementById("txtSecondMinorNomineeGuardianMobile").value = document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtSecondMinorNomineeGuardianEmail").value = document.getElementById("txtEmail").value;
                document.getElementById("txtSecondMinorNomineeGuardianFax").value = document.getElementById("txtLFax").value;
                document.getElementById("txtSecondMinorNomineeGuardianPhone").value = document.getElementById("txtLPhone").value;
            }
            else if (document.all("cmbAddressesSameAs2").selectedIndex == 2) {
                document.getElementById("txtSecondMinorNomineeGuardianAddr1").value = document.all("txtFAddress1").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr2").value = document.all("txtFAddress2").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr3").value = document.all("txtFAddress3").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr4").value = document.all("txtFAddress4").value;
                document.getElementById("txtSecondMinorNomineeGuardianPin").value = document.all("txtFZIP").value;
                document.getElementById("txtSecondMinorNomineeGuardianPhone").value = document.getElementById("txtFPhone").value;
                document.getElementById("txtSecondMinorNomineeGuardianFax").value = document.getElementById("txtFFax").value;

            }
            else if (document.all("cmbAddressesSameAs2").selectedIndex == 3) {
                document.getElementById("txtSecondMinorNomineeGuardianAddr1").value = document.all("txtNGAddress1").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr2").value = document.all("txtNGAddress2").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr3").value = document.all("txtNGAddress3").value;
                document.getElementById("txtSecondMinorNomineeGuardianAddr4").value = document.all("txtNGAddress4").value;
                document.getElementById("txtSecondMinorNomineeGuardianPin").value = document.all("txtNGZIP").value;
                document.getElementById("txtSecondMinorNomineeGuardianMobile").value = document.getElementById("txtFirstNomineeMobileNo").value;
                document.getElementById("txtSecondMinorNomineeGuardianEmail").value = document.getElementById("txtFirstNomineeEmailId").value;
                document.getElementById("txtSecondMinorNomineeGuardianFax").value = document.getElementById("txtFirstNomineeFax").value;
                document.getElementById("txtSecondMinorNomineeGuardianPhone").value = document.getElementById("txtFirstNomineePhoneNo").value;

            }


        }
        function cmbAddressesSameAs3_onchange() {
            if (document.all("cmbAddressesSameAs3").selectedIndex == 0) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianMobile").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianEmail").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = "";

            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 1) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = document.all("txtLAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = document.all("txtLAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = document.all("txtLAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = document.all("txtLAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = document.all("txtLPIN").value;
                document.getElementById("txtThirdMinorNomineeGuardianMobile").value = document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtThirdMinorNomineeGuardianEmail").value = document.getElementById("txtEmail").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = document.getElementById("txtLFax").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = document.getElementById("txtLPhone").value;

            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 2) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = document.all("txtFAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = document.all("txtFAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = document.all("txtFAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = document.all("txtFAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = document.all("txtFZIP").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = document.getElementById("txtFPhone").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = document.getElementById("txtFFax").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 3) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = document.all("txtNGAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = document.all("txtNGAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = document.all("txtNGAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = document.all("txtNGAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = document.all("txtNGZIP").value;
                document.getElementById("txtThirdMinorNomineeGuardianMobile").value = document.getElementById("txtFirstNomineeMobileNo").value;
                document.getElementById("txtThirdMinorNomineeGuardianEmail").value = document.getElementById("txtFirstNomineeEmailId").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = document.getElementById("txtFirstNomineeFax").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = document.getElementById("txtFirstNomineePhoneNo").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 4) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = document.all("txtSecondNomineeAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = document.all("txtSecondNomineeAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = document.all("txtSecondNomineeAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = document.all("txtSecondNomineeAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = document.all("txtSecondNomineePin").value;
                document.getElementById("txtThirdMinorNomineeGuardianMobile").value = document.getElementById("txtSecondNomineeMobileNo").value;
                document.getElementById("txtThirdMinorNomineeGuardianEmail").value = document.getElementById("txtSecondNomineeEmailId").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = document.getElementById("txtSecondNomineeFax").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = document.getElementById("txtSecondNomineePhoneNo").value;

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

        function validateDecimalInput(inputElement) {
            var input = inputElement.value;

            // Remove invalid characters (anything not 0-9 or dot)
            input = input.replace(/[^0-9.]/g, '');

            // Only one decimal point allowed
            var parts = input.split('.');
            if (parts.length > 2) {
                input = parts[0] + '.' + parts[1];
            }

            // Limit digits: max 3 before decimal, max 2 after decimal
            if (parts[0].length > 3) {
                parts[0] = parts[0].substring(0, 3);
            }
            if (parts[1] && parts[1].length > 2) {
                parts[1] = parts[1].substring(0, 2);
            }

            inputElement.value = parts.join('.');
        }


        function Tab_onclick(pExstHolders, paddnHolders) {

            if (pExstHolders) {
                //clsTabSelected
                document.all("AddnHolders").className = "clsTab"
                document.all("ExtsHolders").className = "clsTabSelected"
               
                document.all("tblAddnHolders").style.display = "none";
                document.all("tabHoldContent").style.display = "inline";
                document.getElementById("AddnHolders").bgcolor = "DarkGray";
                document.getElementById("ExtsHolders").bgcolor = "InfoBackground";
            }
            if (paddnHolders) {
                document.all("ExtsHolders").className = "clsTab"
                document.all("AddnHolders").className = "clsTabSelected"


                document.all("tabHoldContent").style.display = "none";
                document.all("tblAddnHolders").style.display = "inline";
  
                document.getElementById("AddnHolders").bgcolor = "InfoBackground";
                document.getElementById("ExtsHolders").bgcolor = "DarkGray";

                var FHName = "";
                var SHName = "";
                var THName = "";
                FHName = document.getElementById("txtName").value.trim();
                SHName = document.getElementById("txtSecHolderName").value.trim();
                THName = document.getElementById("txtTrdHolderName").value.trim();
                if (FHName && SHName && THName) {
                    <%--var hVal = document.getElementById('<%= hdnAdNomTokenId.ClientID %>').value;
                    var sAcctId = "";
                    var mode = "";
                    sAcctId = document.all("hdnSelectedItem").value;
                    mode = document.all("hdnCommand").value;
                    document.getElementById("frmAddnHolderDetls").src = "frmAdditionalHolder.aspx?TokenId=" + encodeURIComponent(hVal) + "&AcctId=" + encodeURIComponent(sAcctId) + "&Mode=" + encodeURIComponent(mode);//"IndvOtherHolderDetails.aspx?TokenId=" + encodeURIComponent(hVal);--%>
                }
                else {
                    document.all("AddnHolders").className = "clsTab"
                    document.all("ExtsHolders").className = "clsTabSelected"

                    document.all("tblAddnHolders").style.display = "none";
                    document.all("tabHoldContent").style.display = "inline";
                    document.getElementById("AddnHolders").bgcolor = "DarkGray";
                    document.getElementById("ExtsHolders").bgcolor = "InfoBackground";

                    alert("Please fill First, Second, and Third Holder details before adding Additional Holders.");
                    
                }

                
            }
        }

        

        function TabNom_onclick(pExstNominees, paddnNominees) {

            if (pExstNominees) {
                //clsTabSelected
                document.all("AddnNominees").className = "clsTab"
                document.all("ExtsNominees").className = "clsTabSelected"

                document.all("tabAddnNominee").style.display = "none";
                document.all("tabNomineeContent").style.display = "inline";
                document.getElementById("AddnNominees").bgcolor = "DarkGray";
                document.getElementById("ExtsNominees").bgcolor = "InfoBackground";
            }
            if (paddnNominees) {
                document.all("ExtsNominees").className = "clsTab"
                document.all("AddnNominees").className = "clsTabSelected"


                document.all("tabNomineeContent").style.display = "none";
                document.all("tabAddnNominee").style.display = "inline";

                document.getElementById("AddnNominees").bgcolor = "InfoBackground";
                document.getElementById("ExtsNominees").bgcolor = "DarkGray";

                var FNName = "", SNName = "", TNName = "";
                FNName = document.getElementById("txtNGName").value.trim();
                SNName = document.getElementById("txtSecondNomineeName").value.trim();
                TNName = document.getElementById("txtThirdNomineeName").value.trim();

                if (FNName && SNName && TNName && document.all("optNominee").checked == true) {
                    
                    <%--var hVal = document.getElementById('<%= hdnAdNomTokenId.ClientID %>').value;
                    var sAcctId = "";
                    var mode = "";
                    sAcctId = document.all("hdnSelectedItem").value;
                    mode = document.all("hdnCommand").value;
                    document.getElementById("frmAddnNomineeDetls").src = "frmAdditionalNominee.aspx?TokenId=" + encodeURIComponent(hVal) + "&AcctId=" + encodeURIComponent(sAcctId) + "&Mode=" + encodeURIComponent(mode);--%>
                }
                else {
                    document.all("AddnNominees").className = "clsTab"
                    document.all("ExtsNominees").className = "clsTabSelected"

                    document.all("tabAddnNominee").style.display = "none";
                    document.all("tabNomineeContent").style.display = "inline";
                    document.getElementById("AddnNominees").bgcolor = "DarkGray";
                    document.getElementById("ExtsNominees").bgcolor = "InfoBackground";
                        alert("Please fill First, Second, and Third Nominee details before adding Additional Nominees.");
                }
            }
        }
        

    </script>
    <style type="text/css">
        .auto-style3 {
            HEIGHT: 23px
        }

        .auto-style4 {
            HEIGHT: 25px
        }

        .auto-style5 {
            width: 300px;
            height: 22px;
        }

        .auto-style6 {
            height: 22px;
        }

        .auto-style7 {
            height: 28px;
        }

        .auto-style8 {
            HEIGHT: 26px
        }

        .auto-style9 {
            HEIGHT: 24px
        }

        .auto-style12 {
            height: 16px;
        }
        .auto-style13 {
            width: 386px;
        }
        .auto-style14 {
            width: 365px;
        }
        .auto-style18 {
            height: 22px;
            width: 63px;
        }
        .auto-style32 {
            width: 100%;
        }
        .auto-style33 {
            /*BORDER-RIGHT: #99ccff 1px solid; */
	    BORDER-RIGHT: gray 1px solid;
            CURSOR: hand;
            COLOR: #ffffff; /*BORDER-BOTTOM: #99ccff 1px solid; */;
            BORDER-RIGHT: gray 1px solid;
            BACKGROUND-COLOR: #003366;
            height: 17px;
        }
        </style>
</head>
<body class="body" onload="body_onload()" leftmargin="0" topmargin="0">
    &nbsp;
    <input style="width: 105px; height: 19px" id="hdnHelpFileName" value="../NSDL/Help/1033/help_AccountEntry.htm"
        size="12" type="hidden" name="hdnHelpFileName">
    <div style="z-index: 1; position: absolute; width: 95%; visibility: visible; top: 10px; left: 30px">
        <form id="NsdlInvAcct" method="post" runat="server">
            <table border="0" width="100%" align="center">
                <tr>
                    <td align="center">
                        <asp:Label ID="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="413px"
                            CssClass="PageTitle">Individual Account</asp:Label></td>
                </tr>
                <tr>
                    <td>
                        <input style="width: 1px; height: 1px" id="hdnStatusCode" value="-1" size="16" type="hidden"
                            name="hdnStatusCode" runat="server">
                         <input style="width: 52px; height: 19px" id="hdnAdNomTokenId" size="3" type="hidden" name="hdnAdNomTokenId" runat="server">
                        <!-- 17-1-2017 -->
                        <input id="hdnDPID" type="hidden" name="hdnDPID">
                        <!-- End -->
                        <table style="display: block; color: #ffffff" id="idTabs" class="clsTabSelected" border="0"
                            cellspacing="0" cellpadding="0" width="95%">
                            <tbody>
                                <tr valign="middle">
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('0'); setFocusOnControl(txtBranchCode);"
                                        width="12%">
                                        <div id="tbGeneral">
                                            General&nbsp; 
												<!--<A class="clsTabLink" accesskey="1"  onclick="this.blur(); return fnTabClick('0');cmdBranchSearch.focus();" href="javscript:void();">-->
                                            <input accesskey="1" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('0'); setFocusOnControl(cmdBranchSearch);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('1'); setFocusOnControl(txtLAddress1);"
                                        width="12%">
                                        <div id="tbAddresses">
                                            &nbsp;Addresses
                                            <input accesskey="2" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('1'); setFocusOnControl(txtLAddress1);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('2');setFocusOnControl(txtSecHolderName);"
                                        width="12%">
                                        <div id="tbHolderNomineeDetails">
                                            &nbsp;Holder Details
                                            <input accesskey="3" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('2'); setFocusOnControl(txtSecHolderName);"
                                                type="button">
                                            <font face="Verdana"></font>
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('3');setFocusOnControl(txtNGName);"
                                        width="13%">
                                        <div id="tbNomineeDetails">
                                            &nbsp;Nominee Details
                                            <input accesskey="3" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('3'); setFocusOnControl(txtNGName);"
                                                type="button">
                                            <font face="Verdana"></font>
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('4');  setFocusOnControl(txtBnkAccntNo);"
                                        width="13%">
                                        <div id="tbFinancialDetails">
                                            &nbsp;Financial Details<input accesskey="4" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('4'); setFocusOnControl(txtBnkAccntNo);"
                                                type="button">
                                            <font face="Verdana"></font>
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('5');" width="12%">
                                        <div id="tbSignatories">
                                            &nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Signatories</nobr></font>
                                            <input accesskey="5" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('5');"
                                                type="button">
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('6');" width="12%">
                                        <div id="tbPOADetails">
                                            &nbsp;&nbsp;<font face="Verdana">&nbsp;POA Details</font>
                                            <input accesskey="6" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('6');"
                                                type="button">
                                        </div>
                                    </td>
                                    <td style="height: 39px" id="tabs" class="clsTab" onclick="fnTabClick1('7');setFocusOnControl(txtBillScheme);"
                                        width="13%">
                                        <div id="tbOtherDetails">
                                            &nbsp;&nbsp;<font face="Verdana">Other Details</font>
                                            <input accesskey="7" style="width: 0px; height: 0px" onclick="this.blur(); fnTabClick1('6'); setFocusOnControl(txtBillScheme);"
                                                type="button">
                                        </div>
                                    </td>
                                    <td style="height: 39px" class="clsTab" width="0%">&nbsp;
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top" colspan="8">&nbsp;
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                        <!--First Tab-->
                        <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                            id="tabContent" cellspacing="0" cellpadding="0" width="97%">
                            <tbody>
                                <tr>
                                    <td style="width: 173px" width="173">
                                        <input style="width: 52px; height: 19px" id="hdnClientId" size="3" type="hidden" name="hdnClientId"
                                            runat="server">
                                        <input style="width: 32px; height: 19px" id="RptXml" size="1" type="hidden" name="RptXml"
                                            runat="server">
                                        <input style="width: 15px; height: 19px" id="ExportType" value="PDF" maxlength="2" size="1"
                                            type="hidden" name="ExportType" runat="server">
                                        <input style="width: 24px; height: 19px" id="hdnInwardMandetory" size="1" type="hidden"
                                            name="hdnInwardMandetory" runat="server">
                                        <input style="width: 24px; height: 19px" id="hdnDocTypeCode" size="1" type="hidden" name="hdnDocTypeCode"
                                            runat="server">
                                    </td>
                                    <td width="12%">
                                        <input style="width: 24px; height: 19px" id="hdnSeniorCitizenAge" type="hidden" name="hdnSeniorCitizenAge"
                                            runat="server">
                                        <input style="width: 24px; height: 19px" id="hdnRefNoPOA" type="hidden" name="hdnRefNoPOA"
                                            runat="server">
                                    </td>
                                    <td width="10%"></td>
                                    <td width="20%"></td>
                                    <td width="8%"></td>
                                    <td width="8%"></td>
                                    <td width="14%"></td>
                                    <td width="8%"></td>
                                </tr>
                                <tr>
                                    <td style="width: 173px"></td>
                                    <td class="InputLable" colspan="2">
                                        <input style="display: none" id="chkGetDivBankDetails" tabindex="1" type="checkbox" name="chkGetDivBankDetails"
                                            runat="server">
                                        <input id="chkGetChargeBankDetails" tabindex="1" type="checkbox" name="chkGetChargeBankDetails"
                                            runat="server">&nbsp;Get Charge Bank details
                                    </td>
                                    <td>
                                        <input style="width: 110px; height: 20px" id="cmdViewreport" class="InputButton" tabindex="22"
                                            onclick="return cmdView_Onclick();" value="Modified Details" type="submit" name="cmdViewreport"
                                            runat="server">&nbsp;
                                    </td>
                                    <td colspan="4">
                                        <input accesskey="G" style="width: 112px; height: 20px" id="cmdCopyDetails" class="inputButton"
                                            tabindex="7" onclick="cmdCopyDetails_onclick()" value="Copy Details(DPM)" type="button"
                                            name="cmdCopyDetails" runat="server">&nbsp;
                                        <input accesskey="G" style="width: 104px; height: 20px" id="cmdCopyDetailsBO" class="inputButton"
                                            tabindex="7" onclick="cmdCopyDetails_onclick('BO')" value="Copy Details(BO)" type="button" name="cmdCopyDetails" runat="server">
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 173px; height: 21px" class="InputLable">Branch</td>
                                    <td style="height: 21px" colspan="2">
                                        <asp:TextBox ID="txtBranchCode" TabIndex="1" runat="server" Width="72px" CssClass="inputText"
                                            MaxLength="6" Height="20px"></asp:TextBox>&nbsp;<asp:TextBox ID="txtBranch" TabIndex="-1" runat="server" Font-Size="Smaller" Width="136px" CssClass="inputText"
                                                MaxLength="7" Height="20px" ReadOnly="True"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdBranchSearch" class="InputButton" tabindex="2"
                                                    onclick="cmdBranchSearch_onclick();" value="..." type="button" name="cmdBranchSearch" runat="server">&nbsp;<font color="red">**</font></td>
                                    <td style="height: 21px">Form No / Inward Id
                                    </td>
                                    <td style="height: 21px" colspan="4">
                                        <asp:TextBox ID="txtARN" TabIndex="7" runat="server" Width="100px" CssClass="InputText" MaxLength="20"
                                            Height="20px" onblur="ValidateInwardId()" Columns="10"></asp:TextBox></td>
                                </tr>
                                <%-- IBL PAN--%>
                               <%-- <tr id ="trchktxtITPAN" style="display:none">
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                    <td>
                                        <input id="chktxtITPAN" tabindex="33" onclick="CopyItPAN()" 
                                        type="checkbox" name="chktxtITPAN" runat="server"><font size="1">Same as Name</font>
                                    </td>
                                </tr>
                                <tr id ="trtxttxtITPAN" style="display:none">
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                    <td>Name on Pan Card</td>
                                    <td><asp:TextBox ID="txttxtITPAN" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                        MaxLength="45" Height="20px"></asp:TextBox>&nbsp;</td>
                                </tr>--%>
                                <%--IBL PAN--%>
                                <tr>
                                    <td style="width: 173px" class="InputLable">Short Name</td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtShortName" TabIndex="3" runat="server" Width="145px" CssClass="InputText"
                                            MaxLength="16" Height="20px"></asp:TextBox><font color="red">**</font></td>
                                    <td style="width: 166px; display: none" id="tdPanNew" height="24" width="166">PAN 
											No.<br>
                                        <span style="color: red" id="spnFirstHldrPanKraStatus1"></span>
                                    </td>
                                    <td style="display: none" id="tdPanNew1" colspan="4">
                                        <input id="chkFirstHolderPanNo1" disabled tabindex="1" onclick="OnFirstHolderPanCheck_Click('txtITPANo1', 'chkFirstHolderPanNo1')"
                                            checked type="checkbox" name="chkFirstHolderPanNo1" runat="server">&nbsp;
											<asp:TextBox onblur="CopyTo(this.value,'txtITPANo');GetKRAStatus('txtITPANo1','spnFirstHldrPanKraStatus1');"
                                                ID="txtITPANo1" TabIndex="7" runat="server" Width="106" CssClass="InputText" MaxLength="10"
                                                Height="20px" onchange="txtPAN_onChange(this)"></asp:TextBox>
                                        <font color="red">*<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANFst1" class="inputButton"
                                            tabindex="7" onclick="return cmdVerifyPAN_onclick(this);" value="Verify" type="button" name="cmdVerifyPANFst1"></font>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 173px">Name/HUF Name</td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtName" TabIndex="4" runat="server" Width="256px" CssClass="InputText" MaxLength="45"
                                            Height="20px" Columns="135"></asp:TextBox><font color="red">** </font>
                                    </td>
                                    <td>Account Type</td>
                                    <td valign="top" colspan="4">
                                        <select style="width: 136px" id="lstAccntType" tabindex="7" onchange="lstAccntType_onchange()"
                                            name="lstAccntType" runat="server">
                                            <option selected></option>
                                        </select>
                                        <font color="red">**</font>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 173px">Father/Husb Name</td>
                                    <td colspan="2">
                                        <asp:TextBox ID="txtHolderFHName" TabIndex="5" runat="server" Width="256px" CssClass="InputText"
                                            MaxLength="45" Height="20px" Columns="135"></asp:TextBox></td>
                                    <td>Account Sub Type</td>
                                    <td colspan="4">
                                        <select style="width: 224px; heigth: 20px" id="lstAcctSubType" tabindex="8" onchange="lstAcctSubType_onChange()"
                                            name="lstAcctSubType" runat="server">
                                            <option selected></option>
                                        </select></td>
                                </tr>
                                <tr>
                                    <td style="width: 173px; height: 15px">
                                        <label id="lblDOB">Applicant's DOB</label>
                                    </td>
                                    <td style="height: 15px" colspan="2">
                                        <input style="width: 78px; height: 20px" id="txtHolderDOB" class="inputText" tabindex="6"
                                            value="dd/mm/yyyy" maxlength="10" size="7" name="Text1" runat="server">&nbsp;<label id="dvDOB"><font color="red">**</font>
    </div>
    </td>
										<td style="height: 15px">Occupation</td>
    <td style="height: 15px" colspan="4">
        <asp:DropDownList ID="lstOccupation" TabIndex="9" runat="server" Width="136px" CssClass="InputLabel"
            Height="20px">
            <asp:ListItem Value="01">Business</asp:ListItem>
        </asp:DropDownList></td>
    </tr>
									<tr>
                                        <td style="width: 173px; height: 24px">
                                            <div style="width: 106px; display: inline; height: 18px" id="DIVStatus" runat="server"
                                                ms_positioning="FlowLayout">
                                                Beneficiary Status
                                            </div>
                                        </td>
                                        <td style="height: 24px" colspan="2">
                                            <asp:TextBox ID="txtBeneficiaryStatus" runat="server" Width="99px" CssClass="inputText" Height="20px"
                                                ReadOnly="True" Enabled="False"></asp:TextBox></td>
                                        <td style="height: 24px">Nature Of Business</td>
                                        <td style="height: 24px" colspan="4">
                                            <asp:TextBox ID="txtNatureOfBusiness" TabIndex="10" runat="server" Width="176px" CssClass="InputText"
                                                Height="20" MaxLength="100"></asp:TextBox>&nbsp;
                                            <button style="width: 20px; height: 20px" id="cmdBusinessNatureHelp" class="InputButton"
                                                tabindex="11" onclick="cmdBusinessNatureHelp_Onclick();" name="cmd" runat="server" value="...">
                                                ...</button><font color="red">*</font></td>
                                    </tr>
    <tr>
        <td style="width: 173px; height: 21px">
            <div style="width: 106px; display: inline; height: 18px" id="DivAcOpen" runat="server"
                ms_positioning="FlowLayout">
                A/c Opening Date
            </div>
        </td>
        <td style="height: 21px" colspan="2">
            <asp:TextBox ID="txtAcctOpeningDate" TabIndex="-1" runat="server" Width="100px" CssClass="InputText"
                MaxLength="10" Height="20px" ReadOnly="True" Columns="10" Enabled="False"></asp:TextBox></td>
        <td style="height: 21px">Financial Status</td>
        <td style="height: 21px" colspan="4">
            <select style="width: 176px" id="lstFinancialStatus" tabindex="12" onchange="" name="lstFinancialStatus"
                runat="server">
                <option selected></option>
            </select><font color="red">*</font></td>
    </tr>

     <tr>
        <td style="width: 173px; height: 21px" colspan="2">
            
               <input id="chkPMSClientAccFlage" tabindex="13"   type="checkbox"  name="chkPMSClientAccFlage" onchange="PMSClientAccFlage_onchange()" 
                                            runat="server">PMS Client Account Flag
            
        </td>
        <td style="height: 21px" >
           </td>
        <td style="height: 21px">PMS SEBI Registration No.</td>
        <td style="height: 21px" colspan="4">
          <asp:TextBox ID="txtPMSSEBIRegNo"  TabIndex="15" runat="server" Width="100px" CssClass="InputText"
                 MaxLength="12" Height="20px" Columns="10"></asp:TextBox>
            
        </td>
       
    </tr>

   <%-- //add by sanjayh--%>
    <tr>
        <td><asp:Label ID="lblFrozenFor" runat="server" style="display: none">Frozen For</asp:Label></td>
        <td><SELECT id="selFrozenFor" style="WIDTH: 150px;heigth: 20px;display: none" name="FrozenFor" runat="server">
						                        <OPTION value="" selected>Select</OPTION>
							                    <OPTION value="1">Frozen for Debit</OPTION>
							                    <OPTION value="2">Frozen for Credit</OPTION>  
                                                <OPTION value="3">Frozen for Both</OPTION>
                                                <OPTION value="4">Default</OPTION>
                                                
						                    </SELECT></td>
        <td></td>
        <%--<td style="height: 21px">LEI No.</td>--%>        <%--//byp--%>
        <td style="height: 21px" >
        <asp:Label ID="LblLEINo" runat="server" Text="LEI No."></asp:Label>

        <td style="height: 21px" colspan="2"><asp:TextBox ID="txtLEINo" TabIndex="3" runat="server" Width="100px" CssClass="InputText"
                MaxLength="20" Height="20px" Columns="10"></asp:TextBox></td>
    </tr>
    <tr>
        <td><asp:Label ID="lblFrozenStatus" runat="server" style="display: none">Frozen Status</asp:Label></td>
        <td><SELECT id="selFrozenStatus" style="WIDTH: 100px;heigth: 20px;display: none" name="FrozenFor" runat="server">
						                        <OPTION value="" selected>Select</OPTION>
							                    <OPTION value="1">Frozen</OPTION>
							                    <OPTION value="2">Not Frozen</OPTION>  
                                                
						                    </SELECT></td>
        
        <td></td>
        <td style="height: 21px">Gross Annual Income Range</td>
        <td style="height: 21px" colspan="4">
            <%--//Change For HUF--%>
            <div id="divInd" runat="server" Style="display:inline">
                <asp:DropDownList Style="heigth: 20px" ID="ddlGIncomeRange" TabIndex="7" Width="150" runat="server"></asp:DropDownList><font color="red">*</font>
            </div>
            <div id="divNonInd" runat="server" Style="display:none">
                <asp:DropDownList Style="heigth: 20px" ID="ddlGIncomeRangeHUF" TabIndex="7" Width="150" runat="server"></asp:DropDownList><font color="red">*</font>
            </div>   

        </td>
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
        <td style="height: 15px" colspan="4"><input style="width: 78px; height: 20px" id="txtNetWorthDt" class="InputText" tabindex="24"
                                        value="dd/mm/yyyy" maxlength="10" size="12" name="txtNetWorthDt" runat="server"></td>
    </tr>
    <%-- //add by sanjayh--%>
    <tr>
        <td style="width: 173px; height: 22px">
            <div style="width: 106px; display: inline; height: 18px" id="DivAcClose" runat="server"
                ms_positioning="FlowLayout">
                A/c Closure Date
            </div>
        </td>
        <td style="height: 22px" colspan="2">
            <asp:TextBox ID="txtAcctClosureDate" runat="server" Width="100px" CssClass="inputText" Height="20px"
                ReadOnly="True" Enabled="False"></asp:TextBox></td>
        <td style="height: 22px">Introducer</td>
        <td style="height: 22px" colspan="4">
            <asp:TextBox ID="txtIntroducerRefID" TabIndex="13" runat="server" Width="128px" CssClass="InputText"
                MaxLength="8" Height="20px" Columns="8"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdClientSearch" class="InputButton" tabindex="14"
                    onclick="cmdClientSearch_onclick();" value="..." type="button" name="cmdClientSearch" runat="server"></td>
    </tr>
    <tr>
        <td style="width: 173px; height: 28px">Special Account</td>
        <td style="height: 28px" colspan="2">
            <asp:CheckBoxList ID="ChkSpecialAcct" TabIndex="6" runat="server" Width="240px" Height="24px" RepeatColumns="4"
                RepeatDirection="Horizontal">
                <asp:ListItem Value="1">Blind</asp:ListItem>
                <asp:ListItem Value="2">Handicapped</asp:ListItem>
                <asp:ListItem Value="4">Illiterate</asp:ListItem>
                <asp:ListItem Value="64">Senior Citizen</asp:ListItem>
            </asp:CheckBoxList></td>
        <td style="height: 28px">Group</td>
        <td style="height: 28px" colspan="4">
            <input style="width: 67px; height: 20px" id="txtGroupID" class="InputText" tabindex="15"
                maxlength="9" size="5" name="txtGroupID" runat="server">&nbsp;
											<asp:TextBox ID="txtGroup" TabIndex="16" runat="server" Width="99px" CssClass="InputText" MaxLength="50"
                                                Height="20px" Enabled="False"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdGroupSearch" class="InputButton" tabindex="17"
                                                    onclick="cmdGroupSearch_onclick();" value="..." type="button" name="cmdGroupSearch" runat="server"></td>
    </tr>
    <tr>
        <td id="tdCommodity" colspan="3">
            <input id="chkCommodityFlag" tabindex="6" value="" type="checkbox" name="chkCommodityFlag"
                runat="server">&nbsp;Account for holding and dealing in electronic 
											warehouse receipts
        </td>
        <td>MAPIN ID</td>
        <td colspan="4">
            <asp:TextBox ID="txtFstMapinId" TabIndex="18" runat="server" Width="80px" CssClass="InputText"
                MaxLength="9" Height="20px" Columns="135"></asp:TextBox></td>
    </tr>
    <tr>
        <td colspan="3">
            <input style="width: 16px; height: 19px" id="hdnBoStatus" size="1" type="hidden" name="hdnBoStatus"
                runat="server"><input style="width: 8px; height: 19px" id="hdnAcSubType" size="1" type="hidden" name="hdnAcSubType"
                    runat="server">
            <input style="width: 11px; height: 19px" id="hdnAcType" size="1" type="hidden" name="hdnAcType"
                runat="server">
            <input id="hdnCommand" size="1" type="hidden" name="hdnCommand" runat="server" style="width: 33px; height: 19px">
            <input style="width: 20px; height: 19px" id="hdnSelectedItem" size="1" type="hidden" name="hdnSelectedItem"
                runat="server">
            <input id="hdnSessionUser" size="1" type="hidden" name="Hidden1" runat="server" style="width: 19px; height: 19px"><input id="hdnGroupId" size="1" type="hidden" name="hdnGroupId" runat="server" style="width: 26px; height: 19px"></td>
        <td>Gender</td>
        <td colspan="4">
            <input id="optMale" tabindex="18" value="optMale" type="radio" name="optGender" runat="server">&nbsp;Male&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<input id="optFemale" tabindex="18" value="optFemale" type="radio" name="optGender" runat="server">&nbsp;Female&nbsp;
											<input id="optNotApplicable" tabindex="18" value="optNotApplicable" type="radio" name="optGender"
                                                title="" runat="server" style="width: 20px"><span id="spnntApplicable">TransGender</span>
        </td>
    </tr>
     <tr>
        <td style="width: 300px">
            <%--<input id="chkBSDA" tabindex="20" value="" type="checkbox" name="chkBSDA" runat="server">--%>
         Basic Service Demat Account<SELECT id="chkBSDA" style="WIDTH: 100px;heigth: 20px" name="chkBSDA" runat="server">
						                        <OPTION value="" selected>Select</OPTION>
							                    <OPTION value="Y">BSDA</OPTION>
							                    <OPTION value="N">Non BSDA</OPTION>
                                                <OPTION value="O">Opted Out</OPTION>
                                                
						                    </SELECT>
            <td><asp:Label ID="lblBSDAConsertDate" runat="server" style="display: none">BSDA Consent Date</asp:Label></td></td>
										<td><input style="width: 88px; height: 20px; display:none" id="txtBSDAConsertDate" class="InputText" tabindex="24"
                                        value="dd/mm/yyyy" maxlength="10" size="12" name="txtBSDAConsertDate" runat="server"></td>
        <td id="tdHufNameHeader">
            <asp:Label ID="LblHUFName" Style="display: none" runat="server">HUF Name</asp:Label></td>
        <td id="tdHufNameDetails" colspan="4">
            <input id="txtHufName" style="display: none" class="InputText" tabindex="22" maxlength="45"
                size="32" name="txtHufName" runat="server"></td>
    </tr>
    <tr>
        <td style="width: 300px" colspan="2">
            <input id="chkRGESS" tabindex="21" value="" type="checkbox" name="chkRGESS" runat="server">
            Rajiv Gandhi Equity Savings Scheme
        </td>
        <td></td>
        <td id="tdAdharFirstHeader">Aadhar Id (1st Holder)</td>
        <td id="tdAdharFirstDetails">
            <input accesskey="ms-clear" id="txtAadharIdFirstHolder" class="InputText" tabindex="22"
                maxlength="12" name="txtAadharIdFirstHolder" runat="server"></td>
        <!-- Added by chandni -->
        <td colspan="3">&nbsp;<input style="width: 80px; height: 20px" id="btnGetTokenFirstHolder" class="inputButton"
            runat="server" tabindex="13" value="Get Token" type="button" name="btnGetTokenFirstHolder"></td>
        <!-- End -->
    </tr>
    <tr id="NameAsAadharFirstHolder" runat="server">
        <td style="width: 300px" colspan="2">
            <asp:CheckBox ID="chkCCF" runat="server" Text="Custodial Client Flag" Width="150" /></td>
        <td class="auto-style18"></td>
        <td class="auto-style12">Name as per Aadhar</td>
        <td colspan="4">
            <input accesskey="ms-clear" id="txtNameAsAadharFirstHolder" class="InputText" tabindex="22"
                maxlength="45" name="txtNameAsAadharFirstHolder" runat="server"></td>
    </tr>
    <tr id="ShareAadharDetailsFrstHolder" runat="server">
        <td style="width: 300px" colspan="2">
            <input id="chkSARALFlag" onclick="onCheckSaralFlag()" tabindex="20" value="" type="checkbox"
                name="chkSARALFlag" runat="server">
            SARAL Flag&nbsp;</td>
        <td></td>
        <td class="auto-style12">Share Aadhar Details</td>
        <td colspan="4">
            <input id="chkShareAadharDetailsFrstHolder" tabindex="21" value="" type="checkbox" name="chkShareAadharDetailsFrstHolder"
                runat="server"></td>
    </tr>
    <tr id="AadharVaultRefFirstHolder" runat="server">
        <td id="VoluntaryNonBSDA" style="width: 300px" colspan="2">
            <input id="chkNonVoluntaryBSDA" tabindex="20" value="" type="checkbox" name="chkNonVoluntaryBSDA"
                runat="server">
            Voluntary NON BSDA letter submitted
        </td>
        <td class="auto-style18"></td>
        <td id="AadharVaultRefFirstHolder1" class="auto-style12">Aadhar Vault Reference 
											Number</td>
        <td id="AadharVaultRefFirstHolder2">
            <input accesskey="ms-clear" id="txtAadharVaultRefFirstHolder" class="InputText" tabindex="22"
                maxlength="75" name="txtAadharVaultRefFirstHolder" runat="server"></td>
        <td id="AadharVaultRefFirstHolder3" colspan="3">&nbsp;<input style="width: 80px; height: 20px" id="btnGetAadharFirstHolder" class="inputButton"
            runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharFirstHolder"></td>
    </tr>
    <%--Added by kajal 10-08-2018--%>
    <tr id="trVIDfirstholder" runat="server">
        <td id="tdNameofkarata" colspan="1" class="auto-style5">
            <asp:Label ID="lblNameofKarata" runat="server">Name of karta</asp:Label>
        </td>
        <td colspan="2" class="auto-style6">
            <input id="txtNameOfKarta" runat="server" class="InputText">&nbsp;<asp:Label ID="lblNameofkartaRequired" runat="server" ForeColor="red">**</asp:Label>
        </td>
        <td id="tdVIDfirstholder" class="auto-style6">Virtual ID (VID)</td>
        <td id="tdVIDfirstholder2" class="auto-style6">
            <input id="txtVIDfirstholder" runat="server" class="InputText" maxlength="16">
        </td>
    </tr>
    <tr style="display: none" id="trFrstHldrAadharAuthUIDAI">
        <td id="tdFathersnameofKarta" colspan="1">
            <asp:Label ID="lblFathersnameofkarat" runat="server">Father&#39;s Name of Karta</asp:Label>
        </td>
        <td id="tdFathersnameofKarta1" colspan="2" class="auto-style18">
            <input id="txtkartaFathersName" runat="server" class="InputText">
        </td>
        <td class="auto-style12" id="tdAdharauthenticatewithUID">Aadhar Authenticated with 
											UIDAI</td>
        <td id="tdAdharauthenticatewithUID1" colspan="4">
            <input id="chkFrstHldrAadharAuthUIDAI" tabindex="21" value="" type="checkbox" name="chkFrstHldrAadharAuthUIDAI"
                runat="server"></td>
    </tr>
    <tr style="display: none" id="trFrstHldrReasonofAdhrNonupdate">
        <td id="tdGenderOfKarta" colspan="1">
            <asp:Label ID="lblgenderkarta" runat="server"> Gender of Karta</asp:Label>
        </td>
        <td colspan="2" class="auto-style18">
            <input id="optMaleKarta" tabindex="18" value="optMaleKarta" type="radio" name="optGenderKarta"
                runat="server">&nbsp;<asp:Label ID="lblkartaMale" runat="server"> Male</asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<input id="optFemaleKarta" tabindex="18" value="optFemaleKarta" type="radio" name="optGenderKarta"
                                                runat="server">&nbsp;<asp:Label ID="lblKartaFeMale" runat="server"> Female</asp:Label>&nbsp;
											<input id="optnotAppalicableKrata" tabindex="18" value="optNotApplicable" type="radio" name="optGenderKarta"
                                                 runat="server"><span id="spnntApplicableKarta">TransGender</span>
            <asp:Label ID="lblGenderofKaratReq" runat="server" ForeColor="red">**</asp:Label></td>
        <td id="tdreasonfornonupdation" class="auto-style12">Reason for Non-Updation<br>
            of Aadhar</td>
        <td id="tdreasonfornonupdation1" colspan="4">
            <asp:DropDownList ID="ddlFrstHldrReasonofAdhrNonupdate" TabIndex="9" runat="server" Width="250px"
                CssClass="InputLabel" Height="20px">
                <asp:ListItem Value="1">Proof of application of enrollment for Aadhaar is submitted</asp:ListItem>
                <asp:ListItem Value="2">Resident of Jammu & Kashmir</asp:ListItem>
                <asp:ListItem Value="3">Non Resident</asp:ListItem>
            </asp:DropDownList></td>
    </tr>
    <tr style="display: none" id="tdUPIID">
        <td id="tddateofBirthofKarta" colspan="1">
            <asp:Label ID="lbldateofbirthofkarta" runat="server"> Karta&#39;s Date of Birth</asp:Label>
        </td>
        <td colspan="2" class="auto-style18">
            <input style="width: 78px; height: 20px" id="txtkartaDateofBirth" class="inputText" tabindex="6"
                value="dd/mm/yyyy" maxlength="10" size="7" name="Text2" runat="server"><asp:Label ID="lbldateofBirthRequired" runat="server" ForeColor="red">**</asp:Label>
        <td id="tdUPIIDn1" class="auto-style12">UPI ID</td>
        <td id="tdUPIIDn2" colspan="4">
            <input id="txtUPID" class="InputText" tabindex="22" maxlength="255" name="txtUPID" runat="server"></td>
    </tr>
    <tr style="display: none" id="tdAncestralflg">
        <td id="tdKartaPan" colspan="1">
            <asp:Label ID="lblPAN" runat="server"> PAN of Karta</asp:Label>
        </td>
        <td colspan="2" class="auto-style18">
            <input id="txtkartaPAN" runat="server" class="InputText"><asp:Label ID="lblPANofKartaReq" runat="server" ForeColor="red">**</asp:Label></td>
        <td class="auto-style12">Ancestral Flag</td>
        <td colspan="4">
            <input id="chkAncestralflg" tabindex="21" value="" type="checkbox" name="chkAncestralflg"
                runat="server"></td>
    </tr>
    <tr style="display: none" id="trNoOfMembers">
        <td id="tdKrataAdhar" colspan="1">
            <asp:Label ID="LblAdhar" runat="server"> Aadhar Of Karta</asp:Label>
        </td>
        <td colspan="2">
            <input id="txtkartaAdhar" runat="server" name="txtkartaAdhar" class="InputText" maxlength="12">&nbsp<input style="width: 80px;" id="btnGetTokenKarta" runat="server" tabindex="13" class="inputButton"
                value="Get Token" type="button" name="btnGetTokenKarta"></td>
        <td>No. of Coparceners / Members</td>
        <td colspan="4">
            <input id="txtNoOfMembers" style="width: 100px" class="InputText" tabindex="22" maxlength="2"
                name="txtNoOfMembers" runat="server"></td>
    </tr>
    <%--End--%>
    <tr>
        <td colspan="1">
            <asp:Label ID="lbladharvault" runat="server">Aadhar Vault Reference Number Of Karta </asp:Label>
        </td>
        <td colspan="2">
            <input id="txtKartaAdharVaultno" runat="server" class="InputText">&nbsp<input style="width: 80px; height: 20px" id="btnGetAadharKarta" class="inputButton" runat="server"
                tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharKarta"></td>
        <td>Risk Category</td>
        <td colspan="4">
            <input id="optHighRisk" value="1" type="radio" name="optRisk" runat="server">
            <label for="optHighRisk">
                High</label>
            <input id="optMediumRisk" value="2" type="radio" name="optRisk" runat="server">
            <label for="optMediumRisk">Medium</label>
            <input id="optLowRisk" value="3" type="radio" name="optRisk" runat="server">
            <label for="optMediumRisk">Low</label>
        </td>
    </tr>
    <tr>
        <td colspan="1">
            <asp:Label ID="lblVID" runat="server">Virtual ID(VID) Of Karta </asp:Label>
        </td>
        <td colspan="2">
            <input id="txtKartaVID" maxlength="16" runat="server" class="InputText">
        </td>
    </tr>
    </tr>
					<tr>
                        <td style="width: 300px" colspan="2"></td>
                        <td class="auto-style18"></td>
                        <td style="display: none">Receive e-Statement Flag</td>
                        <td colspan="4">
                            <input style="z-index: 0; display: none" id="chkEstatementFlag" tabindex="20" value=""
                                type="checkbox" name="chkEstatementFlag" runat="server">&nbsp;</td>
                    </tr>
     <%--ManojK | 10 Nominee | New Incapacitation controls--%>
    <tr>
    <td colspan="8" style="width:100%; padding:0; margin:0;">
     
                <tr id="trIncapacitationInd" runat="server" style="display:none;">
                    <td>
                        <asp:Label ID="lblIncapacitationIndicator" runat="server">Incapacitation Indicator</asp:Label>
                    </td>
                    <td colspan="2" style="padding:0; margin:0;">
                        <input id="chkIncapacitationIndicator" tabindex="21" type="checkbox"
                               name="chkIncapacitationIndicator" runat="server" class="auto-style3" />
                    </td>
                    <td></td>
                   
                </tr>

                <tr id="trIncapacitationDt" runat="server" style="display:none;">
                    <td class="auto-style3">
                        <asp:Label ID="lblIncapacitationFrom" runat="server">Incapacitation From</asp:Label>
                    </td>

                    <td colspan="2" class="auto-style3">
                        <input style="width:78px; height:20px" id="txtIncapacitationFrom" class="inputText"
                               tabindex="6" value="dd/mm/yyyy" maxlength="10" name="txtIncapacitationFrom" runat="server" />
                    </td>

                    <td class="auto-style3">
                        <asp:Label ID="lblIncapacitationTo" runat="server">Incapacitation To</asp:Label>
                    </td>

                    <td colspan="4" class="auto-style3" >
                        <input style="width:78px; height:20px" id="txtIncapacitationTo" class="inputText"
                               tabindex="6" value="dd/mm/yyyy" maxlength="10" name="txtIncapacitationTo" runat="server" />
                    </td>
                </tr>
                <tr id="trIncapacitationutl" runat="server" style="display:none;">
                    <td >
                        <asp:Label ID="lblUtlIncapacitationLmt" runat="server">Absolute Limit for Incapacitation Utilized</asp:Label>
                    </td>

                    <td colspan="2">
                        <input style="width:78px; height:20px" id="txtUtlIncapacitationLmt" class="inputText"
                               tabindex="6" maxlength="18" name="txtUtlIncapacitationLmt" runat="server" />
                    </td>

                    <td>
                        <asp:Label ID="lblIncapacitationBalance" runat="server">Balance Absolute Limit for Incapacitation</asp:Label>
                    </td>

                    <td colspan="4">
                        <input style="width:78px; height:20px" id="txtIncapacitationBalance" class="inputText"
                               tabindex="6" maxlength="18" name="txtIncapacitationBalance" runat="server" />
                    </td>
                </tr>
     
                <tr id="trIncapacitationLmt">
                    <td>
                        <asp:Label ID="lblIncapacitationLmt" runat="server">Absolute Limit for Incapacitation</asp:Label>
                    </td>

                    <td colspan="2">
                        <input style="width:78px; height:20px" id="TxtIncapacitationLmt" class="inputText"
                               tabindex="6" maxlength="18" name="TxtIncapacitationLmt" runat="server" />
                    </td>

                    <td>
                        <asp:Label ID="lblIncapacitationPerc" runat="server">Percentage Limit For Incapacitation</asp:Label>
                    </td>

                    <td colspan="4">
                        <input style="width:78px; height:20px" id="txtIncapacitationPerc" class="inputText"
                               tabindex="6" maxlength="6" name="txtIncapacitationPerc" runat="server"  onkeyup="validateDecimalInput(this);" />
                    </td>
                </tr>

                


    </td>
</tr>

    <tr>
        <td colspan="8">
            <div class="auto-style32">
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
        </tr>
    

    

        <tr>
            <td colspan="8">
                <div style="width: 100%">
                    <table style="display: none" id="tblFirstHldrfatcainfo">
                        <tr>
                            <td>
                                <label id="lblFatcaCountryofBirth">Country of Birth</label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtFatcaCountryofBirth" TabIndex="22" runat="server" Width="128px" CssClass="InputText"
                                    MaxLength="50" Height="20px"></asp:TextBox>
                            </td>
                            <td>
                                <label id="lblFatcaPlaceofBirth">Place of Birth</label>
                            </td>
                            <td>
                                <asp:TextBox ID="txtFatcaPlaceofBirth" TabIndex="23" runat="server" Width="128px" CssClass="InputText"
                                    MaxLength="50" Height="20px"></asp:TextBox>
                            </td>
                        </tr>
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
            <tr>
                <td colspan="8">&nbsp;</td>
            </tr>
            </table>
				<table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                    id="tabContent" border="0" cellspacing="0" cellpadding="0" width="95%">
                    <tbody>
                        <tr>
                            <td colspan="3">
                                <p><strong>Local Address</strong></p>
                            </td>
                            <td></td>
                            <td style="display: none" colspan="3"><strong>Correspondence Address
                                <input id="chkCopyToCAddress" onclick="CopyLocalAddress()" type="checkbox" name="chkCopyToCAddress"
                                    runat="server"></strong> <font size="1">Same as Local Address</font>
                            </td>
                        </tr>
                        <tr>
                            <!--do not remove -->
                            <td width="18%"></td>
                            <td width="40%" colspan="2"></td>
                            <td width="3%"></td>
                            <td width="18%"></td>
                            <td width="40%" colspan="2"></td>
                        </tr>
                        <tr>
                            <td></td>
                            <td colspan="2"></td>
                            <td></td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td>Address Proof <strong>not</strong> Submitted</td>
                            <td colspan="2">
                                <input id="chkAddressProofNotReceived" disabled tabindex="9" type="checkbox" name="chkAddressProofNotReceived"
                                    runat="server">&nbsp;Address Proof of Residence / Correspondence Address <strong>not</strong> Submitted</td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
                        </tr>
                        <tr>
                            <td>Positive Confirmation</td>
                            <td colspan="2">
                                <input id="chkPositiveConfirmation" disabled tabindex="9" type="checkbox" name="chkPositiveConfirmation"
                                    runat="server"></td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
                        </tr>
                        <tr>
                            <td>Address/Bldg</td>
                            <td colspan="2">
                                <asp:TextBox ID="txtLAddress1" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox><font color="red">&nbsp;*</font></td>
                            <td></td>
                            <td style="display: none">Contact Person</td>
                            <td style="display: none" colspan="2">
                                <asp:TextBox ID="txtContactPerson" TabIndex="12" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="45" Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>Street/Area</td>
                            <td colspan="2">
                                <asp:TextBox ID="txtLAddress2" TabIndex="2" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox></td>
                            <td></td>
                            <td style="display: none">Address/Bldg</td>
                            <td style="display: none" colspan="2">
                                <asp:TextBox ID="txtCAddress1" TabIndex="13" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>
                                <label class="locality">Locality </label>
                            </td>
                            <td colspan="2">
                                <asp:TextBox ID="txtLAddress3" TabIndex="3" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox></td>
                            <td></td>
                            <td style="display: none">Street/Area</td>
                            <td style="display: none" colspan="2">
                                <asp:TextBox ID="txtCAddress2" TabIndex="14" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>
                                <label class="city">City</label></td>
                            <td colspan="2">
                                <asp:TextBox ID="txtLAddress4" TabIndex="4" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlLAddress4" TabIndex="4" Width="150" runat="server"></asp:DropDownList><font color="red">&nbsp;*</font>
                            </td>
                            <td></td>
                            <td style="display: none">
                                <label class="locality">Locality </label>
                            </td>
                            <td style="display: none" colspan="2">
                                <asp:TextBox ID="txtCAddress3" TabIndex="15" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>PIN</td>
                            <td colspan="2">
                                <asp:TextBox ID="txtLPIN" TabIndex="5" runat="server" Width="92px" CssClass="inputtext" MaxLength="6"
                                    Height="20px"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                            <td></td>
                            <td style="display: none">
                                <label class="city">City</label></td>
                            <td style="display: none" colspan="2">
                                <asp:TextBox ID="txtCAddress4" TabIndex="16" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlCAddress4" TabIndex="16" Width="150"
                                        runat="server">
                                    </asp:DropDownList></td>
                        </tr>
                        <tr class="pmlaSupport">
                            <td style="width: 80px">
                                <label for="ddlLCountry">Country</label>
                            </td>
                            <td>
                                <asp:DropDownList Style="heigth: 20px" ID="ddlLCountry" TabIndex="6" Width="150" runat="server" onchange="ddlLCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                        </tr>
                        <tr class="pmlaSupport">
                            <td style="width: 80px">
                                <label for="ddlLState">State for(DPM)</label>
                            </td>
                            <td>
                                <asp:DropDownList Style="heigth: 20px" ID="ddlLState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                        </tr>

                        <tr>
                            <td>Phone</td>
                            <td colspan="2">
                                <asp:TextBox ID="txtLPhone" TabIndex="6" runat="server" Width="175px" CssClass="InputText" MaxLength="24"
                                    Height="20px"></asp:TextBox></td>
                            <td></td>
                            <td style="display: none">PIN</td>
                            <td style="display: none" colspan="2">
                                <asp:TextBox ID="txtCPIN" TabIndex="17" runat="server" Width="92px" CssClass="InputText" MaxLength="6"
                                    Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>
                                <p align="left">Fax</p>
                            </td>
                            <td colspan="2">
                                <asp:TextBox ID="txtLFax" TabIndex="7" runat="server" Width="175px" CssClass="InputText" MaxLength="24"
                                    Height="20px"></asp:TextBox></td>
                            <td></td>
                            <td style="display: none">Phone</td>
                            <td style="display: none" colspan="2">
                                <asp:TextBox ID="txtCPhone" TabIndex="18" runat="server" Width="175px" CssClass="InputText" MaxLength="24"
                                    Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>Family Flag for Mobile</td>
                            <td colspan="2">
                                <input id="chkFstFamilyFlagMobile" tabindex="9" type="checkbox" name="chkFstFamilyFlagMobile"
                                    runat="server"></td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
                        </tr>
                       
                        <%-- //byp--%> 
                        <tr>
                            <td>Mobile No.</td>
                            <td colspan="2">
                                &nbsp;
                                <asp:TextBox ID="txtISDCode" TabIndex="9" runat="server" class="auto-style14" value="91" name="txtISDCode" style="WIDTH: 40px; HEIGHT: 20px" size="6" MaxLength="6"></asp:TextBox>&nbsp;                                                         
                              
                                <input class="InputButton" id="btnfirstmobholder" style="WIDTH: 20px; HEIGHT: 20px" onclick="btnfirstmobholder_onclick()"
									tabindex="9" type="button" value="..." name="btnfirstmobholder1" runat="server">

                                <asp:TextBox ID="txtFstMobileNo" TabIndex="8" runat="server" Width="122px" CssClass="InputText" Height="20px"
                                    MaxLength="10" onchange="OnSMSFlagChange('txtFstMobileNo',chkFstSMSFlag)"></asp:TextBox><font color="red">*</font> &nbsp;&nbsp;SMS
								<input id="chkFstSMSFlag" tabindex="9" onclick="OnSMSFlagChange('txtFstMobileNo', this)" type="checkbox" name="chkFstSMSFlag" runat="server"></td>
                            <td></td>
                            <td></td>
                            <td colspan="2">&nbsp;&nbsp;&nbsp;</td>
                        </tr>
                        <%-- //byp--%> 
                        <tr>
                            <td>Family Flag for Email</td>
                            <td colspan="2">
                                <input id="chkFstFamilyFlagEmail" tabindex="9" type="checkbox" name="chkFstFamilyFlagEmail"
                                    runat="server"></td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
                        </tr>
                        <tr>
                            <td>
                                <p align="left">Email</p>
                            </td>
                            <td colspan="2">
                                <asp:TextBox ID="txtEmail" TabIndex="10" runat="server" Width="175px" CssClass="InputText" MaxLength="50"
                                    Height="20px"></asp:TextBox><font color="red">*</font></td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
                        </tr>
                        <tr>
                            <td>
                                <p align="left">Alternate Email</p>
                            </td>
                            <td colspan="2">
                                <asp:TextBox ID="txtAlternateFirstHolderEmail" TabIndex="11" runat="server" Width="175px" CssClass="InputText"
                                    MaxLength="50" Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>
                                <p align="left">No Email Download To RTA</p>
                            </td>
                            <td colspan="2">
                                <input id="chkFirstEmailRTA" tabindex="10" checked type="checkbox" name="chkFirstEmailRTA"
                                    runat="server"></td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
                        </tr>
                        <tr>
                            <td>
                                <p align="left">Address Pref</p>
                            </td>
                            <td colspan="2">
                                <select style="width: 156px" id="lstAddressPref" tabindex="11" name="lstAddressPref" runat="server">
                                    <option selected value="Y">Local Address</option>
                                    <option value="N">Correspondence Address</option>
                                </select></td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
                        </tr>
                        <tr>
                            <td height="20%"></td>
                            <td colspan="2"></td>
                            <td></td>
                            <td></td>
                            <td colspan="2"></td>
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
                        <tr>
                            <td colspan="7">
                                <table id="pnlForeignAddress" border="0" cellspacing="1" cellpadding="1" width="628">
                                    <tbody>
                                        <tr>
                                            <td style="width: 360px" colspan="3"><strong>(Correspondence Address&nbsp;For 
													Locals/Foreign Address</strong> <strong>For NRIs)</strong>
                                                <input id="chkCopyToCorrAddress" tabindex="18" onclick="CopyLocalAddress()" type="checkbox"
                                                    name="chkCopyToCorrAddress" runat="server">
                                                &nbsp;Same As Local Address
                                                <input id="chkCareOfAdd" tabindex="18" type="checkbox" name="chkCareOfAdd" runat="server">
                                                &nbsp;Care of Address
                                            </td>
                                        </tr>
                                    </tbody>
                            </td>
                            <tr>
                                <td></td>
                            </tr>
                        <tr>
                            <td>Address/Bldg</td>
                            <td style="width: 260px">
                                <asp:TextBox ID="txtFAddress1" TabIndex="19" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox><font color="#ff9966"><font color="red">*</font></font></td>
                            <td>FAX
                            </td>
                            <td>
                                <asp:TextBox ID="txtFFax" TabIndex="23" runat="server" Width="175px" CssClass="InputText" MaxLength="24"
                                    Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>Street/Area</td>
                            <td style="width: 260px">
                                <asp:TextBox ID="txtFAddress2" TabIndex="20" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox></td>
                            <td>Phone</td>
                            <td>
                                <asp:TextBox ID="txtFPhone" TabIndex="24" runat="server" Width="175px" CssClass="InputText" MaxLength="24"
                                    Height="20px"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>
                                <label class="locality">Locality </label>
                            </td>
                            <td style="width: 260px">
                                <asp:TextBox ID="txtFAddress3" TabIndex="21" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox></td>
                            <td>PIN</td>
                            <td>
                                <asp:TextBox ID="txtFZIP" TabIndex="25" runat="server" Width="72px" CssClass="InputText" MaxLength="6"
                                    Height="20px"></asp:TextBox><font color="#ff9966"><font color="red">*</font></font></td>
                        </tr>
                        <tr>
                            <td>
                                <label class="city">City</label></td>
                            <td style="width: 260px">
                                <asp:TextBox ID="txtFAddress4" TabIndex="22" runat="server" Width="250px" CssClass="InputText"
                                    MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlFAddress4" TabIndex="22" Width="150"
                                        runat="server">
                                    </asp:DropDownList><font color="red">*</font>
                            </td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td>State(for GST)</td>
                            <td>
                                <asp:DropDownList ID="ddlFState" TabIndex="22" Width="150" runat="server" Height="20"></asp:DropDownList><font color="red">*</font></td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr class="pmlaSupport">
                            <td style="width: 260px">
                                <label for="ddlFCountry">Country</label>
                            </td>
                            <td>
                                <asp:DropDownList ID="ddlFCountry" TabIndex="22" Width="150" runat="server" Height="20" onchange="ddlFCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                        </tr>
                        <tr class="pmlaSupport">
                            <td style="width: 80px">
                                <label for="ddlCState">State for(DPM)</label>
                            </td>
                            <td>
                                <asp:DropDownList Style="heigth: 20px" ID="ddlCState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                        </tr>

                </table>
            </TD>
				<td style="width: 530px; height: 20px"></td>
        </tr>
         
        </TBODY></TABLE>
    <table id="tabContent" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
			cellspacing="0" cellpadding="0" width="95%" border="0" runat="server">
      
        <tr>
           
				<td id="ExtsHolders" onclick="Tab_onclick(true,false);this.blur();" class="auto-style33"
					align="center"  cellspacing="0" cellpadding="0" width="50%" >2nd and 3rd Holders
				</td>
				<td class="auto-style33" id="AddnHolders"  onclick="Tab_onclick(false,true);this.blur();"
					align="center" width="50%" >Additional Holders
				</td>
       
        </tr>
           
        <tr>
            <td>
				<table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                    id="tabHoldContent" border="0" cellspacing="0" cellpadding="0" width="100%">
                    <tbody>
                        <tr>
                            <td align="left"><strong>Second Holder Details</strong></td>
                            <td align="left"><strong>Third Holder Details </strong>
                            </td>
                        </tr>
                        <tr>
                            <td width="45%" align="left"></td>
                            <td width="45%" align="left"></td>
                        </tr>
                        <tr>
                            <td width="45%" align="left">
                                <input id="ckhSecGetParAddress" tabindex="1" onclick="ckhSecGetParAddress_Click();" type="checkbox"
                                    name="ckhSecGetParAddress" runat="server">&nbsp;Get Permanent 
								Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<input id="chkSecHldrGetCoAddress" tabindex="1" onclick="chkSecHldrGetCoAddress_Click();"
                                    type="checkbox" name="chkSecHldrGetCoAddress" runat="server">&nbsp;Get 
								Correspondence Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                            <td width="45%" align="left">
                                <input id="ckhThrdGetParAddress" tabindex="1" onclick="ckhThrdGetParAddress_Click();" type="checkbox"
                                    name="ckhThrdGetParAddress" runat="server">&nbsp;Get Permanent 
								Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<input id="chkThrdHldrGetCoAddress" tabindex="1" onclick="chkThrdHldrGetCoAddress_Click();"
                                    type="checkbox" name="chkThrdHldrGetCoAddress" runat="server">Get 
								Correspondence Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                        </tr>
                        <tr>
                            <td valign="top" align="left"><strong>
                                <table style="width: 100%" id="pnlSecondHolderDetails" border="0" cellspacing="1" cellpadding="1">
                                    <tr>
                                        <td width="30%"></td>
                                        <td width="70%"></td>
                                    </tr>
                                    <tr>
                                        <td>2nd Holder Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecHolderName" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                   <%-- IBL PAN--%>
                                    <tr id ="trchkSecondHolder" style="display:none">
                                        <td></td>
                                        <td>
                                            <input id="chkSecondHolderName" tabindex="33" onclick="CopySecondHldrName()" 
                                            type="checkbox" name="chkSecondHolderName" runat="server"><font size="1">Same as Second Holder Name</font>
                                        </td>
                                    </tr>
                                    <tr id ="trtxtSecondHolder" style="display:none">
                                        <td>Second Holder Name on Pan Card</td>
                                        <td><asp:TextBox ID="txtSecHldrName" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <%--IBL PAN--%>
                                    <tr>
                                        <td>PAN No.<br>
                                            <span style="color: red" id="spnSecHldrPanKraStatus"></span>
                                        </td>                                        
                                        <td>
                                            <input id="chkSecondHolderPanNo" tabindex="12" onclick="return OnSecHolderPanCheck_Click();"
                                                type="checkbox" name="chkSecondHolderPanNo" runat="server">
                                            <asp:TextBox onblur="GetKRAStatus('txtSecPAN','spnSecHldrPanKraStatus');" ID="txtSecPAN" TabIndex="13"
                                                runat="server" Width="80px" CssClass="InputText" MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)"
                                                Enabled="False"></asp:TextBox>&nbsp;
                                            <input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANSec" class="inputButton"
                                                tabindex="13" onclick="return cmdVerifyPAN_onclick(this);" value="Verify" type="button" name="cmdVerifyPANSec">&nbsp;MAPIN 
												Id&nbsp;
												<asp:TextBox ID="txtSecMapinId" TabIndex="14" runat="server" Width="80px" CssClass="InputText"
                                                    MaxLength="9" Height="20px"></asp:TextBox></td>
                                    </tr>

                                      <%-- //byp--%>
                                     <tr>
                                      
                                          <td style="width: 166px" height="24" width="166">PAN Flag</td>
                                        <td><asp:DropDownList Style="heigth: 20px" ID="ddlPANFlag2ndholder" TabIndex="7" Width="150" runat="server" onchange="return ddlpanflag_onChange();">
                                          </asp:DropDownList></td>
                                    </tr>

                                    <tr>
                                        <td id="tdAdharSecondHeader">Aadhar Id</td>
                                        <td id="tdAdharSecondDetails">
                                            <input id="txtAadharIdSecondHolder" class="InputText" tabindex="15" maxlength="12" name="txtAadharIdSecondHolder"
                                                runat="server">
                                            &nbsp;<input style="width: 80px; height: 20px" id="btnGetTokenSecondHolder" class="inputButton"
                                                runat="server" tabindex="16" value="Get Token" type="button" name="btnGetTokenSecondHolder"></td>
                                    </tr>
                                    <tr id="NameAsAadharSecHolder" runat="server">
                                        <td>Name as per Aadhar</td>
                                        <td>
                                            <input accesskey="ms-clear" id="txtNameAsAadharSecHolder" class="InputText" tabindex="22"
                                                maxlength="45" name="txtNameAsAadharSecHolder" runat="server"></td>
                                    </tr>
                                    <tr id="ShareAadharDetailsSecHolder" runat="server">
                                        <td>Share Aadhar Details</td>
                                        <td>
                                            <input id="chkShareAadharDetailsSecHolder" tabindex="21" value="" type="checkbox" name="chkShareAadharDetailsSecHolder"
                                                runat="server"></td>
                                    </tr>
                                    <tr id="AadharVaultRefSecHolder" runat="server">
                                        <td>Aadhar Vault Reference Number</td>
                                        <td>
                                            <input accesskey="ms-clear" id="txtAadharVaultRefSecHolder" class="InputText" tabindex="22"
                                                maxlength="75" name="txtAadharVaultRefSecHolder" runat="server">
                                            &nbsp;<input style="width: 80px; height: 20px" id="btnGetAadharSecondHolder" class="inputButton"
                                                runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharSecondHolder">
                                        </td>
                                    </tr>
                                    <tr id="VIDsecondholder" runat="server">
                                        <td class="auto-style7">Virtual ID (VID)</td>
                                        <td class="auto-style7">
                                            <input id="txtVIDsecondholder" class="InputText" maxlength="16" runat="server">
                                        </td>
                                    </tr>
                                    <tr id="trSecHldrAadharAuthUIDAI">
                                        <td>Aadhar Authenticated with UIDAI</td>
                                        <td>
                                            <input id="chkSecHldrAadharAuthUIDAI" tabindex="21" value="" type="checkbox" name="chkSecHldrAadharAuthUIDAI"
                                                runat="server"></td>
                                    </tr>
                                    <tr id="trSecHldrReasonofAdhrNonupdate">
                                        <td>Reason for Non-Updation of Aadhar</td>
                                        <td>
                                            <asp:DropDownList ID="ddlSecHldrReasonofAdhrNonupdate" TabIndex="9" runat="server" Width="300px" CssClass="InputLabel"
                                                Height="20px">
                                                <asp:ListItem Value="1">Proof of application of enrollment for Aadhaar is submitted</asp:ListItem>
                                                <asp:ListItem Value="2">Resident of Jammu & Kashmir</asp:ListItem>
                                                <asp:ListItem Value="3">Non Resident</asp:ListItem>
                                            </asp:DropDownList></td>
                                    </tr>
                                    <%--Added by kajal--%>
                                    <tr>
                                        <td>Gender</td>
                                        <td>
                                            <input id="optSecHldrMale" tabindex="18" value="optSecHldrMale" type="radio" name="optSecHldrGender"
                                                runat="server">&nbsp;Male&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                            <input id="optSecHldrFemale" tabindex="18" value="optSecHldrFemale" type="radio" name="optSecHldrGender"
                                                runat="server">&nbsp;Female&nbsp;
                                            <%--<input id="optSecHldrNotApplicable" tabindex="18" value="optSecHldrNotApplicable" checked
                                                type="radio" name="optSecHldrGender" runat="server">Trans Gender</td>--%>


                                           <%--Added by pooja--%>
                                        <input id="optSecHldrNotApplicable" tabindex="18" value="optSecHldrNotApplicable" type="radio" name="optSecHldrGender"
                                                runat="server" >TransGender</td>




                                    </tr>
                                    <%--end--%>
                                    <tr>
                                        <td style="width: 80px">Father /Husb Name</td>
                                        <td>
                                            <asp:TextBox ID="txtSecFHName" TabIndex="2" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">2nd Holder DOB</td>
                                        <td>
                                            <input style="width: 78px; height: 20px" id="txtSecHldrDOB" class="inputText" tabindex="2"
                                                value="dd/mm/yyyy" maxlength="10" size="7" name="txtSecHldrDOB" runat="server">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Address/Bldg</td>
                                        <td>
                                            <asp:TextBox ID="txtSecAddrBuild" TabIndex="3" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Street/Area</td>
                                        <td>
                                            <asp:TextBox ID="txtSecStreet" TabIndex="4" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">
                                            <label class="locality">Locality </label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecLocality" TabIndex="5" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">
                                            <label class="city">City</label></td>
                                        <td>
                                            <asp:TextBox ID="txtSecCity" TabIndex="6" runat="server" Width="144px" CssClass="InputText" MaxLength="36"
                                                Height="20px"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlSecCity" TabIndex="6" Width="150" runat="server"></asp:DropDownList>&nbsp;Pin&nbsp;
												<asp:TextBox ID="txtSecPin" TabIndex="7" runat="server" Width="72px" CssClass="inputtext" MaxLength="6"
                                                    Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr class="pmlaSupport">
                                        <td style="width: 80px">
                                            <label for="ddlSecCountry">Country</label>
                                        </td>
                                        <td>
                                            <asp:DropDownList Style="heigth: 20px" ID="ddlSecCountry" TabIndex="7" Width="150" runat="server"></asp:DropDownList></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Phone</td>
                                        <td>
                                            <asp:TextBox ID="txtSecPhone" TabIndex="8" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="24" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Family Flag for Mobile
                                        </td>
                                        <td>
                                            <input id="chkSecFamilyFlagMobile" tabindex="9" type="checkbox" name="chkSecFamilyFlagMobile"
                                                runat="server"></td>
                                    </tr>
                                    <%-- //Shweta--%> 
                                    <tr>
                                        <td style="width: 80px">Mobile Phone</td>
                                        <td>
                                            &nbsp;<strong><asp:TextBox class="InputText" id="txtisdcode2holder" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9" size="6" MaxLength="6"
									value="91" name="txtISDCode" runat="server"></asp:TextBox>&nbsp;

                                                <input  id="btnsecondmobholder" onclick="btnsecondmobholder_onclick()"
									tabindex="9" type="button" value="..." name="btnsecmobholder" runat="server">


                                            <asp:TextBox ID="txtSecMobileNo" TabIndex="9" runat="server" CssClass="InputText" MaxLength="10"
                                                Height="20px" onchange="OnSMSFlagChange('txtSecMobileNo',chkSecSMSFlag)"></asp:TextBox>
                                             </strong>
                                             &nbsp;&nbsp; <strong>
                                            </strong>
                                                SMS
												<input id="chkSecSMSFlag" tabindex="10" onclick="OnSMSFlagChange('txtSecMobileNo', this)"
                                                    type="checkbox" name="chkSecSMSFlag" runat="server"></td>
                                    </tr>
                                    <%-- //Shweta--%> 
                                    <tr>
                                        <td style="width: 80px">Mobile Relationship
                                        </td>
                                        <td>
                                            <asp:DropDownList Style="heigth: 20px" ID="ddlSecondHolderMobileRelation" TabIndex="7" Width="150"
                                                runat="server">
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondHolderMobileName" TabIndex="13" runat="server" Width="256px" CssClass="InputText"
                                                MaxLength="135" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation PAN
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondHolderMobilePAN" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="10" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Family Flag for Email
                                        </td>
                                        <td>
                                            <input id="chkSecFamilyFlagEmail" tabindex="9" type="checkbox" name="chkSecFamilyFlagEmail"
                                                runat="server"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">EMail Id</td>
                                        <td>
                                            <asp:TextBox ID="txtSecEmailId" TabIndex="11" runat="server" Width="250px" CssClass="inputtext"
                                                MaxLength="50" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 120px">Alternate EMail Id</td>
                                        <td>
                                            <asp:TextBox ID="txtAlternateSecondHolderEmail" TabIndex="12" runat="server" Width="250px" CssClass="inputtext"
                                                MaxLength="50" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Email Relationship
                                        </td>
                                        <td>
                                            <asp:DropDownList Style="heigth: 20px" ID="ddlSecondHolderEmailRelation" TabIndex="7" Width="150"
                                                runat="server">
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondHolderEmailName" TabIndex="13" runat="server" Width="256px" CssClass="InputText"
                                                MaxLength="135" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation PAN
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondHolderEmailPAN" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="10" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 21px">Financial Status</td>
                                        <td style="height: 21px" colspan="4">
                                            <select style="width: 176px" id="lstFinancialStatusSecondHolder" tabindex="12" onchange=""
                                                name="lstFinancialStatusSecondHolder" runat="server">
                                                <option selected></option>
                                            </select></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <p align="left">No Email Download To RTA</p>
                                        </td>
                                        <td>
                                            <input id="chkSecondEmailRTA" tabindex="11" checked type="checkbox" name="chkSecondEmailRTA"
                                                runat="server"></td>
                                    </tr>
                                    <%--//For 7.5 Circular--%>
                                    <tr>
                                        <td>Mode of Operation</td>
                                        <td><SELECT id="lstModeOfOpr" style="WIDTH: 156px;heigth: 20px" name="lstModeOfOpr" runat="server">
						                        <OPTION value="0" selected>Select</OPTION>
							                    <OPTION value="1">Jointly</OPTION>
							                    <OPTION value="2">Anyone of the holder or survivor</OPTION>
                                                <OPTION value="3">First Holder</OPTION>
						                    </SELECT>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>Communications to be sent to</td>
                                        <td><SELECT id="lstCommunications" style="WIDTH: 156px;heigth: 20px" name="lstCommunications" runat="server">
						                        <OPTION value="0" selected>Select</OPTION>
							                    <OPTION value="1">First holder</OPTION>
							                    <OPTION value="2">All joint account holders</OPTION>
						                    </SELECT></td>
                                    </tr>
                                </table>
                                <!--  Added By Chandani for Second Holder Fetca Details 1-10-2017 -->
                                <table style="display: none" id="tblSecHldrfatcainfo">
                                    <tr>
                                        <td colspan="4"><strong>Second Holder FATCA Details</strong></td>
                                    </tr>
                                    <tr>
                                        <td colspan="4">
                                            <input id="chkSecHldrFATCAIncome" tabindex="21" type="checkbox" name="chkSecHldrFATCAIncome"
                                                runat="server" onclick="SecHldrFatcaDetailsShowHide(this.checked)">
                                            <label for="lblSecHldrFATCAIncome">
                                                Tax Resident of any country other than India?</label>
                                        </td>
                                    </tr>
                                </table>
                                <table style="display: none" id="tblSecHldrfatcaDetail">
                                    <tr>
                                        <td>
                                            <label id="lblSecHldeFatcaCountryofBirth">Country of Birth</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecHldeFatcaCountryofBirth" TabIndex="22" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="50" Height="20px"></asp:TextBox>
                                        </td>
                                        <td>
                                            <label id="lblSecHlderFatcaPlaceofBirth">Place of Birth</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecHlderFatcaPlaceofBirth" TabIndex="23" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="50" Height="20px"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lblSechlderTINCountry">Country of TIN</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSechlderTINCountry" TabIndex="24" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="50" Height="20px"></asp:TextBox><font color="red">*</font>
                                        </td>
                                        <td>
                                            <label id="lblSecHldrTINNo">TIN No.</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecHldrTINNo" TabIndex="25" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lblSecHlderTINType">TIN Type</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecHlderTINType" TabIndex="26" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
                                        </td>
                                    </tr>
                                </table>
                                <!-- End -->
                            </strong>
                            </td>
                            <td valign="top" align="left">
                                <table id="pnlThirdHolderDetails" border="0" cellspacing="1" cellpadding="1" width="100%">
                                    <tr>
                                        <td width="30%"></td>
                                        <td width="70%"></td>
                                    </tr>
                                    <tr>
                                        <td>3rd Holder&nbsp; Name</td>
                                        <td>
                                            <asp:TextBox ID="txtTrdHolderName" TabIndex="15" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <%-- IBL PAN--%>
                                    <tr id ="trchkThirdHolder" style="display:none">
                                        <td></td>
                                        <td>
                                            <input id="chkThirdHolderName" tabindex="33" onclick="CopyThirdHldrName()" 
                                            type="checkbox" name="chkThirdHolderName" runat="server"><font size="1">Same as Third Holder Name</font>
                                        </td>
                                    </tr>
                                    <tr id ="trtxtThirdHolder" style="display:none">
                                        <td>Third Holder Name on Pan Card</td>
                                        <td><asp:TextBox ID="txtThirdHldrName" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <%--IBL PAN--%>
                                    <tr>
                                        <td>PAN No.<br>
                                            <span style="color: red" id="spnThirdHldrPanKraStatus"></span>
                                        </td>
                                        <td>
                                            <input id="chkThirdHolderPanNo" tabindex="26" onclick="return OnThirdHolderPanCheck_Click();"
                                                type="checkbox" name="chkThirdHolderPanNo" runat="server"><asp:TextBox onblur="GetKRAStatus('txtTrdPAN','spnThirdHldrPanKraStatus');" ID="txtTrdPAN" TabIndex="27"
                                                    runat="server" Width="85px" CssClass="InputText" MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
											<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANTrd" class="inputButton"
                                                tabindex="27" onclick="return cmdVerifyPAN_onclick(this);" value="Verify" type="button" name="cmdVerifyPANTrd">&nbsp;MAPIN 
											Id&nbsp;
											<asp:TextBox ID="txtTrdMapinId" TabIndex="28" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="9" Height="20px"></asp:TextBox></td>
                                    </tr>

                                    <%--//byp--%>
                                     <tr>
                                      
                                          <td style="width: 166px" height="24" width="166">PAN Flag</td>
                                        <td><asp:DropDownList Style="heigth: 20px" ID="ddlPANFlag3rdholder" TabIndex="7" Width="150" runat="server" onchange="return ddlpanflag_onChange();" >
                                          </asp:DropDownList></td>
                                    </tr>



                                    <tr>
                                        <td id="tdAdharThirdHeader">Aadhar Id</td>
                                        <td id="tdAdharThirdDetails">
                                            <input id="txtAadharIdThirdHolder" class="InputText" tabindex="29" maxlength="12" name="txtAadharIdThirdHolder"
                                                runat="server">
                                            &nbsp;<input style="width: 80px; height: 20px" id="btnGetTokenThirdHolder" class="inputButton"
                                                runat="server" tabindex="30" value="Get Token" type="button" name="btnGetTokenThirdHolder"></td>
                                    </tr>
                                    <tr id="NameAsAadharThrdHolder" runat="server">
                                        <td>Name as per Aadhar</td>
                                        <td>
                                            <input accesskey="ms-clear" id="txtNameAsAadharThrdHolder" class="InputText" tabindex="22"
                                                maxlength="45" name="txtNameAsAadharThrdHolder" runat="server"></td>
                                    </tr>
                                    <tr id="ShareAadharDetailsThrdHolder" runat="server">
                                        <td>Share Aadhar Details</td>
                                        <td>
                                            <input id="chkShareAadharDetailsThrdHolder" tabindex="21" value="" type="checkbox" name="chkShareAadharDetailsThrdHolder"
                                                runat="server"></td>
                                    </tr>
                                    <tr id="AadharVaultRefThrdHolder" runat="server">
                                        <td>Aadhar Vault Reference Number</td>
                                        <td colspan="8">
                                            <input accesskey="ms-clear" id="txtAadharVaultRefThrdHolder" class="InputText" tabindex="22"
                                                maxlength="75" name="txtAadharVaultRefThrdHolder" runat="server">
                                            &nbsp;<input style="width: 80px; height: 20px" id="btnGetAadharThirdHolder" class="inputButton"
                                                runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharThirdHolder">
                                        </td>
                                    </tr>
                                    <tr id="trVIDthiredholder" runat="server">
                                        <td class="auto-style8">Virtual ID (VID)</td>
                                        <td class="auto-style8">
                                            <strong>
                                                <input id="txtVIDthiredholder" class="InputText" maxlength="16" runat="server">
                                            </strong>
                                        </td>
                                    </tr>
                                    <tr id="trThrdHldrAadharAuthUIDAI">
                                        <td>Aadhar Authenticated with UIDAI</td>
                                        <td colspan="8">
                                            <input id="chkThrdHldrAadharAuthUIDAI" tabindex="21" value="" type="checkbox" name="chkThrdHldrAadharAuthUIDAI"
                                                runat="server"></td>
                                    </tr>
                                    <tr id="trthrdHldrReasonofAdhrNonupdate">
                                        <td>Reason for Non-Updation of Aadhar</td>
                                        <td colspan="8">
                                            <asp:DropDownList ID="ddlthrdHldrReasonofAdhrNonupdate" TabIndex="9" runat="server" Width="300px"
                                                CssClass="InputLabel" Height="20px">
                                                <asp:ListItem Value="1">Proof of application of enrollment for Aadhaar is submitted</asp:ListItem>
                                                <asp:ListItem Value="2">Resident of Jammu & Kashmir</asp:ListItem>
                                                <asp:ListItem Value="3">Non Resident</asp:ListItem>
                                            </asp:DropDownList></td>
                                    </tr>
                                    <%--Added by kajal--%>
                                    <tr>
                                        <td>Gender</td>
                                        <td colspan="8">
                                            <input id="optThrdHldrMale" tabindex="18" value="optThrdHldrMale" type="radio" name="optThrdHldrGender"
                                                runat="server">&nbsp;Male&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                            <input id="optThrdHldrFemale" tabindex="18" value="optThrdHldrFemale" type="radio" name="optThrdHldrGender"
                                                runat="server">&nbsp;Female&nbsp;



                                           <%-- <input id="optThrdHldrNotApplicable" tabindex="18" value="optThrdHldrNotApplicable" checked
                                                type="radio" name="optThrdHldrGender" runat="server">TransGender</td>--%>


                                            <%--Added by pooja--%>
                                        <input id="optThrdHldrNotApplicable" tabindex="18" value="optThrdHldrNotApplicable" type="radio" name="optThrdHldrGender"
                                                title="" runat="server" >TransGender</td>

                                    </tr>
                                    <%--end--%>
                                    <tr>
                                        <td>Father/Husb Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtTrdFHName" TabIndex="16" runat="server" Width="250px" CssClass="Inputtext"
                                                MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">3rd Holder DOB</td>
                                        <td>
                                            <input style="width: 78px; height: 20px" id="txtTrdHldrDOB" class="inputText" tabindex="16"
                                                value="dd/mm/yyyy" maxlength="10" size="7" name="txtTrdHldrDOB" runat="server">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 17px">Address/Bldg</td>
                                        <td style="height: 17px">
                                            <asp:TextBox ID="txtThrdAddrBuild" TabIndex="17" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="height: 17px">Street/Area</td>
                                        <td style="height: 17px">
                                            <asp:TextBox ID="txtThrdStreet" TabIndex="18" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="height: 17px">
                                            <label class="locality">Locality </label>
                                        </td>
                                        <td style="height: 17px">
                                            <asp:TextBox ID="txtThrdlocality" TabIndex="19" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="height: 17px">
                                            <label class="city">City</label></td>
                                        <td style="height: 17px">
                                            <asp:TextBox ID="txtThrdCity" TabIndex="20" runat="server" Width="144px" CssClass="InputText"
                                                MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlThrdCity" TabIndex="20" Width="150" runat="server"></asp:DropDownList>&nbsp;Pin&nbsp;
											<asp:TextBox ID="txtThrdPin" TabIndex="21" runat="server" Width="77px" CssClass="inputtext" MaxLength="6"
                                                Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr class="pmlaSupport">
                                        <td style="width: 80px">
                                            <label for="ddlThrdCountry">Country</label>
                                        </td>
                                        <td>
                                            <asp:DropDownList Style="heigth: 20px" ID="ddlThrdCountry" TabIndex="21" Width="150" runat="server"></asp:DropDownList></td>
                                    </tr>
                                    <tr>
                                        <td style="height: 17px">Phone</td>
                                        <td style="height: 17px">
                                            <asp:TextBox ID="txtThrdPhone" TabIndex="22" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="24" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Family Flag for Mobile
                                        </td>
                                        <td>
                                            <input id="chkTrdFamilyFlagMobile" tabindex="9" type="checkbox" name="chkTrdFamilyFlagMobile"
                                                runat="server"></td>
                                    </tr>
                                    <%-- //Shweta--%> 
                                    <tr>
                                        <td>Mobile Phone</td>
                                        <td>
                                            &nbsp;<asp:Textbox id="txtisdcode3holder" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9" size="6" MaxLength="6"
									value="91" name="txtISDCode" runat="server"></asp:Textbox>&nbsp;

                                            <input class="InputButton" id="btntrdmobholder" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btntrdmobholder_onclick()"
									tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">


                                            <asp:TextBox ID="txtTrdMobileNo" TabIndex="23" runat="server" CssClass="InputText" MaxLength="10"
                                                Height="20px" onchange="OnSMSFlagChange('txtTrdMobileNo',chkTrdSMSFlag)"></asp:TextBox>&nbsp;SMS<input id="chkTrdSMSFlag" tabindex="24" onclick="OnSMSFlagChange('txtTrdMobileNo', this)"
                                                type="checkbox" name="Checkbox1" runat="server"></td>
                                    </tr>
                                    <%-- //Shweta--%> 
                                    <tr>
                                        <td style="width: 80px">Mobile Relationship
                                        </td>
                                        <td>
                                            <asp:DropDownList Style="heigth: 20px" ID="ddlThirdHolderMobileRelation" TabIndex="7" Width="150"
                                                runat="server">
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdHolderMobileName" TabIndex="13" runat="server" Width="256px" CssClass="InputText"
                                                MaxLength="135" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation PAN
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdHolderMobilePAN" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="10" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Family Flag for Email
                                        </td>
                                        <td>
                                            <input id="chkTrdFamilyFlagEmail" tabindex="9" type="checkbox" name="chkTrdFamilyFlagEmail"
                                                runat="server"></td>
                                    </tr>
                                    <tr>
                                        <td>EMail Id</td>
                                        <td>
                                            <asp:TextBox ID="txtTrdEmailId" TabIndex="25" runat="server" Width="250px" CssClass="inputtext"
                                                MaxLength="50" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>Alternate EMail Id</td>
                                        <td>
                                            <asp:TextBox ID="txtAlternateThirdHolderEmail" TabIndex="26" runat="server" Width="250px" CssClass="inputtext"
                                                MaxLength="50" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Email Relationship
                                        </td>
                                        <td>
                                            <asp:DropDownList Style="heigth: 20px" ID="ddlThirdHolderEmailRelation" TabIndex="7" Width="150" runat="server"></asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdHolderEmailName" TabIndex="13" runat="server" Width="256px" CssClass="InputText"
                                                MaxLength="135" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 80px">Relation PAN
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdHolderEmailPAN" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="10" Height="20px" Enabled="true"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 21px">Financial Status</td>
                                        <td style="height: 21px" colspan="4">
                                            <select style="width: 176px" id="lstFinancialStatusThirdHolder" tabindex="12" onchange=""
                                                name="lstFinancialStatusThirdHolder" runat="server">
                                                <option selected></option>
                                            </select></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <p align="left">No Email Download To RTA</p>
                                        </td>
                                        <td colspan="2">
                                            <input id="chkThirdEmailRTA" tabindex="25" checked type="checkbox" name="chkThirdEmailRTA"
                                                runat="server"></td>
                                    </tr>
                                </table>
                                <!-- Added By Chandni For Third Holder Fatca Detail-->
                                <table style="display: none" id="tblThirdHldrfatcainfo">
                                    <tr>
                                        <td colspan="4"><strong>Third Holder FATCA Details</strong></td>
                                    </tr>
                                    <tr>
                                        <td colspan="4">
                                            <input id="chkTrdHldrFATCAIncome" tabindex="21" type="checkbox" name="chkTrdHldrFATCAIncome"
                                                runat="server" onclick="ThirdHldrFatcaDetailsShowHide(this.checked)">
                                            <label for="lblTrdHldrFATCAIncome">
                                                Tax Resident of any country other than India?</label>
                                        </td>
                                    </tr>
                                </table>
                                <table style="display: none" id="tblThirdHldrfatcaDetail">
                                    <tr>
                                        <td>
                                            <label id="lblTrdHldrFatcaCountryofBirth">Country of Birth</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtTrdHldrFatcaCountryofBirth" TabIndex="22" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="50" Height="20px"></asp:TextBox>
                                        </td>
                                        <td>
                                            <label id="lblTrdHlderFatcaPlaceofBirth">Place of Birth</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtTrdHlderFatcaPlaceofBirth" TabIndex="23" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="50" Height="20px"></asp:TextBox>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lblTrdHldrTINCountry">Country of TIN</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtTrdHldrTINCountry" TabIndex="24" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="50" Height="20px"></asp:TextBox><font color="red">*</font>
                                        </td>
                                        <td>
                                            <label id="lblTrdHldrTINNo">TIN No.</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtTrdHldrTINNo" TabIndex="25" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lblTrdHldrTINType">TIN Type</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtTrdHldrTINType" TabIndex="26" runat="server" Width="128px" CssClass="InputText"
                                                MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
                                        </td>
                                    </tr>
                                </table>
                                <!-- End -->
                            </td>
                        </tr>
                        <tr>
                            <td align="left"></td>
                            <td align="left"></td>
                        </tr>                       
                    </tbody>
                </table>
            </td>
            <td></td>
            <td></td>
            <td></td>
        </tr>
        <tr>
            <td colspan="2">
            <table id="tblAddnHolders" style="display:none; BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; 
                BORDER-TOP: 1px solid Red; BORDER-RIGHT: 1px solid" 
			cellspacing="0" cellpadding="0" width="95%" border="0" runat="server" >
                <tr>
                    <td >
                        <iframe width="100%" height="1300px"  id="frmAddnHolderDetls"></iframe>
                    </td>
                </tr>
                </table>
            </td>
        </tr>
        </table>
        <table style="border-bottom: 1px; border-left: 1px; border-top: 1px; border-right: 1px solid"
            id="tabContent" cellspacing="0" cellpadding="0" width="97%">
            <tr>
           
				<td id="ExtsNominees" onclick="TabNom_onclick(true,false);this.blur();" class="clsTab"
					align="center"  cellspacing="0" cellpadding="0" width="50%" >1st,2nd and 3rd Nominee
				</td>
				<td class="clsTab" id="AddnNominees"  onclick="TabNom_onclick(false,true);this.blur();"
					align="center" width="50%" >Additional Nominees
				</td>
       
        </tr>

            <tr>
            <td>
				<table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                    id="tabNomineeContent" border="0" cellspacing="0" cellpadding="0" width="100%">
                    <tr><td>
            <!-- First Nominee-->
            <tr>
                <td>
                    <table>
                        <tr>
                            <td style="height: 18px" valign="top" align="left">
                                <table style="width: 208px; height: 20px" id="Table2" border="0" cellspacing="0" cellpadding="0">
                                    <tr>
                                        <td>
                                            <asp:RadioButton ID="optNone" GroupName="RadioGroup" onClick="optNone_onclick()" Checked="true" runat="server" />None</td>
                                        <td>
                                            <asp:RadioButton ID="optNominee" GroupName="RadioGroup" onClick="optNominee_onclick()" runat="server" />Nominee</td>
                                        <td>
                                            <asp:RadioButton ID="optGuardian" GroupName="RadioGroup" onClick="optGuardian_onclick()" runat="server" />Guardian</td>
                                        <%--<td><input id="optNone" tabIndex="29" onclick="optNone_onclick()" value="optNone" CHECKED type="radio"
												name="RadioGroup" runat="server">None</td>
										<td><input id="optNominee" tabIndex="29" onclick="optNominee_onclick()" value="optNominee"
												type="radio" name="RadioGroup" runat="server">Nominee</td>
										<td><input id="optGuardian" tabIndex="29" onclick="optGuardian_onclick()" value="optGuardian"
												type="radio" name="RadioGroup" runat="server">Guardian</td>--%>
                                    </tr>
                                </table>
                            </td>
                            <td style="height: 18px" align="left"><strong></strong></td>
                        </tr>
                        <tr>
                            <td style="height: 18px" align="left"><strong>
                                <table style="width: 300px; display: none; height: 20px" id="tblNomineeList" border="0"
                                    cellspacing="0" cellpadding="0">
                                    <tr>
                                        <td>
                                            <input id="optNomineeTable1" tabindex="29" onclick="opttblNomineeList_onclick('1')" value="optNominee1"
                                                checked type="radio" width="250" name="optNomineeTableList" runat="server">Nominee 
														1</td>
                                        <td>
                                            <input id="optNomineeTable2" tabindex="29" onclick="opttblNomineeList_onclick('2')" value="optNominee2"
                                                width="250" type="radio" name="optNomineeTableList" runat="server">Nominee 
														2</td>
                                        <td>
                                            <input id="optNomineeTable3" tabindex="29" onclick="opttblNomineeList_onclick('3')" value="optNominee3"
                                                width="250" type="radio" name="optNomineeTableList" runat="server">Nominee 
														3</td>
                                    </tr>
                                </table>
                            </strong>
                                <input style="width: 8px; height: 22px" id="hdnCurrentNominee" size="1" type="hidden" name="hdnCurrentNominee"
                                    runat="server">
                                <asp:Label ID="lblFlgNMDeState" runat="server">Flag for Nominee Details in Statement</asp:Label><SELECT id="lstFlgNMDeState" style="WIDTH: 156px;heigth: 20px;visibility= " name="lstFlgNMDeState" runat="server">						                  
							                    <OPTION value="1">Print Registration Status</OPTION>
							                    <OPTION value="2">Print Nominee Name</OPTION>                                                
						                    </SELECT>
                            </td>
                            <td style="height: 18px" align="left"><strong></strong></td>
                        </tr>
                        <tr id="rowNegativeNDtls" runat="server">
                            <td valign="top" colspan="6" align="left">
                                <table id="pnlNegativeNDtls" border="0" cellspacing="1" cellpadding="1" width="100%" runat="server">
                                    <tr>
                                        <td><b>Negative Nomination</b></td>
                                    </tr>
                                    <tr>
                                        <td width="50%" colspan="2">
                                            <input id="chkNegativeNomination" tabindex="30" onclick="OnClickchkNegativeNomination();"
                                                type="checkbox" name="chkNegativeNomination" runat="server">Client do not 
													wish to nominate anyone to this Demat account</td>
                                        <td>Remarks&nbsp;&nbsp;&nbsp;&nbsp;<input style="width: 325px; height: 17px" id="txtNegativeNRemark" class="inputText" tabindex="31"
                                            maxlength="100" size="66" height="20" name="txtNegativeNRemark" runat="server"></td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <table id="tblnominee1">
                                    <tr>
                                        <td valign="top" rowspan="8" align="left">
                                            <table id="pnlNGDetails" border="0" cellspacing="1" cellpadding="1" width="100%" name="pnlNGDetails">
                                                <tr>
                                                    <td width="20%"></td>
                                                    <td width="80%"></td>
                                                </tr>
                                                <tr>
                                                    <td colspan="2"><strong><span id="spnNominee1Title">Nominee 1/Guardian</span></strong>
                                                        <input style="width: 80px; height: 20px" id="cmdNomineeChange" class="inputButton" tabindex="30"
                                                            onclick="cmdNomineeChange_onclick()" value="Change" type="button" name="cmdNomineeChange"
                                                            runat="server">
                                                        <input style="width: 80px; display: none; height: 20px" id="cmdNomineeDone" class="inputButton"
                                                            tabindex="31" onclick="cmdNomineeDone_onclick()" value="Done" type="button" name="cmdNomineeDone" runat="server">&nbsp;
																<input style="width: 80px; display: none; height: 20px" id="cmdNomineeCancel" class="inputButton"
                                                                    tabindex="32" onclick="cmdNomineeCancel_onclick()" value="Cancel" type="button" name="cmdNomineeCancel"
                                                                    runat="server">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td></td>
                                                    <td>
                                                        <input id="chkCopyToNGAddress" tabindex="33" onclick="CopyLocalAddressToNominee()" type="checkbox"
                                                            name="chkCopyToNGAddress" runat="server"><font size="1">Same as Local Address</font>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>Name</td>
                                                    <td>
                                                        <asp:TextBox ID="txtNGName" TabIndex="1" runat="server" Width="250px" CssClass="InputText" MaxLength="45"
                                                            Height="20px" Columns="45"></asp:TextBox><font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>Address/Bldg</td>
                                                    <td>
                                                        <asp:TextBox ID="txtNGAddress1" TabIndex="2" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>Street/Area</td>
                                                    <td>
                                                        <asp:TextBox ID="txtNGAddress2" TabIndex="3" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label class="locality">Locality </label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtNGAddress3" TabIndex="4" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label class="city">City</label></td>
                                                    <td>
                                                        <asp:TextBox ID="txtNGAddress4" TabIndex="5" runat="server" Width="250px" CssClass="inputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlNGAddress4" TabIndex="38" Width="150"
                                                                runat="server">
                                                            </asp:DropDownList><font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>PIN</td>
                                                    <td>
                                                        <asp:TextBox ID="txtNGZIP" TabIndex="6" runat="server" Width="72px" CssClass="InputText" MaxLength="6"
                                                            Height="20px" Columns="6"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                                </tr>
                                                 <tr>


                                                    <td><label id="lblAadharId">Aadhar Id</label></td>
                                                    <td>
                                                       <asp:TextBox ID="txtNGAadharNum" TabIndex="11" runat="server" Width="106" CssClass="InputText"
                                                            MaxLength="12" Height="20px" Columns="35"></asp:TextBox>
                                                       <%-- <input style="width: 80px; height: 20px" id="btnNGAadharNum" class="inputButton"
                                                            runat="server" tabindex="12" value="Get Token" type="button" name="btnGetTokenFirstNominee">--%>
                                                </tr>
                                                <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94--%>
                                                 <tr>
                                                <td style="width: 80px">
                                                    <label for="ddlCountry"  id="lblNGCountry">Country</label>
                                                </td>
                                                <td>
                                                    <asp:DropDownList Style="heigth: 20px" ID="ddlNGCountry" TabIndex="6" Width="150" runat="server" onchange="ddlNGCountry_onchange()"></asp:DropDownList></td>
                                            </tr>
                                                  <tr>
                                                    <td style="width: 80px">
                                                        <label for="ddlNGState" id="lblNGState">State</label>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList Style="heigth: 20px" ID="ddlNGState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                                                </tr>
                                                 <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end--%> 
                                                <tr class="pmlaSupport">
                                                <td style="width: 80px">
                                                    <label for="ddlFNMCountry"  id="lblFNMCountry">Country</label>
                                                </td>
                                                <td id="colorid">
                                                    <asp:DropDownList Style="heigth: 20px" ID="ddlFNMCountry" TabIndex="6" Width="150" runat="server" onchange="ddlFNMCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                                            </tr>
                                                  <tr class="pmlaSupport">
                                                    <td style="width: 80px">
                                                        <label for="ddlFNMState" id="lblFNMState">State</label>
                                                    </td>
                                                    <td id="colorids">
                                                        <asp:DropDownList Style="heigth: 20px" ID="ddlFNMState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                                                </tr>
                                               
                                                <tr>
                                                    <td>
                                                        <label id="lblFirstNomineeMobileNo" class="MobileNo">Mobile No</label>
                                                    </td>
                                                    <td id="coloridm">
                                                         &nbsp;<asp:Textbox id="txtFirstNomineeMobileNoISDCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
									value="91" name="txtFirstNomineeMobileNoISDCode" runat="server"></asp:Textbox>&nbsp;
                                            <input class="InputButton" id="btnFirstNomineeMobileNoISDCode" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btnFirstNomineeMobile_onclick()"
									tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">
                                                        <asp:TextBox ID="txtFirstNomineeMobileNo" TabIndex="7" runat="server" Width="175px" CssClass="InputText"
                                                            MaxLength="13" Height="20px" Columns="35"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label id="lblFirstNomineePhoneNo" class="PhoneNo">Phone No</label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFirstNomineePhoneNo" TabIndex="8" runat="server" Width="175px" CssClass="InputText"
                                                            MaxLength="24" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label id="lblFirstNomineeFax" class="Fax">Fax</label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFirstNomineeFax" TabIndex="9" runat="server" Width="175px" CssClass="InputText"
                                                            MaxLength="24" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label id="lblFirstNomineeEmailId" class="EmailId">Email Id</label>
                                                    </td>
                                                    <td  id="coloride">
                                                        <asp:TextBox ID="txtFirstNomineeEmailId" TabIndex="10" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="50" Height="20px" Columns="35"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label id="lblFirstNomineeAadhar" class="AadharNo">Aadhar Id</label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFirstNomineeAadhar" TabIndex="11" runat="server" Width="106" CssClass="InputText"
                                                            MaxLength="12" Height="20px" Columns="35"></asp:TextBox>
                                                        <input style="width: 80px; height: 20px" id="btnGetTokenFirstNominee" class="inputButton"
                                                            runat="server" tabindex="12" value="Get Token" type="button" name="btnGetTokenFirstNominee">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label id="lblFirstNomineeVaultRefNumber" class="AadharNo">
                                                            Aadhar Vault Reference 
																	Number</label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFirstNomineeVaultRefNumber" Enabled="true" MaxLength="75" TabIndex="11" runat="server"
                                                            Width="106" CssClass="InputText" Height="20px" Columns="35"></asp:TextBox>
                                                        <input style="width: 80px; height: 20px" id="btnGetAadharFirstNominee" class="inputButton"
                                                            runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharFirstNominee">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label id="lblgardianVID" class="AadharNo">
                                                            VID</label></td>
                                                    <td>
                                                        <input id="txtVIDfirstnominee" class="InputText" maxlength="16" runat="server">
                                                    </td>
                                                </tr>
                                                <%-- IBL PAN--%>
                                                <tr id ="trchkfirstnominee" style="display:none">
                                                    <td></td>
                                                    <td>
                                                        <input id="chkfirstnominee" tabindex="33" onclick="Copyfirstnominee()" 
                                                        type="checkbox" name="chkfirstnominee" runat="server"><font size="1">Same as Nominee 1/Guardian Name</font>
                                                    </td>
                                                </tr>
                                                <tr id ="trtxtfirstnominee" style="display:none">
                                                    <td>Nominee 1/Guardian Name on Pan Card</td>
                                                    <td><asp:TextBox ID="txtfirstnominee" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="45" Height="20px"></asp:TextBox></td>
                                                </tr>
                                                <tr id ="trtxtfirstnomineeDOB" style="display:none">
                                                    <td>Nominee 1 DOB</td>
                                                    <td><input style="width: 80px; height: 20px" id="txtFirstNomineePanDOB" class="inputText" tabindex="23"
                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtFirstNomineePanDOB" runat="server"></td>
                                                </tr>
                                                <%--IBL PAN--%>
                                                <tr>
                                                    <td style="width: 80px">
                                                        <label id="lblFirstNomineePAN">
                                                            PAN No.<br>
                                                        </label>
                                                        <span style="color: red" id="spnFirstNomineePanKraStatus"></span>
                                                    </td>
                                                    <td>
                                                        <input id="ChkFirstNomineePan" tabindex="12" onclick="return OnFirstNomineePanCheck_Click();"
                                                            type="checkbox" name="ChkFirstNomineePan" runat="server">
                                                        <asp:TextBox onblur="GetKRAStatus('txtFirstNomineePan','spnFirstNomineePanKraStatus');" ID="txtFirstNomineePan"
                                                            TabIndex="13" runat="server" Width="80px" CssClass="InputText" MaxLength="10" Height="20px"
                                                            onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
                                                        <input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANFirstNominee" class="inputButton"
                                                            tabindex="13" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANFirstNominee">
                                                    </td>
                                                </tr>
                                                <tr><td  id="lbldiriving"> Driving License Number</td>
                                                    <td> <asp:TextBox ID="txtFirstNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                                 <tr><td id="lblpasspor">Passport Number</td>
                                                    <td> <asp:TextBox ID="txtFirstNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                                <tr>
                                                    <td style="width: 123px; height: 22px" width="123" align="left">
                                                        <label id="lblFirstNomineeBankAcctNo">Bank Acct No</label></td>
                                                    <td style="height: 22px" align="left">
                                                        <asp:TextBox ID="txtFirstNomineeBankAcctNo" TabIndex="13" runat="server" Width="106" CssClass="InputText"
                                                            MaxLength="17" Height="20px"></asp:TextBox><span id="spnFirstNomineeBankAcctNo" style="display: none"><font color="red">
																		* </font></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="width: 123px; height: 22px" width="123" align="left">
                                                        <label id="lblFirstNomineeBankAcctName">Bank Name</label></td>
                                                    <td style="height: 22px" colspan="3" align="left">
                                                        <asp:TextBox ID="txtFirstNomineeBankAcctName" TabIndex="14" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="11" Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdDivIFSCSearchFirstNominee" class="InputButton"
                                                                tabindex="15" onclick="cmdDivIFSCSearchFirstNominee_onClick();" value="..." type="button" name="cmdDivIFSCSearchFirstNominee" runat="server">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label class="BankCode" id="lblFirstNomineeBankCode">IFSC Code</label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFirstNomineeBankCode" TabIndex="16" runat="server" Width="125px" CssClass="InputText"
                                                            onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr class="pmlaSupport">
                                                    <td style="width: 166px; height: 22px" width="166">
                                                        <label id="lblFirstNomineeBankAcctType">Account Type</label></td>
                                                    <td style="height: 22px">
                                                        <select style="width: 121px" id="ddlFirstNomineeBankAcctType" tabindex="17" onchange="return validate_FinancialTab_BankDetails();"
                                                            name="ddlFirstNomineeBankAcctType" runat="server">
                                                        </select></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label class="ClientId" id="lblFirstNomineeClientId">Client Id</label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFirstNomineeClientId" TabIndex="18" runat="server" Width="125px" CssClass="InputText"
                                                            MaxLength="16" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label class="NomineeSharePercentage" id="lblFirstNomineeSharePercentage">
                                                            Nominee 
																	Share Percentage
                                                        </label>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFirstNomineeSharePercentage" TabIndex="19" runat="server" Width="72px" CssClass="InputText"
                                                            MaxLength="6" Height="20px" Columns="35" onchange="DisableSharePercentEqualityFlag_onChange();"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td width="50%" colspan="2" class="auto-style3">
                                                        <input id="chkSharePercentageEqualityFlag" tabindex="20" type="checkbox" name="chkSharePercentageEqualityFlag"
                                                            runat="server" onclick="return chkSharePercentageEqualityFlag_onClick();"><label id="lblSharePercentageEqualityFlag">
                                                                Share Percentage Equality Flag</label></td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td valign="top" align="right">
                                            <!--style="DISPLAY: none" -->
                                            <table id="pnlNomineeDetails" border="0" cellspacing="1" cellpadding="1" width="100%">
                                                <tr>
                                                    <td style="width: 132px">Relationship</td>
                                                    <td>
                                                        <asp:DropDownList ID="lstRelation" TabIndex="21" runat="server" Width="100px" Height="12px" DataSource="<%# oDVRelations %>" DataValueField="Relationship_code" DataTextField="description">
                                                        </asp:DropDownList><font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td><label id="lblFirstNomineeIncapacitationFlag">Nominee Mark for Incapacitation</label></td>
                                                     
                                                    <td>
                                                        <input id="ChkFirstNomineeIncapacitationFlag" tabindex="12"
                                                            type="checkbox" name="ChkFirstNomineeIncapacitationFlag" runat="server"></td>
                                                </tr>
                                                <tr>
                                                    <td style="width: 132px">Minor (Nominee) 1</td>
                                                    <td>
                                                        <input id="chkMinor" tabindex="22" onclick="chkMinor_onclick(this.checked)" type="checkbox"
                                                            name="Checkbox1" runat="server"></td>
                                                </tr>
                                                <tr>
                                                    <td style="width: 132px">Minor Nominee's&nbsp;DOB</td>
                                                    <td>
                                                        <input style="width: 77px; height: 20px" id="txtNomineeDOB" class="inputText" tabindex="23"
                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtNomineeDOB" runat="server"></td>
                                                </tr>
                                            </table>
                                            <!-- -->
                                            <table id="pnlApplicantDetails" style="display: none" border="0" cellspacing="1" cellpadding="1"
                                                width="100%">
                                                <tr>
                                                    <td style="width: 145px">Minor Holder's Nominee Details
                                                    </td>
                                                    <td>
                                                        <input id="chkMinorHldrNominee" tabindex="24" onclick="chkMinorHldrNominee_onclick(this.checked)"
                                                            type="checkbox" name="chkMinorHldrNominee" runat="server">
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="top" align="left">
                                            <!--style="DISPLAY: none"-->
                                            <table id="pnlMinorNomineeGuardianDetails" width="100%" style="display: none">
                                                <tr>
                                                    <td colspan="2" align="left"><strong>Minor Nominee's Guardian Details</strong></td>
                                                </tr>
                                                <tr>
                                                    <td align="left" height="20">Address Same as
                                                    </td>
                                                    <td>
                                                        <select language="javascript" id="cmbAddressesSameAs1" style="width: 224px" onchange="return cmbAddressesSameAs1_onchange()"
                                                            name="cmbAddressesSameAs1" runat="server">
                                                            <option value="0" selected>Select Address</option>
                                                            <option value="1">Same As Local Address</option>
                                                            <option value="2">Same As Correspondance Address</option>
                                                        </select>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Guardian Name</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorNomGrdName" TabIndex="25" runat="server" Width="250px" CssClass="InputText"
                                                            Height="20px" Columns="45"></asp:TextBox><font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Address/Bldg</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorNomGrdAdd1" TabIndex="26" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Street/Area</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorNomGrdAdd2" TabIndex="27" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">
                                                        <label class="locality">Locality </label>
                                                    </td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorNomGrdAdd3" TabIndex="28" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">
                                                        <label class="city">City</label></td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorNomGrdAdd4" TabIndex="29" runat="server" Width="250px" CssClass="inputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlMinorNomGrdAdd4" TabIndex="47" Width="150"
                                                                runat="server">
                                                            </asp:DropDownList><font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">PIN</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorNomGrdPIN" TabIndex="30" runat="server" Width="72px" CssClass="InputText"
                                                            MaxLength="6" Height="20px" Columns="6"></asp:TextBox><font color="red">*</font></td>
                                                </tr>
                                                <!--	<tr class="pmlaSupport">
										<td style="WIDTH: 80px"><label for="ddlMinorNomGrdCountry">Country</label>
										</td>
										<td><asp:dropdownlist style="HEIGTH: 20px" id="ddlMinorNomGrdCountry" tabIndex="48" Width="150" Runat="server"></asp:dropdownlist></td>
									</tr> -->
                                                <tr>
                                                    <td align="left">Mobile No</td>
                                                    <td align="left">
                                                         &nbsp;<asp:Textbox id="txtFirstMinorNomineeGuardianIsdCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
									value="91" name="txtFirstMinorNomineeGuardianIsdCode" runat="server"></asp:Textbox>&nbsp;
                                            <input class="InputButton" id="btntxtFirstMinorNomineeGuardianIsdCode" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btntxtFirstMinorNomineeGuardianIsdCode_onclick()"
									tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">
                                                        <asp:TextBox ID="txtFirstMinorNomineeGuardianMobile" TabIndex="31" runat="server" Width="175px"
                                                            CssClass="InputText" MaxLength="13" Height="20px" Columns="6"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Phone No</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtFirstMinorNomineeGuardianPhone" TabIndex="32" runat="server" Width="175px"
                                                            CssClass="InputText" MaxLength="24" Height="20px" Columns="6"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">FAX</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtFirstMinorNomineeGuardianFax" TabIndex="33" runat="server" Width="175px"
                                                            CssClass="InputText" MaxLength="24" Height="20px" Columns="6"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Email Id</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtFirstMinorNomineeGuardianEmail" TabIndex="34" runat="server" Width="250px"
                                                            CssClass="InputText" MaxLength="50" Height="20px" Columns="6"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Aadhar Id</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtFirstMinorNomineeGuardianAadhar" TabIndex="35" runat="server" Width="106"
                                                            CssClass="InputText" MaxLength="12" Height="20px" Columns="6"></asp:TextBox>
                                                        <input style="width: 80px; height: 20px" id="btnGetTokenFirstMinorNomineeGur" class="inputButton"
                                                            runat="server" tabindex="36" value="Get Token" type="button" name="btnGetTokenFirstMinorNomineeGur">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td id="tdFrstNomGuardVault" align="left">Aadhar Vault Reference Number</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtFirstMinorNomineeGuardianVaultRefNo" Enabled="true" MaxLength="75" TabIndex="35"
                                                            runat="server" Width="106" CssClass="InputText" Height="20px" Columns="6"></asp:TextBox>
                                                        <input style="width: 80px; height: 20px" id="btnGetAadharFirstMinorNomineeGur" class="inputButton"
                                                            runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharFirstMinorNomineeGur">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Virtual ID (VID)</td>
                                                    <td align="left">
                                                        <input id="txtFirstMinorNomineeGuardianVID" class="InputText" enabled="true" maxlength="16"
                                                            runat="server" width="106" height="20px" columns="6">
                                                    </td>
                                                </tr>
                                                <%-- IBL PAN--%>
                                                <tr id ="trchkfirstnomineegrd" style="display:none">
                                                    <td></td>
                                                    <td>
                                                        <input id="chkfirstnomineegrd" tabindex="33" onclick="Copyfirstnomineegrd()" 
                                                        type="checkbox" name="chkfirstnomineegrd" runat="server"><font size="1">Same as Guardian Name</font>
                                                    </td>
                                                </tr>
                                                <tr id ="trtxtfirstnomineegrd" style="display:none">
                                                    <td>Guardian Name on Pan Card</td>
                                                    <td><asp:TextBox ID="txtfirstNamenomineegrd" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="45" Height="20px"></asp:TextBox></td>
                                                </tr>
                                                <tr id ="trtxtfirstnomineeDOBgrd" style="display:none">
                                                    <td>Guardian DOB</td>
                                                    <td><input style="width: 80px; height: 20px" id="txtfirstDOBnomineegrd" class="inputText" tabindex="23"
                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtfirstDOBnomineegrd" runat="server"></td>
                                                </tr>
                                                <%--IBL PAN--%>
                                                <tr>
                                                    <td style="width: 80px">PAN No.<br>
                                                        <span style="color: red" id="spnFirstNomineeGrdPanKraStatus"></span>
                                                    </td>
                                                    <td>
                                                        <input id="ChkFirstNomineeGrdPan" tabindex="36" onclick="return OnFirstNomineeGrdPanCheck_Click();"
                                                            type="checkbox" name="ChkFirstNomineeGrdPan" runat="server">
                                                        <asp:TextBox onblur="GetKRAStatus('txtFirstMinorNomineeGuardianPan','spnFirstNomineePanKraStatus');"
                                                            ID="txtFirstMinorNomineeGuardianPan" TabIndex="37" runat="server" Width="80px" CssClass="InputText"
                                                            MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
																<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANFirstNomineegrd"
                                                                    class="inputButton" tabindex="38" onclick="cmdVerifyPAN_onclick(this)" value="Verify"
                                                                    type="button" name="cmdVerifyPANFirstNomineegrd">
                                                    </td>
                                                </tr>
                                                 <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94--%>
                                                 <tr>
                                                <td style="width: 80px">
                                                    <label for="ddlFNMGaCountry"  id="lblFNMGaCountry">Country</label>
                                                </td>
                                                <td>
                                                    <asp:DropDownList Style="heigth: 20px" ID="ddlFNMGaCountry" TabIndex="6" Width="150" runat="server" onchange="ddlFNMGaCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                                            </tr>
                                                  <tr>
                                                    <td style="width: 80px">
                                                        <label for="ddlFNMGaState" id="lblFNMGaState">State</label>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList Style="heigth: 20px" ID="ddlFNMGaState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                                                </tr>
                                                <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end--%>
                                            </table>
                                            <!--New Table Added for Minor Holder's Nominee SBI CAP  -->
                                            <table style="display: none" id="pnlMinorHolderNomineeDetails" width="100%">
                                                <tr>
                                                    <td colspan="2" align="left"><strong>Minor Holder's Nominee Details</strong>
                                                        <br>
                                                        <input id="chkCopyToMHNAddress" onclick="CopyLocalAddressToMinorHolderNominee()" type="checkbox"
                                                            name="chkCopyToMHNAddress" runat="server">
                                                        <font size="1">Same as Local Address</font>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Nominee Name</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorHldrNomName" TabIndex="43" runat="server" Width="250px" CssClass="InputText"
                                                            Height="20px" Columns="45"></asp:TextBox><font color="red">*</font>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Address/Bldg</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorHldrNomAdd1" TabIndex="44" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">Street/Area</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorHldrNomAdd2" TabIndex="45" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">
                                                        <label class="locality">Locality </label>
                                                    </td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorHldrNomAdd3" TabIndex="46" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                                </tr>
                                                <tr>
                                                    <td align="left">
                                                        <label class="city">City</label>
                                                    </td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorHldrNomAdd4" TabIndex="47" runat="server" Width="250px" CssClass="inputText"
                                                            MaxLength="36" Height="20px" Columns="35"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlMinorHldrNomAdd4" TabIndex="47" Width="150"
                                                                runat="server">
                                                            </asp:DropDownList><font color="red">*</font>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">PIN</td>
                                                    <td align="left">
                                                        <asp:TextBox ID="txtMinorHldrNomPIN" TabIndex="48" runat="server" Width="72px" CssClass="InputText"
                                                            MaxLength="6" Height="20px" Columns="6"></asp:TextBox><font color="red">*</font>
                                                    </td>
                                                </tr>
                                                <!--	<tr class="pmlaSupport">
										<td style="WIDTH: 80px"><label for="ddlMinorHldrNomCountry">Country</label>
										</td>
										<td><asp:dropdownlist style="HEIGTH: 20px" id="ddlMinorHldrNomCountry" tabIndex="48" Width="150" Runat="server"></asp:dropdownlist></td>
									</tr> -->
                                            </table>
                                        </td>
                                        <td></td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <!-- First Nominee end -->
            <!-- Second Nominee-->
            <tr>
                <td>
                    <table id="tblnominee2">
                        <tr>
                            <td valign="top" rowspan="8" align="left">
                                <table id="pnlNGDetails2" border="0" cellspacing="1" cellpadding="1" width="100%" name="pnlNGDetails2">
                                    <tr>
                                        <td width="20%"></td>
                                        <td width="80%"></td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" class="auto-style4"><strong>Nominee 2</strong>
                                            <input style="width: 80px; height: 20px" id="btnSecondNomineeChange" class="inputButton"
                                                tabindex="30" onclick="cmdNomineeChange_onclick()" value="Change" type="button" name="btnSecondNomineeChange" runat="server">
                                            <input style="width: 80px; display: none; height: 20px" id="btnSecondNomineeDone" class="inputButton"
                                                tabindex="31" onclick="cmdNomineeDone_onclick()" value="Done" type="button" name="btnSecondNomineeDone"
                                                runat="server">&nbsp;
                                            <input style="width: 80px; display: none; height: 20px" id="btnSecondNomineeCancel" class="inputButton"
                                                tabindex="32" onclick="cmdNomineeCancel_onclick()" value="Cancel" type="button" name="btnSecondNomineeCancel"
                                                runat="server">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td></td>
                                        <td>
                                            <input id="chkCopyToNG2Address" tabindex="33" onclick="CopyLocalAddressToNominee2()" type="checkbox"
                                                name="chkCopyToNG2Address" runat="server"><font size="1">Same as Local Address</font>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeName" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="45" Height="20px" Columns="45"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>Address/Bldg</td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeAddress1" TabIndex="2" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>Street/Area</td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeAddress2" TabIndex="3" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="locality">Locality </label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeAddress3" TabIndex="4" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px" Columns="35" onchange="return txtSecondNomineeAddress3_onChange();"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="city">City</label></td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeAddress4" TabIndex="5" runat="server" Width="250px" CssClass="inputText"
                                                MaxLength="36" Height="20px" Columns="35" onchange="return txtSecondNomineeAddress4_onChange();"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>PIN</td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineePin" TabIndex="6" runat="server" Width="72px" CssClass="InputText"
                                                MaxLength="6" Height="20px" Columns="6"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                    </tr>

                                       <tr class="pmlaSupport">
                                                <td style="width: 80px">
                                                    <label for="ddlSecondfNomineeCountry">Country</label>
                                                </td>
                                                <td>
                                                    <asp:DropDownList Style="heigth: 20px" ID="ddlSeconfNomineeCountry" TabIndex="6" Width="150" runat="server" onchange="ddlSeconfNomineeCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                                            </tr>
                                                  <tr class="pmlaSupport">
                                                    <td style="width: 80px">
                                                        <label for="ddlSecondfNomineeState">State</label>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList Style="heigth: 20px" ID="ddlSecondfNomineeState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                                                </tr>
                                 
                                    <tr>
                                        <td>
                                            <label class="MobileNo">Mobile No</label>
                                        </td>
                                        <td>
                                             &nbsp;<asp:Textbox id="txtSecondfNomineeISDCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
									value="91" name="txtISDCode" runat="server"></asp:Textbox>&nbsp;
                                            <input class="InputButton" id="btnSecondfNomineeISDCode" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btnSecondfNomineeISDCode_onclick()"
									tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">
                                            <asp:TextBox ID="txtSecondNomineeMobileNo" TabIndex="7" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="13" Height="20px" Columns="35"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="PhoneNo">Phone No</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineePhoneNo" TabIndex="8" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="24" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="Fax">Fax</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeFax" TabIndex="9" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="24" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="EmailId">Email Id</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeEmailId" TabIndex="10" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="50" Height="20px" Columns="35"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="AadharNo">Aadhar Id</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeAadhar" TabIndex="11" runat="server" Width="106" CssClass="InputText"
                                                MaxLength="12" Height="20px" Columns="35"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetTokenSecondNominee" class="inputButton"
                                                runat="server" tabindex="12" value="Get Token" type="button" name="btnGetTokenSecondNominee">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lblSecondNomineeVaultRefNumber" class="AadharNo">
                                                Aadhar Vault Reference 
														Number</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeVaultRefNumber" Enabled="true" TabIndex="11" runat="server"
                                                Width="106" CssClass="InputText" Height="20px" MaxLength="75" Columns="35"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetAadharSecondNominee" class="inputButton"
                                                runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharSecondNominee">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="auto-style9">Virtual ID (VID)</td>
                                        <td class="auto-style9">
                                            <input id="txtVIDSecondnominee" class="InputText" maxlength="16" runat="server">
                                        </td>
                                    </tr>
                                    <%-- IBL PAN--%>
                                    <tr id ="trchksecondnominee" style="display:none">
                                       <td></td>
                                       <td>
                                            <input id="chksecondnominee" tabindex="33" onclick="Copysecondnominee()" 
                                            type="checkbox" name="chksecondnominee" runat="server"><font size="1">Same as Nominee 2 Name</font>
                                        </td>
                                    </tr>
                                    <tr id ="trtxtsecondnominee" style="display:none">
                                                    <td>Nominee 2 Name on Pan Card</td>
                                                    <td><asp:TextBox ID="txtsecondnominee" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr id ="trtxtsecondnomineeDOB" style="display:none">
                                                    <td>Nominee 2 DOB</td>
                                                    <td><input style="width: 80px; height: 20px" id="txtSecondNomineePanDOB" class="inputText" tabindex="23"
                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtSecondNomineePanDOB" runat="server"></td>
                                                </tr>
                                    <%--IBL PAN--%>
                                    <tr>
                                        <td style="width: 80px">PAN No.<br>
                                            <span style="color: red" id="spnSecNomineePanKraStatus"></span>
                                        </td>
                                        <td>
                                            <input id="ChkSecondNomineePan" tabindex="12" onclick="return OnSecNomineePanCheck_Click();"
                                                type="checkbox" name="chkSecondHolderPanNo" runat="server">
                                            <asp:TextBox onblur="GetKRAStatus('txtSecondNomineePan','spnSecNomineePanKraStatus');" ID="txtSecondNomineePan"
                                                TabIndex="13" runat="server" Width="80px" CssClass="InputText" MaxLength="10" Height="20px"
                                                onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
                                            <input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANSecNominee" class="inputButton"
                                                tabindex="13" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANSecNominee">
                                        </td>
                                    </tr>
                                    <tr><td> Driving License Number</td>
                                                    <td> <asp:TextBox ID="txtSecondNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                                 <tr><td>Passport Number</td>
                                                    <td> <asp:TextBox ID="txtSecondNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                    <tr>
                                        <td style="width: 123px; height: 22px" width="123" align="left">Bank Acct No</td>
                                        <td style="height: 22px" align="left">
                                            <asp:TextBox ID="txtSecondNomineeBankAcctNo" TabIndex="13" runat="server" Width="106" CssClass="InputText"
                                                MaxLength="17" Height="20px"></asp:TextBox><span id="spnSecondNomineeBankAcctNo" style="display: none"><font color="red">
															* </font></span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 123px; height: 22px" width="123" align="left">Bank Name</td>
                                        <td style="height: 22px" colspan="3" align="left">
                                            <asp:TextBox ID="txtSecondNomineeBankAcctName" TabIndex="14" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="11" Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdDivIFSCSearchSecondNominee" class="InputButton"
                                                    tabindex="3" onclick="cmdDivIFSCSearchSecondNominee_onClick();" value="..." type="button" name="cmdDivIFSCSearchSecondNominee" runat="server">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="BankCode">IFSC Code</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeBankCode" TabIndex="15" runat="server" Width="125px" CssClass="InputText"
                                                onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr class="pmlaSupport">
                                        <td style="width: 166px; height: 22px" width="166">Account Type</td>
                                        <td style="height: 22px">
                                            <select style="width: 121px" id="ddlSecondNomineeBankAcctType" tabindex="16" name="ddlSecondNomineeBankAcctType"
                                                runat="server">
                                            </select>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="ClientId">Client Id</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeClientId" TabIndex="17" runat="server" Width="125px" CssClass="InputText"
                                                MaxLength="16" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="NomineeSharePercentage">Nominee Share Percentage </label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSecondNomineeSharePercentage" TabIndex="18" runat="server" Width="72px" CssClass="InputText"
                                                MaxLength="6" Height="20px" Columns="35" onchange="DisableSharePercentEqualityFlag_onChange();"></asp:TextBox></td>
                                    </tr>
                                    <%-- <tr>
										<td width="50%" colSpan="2" class="auto-style3"><input id="chkSharePercentageEqualityFlag" tabIndex="50"  type="checkbox" name="chkSharePercentageEqualityFlag"
												runat="server" >Share Percentage Equality Flag</td>
										
									</tr>   --%>
                                    <tr>
                                        <td width="50%" colspan="2" class="auto-style3">
                                            <input id="chkFirstSecondGuardianSameFlag" tabindex="19" type="checkbox" name="chkFirstSecondGuardianSameFlag"
                                                onclick="FirstSecondGaurdianSame()" runat="server">First Second Guardian 
													Flag same</td>
                                    </tr>
                                </table>
                            </td>
                            <td valign="top" align="right">
                                <!--style="DISPLAY: none" -->
                                <table id="pnlNomineeDetails2" border="0" cellspacing="1" cellpadding="1" width="100%">
                                    <tr>
                                        <td style="width: 132px">Relationship</td>
                                        <td>
                                            <asp:DropDownList ID="ddlSecondNomineeRelationshipCode" TabIndex="20" runat="server" Width="100px" Height="12px" DataSource="<%# secoDVRelations %>" DataValueField="Relationship_code" DataTextField="description" onchange="return ddlSecondNomineeRelationshipCode_onChange();">
                                            </asp:DropDownList><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                                    <td><label id="lblSecNomineeIncapacitationFlag">Nominee Mark for Incapacitation</label></td>
                                                    <td>
                                                        <input id="ChkSecNomineeIncapacitationFlag" tabindex="12" 
                                                            type="checkbox" name="ChkSecNomineeIncapacitationFlag" runat="server"></td>
                                                </tr>
                                    <tr>
                                        <td style="width: 132px">Minor (Nominee) 2</td>
                                        <td>
                                            <input id="chkSecondNomineeIsMinor" tabindex="21" type="checkbox" onclick="chkSecondNomineeIsMinor_onclick(this.checked)"
                                                name="chkSecondNomineeIsMinor" runat="server"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 132px">Minor Nominee's&nbsp;DOB</td>
                                        <td>
                                            <input style="width: 77px; height: 20px" id="txtSecondNomineeDob" class="inputText" tabindex="22"
                                                value="dd/mm/yyyy" maxlength="10" size="7" name="txtSecondNomineeDob" runat="server"></td>
                                    </tr>
                                </table>
                                <!-- -->
                                <table id="pnlApplicantDetails2" style="display: none" border="0" cellspacing="1" cellpadding="1"
                                    width="100%">
                                    <%--<tr>
										<td style="WIDTH: 145px">Minor Holder's Nominee Details
										</td>
										<td><input id="chkSecondNomineeIsMinorHldrNominee" tabIndex="41" onclick="chkSecondNomineeIsMinorHldrNominee_onclick(this.checked)"
												type="checkbox" name="chkSecondNomineeIsMinorHldrNominee" runat="server">
										</td>
									</tr>--%>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td valign="top" align="left">
                                <!---->
                                <table id="pnlMinorNomineeGuardianDetails2" style="display: none" width="100%">
                                    <tr>
                                        <td colspan="2" align="left"><strong>Minor Nominee's Guardian Details</strong></td>
                                    </tr>
                                    <tr>
                                        <td align="left" height="20">Address Same as
                                        </td>
                                        <td>
                                            <select language="javascript" id="cmbAddressesSameAs2" style="width: 224px" onchange="return cmbAddressesSameAs2_onchange()"
                                                name="cmbAddressesSameAs2" runat="server">
                                                <option value="0" selected>Select Address</option>
                                                <option value="1">Same As Local Address</option>
                                                <option value="2">Same As Correspondance Address</option>
                                                <option value="3">Same As Nominee1 Address</option>
                                            </select>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">Guardian Name</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianName" TabIndex="23" runat="server" Width="250px"
                                                CssClass="InputText" Height="20px" Columns="45"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Address/Bldg</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianAddr1" TabIndex="24" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="36" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Street/Area</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianAddr2" TabIndex="25" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            <label class="locality">Locality </label>
                                        </td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianAddr3" TabIndex="26" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            <label class="city">City</label></td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianAddr4" TabIndex="27" runat="server" Width="250px"
                                                CssClass="inputText" MaxLength="36" Height="20px" Columns="35" onchange="return txtSecondMinorNomineeGuardianAddr4_onChange();"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">PIN</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianPin" TabIndex="28" runat="server" Width="72px"
                                                CssClass="InputText" MaxLength="6" Height="20px" Columns="6"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Mobile No</td>
                                        <td align="left">
                                              &nbsp;<asp:Textbox id="txtSecondMinorNomineeGuardianIsdCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
									value="91" name="txtSecondMinorNomineeGuardianIsdCode" runat="server"></asp:Textbox>&nbsp;
                                            <input class="InputButton" id="btntxtSecondMinorNomineeGuardianIsdCode" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btntxtSecondMinorNomineeGuardianIsdCode_onclick()"
									tabindex="9" type="button" value="..." name="btntxtSecondMinorNomineeGuardianIsdCode" runat="server">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianMobile" TabIndex="29" runat="server" Width="175px"
                                                CssClass="InputText" MaxLength="13" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Phone No</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianPhone" TabIndex="30" runat="server" Width="175px"
                                                CssClass="InputText" MaxLength="24" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">FAX</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianFax" TabIndex="31" runat="server" Width="175px"
                                                CssClass="InputText" MaxLength="24" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Email Id</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianEmail" TabIndex="32" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="50" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Aadhar Id</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianAadhar" TabIndex="33" runat="server" Width="106"
                                                CssClass="InputText" MaxLength="12" Height="20px" Columns="6"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetTokenSecondMinorNomineeGur" class="inputButton"
                                                runat="server" tabindex="34" value="Get Token" type="button" name="btnGetTokenSecondMinorNomineeGur">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td id="tdSecNomGuardVault" align="left">Aadhar Vault Reference Number</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtSecondMinorNomineeGuardianVaultRefNo" Enabled="true" MaxLength="75" TabIndex="35"
                                                runat="server" Width="106" CssClass="InputText" Height="20px" Columns="6"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetAadharSecondMinorNomineeGur" class="inputButton"
                                                runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharSecondMinorNomineeGur">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">Virtual ID (VID)</td>
                                        <td align="left">
                                            <input id="txtSecondMinorNomineeGuardianVID" class="InputText" enabled="true" maxlength="16"
                                                runat="server" width="106" height="20px" columns="6">
                                        </td>
                                    </tr>
                                    <%-- IBL PAN--%>
                                                <tr id ="trchksecondnomineegrd" style="display:none">
                                                    <td></td>
                                                    <td>
                                                        <input id="chksecondnomineegrd" tabindex="33" onclick="Copysecondnomineegrd()" 
                                                        type="checkbox" name="chksecondnomineegrd" runat="server"><font size="1">Same as Guardian Name</font>
                                                    </td>
                                                </tr>
                                                <tr id ="trtxtsecondnomineegrd" style="display:none">
                                                    <td>Guardian Name on Pan Card</td>
                                                    <td><asp:TextBox ID="txtsecondNamenomineegrd" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="45" Height="20px"></asp:TextBox></td>
                                                </tr>
                                                <tr id ="trtxtsecondnomineeDOBgrd" style="display:none">
                                                    <td>Guardian DOB</td>
                                                    <td><input style="width: 80px; height: 20px" id="txtsecondDOBnomineegrd" class="inputText" tabindex="23"
                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtsecondDOBnomineegrd" runat="server"></td>
                                                </tr>
                                                <%--IBL PAN--%>
                                    <tr>
                                        <td style="width: 80px">PAN No.<br>
                                            <span style="color: red" id="spnSecNomineeGrdPanKraStatus"></span>
                                        </td>
                                        <td>
                                            <input id="ChkSecNomineeGrdPan" tabindex="12" onclick="return OnSecNomineeGrdPanCheck_Click();"
                                                type="checkbox" name="ChkSecNomineeGrdPan" runat="server">
                                            <asp:TextBox onblur="GetKRAStatus('txtSecondMinorNomineeGuardianPan','spnSecNomineeGrdPanKraStatus');"
                                                ID="txtSecondMinorNomineeGuardianPan" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
													<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANSecNomineegrd" class="inputButton"
                                                        tabindex="13" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANSecNomineegrd">
                                        </td>
                                    </tr>
                                     <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94--%>
                                                 <tr>
                                                <td style="width: 80px">
                                                    <label for="ddlSecNomineeGrdCountry"  id="lblSecNomineeGrdCountry">Country</label>
                                                </td>
                                                <td>
                                                    <asp:DropDownList Style="heigth: 20px" ID="ddlSecNomineeGrdCountry" TabIndex="6" Width="150" runat="server" onchange="ddlSecNomineeGrdCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                                            </tr>
                                                  <tr>
                                                    <td style="width: 80px">
                                                        <label for="ddlSecNomineeGrdState" id="lblSecNomineeGrdState">State</label>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList Style="heigth: 20px" ID="ddlSecNomineeGrdState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                                                </tr>
                                                <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end--%>
                                </table>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <!-- Second Nominee end -->
            <!-- third Nominee-->
            <tr>
                <td>
                    <table id="tblnominee3">
                        <tr>
                            <td valign="top" rowspan="8" align="left">
                                <table id="pnlNGDetails3" border="0" cellspacing="1" cellpadding="1" width="100%" name="pnlNGDetails3">
                                    <tr>
                                        <td width="20%"></td>
                                        <td width="80%"></td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" class="auto-style4"><strong>Nominee 3</strong>
                                            <input style="width: 80px; height: 20px" id="btnThirdNomineeChange" class="inputButton"
                                                tabindex="30" onclick="cmdNomineeChange_onclick()" value="Change" type="button" name="btnThirdNomineeChange" runat="server">
                                            <input style="width: 80px; display: none; height: 20px" id="btnThirdNomineeDone" class="inputButton"
                                                tabindex="31" onclick="cmdNomineeDone_onclick()" value="Done" type="button" name="btnThirdNomineeDone"
                                                runat="server">&nbsp;
                                            <input style="width: 80px; display: none; height: 20px" id="btnThirdNomineeCancel" class="inputButton"
                                                tabindex="32" onclick="cmdNomineeCancel_onclick()" value="Cancel" type="button" name="btnThirdNomineeCancel"
                                                runat="server">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td></td>
                                        <td>
                                            <input id="chkCopyToNG3Address" tabindex="33" onclick="CopyLocalAddressToNominee3()" type="checkbox"
                                                name="chkCopyToNG3Address" runat="server"><font size="1">Same as Local Address</font>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeName" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="45" Height="20px" Columns="45"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>Address/Bldg</td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress1" TabIndex="2" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>Street/Area</td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress2" TabIndex="3" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="locality">Locality </label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress3" TabIndex="4" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="city">City</label></td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress4" TabIndex="5" runat="server" Width="250px" CssClass="inputText"
                                                MaxLength="36" Height="20px" Columns="35" onchange="return txtThirdNomineeAddress4_onChange();"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>PIN</td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineePin" TabIndex="6" runat="server" Width="72px" CssClass="InputText"
                                                MaxLength="6" Height="20px" Columns="6"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                    </tr>
                                     <tr class="pmlaSupport">
                                                <td style="width: 80px">
                                                    <label for="ddlThirdfNomineeCountry">Country</label>
                                                </td>
                                                <td>
                                                    <asp:DropDownList Style="heigth: 20px" ID="ddlThirdfNomineeCountry" TabIndex="6" Width="150" runat="server" onchange="ddlThirdfNomineeCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                                            </tr>
                                                  <tr class="pmlaSupport">
                                                    <td style="width: 80px">
                                                        <label for="ddlThirdfNomineeState">State</label>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList Style="heigth: 20px" ID="ddlThirdfNomineeState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                                                </tr>
                                  
                                    <tr>
                                        <td>
                                            <label class="MobileNo">Mobile No</label>
                                        </td>
                                        <td>
                                             &nbsp;<asp:Textbox id="txtThirdfNomineeISDCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
									value="91" name="txtISDCode" runat="server"></asp:Textbox>&nbsp;
                                            <input class="btnThirdfNomineeISDCode" id="Button3" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btnThirdfNomineeISDCode_onclick()"
									tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">
                                            <asp:TextBox ID="txtThirdNomineeMobileNo" TabIndex="7" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="13" Height="20px" Columns="35"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="PhoneNo">Phone No</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineePhoneNo" TabIndex="8" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="24" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="Fax">Fax</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeFax" TabIndex="9" runat="server" Width="175px" CssClass="InputText"
                                                MaxLength="24" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="EmailId">Email Id</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeEmailId" TabIndex="10" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="50" Height="20px" Columns="35"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="AadharNo">Aadhar Id</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAadhar" TabIndex="11" runat="server" Width="106" CssClass="InputText"
                                                MaxLength="12" Height="20px" Columns="35"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetTokenThirdNominee" class="inputButton"
                                                runat="server" tabindex="34" value="Get Token" type="button" name="btnGetTokenThirdNominee">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lblThirdNomineeVaultRefNumber" class="AadharNo">
                                                Aadhar Vault Reference 
														Number</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeVaultRefNumber" Enabled="true" MaxLength="75" TabIndex="11" runat="server"
                                                Width="106" CssClass="InputText" Height="20px" Columns="35"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetAadharThirdNominee" class="inputButton"
                                                runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharThirdNominee">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="auto-style4">Virtual ID (VID)</td>
                                        <td class="auto-style4">
                                            <input id="txtVIDThirednominee" maxlength="16" class="InputText" runat="server">
                                        </td>
                                    </tr>
                                    <%-- IBL PAN--%>
                                    <tr id ="trchkThirdNominee" style="display:none">
                                       <td></td>
                                       <td>
                                            <input id="chkThirdNominee" tabindex="33" onclick="Copythirdnominee()" 
                                            type="checkbox" name="chkThirdNominee" runat="server"><font size="1">Same as Nominee 3 Name</font>
                                        </td>
                                    </tr>
                                    <tr id ="trtxtThirdNominee" style="display:none">
                                                    <td>Nominee 3 Name on Pan Card</td>
                                                    <td><asp:TextBox ID="txtThirdNominee" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="45" Height="20px"></asp:TextBox></td>
                                    </tr>
                                    <tr id ="trtxtthirdnomineeDOB" style="display:none">
                                                    <td>Nominee 3 DOB</td>
                                                    <td><input style="width: 80px; height: 20px" id="txtThirdNomineePanDOB" class="inputText" tabindex="23"
                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtThirdNomineePanDOB" runat="server"></td>
                                                </tr>
                                    <%--IBL PAN--%>
                                    <tr>
                                        <td style="width: 80px">PAN No.<br>
                                            <span style="color: red" id="spnThrdNomineePanKraStatus"></span>
                                        </td>
                                        <td>
                                            <input id="chkThirdNomineePanNo" tabindex="12" onclick="return OnThrdNomineePanCheck_Click();"
                                                type="checkbox" name="chkThirdNomineePanNo" runat="server">
                                            <asp:TextBox onblur="GetKRAStatus('txtThirdNomineePan','spnThrdNomineePanKraStatus');" ID="txtThirdNomineePan"
                                                TabIndex="13" runat="server" Width="80px" CssClass="InputText" MaxLength="10" Height="20px"
                                                onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
                                            <input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANThrdNominee" class="inputButton"
                                                tabindex="13" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANThrdNominee">
                                        </td>
                                    </tr>
                                    <tr><td> Driving License Number</td>
                                                    <td> <asp:TextBox ID="txtThirdNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                                 <tr><td>Passport Number</td>
                                                    <td> <asp:TextBox ID="txtThirdNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                    <tr>
                                        <td style="width: 123px; height: 22px" width="123" align="left">Bank Acct No</td>
                                        <td style="height: 22px" align="left">
                                            <asp:TextBox ID="txtThirdNomineeBankAcctNo" TabIndex="13" runat="server" Width="106" CssClass="InputText"
                                                MaxLength="17" Height="20px"></asp:TextBox><span id="spnThirdNomineeBankAcctNo" style="display: none"><font color="red">
															* </font></span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 123px; height: 22px" width="123" align="left">Bank Name</td>
                                        <td style="height: 22px" colspan="3" align="left">
                                            <asp:TextBox ID="txtThirdNomineeBankAcctName" TabIndex="14" runat="server" Width="250px" CssClass="InputText"
                                                MaxLength="11" Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdDivIFSCSearchThirdNominee" class="InputButton"
                                                    tabindex="3" onclick="cmdDivIFSCSearchThirdNominee_onClick();" value="..." type="button" name="cmdDivIFSCSearchThirdNominee" runat="server">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="BankCode">IFSC Code</label></td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeBankCode" TabIndex="15" runat="server" Width="125px" CssClass="InputText"
                                                onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr class="pmlaSupport">
                                        <td style="width: 166px; height: 22px" width="166">Account Type</td>
                                        <td style="height: 22px">
                                            <select style="width: 121px" id="ddlThirdNomineeBankAcctType" tabindex="16" name="ddlThirdNomineeBankAcctType"
                                                runat="server">
                                            </select>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="ClientId">Client Id</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeClientId" TabIndex="17" runat="server" Width="125px" CssClass="InputText"
                                                MaxLength="16" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="NomineeSharePercentage">Nominee Share Percentage </label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeSharePercentage" TabIndex="18" runat="server" Width="72px" CssClass="InputText"
                                                MaxLength="6" Height="20px" Columns="35" onchange="DisableSharePercentEqualityFlag_onChange();"></asp:TextBox></td>
                                    </tr>
                                    <%-- <tr>
										<td width="50%" colSpan="2" class="auto-style3"><input id="chkSharePercentageEqualityFlag" tabIndex="50"  type="checkbox" name="chkSharePercentageEqualityFlag"
												runat="server" >Share Percentage Equality Flag</td>
										
									</tr>   --%>
                                    <tr>
                                        <td width="50%" colspan="2" class="auto-style3">
                                            <input id="chkFirstThirdGuardianSameFlag" tabindex="19" type="checkbox" name="chkFirstThirdGuardianSameFlag"
                                                onclick="FirstThirdGaurdianSame()" runat="server">First Third Guardian Flag 
													same</td>
                                    </tr>
                                </table>
                            </td>
                            <td valign="top" align="right">
                                <!--style="DISPLAY: none" -->
                                <table id="pnlNomineeDetails3" border="0" cellspacing="1" cellpadding="1" width="100%">
                                    <tr>
                                        <td style="width: 132px">Relationship</td>
                                        <td>
                                            <asp:DropDownList ID="ddlThirdNomineeRelationshipCode" TabIndex="20" runat="server" Width="100px" Height="12px" DataSource="<%# thirdoDVRelations %>" DataValueField="Relationship_code" DataTextField="description" onchange="return ddlThirdNomineeRelationshipCode_onChange();">
                                            </asp:DropDownList><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                                    <td><label id="lblThirdNomineeIncapacitationFlag">Nominee Mark for Incapacitation</label></td>
                                                    <td>
                                                        <input id="ChkThirdNomineeIncapacitationFlag" tabindex="12"
                                                            type="checkbox" name="ChkThirdNomineeIncapacitationFlag" runat="server"></td>
                                                </tr>
                                    <tr>
                                        <td style="width: 132px">Minor (Nominee) 3</td>
                                        <td>
                                            <input id="chkThirdNomineeIsMinor" tabindex="21" type="checkbox" onclick="chkThirdNomineeIsMinor_onclick(this.checked)"
                                                name="chkThirdNomineeIsMinor" runat="server"></td>
                                    </tr>
                                    <tr>
                                        <td style="width: 132px">Minor Nominee's&nbsp;DOB</td>
                                        <td>
                                            <input style="width: 77px; height: 20px" id="txtThirdNomineeDob" class="inputText" tabindex="22"
                                                value="dd/mm/yyyy" maxlength="10" size="7" name="txtThirdNomineeDob" runat="server"></td>
                                    </tr>
                                </table>
                                <!--style="DISPLAY: none" -->
                                <table id="pnlApplicantDetails3" style="display: none" border="0" cellspacing="1" cellpadding="1"
                                    width="100%">
                                    <%--<tr>
										<td style="WIDTH: 145px">Minor Holder's Nominee Details
										</td>
										<td><input id="chkThirdNomineeIsMinorHldrNominee" tabIndex="41" onclick="chkThirdNomineeIsMinorHldrNominee_onclick(this.checked)"
												type="checkbox" name="chkThirdNomineeIsMinorHldrNominee" runat="server">
										</td>
									</tr>--%>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td valign="top" align="left">
                                <!--style="DISPLAY: none"-->
                                <table id="pnlMinorNomineeGuardianDetails3" style="display: none" width="100%">
                                    <tr>
                                        <td colspan="2" align="left"><strong>Minor Nominee's Guardian Details</strong></td>
                                    </tr>
                                    <tr>
                                        <td align="left" height="20">Address Same as
                                        </td>
                                        <td>
                                            <select language="javascript" id="cmbAddressesSameAs3" style="width: 224px" onchange="return cmbAddressesSameAs3_onchange()"
                                                name="cmbAddressesSameAs3" runat="server">
                                                <option value="0" selected>Select Address</option>
                                                <option value="1">Same As Local Address</option>
                                                <option value="2">Same As Correspondance Address</option>
                                                <option value="3">Same As Nominee1 Address</option>
                                                <option value="4">Same As Nominee2 Address</option>
                                            </select>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">Guardian Name</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianName" TabIndex="23" runat="server" Width="250px"
                                                CssClass="InputText" Height="20px" Columns="45"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Address/Bldg</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianAddr1" TabIndex="24" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="36" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Street/Area</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianAddr2" TabIndex="25" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            <label class="locality">Locality </label>
                                        </td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianAddr3" TabIndex="26" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            <label class="city">City</label></td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianAddr4" TabIndex="27" runat="server" Width="250px"
                                                CssClass="inputText" MaxLength="36" Height="20px" Columns="35" onchange="return txtThirdMinorNomineeGuardianAddr4_onChange();"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">PIN</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianPin" TabIndex="28" runat="server" Width="72px" CssClass="InputText"
                                                MaxLength="6" Height="20px" Columns="6"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Mobile No</td>
                                        <td align="left">
                                              &nbsp;<asp:Textbox id="txtThirdMinorNomineeGuardianIsdCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
									value="91" name="txtThirdMinorNomineeGuardianIsdCode" runat="server"></asp:Textbox>&nbsp;
                                            <input class="InputButton" id="btntxtThirdMinorNomineeGuardianIsdCode" style="WIDTH: 20px; HEIGHT: 20px" 
                                                    onclick="btntxtThirdMinorNomineeGuardianIsdCode_onclick()"
									tabindex="9" type="button" value="..." name="btntxtThirdMinorNomineeGuardianIsdCode" runat="server">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianMobile" TabIndex="29" runat="server" Width="175px"
                                                CssClass="InputText" MaxLength="13" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Phone No</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianPhone" TabIndex="30" runat="server" Width="175px"
                                                CssClass="InputText" MaxLength="24" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">FAX</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianFax" TabIndex="31" runat="server" Width="175px"
                                                CssClass="InputText" MaxLength="24" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Email Id</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianEmail" TabIndex="32" runat="server" Width="250px"
                                                CssClass="InputText" MaxLength="50" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Aadhar Id</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianAadhar" TabIndex="33" runat="server" Width="106"
                                                CssClass="InputText" MaxLength="12" Height="20px" Columns="6"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetTokenThirdMinorNomineeGuar" class="inputButton"
                                                runat="server" tabindex="34" value="Get Token" type="button" name="btnGetTokenThirdMinorNomineeGuar">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td id="tdThrdNomGuardVault" align="left">Aadhar Vault Reference Number</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianVaultRefNo" Enabled="true" MaxLength="75" TabIndex="35"
                                                runat="server" Width="106" CssClass="InputText" Height="20px" Columns="6"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="btnGetAadharThirdMinorNomineeGuar" class="inputButton"
                                                runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharThirdMinorNomineeGuar">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">Virtual ID (VID)</td>
                                        <td align="left">
                                            <input id="txtThirdMinorNomineeGuardianVID" enabled="true" maxlength="16" runat="server"
                                                width="106" class="InputText" height="20px" columns="6">
                                        </td>
                                    </tr>
                                     <%-- IBL PAN--%>
                                                <tr id ="trchkthirdnomineegrd" style="display:none">
                                                    <td></td>
                                                    <td>
                                                        <input id="chkthirdnomineegrd" tabindex="33" onclick="Copythirdnomineegrd()" 
                                                        type="checkbox" name="chkthirdnomineegrd" runat="server"><font size="1">Same as Guardian Name</font>
                                                    </td>
                                                </tr>
                                                <tr id ="trtxtthirdnomineegrd" style="display:none">
                                                    <td>Guardian Name on Pan Card</td>
                                                    <td><asp:TextBox ID="txtthirdNamenomineegrd" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                                            MaxLength="45" Height="20px"></asp:TextBox></td>
                                                </tr>
                                                <tr id ="trtxtthirdnomineeDOBgrd" style="display:none">
                                                    <td>Guardian DOB</td>
                                                    <td><input style="width: 80px; height: 20px" id="txtthirdDOBnomineegrd" class="inputText" tabindex="23"
                                                            value="dd/mm/yyyy" maxlength="10" size="7" name="txtthirdDOBnomineegrd" runat="server"></td>
                                                </tr>
                                                <%--IBL PAN--%>
                                    <tr>
                                        <td style="width: 80px">PAN No.<br>
                                            <span style="color: red" id="spnThrdNomineeGrdPanKraStatus"></span>
                                        </td>
                                        <td>
                                            <input id="ChkThrdNomineeGrdPan" tabindex="12" onclick="return OnThrdNomineegrdPanCheck_Click();"
                                                type="checkbox" name="ChkThrdNomineeGrdPan" runat="server">
                                            <asp:TextBox onblur="GetKRAStatus('txtThirdMinorNomineeGuardianPan','spnThrdNomineeGrdPanKraStatus');"
                                                ID="txtThirdMinorNomineeGuardianPan" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)" Enabled="False"></asp:TextBox>&nbsp;
													<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANThrdNomineegrd"
                                                        class="inputButton" tabindex="13" onclick="cmdVerifyPAN_onclick(this)" value="Verify"
                                                        type="button" name="cmdVerifyPANThrdNomineegrd">
                                        </td>
                                    </tr>
                                     <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94--%>
                                                 <tr>
                                                <td style="width: 80px">
                                                    <label for="drpThrdNomineeGrdCountry"  id="lblThrdNomineeGrdCountry">Country</label>
                                                </td>
                                                <td>
                                                    <asp:DropDownList Style="heigth: 20px" ID="ddlThrdNomineeGrdCountry" TabIndex="6" Width="150" runat="server" onchange="ddlThrdNomineeGrdCountry_onchange()"></asp:DropDownList><font color="red">*</font></td>
                                            </tr>
                                                  <tr>
                                                    <td style="width: 80px">
                                                        <label for="drpThrdNomineeGrdState" id="lblThrdNomineeGrdState">State</label>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList Style="heigth: 20px" ID="ddlThrdNomineeGrdState" TabIndex="6" Width="150" runat="server"></asp:DropDownList></td>
                                                </tr>
                                                <%--Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end--%>
                                </table>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <!-- third Nominee end -->
        </table>
                </td></tr>
              <tr>
            <td colspan="2">
            <table id="tabAddnNominee" style="display:none; BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
			cellspacing="0" cellpadding="0" width="95%" border="0" runat="server">
                <tr>
                    <td>
                        <iframe id="frmAddnNomineeDetls" width="100%" height="1300px"></iframe>
                    </td>
                </tr>
                </table>
            </td>
        </tr>
            </table>
        <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
            id="tabContent" border="0" cellspacing="0" cellpadding="0" width="95%">
            <tr>
                <td width="15%"></td>
                <td width="40%"></td>
                <td width="20%"></td>
                <td width="20%"></td>
            </tr>
            <tr>
                <td style="width: 123px; height: 22px" width="123" align="left">Bank Acct No</td>
                <td style="height: 22px" align="left">
                    <asp:TextBox ID="txtBnkAccntNo" TabIndex="1" runat="server" Width="128px" CssClass="InputText"
                        MaxLength="17" Height="20px"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                <td style="width: 166px; height: 22px" width="166">Account Type</td>
                <td style="height: 22px">
                    <select style="width: 121px" id="lstBnkAccntType" tabindex="8" onchange="return validate_FinancialTab_BankDetails();"
                        name="lstBnkAccntType" runat="server">
                    </select>&nbsp;<font color="red">*</font></td>
            </tr>
            <tr id="trIFSC">
                <td style="width: 123px; height: 22px" width="123" align="left">IFSC</td>
                <td style="height: 22px" colspan="3" align="left">
                    <asp:TextBox ID="txtIFSC" TabIndex="2" runat="server" Width="120px" CssClass="InputText" MaxLength="11"
                        Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdDivIFSCSearch" class="InputButton" tabindex="3"
                            onclick="cmdDivIFSCSearch_onClick();" value="..." type="button" name="cmdDivIFSCSearch" runat="server">
                </td>
            </tr>
            <tr>
                <td style="width: 123px; height: 21px" width="123" align="left">Bank Name</td>
                <td style="height: 21px" align="left">
                    <asp:TextBox onblur="return validate_FinancialTab_BankDetails();" ID="txtBnkName" TabIndex="3"
                        runat="server" Width="250px" CssClass="InputText" MaxLength="35" Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdDivBankSearch" class="InputButton" tabindex="4"
                            onclick="cmdDivBankSearch_onClick();" value="..." type="button" name="cmdDivBankSearch" runat="server"></td>
                <td style="width: 166px; height: 21px" width="166">MICR No</td>
                <td style="height: 21px">
                    <asp:TextBox ID="txtBnkMICR" TabIndex="9" runat="server" Width="106" CssClass="InputText" MaxLength="9"
                        Height="20px"></asp:TextBox></td>
            </tr>
            <%--IBL PAN--%>
             <tr id ="trchkFirstHolder" style="display:none">
                <td style="width: 123px" height="24" width="123" align="left"></td>
                <td height="24" align="left"></td>
                <td style="width: 166px" height="24" width="166"></td>
                <td>
                    <input id="chkFirstHolderName" tabindex="33" onclick="CopyFirstHldrName()" 
                     type="checkbox" name="chkFirstHolderName" runat="server"><font size="1">Same as First Holder Name</font>
                </td>
            </tr>
            <tr id ="trtxtFirstHolder" style="display:none">
                <td style="width: 123px" height="24" width="123" align="left"></td>
                <td height="24" align="left"></td>
                <td style="width: 166px" height="24" width="166">First Holder Name on Pan Card</td>
                <td>
                    <asp:TextBox ID="txtFstHolderName" TabIndex="4" runat="server" Width="200px" 
                    CssClass="InputText" MaxLength="45" Height="20px" Columns="135"></asp:TextBox>
                </td>
            </tr>
            <%--IBL PAN--%>
            <tr>
                <td style="width: 123px" height="24" width="123" align="left">
                    <p>Address:Branch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                </td>
                <td height="24" align="left">
                    <asp:TextBox ID="txtBnkAddress" TabIndex="4" runat="server" Width="250px" CssClass="InputText"
                        MaxLength="36" Height="20px"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                <td style="width: 166px" id="tdPanMain" height="24" width="166">PAN No.<br>
                    <span style="color: red" id="spnFirstHldrPanKraStatus"></span>
                </td>
                <td id="tdPanMain1">
                    <input id="chkFirstHolderPanNo" disabled tabindex="1" onclick="OnFirstHolderPanCheck_Click('txtITPANo', 'chkFirstHolderPanNo')"
                        checked type="checkbox" name="chkFirstHolderPanNo" runat="server">&nbsp;
							<asp:TextBox onblur="GetKRAStatus('txtITPANo','spnFirstHldrPanKraStatus');" ID="txtITPANo" TabIndex="10"
                                runat="server" Width="106" CssClass="InputText" MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)"></asp:TextBox><font color="red">*<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANFst" class="inputButton"
                                    tabindex="10" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANFst"></font></td>
            </tr>

            <%--//byp--%>
             <tr>
                <td style="width: 123px" height="24" width="123" align="left">Bldg&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td height="24" align="left">
                    <asp:TextBox ID="txtBnkAddress2" TabIndex="5" runat="server" Width="250px" CssClass="InputText"
                        MaxLength="36" Height="20px"></asp:TextBox></td>
                <td style="width: 166px" height="24" width="166">PAN Flag</td>
                <td><asp:DropDownList Style="heigth: 20px" ID="ddlpanflag" TabIndex="7" Width="150" runat="server" onchange="return ddlpanflag_onChange();" >
                   </asp:DropDownList> <font color="red">*</font></td>

            </tr>
             <%--//byp--%>


            <tr>
               <td style="width: 123px; height: 24px" width="123" align="left">Street/Area&nbsp; 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td style="height: 24px" align="left">
                    <asp:TextBox ID="txtBnkAddress3" TabIndex="6" runat="server" Width="250px" CssClass="InputText"
                        MaxLength="36" Height="20px"></asp:TextBox></td>
                <td style="width: 166px" height="24" width="166">Tax Deduct Status</td>
                <td>
                    <asp:TextBox ID="txtDeductStatus" TabIndex="11" runat="server" Width="106" CssClass="InputText"
                        MaxLength="20" Height="20px"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="width: 123px; height: 21px" width="123" align="left">
                    <label class="city">City</label>
                    &nbsp;</td>
                <td style="height: 21px">
                    <asp:TextBox ID="txtBnkAddress4" TabIndex="6" runat="server" Width="250px" CssClass="InputText"
                        MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none; heigth: 20px" ID="ddlBnkAddress4" TabIndex="6" Width="150"
                            runat="server">
                        </asp:DropDownList>&nbsp;<font color="red">*</font></td>

<%-- test--%>
                <%--<td style="width: 166px; height: 24px" width="166" align="left">RBI/IRDA&nbsp;Ref 
							No.<br>
                    (for NRI/QIB Acct)</td>
                <td style="height: 24px" align="left">
                    <asp:TextBox ID="txtRBIRefNo" TabIndex="12" runat="server" Width="106" CssClass="InputText" MaxLength="59"
                        Height="20px"></asp:TextBox></td>--%>

               <%-- <td style="width: 123px; height: 21px" width="123" align="left">
                    <label class="city">SEBI&nbsp;Registration No.&nbsp;</label>
                    &nbsp;</td>
                <td style="height: 21px">
                    <asp:TextBox ID="TextBox1" TabIndex="22" runat="server" CssClass="InputText" Width="106"
                                        MaxLength="24" Height="20px"></asp:TextBox></td>--%>


                <td align="left">SEBI&nbsp;Registration No.&nbsp;</td>
                                <td align="left">
                                    <asp:TextBox ID="txtSebiRegNo" TabIndex="22" runat="server" CssClass="InputText" Width="106"
                                        MaxLength="24" Height="20px"></asp:TextBox></td>

            </tr>
            <tr>
            <td style="width: 123px; height: 19px" width="123" align="left">Pin</td>
                <td style="height: 19px">
                    <asp:TextBox ID="txtBnkPIN" TabIndex="7" runat="server" Width="72px" CssClass="InputText" MaxLength="6"
                        Height="20px"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                <td style="width: 166px; height: 21px" width="166" align="left">
                    <asp:Label ID="lblFormationDate" runat="server" Text="RBI/IRDA Approval Date"></asp:Label></td>
                <td style="height: 21px" align="left">
                    <input style="width: 103px; height: 20px" id="txtRBIApprovalDate" class="inputText" tabindex="12"
                        value="dd/mm/yyyy" maxlength="10" size="11" name="txtRBIApprovalDate" runat="server"></td>
            </tr>

                </tr>
            <tr>
                 <td style="width: 123px; height: 19px" width="123" align="left"></td>
                 <td style="height: 19px"></td>
                 <%-- mayur--%>
                 <td style="width: 166px; height: 24px" width="166" align="left">RBI/IRDA&nbsp;Ref No.<br>(for NRI/QIB Acct)</td>
                 <td style="height: 24px" align="left">
                 <asp:TextBox ID="txtRBIRefNo" TabIndex="12" runat="server" Width="106" CssClass="InputText" MaxLength="59" Height="20px"></asp:TextBox></td>
                 <%-- mayur end --%>
               <%-- <td style="width: 166px; height: 21px" width="166" align="left">
                    <asp:Label ID="lblFormationDate" runat="server" Text="RBI/IRDA Approval Date"></asp:Label></td>
                <td style="height: 21px" align="left">
                    <input style="width: 103px; height: 20px" id="txtRBIApprovalDate" class="inputText" tabindex="12"
                        value="dd/mm/yyyy" maxlength="10" size="11" name="txtRBIApprovalDate" runat="server"></td>--%>
            </tr>
            <%-- test--%>
   
            <tr>
                <td style="width: 123px; height: 12px" width="123" align="left">1st Holder GSTIN No</td>
                <td style="height: 12px">
                    <input class="InputText" id="txt1stHldGSTIN" runat="server"></td>
                <td style="width: 166px; height: 19px" width="166" align="left"></td>
                <td style="height: 19px" align="left">
                    <input style="width: 69px; height: 19px" id="hdnBnkBranchCode" size="6" type="hidden" name="hdnBnkBranchCode"
                        runat="server"></td>
            </tr>
            <tr>
                <td style="width: 123px; height: 12px" width="123" align="left"></td>
                <td style="height: 12px">
                    </td>
                <td style="width: 166px; height: 12px" width="200" align="left"></td>
                <td style="height: 12px" align="left"></td>
            </tr>
            <tr>
                <td style="width: 123px; height: 21px" width="123" align="right"></td>
                <td style="height: 21px"></td>
                <td style="width: 166px; height: 21px" width="166" align="left"></td>
                <td style="height: 21px" align="left"></td>
            </tr>
            <tr>
                <td style="width: 123px; height: 12px" width="123" align="right"></td>
                <td style="height: 12px"></td>
                <td style="width: 166px; height: 12px" width="166" align="left">&nbsp;</td>
                <td style="height: 12px" align="left"></td>
            </tr>
        </table>
        <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
            id="tabContent" border="2" cellspacing="0" cellpadding="0" width="95%">
            <tr id="trAuthFlag">
                <td valign="top" colspan="3">Autorization Flag
                    <input id="chkFirstHolderAuthFlag" tabindex="33" onclick="chkFirstHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkFirstHolderAuthFlag" runat="server">
                    First Holder
                    <input id="chkSecondHolderAuthFlag" tabindex="33" onclick="chkSecondHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkSecondHolderAuthFlag" runat="server">Second Holder
                    <input id="chkThirdHolderAuthFlag" tabindex="33" onclick="chkThirdHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkThirdHolderAuthFlag" runat="server">Third Holder
                    <input id="chkFourthHolderAuthFlag" tabindex="33" onclick="chkFourthHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkFourthHolderAuthFlag" runat="server">
                    <label for="chkFourthHolderAuthFlag" id="lblchkFourthHolderAuthFlag">Fourth Holder</label>
                    <input id="chkFifthHolderAuthFlag" tabindex="33" onclick="chkFifthHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkFifthHolderAuthFlag" runat="server">
                     <label for="chkFifthHolderAuthFlag" id="lblchkFifthHolderAuthFlag">Fifth Holder</label>
                    <input id="chkSixthHolderAuthFlag" tabindex="33" onclick="chkSixthHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkSixthHolderAuthFlag" runat="server">
                    <label for="chkSixthHolderAuthFlag" id="lblchkSixthHolderAuthFlag">Sixth Holder</label>
                    <input id="chkSeventhHolderAuthFlag" tabindex="33" onclick="chkSeventhHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkSeventhHolderAuthFlag" runat="server">
                    <label for="chkSeventhHolderAuthFlag" id="lblchkSeventhHolderAuthFlag">Seventh Holder</label>
                    <input id="chkEigthHolderAuthFlag" tabindex="33" onclick="chkEigthHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkEigthHolderAuthFlag" runat="server">
                    <label for="chkEigthHolderAuthFlag" id="lblchkEigthHolderAuthFlag">Eigth Holder</label>
                    <input id="chkNinthHolderAuthFlag" tabindex="33" onclick="chkNinthHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkNinthHolderAuthFlag" runat="server">
                    <label for="chkNinthHolderAuthFlag" id="lblchkNinthHolderAuthFlag">Ninth Holder</label>
                    <input id="chkTenthHolderAuthFlag" tabindex="33" onclick="chkTenthHolderAuthFlag_Onclick();"
                        type="checkbox" name="chkTenthHolderAuthFlag" runat="server">
                    <label for="chkTenthHolderAuthFlag" id="lblchkTenthHolderAuthFlag">Tenth Holder</label>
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
                <td valign="top">&nbsp;
                    <input id="cmdAddSignatory" class="inputButton" onclick="cmdAddSignatory_onClick('', '')"
                        value="+" type="button" name="cmdAddSignatory" runat="server">&nbsp;<input id="hdnRefNo" type="hidden" name="hdnRefNo" runat="server">
                    <input style="width: 24px; height: 19px" id="hdnSigRefNo" size="1" type="hidden" name="hdnSigRefNo"
                        runat="server">
                </td>
                <td>&nbsp;
                    <img style="width: 258px; display: none; height: 17px" id="imgClientSign" border="1"
                        alt="Scan Signature" width="258" height="17" runat="server"></td>
                <td></td>
            </tr>
            <tr>
                <td style="width: 252px" width="252"><strong>Client Signature</strong></td>
                <td><strong>POA Signature</strong></td>
                <td></td>
            </tr>
            <tr>
                <!--
										<td style="WIDTH: 252px; HEIGHT: 128px" vAlign="top" width="252"><TEXTAREA class="inputTextarea" id="Textarea1" name="Textarea1" rows="7" cols="27"></TEXTAREA>&nbsp;
											<input class="inputButton" id="cmdScan1" style="WIDTH: 50px; HEIGHT: 20px" type="button" value="Scan" name="Button3" height="20" width="50"></td>
										<td style="HEIGHT: 128px" vAlign="top"><TEXTAREA class="inputTextArea" id="Textarea2" name="Textarea1" rows="7" cols="27"></TEXTAREA>
											<input class="inputButton" id="cmsScan2" style="WIDTH: 50px; HEIGHT: 20px" type="button" value="Scan" name="Button3"></td>
						-->
                <td style="dispaly: NONE" valign="top">&nbsp;<iframe style="width: 88.21%; height: 252px" id="frmClientSignature" onload="disableContextMenu();" width="100%"></iframe>
                </td>
                <td valign="top">
                    <!--<IMG id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server">&nbsp;-->
                    <iframe style="width: 350px; height: 250px" id="frmPOASignature" onload="disableContextMenu();" width="100%"></iframe>
                </td>
                <td style="height: 128px" valign="top"></td>
            </tr>
            <tr>
                <td style="width: 252px; height: 32px" width="252">
                    <input id="btnScanClientImage" class="inputbutton" onclick="Signature_onclick('CLIENT');"
                        value="Scan" type="button" name="btnScanClientImage">
                    <input id="btnAttachClientImage" class="inputbutton" onclick="SignatureFile_onclick('CLIENT');"
                        value="Attach" type="button" name="btnAttachClientImage">
                    <asp:Label ID="lblSigFilePath" runat="server" Font-Bold="True" Font-Size="XX-Small" Width="416px"
                        ForeColor="Black"></asp:Label></td>
                <td style="height: 32px" valign="top">
                    <input style="display: none" id="btnScanPOAImage" class="inputbutton" onclick="Signature_onclick('POA');"
                        value="Scan" type="button" name="btnScanPOAImage">
                    <input style="display: none" id="btnAttachPOAImage" class="inputbutton" onclick="SignatureFile_onclick('POA');"
                        value="Attach" type="button" name="btnAttachPOAImage">
                    <input id="chkPOAFlag" tabindex="7" type="checkbox" name="chkPOAFlag" runat="server">&nbsp;POA&nbsp;To 
							Operate Account&nbsp;
                </td>
            </tr>
            <tr>
                <td style="width: 252px" valign="top" width="252"></td>
                <td valign="top"></td>
                <td valign="top"></td>
            </tr>
        </table>
        <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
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
            <tr>
                <td>
                    <br>
                </td>
            </tr>
            <%--added by kajal for coparcener--%>
            <tr id="trCoparcenerHeader" style="display: none">
                <td valign="top" colspan="3">
                    <table id="tblCoparcener" border="0" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                        runat="server">
                        <tr>
                            <th>Name Of Coparcener/<br>
                                Member</th>
                            <th>Gender</th>
                            <th>DOB</th>
                            <th>Relation with Karta</th>
                            <th>Whether Coparcener/<br>
                                member</th>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr id="trCoparcenercontrols" style="display: none">
                <td valign="top">&nbsp;
                    <input id="cmdAddCoparcener" class="inputButton" onclick="cmdAddCoparcener_onClick('', '')"
                        value="+" type="button" name="cmdAddCoparcener" runat="server">&nbsp;
                    <input style="width: 24px; height: 19px" id="hdnCorpRefNo" size="1" type="hidden" name="hdnCorpRefNo"
                        runat="server">
                </td>
            </tr>
            <%--end--%>
        </table>
        <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
            id="tabContent" border="0" cellspacing="0" cellpadding="0" width="95%">
            <tr valign="top">
                <td style="width: 138px">Bill Scheme</td>
                <td>
                    <asp:TextBox ID="txtBillScheme" TabIndex="1" runat="server" Width="51px" CssClass="InputText"
                        MaxLength="2" Height="20px"></asp:TextBox>&nbsp;<input style="width: 107px; height: 20px" id="txtBillSchemeDesc" class="InputText" tabindex="2"
                            readonly maxlength="0" size="12" name="txtBillSchemeDesc" runat="server">&nbsp;<input style="width: 20px; height: 20px" id="cmdBillScheme" class="InputButton" tabindex="3"
                                onclick="cmdBillScheme_onclick();" value="..." type="button" name="cmdBillScheme" runat="server"></td>
                <td style="width: 156px">Statement Frequency
                </td>
                <td>
                    <select style="width: 143px" id="lstStatementFrequency" tabindex="4" name="lstStatementFrequency"
                        runat="server">
                        <option selected></option>
                    </select></td>
            </tr>
            <tr>
                <td style="width: 138px">Franchise Code</td>
                <td>
                    <input style="width: 99px; height: 20px" id="txtFranchiseCode" class="InputText" tabindex="1"
                        maxlength="5" size="11" name="txtFranchiseCode" runat="server">&nbsp;<input style="width: 20px; height: 20px" id="cmdSearchFranchise" class="InputButton" tabindex="8"
                            onclick="cmdSearchFranchise_onclick();" value="..." type="button" name="cmdSearchFranchise" runat="server"></td>
                <td style="width: 156px"></td>
                <td>
                    <asp:TextBox ID="txtRelId" TabIndex="5" runat="server" Width="134px" CssClass="InputText" Height="20px"
                        Columns="14" Visible="False"></asp:TextBox><input style="width: 20px; display: none; height: 20px" id="cmdCRNSearch" class="InputButton"
                            tabindex="6" onclick="cmdSubbrokerSearchBtn_onClick();" value="..." type="button" name="cmdSubbrokerSearchBtn" runat="server"></td>
            </tr>
            <tr>
                <td style="width: 138px"><strong>Charges Bank Details</strong></td>
                <td colspan="2">
                    <input id="chkCopyDivBank" tabindex="7" onclick="chkCopyDivBankOnclick()" type="checkbox"
                        name="chkCopyDivBank" runat="server">
                    &nbsp;&nbsp; Same as Div Bank Details</td>
                <td></td>
            </tr>
            <tr>
                <td style="width: 138px; height: 19px">Bank Acct No</td>
                <td style="height: 19px">
                    <asp:TextBox ID="txtCBankAcctNumber" TabIndex="8" runat="server" Width="120px" CssClass="InputText"
                        MaxLength="16" Height="20px"></asp:TextBox></td>
                <td style="width: 156px; height: 19px">Account Type</td>
                <td style="height: 19px">
                    <select style="width: 145px" id="lstCBankAccntType" tabindex="13" onchange="return validate_OtherDetailTab_BankDetails();"
                        name="lstCBankAccntType" runat="server">
                        <option selected></option>
                    </select></td>
            </tr>
            <tr>
                <td style="width: 138px; height: 19px">Bank Name</td>
                <td style="height: 19px">
                    <asp:TextBox onblur="return validate_OtherDetailTab_BankDetails();" ID="txtCBankName" TabIndex="9"
                        runat="server" Width="160px" CssClass="InputText" Height="20px"></asp:TextBox>&nbsp;<input style="width: 20px; height: 20px" id="cmdPaymentBankBtn" class="InputButton" tabindex="10"
                            onclick="cmdPaymentBankBtn_onClick();" value="..." type="button" name="cmdPaymentBankBtn" runat="server"></td>
                <td style="width: 156px; height: 19px">MICR No</td>
                <td style="height: 19px">
                    <asp:TextBox ID="txtCMICR" TabIndex="14" runat="server" CssClass="InputText" Height="20px"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="width: 138px">Bank Code</td>
                <td>
                    <asp:TextBox ID="txtCBankCode" TabIndex="11" runat="server" Width="94px" CssClass="InputText"
                        MaxLength="6" Height="20px"></asp:TextBox>&nbsp;<input accesskey="G" style="width: 40px; height: 20px" id="cmdChargeBankClear" class="inputButton"
                            tabindex="12" onclick="cmdChargeBankClear_onclick()" value="Clear" type="button" name="cmdChargeBankClear" runat="server"></td>
                <td style="width: 156px">Branch Name</td>
                <td>
                    <input style="width: 153px; height: 20px" id="txtCBranchName" class="InputText" tabindex="15"
                        name="txtCBranchName" runat="server"></td>
            </tr>
            <tr id="trCBSDetails" runat="server">
                <td colspan="2"><b>CBS Customer Id</b><br>
                    1st Holder Customer Id &nbsp;<input id="txtCustIdFirstHolder" class="InputText" tabindex="13" maxlength="15" name="txtCustIdFirstHolder"
                        runat="server"><br>
                    2nd Holder Customer Id
                    <input id="txtCustIdSecondHolder" class="InputText" tabindex="13" readonly maxlength="15"
                        name="txtCustIdSecondHolder" runat="server"><br>
                    3rd Holder Customer Id &nbsp;<input id="txtCustIdThirdHolder" class="InputText" tabindex="13" readonly maxlength="15"
                        name="txtCustIdThirdHolder" runat="server"><br>
                </td>
                <td colspan="5" id="tdKYCRefNo" style="display: none"><b>KYC Ref No </b>
                    <br>
                    1st Holder KYC Ref No &nbsp;<input id="txtKYCRefNo1" class="InputText" tabindex="13" maxlength="16" name="txtKYCRefNo1"
                        runat="server"><br>
                    2nd Holder KYC Ref No
                    <input id="txtKYCRefNo2" class="InputText" tabindex="13" maxlength="16" name="txtKYCRefNo2"
                        runat="server"><br>
                    3rd Holder KYC Ref No &nbsp;<input id="txtKYCRefNo3" class="InputText" tabindex="13" maxlength="16" name="txtKYCRefNo1"
                        runat="server"><br>
                </td>
            </tr>
            <tr>
                <td style="width: 138px"><strong>
                    <input style="width: 20px; height: 20px" id="cmdShowPaymentDetails" class="InputButton"
                        tabindex="14" onclick="cmdShowPayment_Click(this.value)" value="+" type="button">&nbsp;Payment&nbsp;Details</strong></td>
                <td></td>
                <td style="width: 156px"></td>
                <td></td>
            </tr>
            <tr id="paydet" name="paydet">
                <td style="width: 138px; height: 22px">Membership fees (Rs)</td>
                <td style="height: 22px">
                    <asp:TextBox ID="txtPDFees" TabIndex="15" runat="server" CssClass="InputText" MaxLength="12"
                        Height="20px"></asp:TextBox></td>
                <td style="width: 156px; height: 22px">Deposit Amount (Rs)</td>
                <td style="height: 22px">
                    <asp:TextBox ID="txtPDDepositAmt" TabIndex="20" runat="server" CssClass="InputText" MaxLength="12"
                        Height="20px"></asp:TextBox></td>
            </tr>
            <tr id="paydet" name="paydet">
                <td style="width: 138px; height: 20px">Receipt No</td>
                <td style="height: 20px">
                    <asp:TextBox ID="txtPDRecepient" TabIndex="16" runat="server" CssClass="InputText" MaxLength="10"
                        Height="20px"></asp:TextBox></td>
                <td style="width: 156px; height: 20px">Deposit Receipt No</td>
                <td style="height: 20px">
                    <asp:TextBox ID="txtPDDepoRecNo" TabIndex="21" runat="server" CssClass="InputText" MaxLength="15"
                        Height="20px"></asp:TextBox></td>
            </tr>
            <tr id="paydet" name="paydet">
                <td style="width: 138px">Payment Mode</td>
                <td>
                    <asp:DropDownList ID="lstPDPM" TabIndex="17" runat="server" Width="128px" CssClass="InputLabel">
                        <asp:ListItem Value="C">Cash</asp:ListItem>
                        <asp:ListItem Value="Q">Cheque</asp:ListItem>
                        <asp:ListItem Value="B" Selected="True">Both</asp:ListItem>
                    </asp:DropDownList></td>
                <td style="width: 156px">Cash Amount</td>
                <td>
                    <asp:TextBox ID="txtPDCash" TabIndex="22" runat="server" CssClass="InputText" MaxLength="12"
                        Height="20px"></asp:TextBox></td>
            </tr>
            <tr id="paydet" name="paydet">
                <td style="width: 138px">Cheque Amount</td>
                <td>
                    <asp:TextBox ID="txtPDChequeAmount" TabIndex="18" runat="server" CssClass="InputText" MaxLength="10"
                        Height="20px"></asp:TextBox></td>
                <td style="width: 156px">Cheque No</td>
                <td>
                    <asp:TextBox ID="txtPDChequeNumber" TabIndex="23" runat="server" CssClass="InputText" MaxLength="15"
                        Height="20px"></asp:TextBox></td>
            </tr>
            <tr id="paydet" name="paydet">
                <td style="width: 138px">Bank Name</td>
                <td>
                    <asp:TextBox ID="txtPDBankName" TabIndex="19" runat="server" Width="160px" CssClass="InputText"
                        MaxLength="50" Height="20px"></asp:TextBox></td>
                <%--<td colspan="2" class="auto-style11">
                        <input id="chkonetimedeclaration" tabindex="26" type="checkbox"  name="chkonetimedeclaration" runat="server"> &nbsp;One Time Declaration
                    </td--%>
						>
            </tr>
            <tr>
                <td colspan="2">
                    <asp:CheckBox ID="ChkSI" TabIndex="24" runat="server" Width="256px" CssClass="InputLabel" Height="15px"
                        Text="Standing Instruction indicator for credit"></asp:CheckBox><input style="width: 80px; height: 20px" id="txtSIExecDate" class="inputText" tabindex="25"
                            value="dd/mm/yyyy" maxlength="10" size="8" name="txtSIExecDate" runat="server"></td>
                <td>
                    <input id="chkFaxIndemnity" tabindex="26" type="checkbox" name="Checkbox1" runat="server">&nbsp;Fax 
							Indemnity</td>
            </tr>
            <tr>
                <td colspan="3">
                    <asp:CheckBox ID="chkPledge" TabIndex="24" runat="server" Width="328px" CssClass="InputLabel"
                        Height="15px" Text="Standing Instruction indicator for Auto Pledge Confirmation"></asp:CheckBox></td>
            </tr>
            <tr>
                <td colspan="3">
                    <input id="chkonetimedeclaration" runat="server" name="chkonetimedeclaration" tabindex="26"
                        type="checkbox" />
                    &nbsp;One Time Declaration Flag for GSEC IDT
                </td>
            </tr>
            <tr>
                <td style="width: 138px; height: 13px"><strong>Documents Received</strong></td>
                <td style="height: 13px"></td>
                <td style="width: 156px; height: 13px" colspan="2">
                    <input accesskey="c" style="width: 104px; height: 20px" id="cmdKYCCompliance" class="inputbutton"
                        tabindex="27" onclick="cmdKYCCompliance_click()" value="KYC Compliance" type="button"
                        name="cmdKYCCompliance" runat="server"></td>
            </tr>
            <tr>
                <td colspan="4">&nbsp;
							<asp:CheckBoxList ID="ChklstDocumentRecieved" TabIndex="27" runat="server" Width="653px" Height="7px" RepeatColumns="4" RepeatDirection="Horizontal" DataSource="<%# oDVRequiredDocuments %>" DataValueField="DOC_CODE" DataTextField="DOC_DESCRIPTION" DESIGNTIMEDRAGDROP="1083">
                            </asp:CheckBoxList></td>
            </tr>
            <tr>
                <td style="height: 13px" colspan="4"><strong>In-Person Verification Details</strong></td>
            </tr>
            <tr>
                <td style="width: 138px">
                    <input id="chkIPVPerformed" tabindex="29" onclick="return EnableIPVDetails();" type="checkbox"
                        name="chkIPVPerformed" runat="server">&nbsp; IPV Performed</td>
                <td>IPV Type&nbsp;&nbsp;&nbsp;&nbsp;
                    <input style="width: 16px; height: 16px" id="optActualIPV" title="Entry" tabindex="30"
                        onclick="" value="optActualIPV" checked type="radio" name="optIPV" runat="server">&nbsp;Actual&nbsp;&nbsp;<input style="width: 20px; height: 16px" id="optWebCamIPV" tabindex="31" onclick="" value="optWebCamIPV"
                            type="radio" name="optIPV" runat="server">Web-cam</td>
                <td>
                    <input style="width: 104px; height: 20px" id="cmdViewIPV" class="inputbutton" tabindex="32"
                        onclick="return ViewIPVDetails();" value="View IPV" type="button" name="cmdViewIPV"
                        runat="server"></td>
                <td></td>
            </tr>
            <tr>
                <td colspan="4">
                    <div style="width: 100%">
                        <table style="width: 49%; float: left" id="tblPMLA" runat="server">
                            <tr>
                                <td colspan="4"><strong>PMLA Account Category Details<strong></strong></strong></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <input id="chkStaffAcct" tabindex="33" onclick="return EnableIPVDetails();" type="checkbox"
                                        name="chkStaffAcct" runat="server">&nbsp;Staff Accounts</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <input id="chkHouseAcct" tabindex="34" onclick="return EnableIPVDetails();" type="checkbox"
                                        name="chkHouseAcct" runat="server">&nbsp;House Accounts</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <input id="chkSuspBackground" tabindex="35" onclick="return EnableIPVDetails();" type="checkbox"
                                        name="chkSuspBackground" runat="server">&nbsp;Accounts with Suspicious 
											background</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <input id="chkCircTrading" tabindex="36" onclick="return EnableIPVDetails();" type="checkbox"
                                        name="chkCircTrading" runat="server">&nbsp;Accounts used for Circular 
											Trading</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="4">
                                    <input id="chkAcctClosetoEstablishEntities" tabindex="37" onclick="return EnableIPVDetails();"
                                        type="checkbox" name="chkAcctClosetoEstablishEntities" runat="server">&nbsp;Accounts 
											with names very close to established business entities</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="4">
                                    <input id="chkCSC" tabindex="37" onclick="return EnableIPVDetails();" type="checkbox" name="chkCSC"
                                        runat="server">&nbsp; Client with special category (CSC)
                                </td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <input id="chkOthers" tabindex="38" onclick="return EnableIPVDetails();" type="checkbox"
                                        name="chkOthers" runat="server">&nbsp;Others</td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td valign="top" colspan="3">Remarks
                                    <textarea style="width: 376px" id="txtPMLARemarks" tabindex="39" onkeypress="return imposeMaxLength(this,254);"
                                        cols="44" name="txtPMLARemarks" runat="server"></textarea></td>
                                <td></td>
                            </tr>
                        </table>
                        <table style="width: 50%; display: none; float: right" id="tblDISFATCA">
                            <tr>
                                <td colspan="3"><strong>DIS issuance</strong>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <input id="chkDisBookLater" tabindex="1" value="N" type="radio" name="chkDisBook" runat="server">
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
                                    <input id="chkDisBookNow" tabindex="1" value="Y" type="radio" name="chkDisBook" runat="server">
                                </td>
                                <td colspan="2">
                                    <label for="chkDisBookNow">I/we wish to receive DIS booklet with account opening</label>
                                </td>
                            </tr>
                            <%--<tr>
										<td colSpan="3"><br>
											<strong>FATCA Details</strong>
										</td>
									</tr>
									<tr>
										<td><input id="chkFATCACitizenShip" tabIndex="1" value="1" type="checkbox" name="chkFATCADetails"
												runat="server">
										</td>
										<td><label for="chkFATCACitizenShip">Do you hold U.S citizenship?</label>
										</td>
									</tr>
									<tr>
										<td><input id="chkFATCAGreenCard" tabIndex="1" value="2" type="checkbox" name="chkFATCADetails"
												runat="server">
										</td>
										<td><label for="chkFATCAGreenCard">Do you have a U.S Green Card?</label>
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
                    <table style="width: 616px; height: 80px" id="tblEmailDetails" runat="server">
                        <tr>
                            <td valign="top"><strong>Email Details </strong>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 20px" valign="top">Group Name</td>
                            <td style="height: 20px">
                                <select style="width: 176px" id="lstGroup" tabindex="40" onchange="" name="lstGroup" runat="server">
                                    <option selected></option>
                                </select></td>
                            <td>
                                <input id="ChkEStatement" type="checkbox" name="ChkEStatement" runat="server">
                                <label for="ChkEStatement">
                                    Subscribe for Estatement</label>
                            </td>
                        </tr>
                        <tr>
                            <td valign="top">Compression</td>
                            <td>
                                <select style="width: 95px" id="lstCompression" tabindex="41" name="lstCompression" runat="server">
                                    <option selected value="N">No</option>
                                    <option value="Y">Yes</option>
                                </select></td>
                            <td>
                                <input id="chkSignPDFDigitally" tabindex="43" type="checkbox" name="chkCopyDivBank" runat="server">&nbsp;Sign 
										PDF Digitally</td>
                        </tr>
                        <tr>
                            <td valign="top">Report Format</td>
                            <td>
                                <select style="width: 95px" id="lstReportFormat" tabindex="42" onchange="lstReportFormatOnClick();"
                                    name="lstReportFormat" runat="server">
                                    <option selected value="0">-- Select --</option>
                                    <option value="P">PDF</option>
                                    <option value="H">HTML</option>
                                    <option value="T">TEXT</option>
                                </select></td>
                            <td>
                                <input id="chkEncPDFWithPWD" tabindex="44" type="checkbox" name="chkEncPDFWithPWD" runat="server">&nbsp;Encrypt 
										PDF with Password</td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <table style="display: block" id="Table1" class="clsTabSelected" border="0" cellspacing="0"
            cellpadding="0" width="97%" bgcolor="#66ffcc">
            <tr>
                <td colspan="4" align="left">
                    <asp:Label ID="lblStatus" runat="server" Width="112px" Font-Size="XX-Small" Font-Bold="True"
                        ForeColor="Black" EnableViewState="False"></asp:Label><asp:Label ID="lblMsgForm" runat="server" Width="160px" Font-Size="XX-Small" Font-Bold="True"
                            ForeColor="Black" EnableViewState="False"></asp:Label><asp:Label ID="lblClient" runat="server" Width="104px" Font-Size="XX-Small" Font-Bold="True"
                                ForeColor="Black" EnableViewState="False"></asp:Label><input id="chkRegisterOnly" tabindex="200" type="checkbox" name="chkRegisterOnly" runat="server">
                    <asp:Label ID="lblRegisterOnly" runat="server" Width="88px" Font-Size="XX-Small" Font-Bold="True"
                        ForeColor="Black" EnableViewState="False"> Register Only</asp:Label><asp:Button AccessKey="B" ID="cmdUserAccount" TabIndex="200" runat="server" CssClass="inputButton"
                            Width="40px" Height="20px" Text=" Back"></asp:Button><asp:Button AccessKey="B" ID="cmdRelase" TabIndex="200" runat="server" CssClass="inputButton"
                                Width="56px" Height="20px" Text="Release"></asp:Button>&nbsp;<input style="width: 64px; height: 20px" id="txtSrchClientID" class="inputText" tabindex="6"
                                    maxlength="8" size="5" name="txtSrchClientID" runat="server">&nbsp;<input style="width: 20px; height: 20px" id="cmdGo" class="InputButton" tabindex="1" onclick="return cmdValidateSrchClient();"
                                        value="Go" type="submit" name="cmdGo" runat="server"><input accesskey="S" style="width: 80px; height: 20px" id="cmdSave" class="inputButton"
                                            tabindex="202" onclick="return cmdSave_onClick()" value="Save" type="submit" name="cmdSave" runat="server" designtimedragdrop="1249">&nbsp;
							<asp:Button AccessKey="N" ID="cmdAddNew" TabIndex="201" runat="server" CssClass="inputButton"
                                Width="80px" Height="20px" Text="New "></asp:Button><input accesskey="c" style="width: 80px; height: 20px" id="cmdClr" class="inputbutton"
                                    onclick="clearDefaultValues(document.all);" value="Clear" type="button" name="cmdClr" runat="server">&nbsp;
							<input accesskey="s" style="width: 80px; height: 20px" id="cmdSaveDefaultValues" class="inputbutton"
                                onclick="getDefaultValues(document.all);" value="Set" type="button" name="cmdSaveDefaultValues"
                                runat="server">&nbsp;
                    <input style="width: 8px; height: 22px" id="hdnPreviousTimeStamp" size="1" type="hidden"
                        name="hdnPreviousTimeStamp" runat="server">
                    <input style="width: 8px; height: 22px" id="hdnDefaultValuesXml" size="1" type="hidden"
                        name="hdnDefaultValues" runat="server"><input style="width: 8px; height: 22px" id="hdnBenfStatusCode" size="1" type="hidden" name="hdnBenfStatusCode"
                            runat="server">&nbsp;
                    <input style="width: 8px; height: 22px" id="hdnBankAcctNoChkMsg" size="1" type="hidden"
                        name="hdnBankAcctNoChkMsg" runat="server">
                    <input style="width: 8px; height: 22px" id="hdnDuplicateEmailMobileMsg" size="1" type="hidden"
                        name="hdnDuplicateEmailMobileMsg" runat="server">
                    <input style="width: 8px; height: 22px" id="hdnClientMode" size="1" type="hidden" name="hdnClientMode"
                        runat="server">
                    <input type="hidden" id="hdnAdhar" name="hdnAdhar" aria-valuemax="12" runat="server">
                    <input style="width: 8px; height: 22px" id="hdnCurrenttab" size="1" type="hidden" name="hdnCurrenttab"
                        runat="server">
                </td>
            </tr>
            <tr>
                <td>
                    <input id="chkWarnings" type="checkbox" name="chkWarnings" runat="server">
                    <asp:Label ID="lblWarnigs" runat="server" Width="160px" Font-Size="XX-Small" Font-Bold="True"
                        ForeColor="Black" EnableViewState="False">Suppress/Ignore Warnings</asp:Label><input style="width: 8px; height: 22px" id="hdnReleaseString" size="1" type="hidden" name="hdnReleaseString"
                            runat="server">
                    <input id="hdnDPMVersion" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnDPMVersion" runat="server">
                    <%--<input style="width: 8px; height: 22px" id="hdnDPMVersion" size="1" type="hidden" name="hdnDPMVersion"
                        runat="server">--%><input style="width: 8px; height: 22px" id="hdnVoluntaryNonBSDA" size="1" type="hidden"
                            name="hdnVoluntaryNonBSDA" runat="server">
                    <input id="hdnUdiff10NomSupport" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnUdiff10NomSupport" runat="server">
                    
                </td>
            </tr>
        </table>
        <script language="javascript">tabs[0].click();</script>
        </form>
			<div></div>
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
        <div style="z-index: 100; position: absolute; background-color: gainsboro; visibility: hidden; top: 10px; left: 200px"
            id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();">
            <table id="tblCategory">
                <tr>
                    <th>
                        <font color="#00000">Select Category </font>
                    </th>
                </tr>
            </table>
        </div>
        </TD>
    </tr>
    </TBODY></TABLE>
		</div>
   <%-- <script type="text/javascript">
        window.onload = function () {
            var hVal = document.getElementById('<%= hdnAdNomTokenId.ClientID %>').value;
            var sAcctId = "";
            var mode = "";
            sAcctId = document.all("hdnSelectedItem").value;
            mode = document.all("hdnCommand").value;
            document.getElementById("frmAddnNomineeDetls").src = "frmAdditionalNominee.aspx?TokenId=" + encodeURIComponent(hVal) + "&AcctId=" + encodeURIComponent(sAcctId) + "&Mode=" + encodeURIComponent(mode);
            document.getElementById("frmAddnHolderDetls").src = "frmAdditionalHolder.aspx?TokenId=" + encodeURIComponent(hVal) + "&AcctId=" + encodeURIComponent(sAcctId) + "&Mode=" + encodeURIComponent(mode);
        }
    </script>--%>
    <script type="text/javascript">
        var oldOnLoad = window.onload;

        window.onload = function () {
            if (typeof oldOnLoad === "function") {
                oldOnLoad();
            }

            var hdnToken = document.getElementById('<%= hdnAdNomTokenId.ClientID %>');
        var hdnAcct = document.getElementById('<%= hdnSelectedItem.ClientID %>');
        var hdnMode = document.getElementById('<%= hdnCommand.ClientID %>');

            if (!hdnToken || !hdnAcct || !hdnMode) return;

            var hVal = hdnToken.value;
            var sAcctId = hdnAcct.value;
            var mode = hdnMode.value;

            var iframeNom = document.getElementById("frmAddnNomineeDetls");
            var iframeHolder = document.getElementById("frmAddnHolderDetls");

            if (iframeNom) {
                iframeNom.src =
                    "frmAdditionalNominee.aspx?TokenId=" + encodeURIComponent(hVal) +
                    "&AcctId=" + encodeURIComponent(sAcctId) +
                    "&Mode=" + encodeURIComponent(mode);
            }

            if (iframeHolder) {
                iframeHolder.src =
                    "frmAdditionalHolder.aspx?TokenId=" + encodeURIComponent(hVal) +
                    "&AcctId=" + encodeURIComponent(sAcctId) +
                    "&Mode=" + encodeURIComponent(mode);
            }
        };
    </script>

</body>
</html>
