<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmAdditionalHolder.aspx.cs" Inherits="eDPBOS.NSDL.frmAdditionalHolder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>POA Master</title>

    <style>
        xml, XML, Xml {
            display: none !important;
            visibility: hidden !important;
            opacity: 0 !important;
            position: absolute !important;
            left: -9999px !important;
        }

        .auto-style8 {
            height: 36px;
        }

        .auto-style22 {
            height: 79px;
        }

        .auto-style23 {
            width: 80px;
            height: 29px;
        }

        .auto-style24 {
            height: 29px;
        }
    </style>

    <link rel="stylesheet" type="text/css" href="css/eDPBOSS.css" />
    <link rel="stylesheet" type="text/css" href="css/menu.css" />
    <link rel="stylesheet" type="text/css" href="css/tabsheet.css" />

    <script src="../core/scripts/menu.js"></script>
    <script src="scripts/util.js"></script>



    <script src="../core/scripts/util.js"></script>
    <script src="scripts/tabsheet.js"></script>
    <script src="../core/scripts/maskcontrols.js"></script>
    <script src="../core/scripts/menu.js"></script>
    <script src="../NSDL/scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/DefaultValues.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../Core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="Scripts/IndividualAccnt.js"></script>
    <script language="Javascript" src="scripts/validations.js"></script>
    <script language="Javascript" src="scripts/CLI_SimpleAcct.js"></script>
    <script language="javascript" src="Script/Ind_Acct_tabsheet.js"></script>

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

            //openHelpList({
            //    title: "Select Branch",
            //    iframeUrl: "../CORE/FranchiseCodeHelpList.aspx",
            //    mappings: {
            //        FranchiseCode: "txtFranchiseCode",
            //        FirstHolderName: "txtSrchFranchiseCode"
            //    },
            //    cellIndexes: {
            //        BranchCode: 0,  // Column index for code
            //        BranchName: 1   // Column index for name
            //    }
            //});
        }


        function ddlpanflag_onChange() {
            if (document.all("ddlPANFlag3rdholder").value == "N") {
                alert("Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.");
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

        function getErrorTable() {
            return document.getElementById("Tblerror");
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

        //byp
        function cmdSearchPANGroup_onclick() {

            debugger;
            var oArg = null;
            var retVal = window.showModalDialog("FramePANHelpList.htm", oArg);
            if (retVal != null) {
                //document.getElementById("txtGroup").value = retVal.GroupName;
                //document.getElementById("hdnGroup").value = retVal.GroupId;

                document.getElementById("txtSecPAN").value = retVal.PAN_CODE;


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
            if (mCtrl.name == "cmdVerifyPANFst") {
                PANCtrl = "txtITPANo";
                PANHlderName = "txtName";
                PANChkCtrl = "chkFirstHolderPanNo";
            }
            else if (mCtrl.name == "cmdVerifyPANFst1") {
                PANCtrl = "txtITPANo1";
                PANHlderName = "txtName";
                PANChkCtrl = "chkFirstHolderPanNo1";
            }
            else if (mCtrl.name == "cmdVerifyPANSec") {
                PANCtrl = "txtSecPAN";
                PANHlderName = "txtSecHolderName";
                PANChkCtrl = "chkSecondHolderPanNo";
            }
            else if (mCtrl.name == "cmdVerifyPANTrd") {
                PANCtrl = "txtTrdPAN";
                PANHlderName = "txtTrdHolderName";
                PANChkCtrl = "chkThirdHolderPanNo";
            }
            // Added By Chadnani

            else if (mCtrl.name == "cmdVerifyPANFirstNominee") {
                PANCtrl = "txtFirstNomineePan";
                PANHlderName = "txtNGName";
                PANChkCtrl = "ChkFirstNomineePan";
            }
            else if (mCtrl.name == "cmdVerifyPANSecNominee") {
                PANCtrl = "txtSecondNomineePan";
                PANHlderName = "txtSecondNomineeName";
                PANChkCtrl = "ChkSecondNomineePan";
            }
            else if (mCtrl.name == "cmdVerifyPANThrdNominee") {
                PANCtrl = "txtThirdNomineePan";
                PANHlderName = "txtThirdNomineeName";
                PANChkCtrl = "chkThirdNomineePanNo";
            }
            else if (mCtrl.name == "cmdVerifyPANFirstNomineegrd") {
                PANCtrl = "txtFirstMinorNomineeGuardianPan";
                PANHlderName = "txtMinorNomGrdName";
                PANChkCtrl = "ChkFirstNomineeGrdPan";
            }
            else if (mCtrl.name == "cmdVerifyPANSecNomineegrd") {
                PANCtrl = "txtSecondMinorNomineeGuardianPan";
                PANHlderName = "txtSecondMinorNomineeGuardianName";
                PANChkCtrl = "ChkSecNomineeGrdPan";
            }
            else if (mCtrl.name == "cmdVerifyPANThrdNomineegrd") {
                PANCtrl = "txtThirdMinorNomineeGuardianPan";
                PANHlderName = "txtThirdMinorNomineeGuardianName";
                PANChkCtrl = "ChkThrdNomineeGrdPan";
            }
            //End

            var PANNo = document.getElementById(PANCtrl).value;
            var PANHldrName = document.getElementById(PANHlderName).value;
            if (PANNo != "" && PANNo.length == 10) {
                ValidPAN = ValidatePANOnline(PANNo, 'NSDL', PANHldrName);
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
        function ValidateEmail(ctrl) {
            var email = ctrl.value.trim();
            var regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (email !== "" && !regex.test(email)) {
                alert("Invalid Email Id. Please enter a valid email address.");
                ctrl.value = "";
                ctrl.focus();
                return false;
            }
            return true;
        }

        function cmdBusinessNatureHelp_Onclick() {
            /*var retVal;
            var oArg = new Object();
            oArg.AcctType = 'ACTIVE';
            retVal = window.showModalDialog("Frame_CLI_BusinessNature.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtNatureOfBusiness").value = retVal.sInstReason;
            }*/

            openHelpList({
                title: "Select Branch",
                iframeUrl: "../NSDL/frmCliNatureOfBusiness.aspx",
                mappings: {
                    sInstReason: "txtNatureOfBusiness"
                },
                cellIndexes: {
                    sInstReason: 0
                }
            });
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
                    = window.parent.document.all("txtFAddress1").value;
                document.all("txtThrdStreet").value
                    = window.parent.document.all("txtFAddress2").value;
                document.all("txtThrdlocality").value
                    = window.parent.document.all("txtFAddress3").value;
                document.all("txtThrdCity").value
                    = window.parent.document.all("txtFAddress4").value;
                document.all("txtThrdPin").value
                    = window.parent.document.all("txtFZIP").value;

                //SBI CAP
                SetValueForDropDown("ddlThrdCity", window.parent.document.getElementById("ddlFAddress4").value);
                //PMLA
                SetValueForDropDown("ddlThrdCountry", window.parent.document.getElementById("ddlFCountry").value);

                document.all("txtThrdPhone").value
                    = window.parent.document.all("txtFPhone").value;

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
            }
            else {
                document.all("chkThirdNomineeIsMinor").disabled = false;
            }

        }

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

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails").style.display = "none";
                document.all("txtNomineeDOB").disabled = true;
            }
        }
        // Added By Chandani for Second and Third Nominee Minor
        function chkSecondNomineeIsMinor_onclick(isMinorFlagSec) {
            if (isMinorFlagSec == true) {
                document.all("pnlMinorNomineeGuardianDetails2").style.display = "inline";
                document.all("txtSecondNomineeDob").disabled = false;
                if (document.all("chkMinor").checked == true)
                    document.all("chkFirstSecondGuardianSameFlag").disabled = false;

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
                document.all("txtSecondNomineeDob").disabled = true;
                document.all("chkFirstSecondGuardianSameFlag").checked = false;
                document.all("chkFirstSecondGuardianSameFlag").disabled = true;
            }
        }

        function chkThirdNomineeIsMinor_onclick(isMinorFlagthird) {
            if (isMinorFlagthird == true) {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";
                document.all("txtThirdNomineeDob").disabled = false;
                if (document.all("chkMinor").checked == true)
                    document.all("chkFirstThirdGuardianSameFlag").disabled = false;


            }
            else {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
                document.all("txtThirdNomineeDob").disabled = true;
                document.all("chkFirstThirdGuardianSameFlag").checked = false;
                document.all("chkFirstThirdGuardianSameFlag").disabled = true;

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
                var mobElement = document.getElementById(MobileNo);
                if (!mobElement) {
                    chkSMSflag.checked = false;
                    return;
                }
                var mobValue = mobElement.value.trim();

                //if (document.all(MobileNo).value.length > 10) {
                //    alert("Invalid Mobile No. Please Enter atleast 10 digit mobile no. \nSMS is allowed only on valid mobile number.");
                //    chkSMSflag.checked = false;
                //}
                if (mobValue.length < 10) {
                    alert("Invalid Mobile No. Please Enter atleast 10 digit mobile no. \nSMS is allowed only on valid mobile number.");
                    chkSMSflag.checked = false;
                    return;
                }
                //else {
                //    var sMobNo = document.all(MobileNo).value;
                //    var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'NSDL');
                //    var arr = new Array();
                //    var iCnt = 0;
                var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'NSDL');

                var arr = new Array();
                var iCnt = 0;
                //alert(sMobNumbers)
                //if (sMobNumbers != "") {
                //    arr = sMobNumbers.split(",");
                //    var j = 0;
                //    for (j = 0; j < arr.length; j++) {
                //        if (arr[j] == sMobNo.substring(0, 1)) {
                //            iCnt = 1;
                //        }
                //    }
                if (sMobNumbers != null && sMobNumbers != "" && typeof sMobNumbers === "string") {

                    arr = sMobNumbers.split(",");

                    for (var j = 0; j < arr.length; j++) {
                        if (arr[j] == mobValue.substring(0, 1)) {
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
                alert("Please Enter Holder Name11.");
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
        function disableContextMenu() {
            var clientFrame = window.frames["frmClientSignature"];
            var poaFrame = window.frames["frmPOASignature"];

            if (clientFrame && clientFrame.document) {
                clientFrame.document.oncontextmenu = function () { return false; };
            }

            if (poaFrame && poaFrame.document) {
                poaFrame.document.oncontextmenu = function () { return false; };
            }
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
                document.all("ddlFNMCountry").value = "0";
                document.all("ddlSeconfNomineeCountry").value = "0";
                document.all("ddlThirdfNomineeCountry").value = "0";
                document.all("ddlCState").value = "27";
                document.all("ddlLState").value = "27";
                document.all("ddlFNMState").value = "-1";
                document.all("ddlSecondfNomineeState").value = "-1";
                document.all("ddlThirdfNomineeState").value = "-1";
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

            if (typeof sAADHAR_FIELD_VALIDATE !== "undefined" && sAADHAR_FIELD_VALIDATE !== null &&
                sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() === 'Y') {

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
                document.all("lblBSDAConsertDate").style.display = "inline";
                document.all("txtBSDAConsertDate").style.display = "inline";
                document.all("txtBSDAConsertDate").readOnly = "readonly";
                document.all("lblFrozenFor").style.display = "inline";
                document.all("selFrozenFor").style.display = "inline";
                document.all("selFrozenFor").readOnly = "readonly";
                document.all("lblFrozenStatus").style.display = "inline";
                document.all("selFrozenStatus").style.display = "inline";
                document.all("selFrozenStatus").readOnly = "readonly";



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
            addhandlers(document.forms[0].elements);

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
            cmdShowPayment_Click("-");
            try {
                document.all("txtBranchCode").focus();
            }
            catch (e) { }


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

                //Enabled By Sanju For Only Kotak As Per Kotak Requirements On Date 25/07/2022
                if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300214')) {
                    document.getElementById("tblDISFATCA").style.display = "inline";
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
            /*var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtISDCode").value = retVal.ISDCode;
            }*/
            openHelpList({
                title: "Select Location",
                iframeUrl: "../NSDL/Mobileholder.aspx",
                mappings: {
                    ISDCode: "txtISDCode"
                },
                cellIndexes: {
                    ISDCode: 1
                }
            });
        }
        function loadDefaultValues2() {
            //////var objXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var parser = new DOMParser();
            var objXMLDOM = parser.parseFromString(XMLDefaultValues.xml, "text/xml");
            if (!objXMLDOM) {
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
            /*var oArg = null;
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
                document.getElementById("txtCBankCode").value = "";
                document.getElementById("txtCBankName").value = "";
                document.getElementById("txtCBranchName").value = "";
                document.getElementById("txtCMICR").value = "";
            }*/

            openHelpList({
                title: "Select Location",
                iframeUrl: "../Core/BankHelpList.aspx",
                mappings: {
                    BranchCode: "txtCBankCode",
                    BankName: "txtCBankName",
                    BranchName: "txtCBranchName"
                },
                cellIndexes: {
                    BranchCode: 0,   // Column index for code 
                    BankName: 1, // Column index for name 
                    BranchName: 3
                }
            });

        }
        function cmdBillScheme_onclick() {
            /*var oArg = null;
            var retVal = window.showModalDialog("../nsdl/frameBillSchemeHelpList.htm", oArg, "dialogHeight:400px");
            if (retVal != null) {
                document.getElementById("txtBillScheme").value = retVal.SchemeCode;
                document.getElementById("txtBillSchemeDesc").value = retVal.SchemeDesc;
                //document.all("lstStatementFrequency").focus();
            }*/

            openHelpList({
                title: "Select Bill Scheme",
                iframeUrl: "../NSDL/BillSchemeHelpList.aspx",
                mappings: {
                    SchemeCode: "txtBillScheme",
                    SchemeDesc: "txtBillSchemeDesc"
                },
                cellIndexes: {
                    SchemeCode: 1,   // Column index for code 
                    SchemeDesc: 2  // Column index for name 
                }
            });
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

            var RemainingStr;
            var oArg = null;
            var retVal = window.showModalDialog("frameIFSCSearch.htm", oArg);
            if (retVal != null) {

                document.all("lstBnkAccntType").focus();
                document.getElementById("txtIFSC").value = retVal.IFSC;
                document.getElementById("txtBnkName").value = retVal.BankName;
                document.getElementById("txtBnkAddress").value = retVal.BranchName;
                document.getElementById("txtBnkAddress2").value = retVal.Add1;


                if ((retVal.Add2.length + retVal.Add3.length) > 36)   //byp
                {
                    var str = (retVal.Add2.length + retVal.Add3.length);

                    document.getElementById("txtBnkAddress3").value = (retVal.Add2 + retVal.Add3).substring(0, 36);

                    var RemainingStr = (retVal.Add2 + retVal.Add3).substring(36, str);

                    document.getElementById("txtBnkAddress4").value = (RemainingStr + ',' + retVal.Add4).substring(0, 36);
                    document.getElementById("txtBnkMICR").value = retVal.MICR;
                    document.getElementById("txtBnkPIN").value = retVal.Pin;

                }
                else {
                    document.getElementById("txtBnkAddress3").value = (retVal.Add2 + retVal.Add3).substring(0, 36);
                    document.getElementById("txtBnkAddress4").value = (RemainingStr + ',' + retVal.Add4).substring(0, 36);;
                    document.getElementById("txtBnkMICR").value = retVal.MICR;
                    document.getElementById("txtBnkPIN").value = retVal.Pin;

                }


                // document.getElementById("txtBnkAddress3").value = (retVal.Add2 + retVal.Add3).substring(0, 36);  //byp commented


                // document.getElementById("txtBnkAddress4").value = retVal.Add4 ;//byp commented
                // document.getElementById("txtBnkMICR").value = retVal.MICR; //byp commented
                //document.getElementById("txtBnkPIN").value = retVal.Pin;//byp commented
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
            debugger;
            if (document.all("chkPMSClientAccFlage").checked == false) {
                document.getElementById("txtPMSSEBIRegNo").value = "";
                document.getElementById("txtPMSSEBIRegNo").disabled = true;
            }
            if (document.all("chkPMSClientAccFlage").checked == true) { document.getElementById("txtPMSSEBIRegNo").disabled = false; }
        }
        //byp huf
        function lstAccntType_onchange() {
            try {

                document.getElementById("txtPMSSEBIRegNo").disabled = true;
                document.all("chkPMSClientAccFlage").disabled = true;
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

                //174 police circular
                if (document.all("lstAccntType").value == 1 || document.all("lstAccntType").value == 4 || document.all("lstAccntType").value == 7 || document.all("lstAccntType").value == 13 || document.all("lstAccntType").value == 19) {
                    document.all("chkPMSClientAccFlage").disabled = false;
                    document.all("chkPMSClientAccFlage").checked = false;

                    document.getElementById("txtPMSSEBIRegNo").value = "";
                }
                if (document.all("lstAccntType").value != 1 || document.all("lstAccntType").value != 4 || document.all("lstAccntType").value != 7 || document.all("lstAccntType").value != 13 || document.all("lstAccntType").value != 19) {
                    document.getElementById("txtPMSSEBIRegNo").value = "";
                }

                show_hideAdharDetails();
                show_HUFAadharFields();
                ShowKartaFields();
                var lstElement = document.getElementById("lstAccntType")
                document.all("hdnAcType").value = document.all("lstAccntType").value;
                var selectedItem = lstElement.value;
                //////var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
                var OptionSize = document.getElementById("lstAcctSubType").options.length - 1;
                // remove all items 
                for (var i = OptionSize; i >= 0; i--)
                    document.getElementById("lstAcctSubType").remove(i);

                var parser = new DOMParser();
                var objTypesXMLDOM = parser.parseFromString(XMLAccntTypesDetails.xml, "text/xml");
                if (!objTypesXMLDOM) {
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

                addhandlers(document.forms[0].elements);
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

            //////var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var parser = new DOMParser();
            var objTypesXMLDOM = parser.parseFromString(XMLAccntTypesDetails.xml, "text/xml");
            if (!objTypesXMLDOM) {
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
            //alert("Hi");
            return true;
        }
        function cmdUpdate_onClick() {
            // alert("Hi");
            return true;
        }
        function cmdDelete_onClick() {
            // alert("Hi");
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
            debugger;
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
            /*if(document.all("txtPOARegisterDt").value == "dd/mm/yyyy" || document.all("txtPOARegisterDt").value == undefined)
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

            newCell.innerHTML = "<select onblur='ValidateCoparecenerName(this)' class='inputText' id='txtRelationWithKarta" + refNo + "' name='txtRelationWithKarta' style='WIDTH: 200px; HEIGHT: 20px'><option value='-1'>Select</option><option value='0'>Others</option><option value='1'>Father</option><option value='2'>Mother</option><option value='3'>Husband</option><option value='4'>Wife</option><option value='5'>Son</option><option value='6'>Daughter</option><option value='7'>Sister</option><option value='8'>Nephew</option><option value='9'>Uncle</option><option value='10'>Aunty</option><option value='11'>Brother</option><option value='12'>Grandson</option><option value='13'>Granddaughter</option><option value='14'>Son in Law</option><option value='15'>Mother in Law</option><option value='16'>Father in Law</option><option value='17'>Daughter in Law</option><option value='18'>Sister in Law</option><option value='19'>Grandfather</option><option value='20'>Grandmother</option><option value='21'>Brother in Law</option></select>";
            // Add the options dynamically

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
        //      var oPopup = window.createPopup();
        var oPopup = {

            document: {

                body: document.createElement("div")

            },

            show: function (x, y, w, h, parent) {

                var body = this.document.body;

                body.style.position = "absolute";

                body.style.left = x + "px";

                body.style.top = y + "px";

                body.style.width = w + "px";

                body.style.height = h + "px";

                body.style.display = "block";

                body.style.zIndex = 9999;

                parent.appendChild(body);

            },

            hide: function () {

                this.document.body.style.display = "none";

            }

        };



        function cmd_DisplayErrDialog_onclick() {

            //var errDlg = parent.frames("main").Tblerror;
            var errDlg = document.all("Tblerror");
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


        function cmdBranchSearch_onclick() {

            openHelpList({
                title: "Select Branch",
                iframeUrl: "../NSDL/BranchHelpList.aspx",
                mappings: {

                    BranchCode: "txtBranchCode",
                    BranchName: "txtBranch"
                },
                cellIndexes: {
                    BranchCode: 0,  // Column index for code
                    BranchName: 1   // Column index for name
                }
            });
            //var oArg = null;
            //var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);

            //if (retVal != null)
            if (true) {
                document.getElementById("txtShortName").focus();
                // document.getElementById("txtBranch").value = retVal.BranchName;
                //document.getElementById("txtBranch").title = retVal.BranchName;
                //document.getElementById("txtBranchCode").value = retVal.BranchCode;
                var bOverwriteDefaultDivBank;
                var bOverwriteDefaultChargeBank;
                bOverwriteDefaultDivBank = document.getElementById("chkGetDivBankDetails").checked;
                bOverwriteDefaultChargeBank = document.getElementById("chkGetChargeBankDetails").checked;
                if (bOverwriteDefaultDivBank || bOverwriteDefaultChargeBank) {
                    //////var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                    //var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
                    var objHTTP = new XMLHttpRequest();
                    var BranchCode = document.getElementById("txtBranchCode");
                    //var szURL = "BranchHelpList.aspx?reqId=DEF_BNK_DETAILS&BranchCode=" + retVal.BranchCode;
                    var szURL = "BranchHelpList.aspx?reqId=DEF_BNK_DETAILS&BranchCode=" + BranchCode;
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
                    var parser = new DOMParser();
                    var objXmlDom = parser.parseFromString(szReply, "text/xml");
                    if (!objXmlDom) {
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
                var parser = new DOMParser();
                var ResponseXMLDOM = parser.parseFromString(xmlSelecteditem, "text/xml");
                if (!ResponseXMLDOM) {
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
                    elem[i].style.display = "none";
                }
                else {
                    x.value = "-";
                    elem[i].style.display = "inline";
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
            // Name -: Nauman shaikh| 21/05/2025|CIRCULAR-0058
            document.all("txtFirstNomineeDrivingLicense").value = "";
            document.all("txtFirstNomineePassport").value = "";
            //document.all("ddlFNMCountry").value ="-1";
            ///document.all("ddlFNMState").value = "-1";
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
            document.all("txtSecondNomineeDrivingLicense").value = "";
            document.all("txtSecondNomineePassport").value = "";
            document.all("lblFlgNMDeState").style.visibility = "hidden";
            document.all("lstFlgNMDeState").style.visibility = "hidden";
            document.all("lstFlgNMDeState").value = 1;
            //document.all("ddlSecondfNomineeState").value = "-1";
            //document.all("ddlSeconfNomineeCountry").value = "-1";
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
            document.all("txtThirdNomineeDrivingLicense").value = "";
            document.all("txtThirdNomineePassport").value = "";
            //document.all("tempNGAadharNm").value = "-1";
            //document.all("ddlThirdfNomineeCountry").value = "-1";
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

            document.all("lblAadharId").style["display"] = "inline";
            document.all("txtNGAadharNum").style["display"] = "inline";
            //document.all("btnNGAadharNum").style["display"] = "inline";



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

            //for RBI Ref No. (For NRI Acct) and RBI Approval Date: Both fields should be disabled when an Resident  Ordinary Account is opened.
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
            //openHelpList({
            //    title: "Select mobile numbet",
            //    iframeUrl: "../NSDL/Mobileholder.aspx",
            //    mappings: {
            //        ISDCode: "txtisdcode3holder"
            //    },
            //    cellIndexes: {
            //        ISDCode: 1
            //    }
            //});
        }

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

        //function GetKRAStatus(sourcectrlname, targetctrlname) {
        //    document.all(targetctrlname).value = "";
        //    if (document.all(sourcectrlname).value != "") {
        //        var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');
        //        if (KeyValue.toString().toUpperCase() == "TRUE")
        //            GET_DECRIPTION_FOR_CODE('', 'GETKYCSTATUS', document.all(sourcectrlname).value, targetctrlname + ',null,null');
        //    }
        //}
        function GetKRAStatus(sourcectrlname, targetctrlname) {

            // check if source exists
            var src = document.all(sourcectrlname);
            var tgt = document.all(targetctrlname);

            if (!src) return;     // element missing → exit silently
            if (!tgt) return;     // element missing → exit silently

            tgt.value = "";

            if (src.value != "") {

                var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');

                // Prevent NULL.toString()
                if (KeyValue && KeyValue.toString) {

                    if (KeyValue.toString().toUpperCase() == "TRUE") {
                        GET_DECRIPTION_FOR_CODE(
                            '',
                            'GETKYCSTATUS',
                            src.value,
                            targetctrlname + ',null,null'
                        );
                    }
                }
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
            // Use ASP.NET ClientID pattern
            var chkFatca = document.getElementById("<%= chkTrdHldrFATCAIncome.ClientID %>");
          var tblDetail = document.getElementById("tblThirdHldrfatcaDetail");

          // For textboxes
          var txtCountryBirth = document.getElementById("<%= txtTrdHldrFatcaCountryofBirth.ClientID %>");
          var txtPlaceBirth = document.getElementById("<%= txtTrdHlderFatcaPlaceofBirth.ClientID %>");
    var txtTINCountry = document.getElementById("<%= txtTrdHldrTINCountry.ClientID %>");
    var txtTINNo = document.getElementById("<%= txtTrdHldrTINNo.ClientID %>");
          var txtTINType = document.getElementById("<%= txtTrdHlderTINType.ClientID %>");

          // Exit if elements don't exist
          if (!chkFatca || !tblDetail) return;

          if (chkFatca.checked == true) {
              tblDetail.style.display = "table";
          }
          else {
              // Check if any field has value
              var hasValues = false;
              if (txtCountryBirth && txtCountryBirth.value != "") hasValues = true;
              if (txtPlaceBirth && txtPlaceBirth.value != "") hasValues = true;
              if (txtTINCountry && txtTINCountry.value != "") hasValues = true;
              if (txtTINNo && txtTINNo.value != "") hasValues = true;
              if (txtTINType && txtTINType.value != "") hasValues = true;

              if (hasValues) {
                  if (confirm("Do you want to clear the FATCA Details of Third Holder?\nChanges will be lost?")) {
                      if (txtCountryBirth) txtCountryBirth.value = "";
                      if (txtPlaceBirth) txtPlaceBirth.value = "";
                      if (txtTINCountry) txtTINCountry.value = "";
                      if (txtTINNo) txtTINNo.value = "";
                      if (txtTINType) txtTINType.value = "";
                      tblDetail.style.display = "none";
                  }
                  else {
                      chkFatca.checked = true;
                      return;
                  }
              }
              else {
                  tblDetail.style.display = "none";
              }
          }
      }


        //function ThirdHldrFatcaDetailsShowHide() {
        //    if (document.getElementById("chkTrdHldrFATCAIncome").checked == true) {

        //        document.getElementById("tblThirdHldrfatcaDetail").style.display = "inline";


        //    }
        //    else {



        //        if ((document.all("txtTrdHldrFatcaCountryofBirth").value != "") || (document.all("txtTrdHlderFatcaPlaceofBirth").value != "") ||
        //            (document.all("txtTrdHldrTINCountry").value != "") ||
        //            (document.all("txtTrdHldrTINNo").value != "") || (document.all("txtTrdHldrTINType").value != "")) {

        //            if (confirm("Do you want to clear the Fatca Details of Third Holder\n Changes will be lost?")) {
        //                document.getElementById("txtTrdHldrFatcaCountryofBirth").value = "";
        //                document.getElementById("txtTrdHlderFatcaPlaceofBirth").value = "";
        //                document.getElementById("txtTrdHldrTINCountry").value = "";
        //                document.getElementById("txtTrdHldrTINNo").value = "";
        //                document.getElementById("txtTrdHldrTINType").value = "";
        //                document.getElementById("tblThirdHldrfatcaDetail").style.display = "none";
        //            }
        //            else {

        //                document.getElementById("chkTrdHldrFATCAIncome").checked = true;
        //                return;
        //            }
        //        }
        //        else {
        //            document.getElementById("tblThirdHldrfatcaDetail").style.display = "none";
        //        }
        //    }
        //}
        /**Function added for onclick Negative Nomination copy text in remarks*/
        function OnClickchkNegativeNomination() {
            if (document.getElementById("chkNegativeNomination").checked == true) {
                document.getElementById("txtNegativeNRemark").value = "Client do not wish to nominate anyone to this Demat account";
            }
            else {
                document.getElementById("txtNegativeNRemark").value = "";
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

    </script>

    <script>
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
                alert("Please Enter Holder Name.");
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
                alert("Please Enter Holder Name.");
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



        function isEmpty(v) {
            return v == null || v.trim() === "";
        }

        function isValidDateDDMMYYYY(input) {

            if (!/^\d{2}\/\d{2}\/\d{4}$/.test(input)) return false;

            var parts = input.split("/");
            var d = parseInt(parts[0], 10);
            var m = parseInt(parts[1], 10) - 1;
            var y = parseInt(parts[2], 10);

            var dt = new Date(y, m, d);

            return (dt.getFullYear() === y &&
                dt.getMonth() === m &&
                dt.getDate() === d);
        }


        function AllowOnlyDigits(e) {
            var evt = e || window.event;
            var charCode = evt.which || evt.keyCode;

            // Allow: backspace, tab, left, right, delete
            if (charCode == 8 || charCode == 9 || charCode == 37 ||
                charCode == 39 || charCode == 46) {
                return true;
            }

            // Allow digits 0-9
            if (charCode >= 48 && charCode <= 57) {
                return true;
            }

            // Block everything else
            return false;
        }
        function ckhThrdGetParAddress_Click() {
            if (document.all("ckhThrdGetParAddress").checked) {
                document.all("chkThrdHldrGetCoAddress").checked = false;
                document.all("txtThrdAddrBuild").value
                    = window.parent.document.all("txtLAddress1").value;
                document.all("txtThrdStreet").value
                    = window.parent.document.all("txtLAddress2").value;
                document.all("txtThrdlocality").value
                    = window.parent.document.all("txtLAddress3").value;
                document.all("txtThrdCity").value
                    = window.parent.document.all("txtLAddress4").value;

                //SBI CAP
                SetValueForDropDown("ddlThrdCity", window.parent.document.getElementById("ddlLAddress4").value);
                //PMLA
                SetValueForDropDown("ddlThrdCountry", window.parent.document.getElementById("ddlLCountry").value);

                document.all("txtThrdPin").value
                    = window.parent.document.all("txtLPIN").value;

                document.all("txtThrdPhone").value
                    = window.parent.document.all("txtLPhone").value;

                document.all("chkTrdSMSFlag").checked
                    = window.parent.document.all("chkFstSMSFlag").checked;


                document.all("txtTrdMobileNo").value
                    = window.parent.document.all("txtFstMobileNo").value;
                document.all("txtTrdEmailId").value
                    = window.parent.document.all("txtEmail").value;
                document.all("txtAlternateThirdHolderEmail").value
                    = window.parent.document.all("txtAlternateFirstHolderEmail").value;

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


        // Global variable to collect all errors
        var gErrorHtml = "";
        var gErrorCount = 0;

        // =================================================================
        // 1. ADD ERROR TO COLLECTION
        // =================================================================
        //function addError(msg) {
        //    gErrorCount++;
        //    if (gErrorHtml !== "") {
        //        gErrorHtml += "<br/>";
        //    }
        //    gErrorHtml += "<font color='red' size='1'>" + gErrorCount + ". " + msg + "</font>";
        //}
        function addError(msg) {
            window.parent.populateErrorTable(msg);
            if (gErrorHtml !== "") {
                gErrorHtml += "<br/>";
            }
            // gErrorHtml += msg;
            gErrorHtml += "<font color='red'>" + msg + "</font>";
            var tbl = getErrorTable();
            if (!tbl) return;

            var row = tbl.insertRow(-1);
            var cell = row.insertCell(0);
            cell.innerText = msg;
        }

        function ShowErrorsOnParent(errorHtml) {
            try {
                if (window.parent && window.parent.document) {
                    var parentDoc = window.parent.document;

                    // Get the error dialog and table
                    var errorDialog = parentDoc.getElementById("errorDialog");
                    var tblError = parentDoc.getElementById("Tblerror");

                    if (!errorDialog || !tblError) {
                        alert("Error: Parent page error dialog not found!");
                        return;
                    }

                    // Make the dialog visible
                    errorDialog.style.visibility = "visible";
                    errorDialog.style.display = "block";

                    // Show the table
                    tblError.style.display = "block";

                    // Clear existing error rows
                    while (tblError.rows.length > 0) {
                        tblError.deleteRow(0);
                    }

                    // Add new error row with all messages
                    var row = tblError.insertRow(0);
                    var cell = row.insertCell(0);
                    cell.innerHTML = errorHtml;
                    cell.style.padding = "5px";
                    cell.style.textAlign = "left";

                    // Scroll parent page to top to show errors
                    if (window.parent.scrollTo) {
                        window.parent.scrollTo(0, 0);
                    }

                    // console.log("Errors displayed on parent page");
                } else {
                    // Fallback: show in alert if parent not accessible
                    alert("Validation Errors:\n\n" + errorHtml.replace(/<br\/>/g, "\n").replace(/<[^>]*>/g, ""));
                }
            } catch (e) {
                // console.error("Error displaying validation messages: ", e);
                alert("Validation Errors:\n\n" + errorHtml.replace(/<br\/>/g, "\n").replace(/<[^>]*>/g, ""));
            }
        }
        function clearErrors() {
            gErrorHtml = "";
            try {
                // access parent error table
                var oTable = window.parent.document.all("Tblerror");

                if (oTable) {
                    // remove all rows
                    while (oTable.rows.length > 0) {
                        oTable.deleteRow(0);
                    }
                }

                // hide error dialog
                if (window.parent.document.getElementById("errorDialog")) {
                    window.parent.document.getElementById("errorDialog").style.visibility = "hidden";
                }

            } catch (e) {
                // IE-safe silent fail
            }
        }

        function ValidateThirdHolder() {
            // Reset error collection
            clearErrors();
            gErrorHtml = "";

            // Hide any previous errors
            //HideParentErrorDialog();

            // ========== Holder Name ==========
            var name = document.getElementById("<%= txtTrdHolderName.ClientID %>").value.trim();
            if (name === "") {
                addError("Holder Name is required.");
            } else if (!/^[A-Za-z ]+$/.test(name)) {
                addError("Holder Name must contain alphabets only.");
            }

            // ========== PAN Validation ( Holder) ==========
            var trdHolderName = document.getElementById("<%= txtTrdHolderName.ClientID %>").value.trim();
            var trdPAN = document.getElementById("<%= txtTrdPAN.ClientID %>").value.trim();
            

            // 1️⃣ Missing PAN
            if (trdHolderName !== "" && trdPAN === "" ) {
                addError("Holders  :  Missing PAN No for Additional Holder");
                }
            // 2️⃣ Invalid PAN length
            else if (trdHolderName !== "" && trdPAN !== "" && trdPAN.length !== 10) {
                addError("Holders  :  Invalid PAN No for Additional Holder");
            }

            // ========== Serial Number ==========
            var serialNo = document.getElementById("lstSerialNumber").value;
            if (serialNo === "" || serialNo === null) {
                addError("Please select Serial Number.");
            }

            // ========== Aadhaar ==========
            var aadhaar = document.getElementById("<%= txtAadharIdThirdHolder.ClientID %>").value.trim();
            if (aadhaar !== "" && !/^\d{12}$/.test(aadhaar)) {
                addError("Aadhaar must be 12 digits.");
            }


            var dob = document.getElementById("<%= txtTrdHldrDOB.ClientID %>").value.trim();

            if (dob === "" || dob === "dd/mm/yyyy") {
                addError("Date of Birth is required.");
            } else if (!isValidDateDDMMYYYY(dob)) {
                addError("Invalid Date of Birth (dd/mm/yyyy).");
            }


            // ========== Address ==========
            var address = document.getElementById("<%= txtThrdAddrBuild.ClientID %>").value.trim();
            if (address === "") {
                addError("Address/Building is required.");
            }

            // ========== City ==========
            var city = document.getElementById("<%= txtThrdCity.ClientID %>").value.trim();
            if (city === "") {
                addError("City is required.");
            }

            // ========== PIN ==========
            var pin = document.getElementById("<%= txtThrdPin.ClientID %>").value.trim();
            if (pin === "") {
                addError("PIN code is required.");
            } else if (!/^\d{6}$/.test(pin)) {
                addError("PIN must be 6 digits.");
            }

            // ========== Country ==========
            var country = document.getElementById("<%= ddlThrdCountry.ClientID %>").value;
            if (country === "" || country === null) {
                addError("Please select Country.");
            }

            // ========== Mobile Number ==========
            var mob = document.getElementById("<%= txtTrdMobileNo.ClientID %>").value.trim();
            if (mob === "") {
                addError("Mobile number is required.");
            } else if (!/^\d{10}$/.test(mob)) {
                addError("Mobile number must be 10 digits.");
            }

            // ========== Email ==========
            var email = document.getElementById("<%= txtTrdEmailId.ClientID %>").value.trim();
            if (email === "") {
                addError("Email ID is required.");
            } else {
                var mailFormat = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!mailFormat.test(email)) {
                    addError("Invalid Email format.");
                }
            }

            // ========== PAN Flag ==========
            var panFlag = document.getElementById("<%= ddlPANFlag3rdholder.ClientID %>").value;
            if (panFlag === "" || panFlag === null) {
                addError("Please select PAN Flag.");
            }
            else if (panFlag === "N") {
                addError("PAN is not verified. Please verify PAN before saving.");
            }

            // ========== Financial Status ==========
            var financial = document.getElementById("lstFinancialStatusThirdHolder");
            //alert(financial.selectedIndex);
            if (financial.selectedIndex==0) {
                addError("Please select Financial Status.");
            }

            // ========== FAMILY FLAG VALIDATION (MOBILE) ==========
            var famMobile = document.getElementById("<%= chkTrdFamilyFlagMobile.ClientID %>").checked;
            var mobRelation = document.getElementById("<%= ddlThirdHolderMobileRelation.ClientID %>").value;
            var mobRelationName = document.getElementById("<%= txtThirdHolderMobileName.ClientID %>").value.trim();
            var mobRelationPAN = document.getElementById("<%= txtThirdHolderMobilePAN.ClientID %>").value.trim();
            var mobileNo = document.getElementById("<%= txtTrdMobileNo.ClientID %>").value.trim();

            if (famMobile) {
                // Family Flag = YES
                if (mobRelation === "" || mobRelation === "-" || mobRelation === "SELF") {
                    addError("Additional Holder Mobile Family Flag: Relationship cannot be SELF and is mandatory.");
                }
                if (mobRelationName === "") {
                    addError("Additional Holder Mobile Family Flag: Relation Name is mandatory.");
                }
                if (mobileNo === "") {
                    addError("Additional Holder Mobile Family Flag: Mobile No is mandatory.");
                }
            }


            // ========== FAMILY FLAG VALIDATION (EMAIL) ==========
            var famEmail = document.getElementById("<%= chkTrdFamilyFlagEmail.ClientID %>").checked;
            var email = document.getElementById("<%= txtTrdEmailId.ClientID %>").value.trim();
            var emailRelation = document.getElementById("<%= ddlThirdHolderEmailRelation.ClientID %>").value;
            var emailRelationName = document.getElementById("<%= txtThirdHolderEmailName.ClientID %>").value.trim();

            if (famEmail) {
                // Family Flag = YES
                if (emailRelation === "" || emailRelation === "-" || emailRelation === "SELF") {
                    addError("Additional Holder Email Family Flag: Relationship cannot be SELF and is mandatory.");
                }
                if (emailRelationName === "") {
                    addError("Additional Holder Email Family Flag: Relation Name is mandatory.");
                }
                if (email === "") {
                    addError("Additional Holder Email Family Flag: Email Id is mandatory.");
                }
            }
            var chkTrdFatca = document.getElementById("chkTrdHldrFATCAIncome");
            var trdCountryBirth = document.getElementById("txtTrdHldrFatcaCountryofBirth").value.trim();
            var trdPlaceBirth = document.getElementById("txtTrdHlderFatcaPlaceofBirth").value.trim();
            var trdTinCountry = document.getElementById("txtTrdHldrTINCountry").value.trim();
            var trdTinNo = document.getElementById("txtTrdHldrTINNo").value.trim();
            var trdTinType = document.getElementById("txtTrdHlderTINType").value.trim();
            // ========== THIRD HOLDER FATCA Validation ==========
            if (chkTrdFatca && chkTrdFatca.checked === true) {

                //if (trdCountryBirth === "") {
                //    addError("Third Holder FATCA: Please enter Country of Birth.");
                //}

                //if (trdPlaceBirth === "") {
                //    addError("Third Holder FATCA: Please enter Place of Birth.");
                //}

                if (trdTinCountry === "") {
                    addError("Additional  Holder FATCA: Please enter Country of TIN.");
                }

                if (trdTinNo === "") {
                    addError("Additional Holder FATCA: Please enter TIN Number.");
                }

                if (trdTinType === "") {
                    addError("Addtional Holder FATCA: Please enter TIN Type.");
                }
            }




            if (gErrorHtml !== "") {
                ShowErrorsOnParent(gErrorHtml);

                return false;
            }

            return true;
        }



        function openAddHolderForm() {
            window.open('frmAdditionalHolder.aspx',
                'AddHolderPopup',
                'width=1050,height=800,scrollbars=yes,resizable=yes');
        }



    </script>
</head>

<body>


    <div style="z-index: 1; left: 40px; visibility: visible; width: 95%; position: absolute; top: 10px;">
        <form id="InwardSlips" method="post" runat="server">

            <input style="width: 20px; height: 19px" id="hdnMode" size="1" type="hidden" name="hdnMode"
                runat="server">
            <input style="width: 20px; height: 19px" id="hdnAcctID" size="1" type="hidden" name="hdnAcctID"
                runat="server">
            <input style="width: 20px; height: 19px" id="hdnToken" size="1" type="hidden" name="hdnToken"
                runat="server">
            <input style="width: 20px; height: 19px" id="hdnSerialNumber" size="1" type="hidden" name="hdnSerialNumber"
                runat="server">
            <input id="hdnDPMVersion" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnDPMVersion" runat="server">
            <table width="100%" border="1" cellpadding="6" cellspacing="0" style="border-collapse: collapse;">

                <!-- ======================== HEADER ROW ======================== -->
                <tr style="background-color: #f2f2f2; font-weight: bold;">
                    <td colspan="2">
                        <asp:Label ID="lblTitle" runat="server" Text="Additional Holder Registration"
                            ForeColor="Blue" Font-Bold="True" CssClass="Title"></asp:Label>

                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Width="330px" Visible="false"></asp:Label>


                    </td>
                </tr>


                <tr>
                    <td colspan="2" class="auto-style22">
                        <div style="width: 100%; height: auto;" id="divResult">

                            <asp:Xml ID="XMlViewECSDetails" runat="server" TransformSource="css/ViewAddtionalHolderDetails.xslt"></asp:Xml>

                        </div>

                    </td>
                </tr>
            </table>
            <div>
                <tr>
                    <%--<asp:Button ID="btnAddHolder" runat="server" Text=" + Add New Holder" CssClass="button" OnClick="btnAddHolder_Click" />--%>
                    <asp:Button ID="btnAddHolder" runat="server" Text="+ Add New Holder"
                        CssClass="button" />
                </tr>
            </div>

            <asp:Panel ID="pnlForm" runat="server" Style="display: none;">
                <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                    id="tabContent" border="0">
                    <tbody>

                        <input type="hidden" id="hdnSrNo" name="hdnSrNo" runat="server" />

                        <tr>


                            <td style="text-align: left; white-space: nowrap;">
                                <label for="lstSerialNumber">Select No.</label>

                                <select
                                    id="lstSerialNumber"
                                    name="lstSerialNumber"
                                    tabindex="14"
                                    style="width: 160px; margin-left: 8px;"
                                    runat="server" onchange="document.getElementById('hdnSerialNumber').value = this.value;">
                                    <option value=""></option>
                                </select>
                                <span style="color: red">*</span>
                            </td>


                        </tr>

                        <tr>

                            <td width="45%" align="left">
                                <input id="ckhThrdGetParAddress" tabindex="1" onclick="ckhThrdGetParAddress_Click();" type="checkbox"
                                    name="ckhThrdGetParAddress" runat="server">&nbsp;Get Permanent 
					Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<input id="chkThrdHldrGetCoAddress" tabindex="1" onclick="chkThrdHldrGetCoAddress_Click();"
                        type="checkbox" name="chkThrdHldrGetCoAddress" runat="server">Get 
					Correspondence Address&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>

                            <tr>
                                <td class="Label">UCIC</td>
                                <td>
                                    <asp:TextBox ID="txtThirdHolderUCIC"
                                        runat="server"
                                        MaxLength="10"
                                        CssClass="TextBox"
                                        onkeypress="return AllowOnlyDigits(event);">
                                    </asp:TextBox>
                                </td>
                            </tr>

                            <tr>
                                <td class="Label">Holder KYC Ref No</td>
                                <td>
                                    <asp:TextBox ID="txtThirdHolderkyc"
                                        runat="server"
                                        MaxLength="10"
                                        CssClass="TextBox">
                                
                                    </asp:TextBox>
                                </td>
                            </tr>

                            <tr>
                                <td>Holder&nbsp; Name</td>

                                <td>
                                    <asp:TextBox ID="txtTrdHolderName" TabIndex="15" runat="server" Width="250px" CssClass="InputText"
                                        MaxLength="45" Height="20px"></asp:TextBox>
                                    <font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>PAN No.<br>
                                    <span style="color: red" id="spnThirdHldrPanKraStatus" onkeypress="eventHandler('PAN', '')"></span>

                                </td>
                                <td>
                                    <input id="chkThirdHolderPanNo" tabindex="26" onclick="return OnThirdHolderPanCheck_Click();"
                                        type="checkbox" name="chkThirdHolderPanNo" runat="server"><asp:TextBox onblur="GetKRAStatus('txtTrdPAN','spnThirdHldrPanKraStatus');" ID="txtTrdPAN" TabIndex="27"
                                            runat="server" Width="85px" CssClass="InputText" MaxLength="10" Height="20px" Enabled="False" onkeypress="eventHandler('PAN', '')"> </asp:TextBox><font color="red">*</font>&nbsp;
											<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANTrd" class="inputButton"
                                                tabindex="27" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANTrd" onkeypress="eventHandler('PAN', '')">&nbsp;MAPIN 
											Id&nbsp;
											<asp:TextBox ID="txtTrdMapinId" TabIndex="28" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="9" Height="20px"></asp:TextBox></td>
                            </tr>

                            <%--//byp--%>
                            <tr>

                                <td style="width: 166px" height="24" width="166">PAN Flag</td>
                                <td>
                                    <asp:DropDownList Style="height: 20px" ID="ddlPANFlag3rdholder" onchange="return ddlpanflag_onChange();" TabIndex="7" Width="150" runat="server">
                                    </asp:DropDownList>
                                    <font color="red">*</font>
                                </td>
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
                                <td>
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
                                    &nbsp;&nbsp;&nbsp;</td>
                            </tr>
                            <tr id="trThrdHldrAadharAuthUIDAI">
                                <td>Aadhar Authenticated with UIDAI</td>
                                <td>
                                    <input id="chkThrdHldrAadharAuthUIDAI" tabindex="21" value="" type="checkbox" name="chkThrdHldrAadharAuthUIDAI"
                                        runat="server"></td>
                            </tr>
                            <tr id="trthrdHldrReasonofAdhrNonupdate">
                                <td>Reason for Non-Updation of Aadhar</td>
                                <td>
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
                                <td>
                                    <input id="optThrdHldrMale" tabindex="18" value="optThrdHldrMale" type="radio" name="optThrdHldrGender"
                                        runat="server">&nbsp;Male&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                            <input id="optThrdHldrFemale" tabindex="18" value="optThrdHldrFemale" type="radio" name="optThrdHldrGender"
                                                runat="server">&nbsp;Female&nbsp;
                                            <input id="optThrdHldrNotApplicable" tabindex="18" value="optThrdHldrNotApplicable" checked="true"
                                                type="radio" name="optThrdHldrGender" runat="server">Transgender</td>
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
                                <td style="width: 80px">Holder DOB</td>
                                <td>
                                    <input class="InputText" id="txtTrdHldrDOB" style="width: 78px; height: 20px" tabindex="30" placeholder="dd/mm/yyyy"
                                        maxlength="10" size="7" onkeydown="date_onkeydown()" value="dd/mm/yyyy" name="txtTrdHldrDOB" runat="server">

                                    <span style="color: red">*</span>
                                </td>
                            </tr>

                            <tr>
                                <td style="height: 17px">Address/Bldg</td>
                                <td style="height: 17px">
                                    <asp:TextBox ID="txtThrdAddrBuild" TabIndex="17" runat="server" Width="250px" CssClass="InputText"
                                        MaxLength="36" Height="20px"></asp:TextBox>

                                    <font color="red">*</font>
                                </td>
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
                                        MaxLength="36" Height="20px"></asp:TextBox><asp:DropDownList Style="display: none; height: 20px" ID="ddlThrdCity" TabIndex="20" Width="150" runat="server"></asp:DropDownList><font color="red">*</font>&nbsp;Pin&nbsp;
											<asp:TextBox ID="txtThrdPin" TabIndex="21" onkeypress="return isDigit(String.fromCharCode(event.keyCode || event.which));" runat="server" Width="77px" CssClass="inputtext" MaxLength="6"
                                                Height="20px"></asp:TextBox>

                                    <font color="red">*</font>
                                </td>
                            </tr>
                            <tr class="pmlaSupport">
                                <td style="width: 80px">
                                    <label for="ddlThrdCountry">Country</label>
                                </td>
                                <td>
                                    <asp:DropDownList Style="height: 20px" ID="ddlThrdCountry" TabIndex="21" Width="150" runat="server"></asp:DropDownList>
                                    <font color="red">*</font>
                                </td>


                            </tr>
                            <tr>
                                <td style="height: 17px">Phone</td>
                                <td style="height: 17px">
                                    <asp:TextBox ID="txtThrdPhone" TabIndex="22" runat="server" Width="175px" CssClass="InputText"
                                        MaxLength="24" Height="20px" onkeypress="eventHandler('NUMBER','')"></asp:TextBox>

                                    <%--<FONT color="red">*</FONT>--%>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 80px">Family Flag for Mobile
                                </td>
                                <td>
                                    <input id="chkTrdFamilyFlagMobile" tabindex="9" type="checkbox" name="chkTrdFamilyFlagMobile"
                                        runat="server">
                                </td>

                            </tr>
                            <tr>
                                <td>Mobile Phone</td>
                                <td>&nbsp;<asp:TextBox ID="txtisdcode3holder" Style="width: 40px; height: 20px" TabIndex="9"
                                    value="91" name="txtISDCode" runat="server"></asp:TextBox>&nbsp;

                                            <input class="InputButton" id="btntrdmobholder" style="width: 20px; height: 20px"
                                                onclick="btntrdmobholder_onclick()"
                                                tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server">



                                    <asp:TextBox ID="txtTrdMobileNo" TabIndex="23" runat="server"
                                        CssClass="InputText" MaxLength="13"
                                        Height="20px"
                                        onkeypress="return AllowOnlyDigits(event);"
                                        onchange="OnSMSFlagChange('txtTrdMobileNo',chkTrdSMSFlag)">
                                 
                                    </asp:TextBox>
                                    <span style="color: red">*</span>&nbsp;SMS<input id="chkTrdSMSFlag" tabindex="24" onclick="OnSMSFlagChange('txtTrdMobileNo', this)"
                                        type="checkbox" name="Checkbox1" runat="server">
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 80px">Mobile Relationship
                                </td>
                                <td>
                                    <asp:DropDownList Style="height: 20px" ID="ddlThirdHolderMobileRelation" TabIndex="7" Width="150"
                                        runat="server" onkeypress="eventHandler('PAN', '')">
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
                                        MaxLength="10" Height="20px" Enabled="true" onkeypress="eventHandler('PAN', '')"></asp:TextBox>

                                    <%--                                    <FONT color="red">*</FONT>--%>
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 80px">Family Flag for Email
                                </td>
                                <td>

                                    <input id="chkTrdFamilyFlagEmail" tabindex="9" type="checkbox" name="chkTrdFamilyFlagEmail"
                                        runat="server">
                                </td>
                            </tr>
                            <tr>
                                <td>EMail Id</td>
                                <td>
                                    <asp:TextBox ID="txtTrdEmailId" TabIndex="25" runat="server" Width="250px" CssClass="inputtext"
                                        MaxLength="50" Height="20px"></asp:TextBox>

                                    <font color="red">*</font>
                                </td>
                            </tr>
                            <tr>
                                <td>Alternate EMail Id</td>
                                <td>

                                    <asp:TextBox ID="txtAlternateThirdHolderEmail" TabIndex="26" runat="server" Width="250px" CssClass="inputtext"
                                        MaxLength="50" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td class="auto-style23">Email Relationship
                                </td>
                                <td class="auto-style24">

                                    <asp:DropDownList Style="height: 20px" ID="ddlThirdHolderEmailRelation" TabIndex="7" Width="150" runat="server"></asp:DropDownList>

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
                                        MaxLength="10" Height="20px" Enabled="true" onkeypress="eventHandler('PAN', '')"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 21px">Financial Status</td>
                                <td style="height: 21px">

                                    <select style="width: 176px" id="lstFinancialStatusThirdHolder" tabindex="12" onchange=""
                                        name="lstFinancialStatusThirdHolder" runat="server">
                                        <option selected></option>
                                    </select>
                                    <font color="red">*</font>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <p align="left">No Email Download To RTA</p>
                                </td>
                                <td>
                                    <input id="chkThirdEmailRTA" tabindex="25" checked type="checkbox" name="chkThirdEmailRTA"
                                        runat="server"></td>
                            </tr>
                            <!-- FATCA Details Section - Add this after the "No Email Download To RTA" row -->
                            <tr>
                                <td>
                                    
                                </td>
                            </tr>
                </table>
                <table style="width: 100%; margin-top: 10px;" id="tblThirdHldrfatcainfo">
    <tr>
        <td><strong>Holder FATCA Details</strong></td>
    </tr>
    <tr>
        <td>
            <input id="chkTrdHldrFATCAIncome" tabindex="27" type="checkbox"
                name="chkTrdHldrFATCAIncome" runat="server"
                onclick="ThirdHldrFatcaDetailsShowHide()">
            <label for="chkTrdHldrFATCAIncome">
                Tax Resident of any country other than India?
            </label>
        </td>
    </tr>
</table>

<table style="display: none; width: 100%;" id="tblThirdHldrfatcaDetail">
    <tr>
        <td style="width: 25%;">
            <label id="lblTrdHldrFatcaCountryofBirth">Country of Birth</label>
        </td>
        <td style="width: 25%;">
            <asp:TextBox ID="txtTrdHldrFatcaCountryofBirth" TabIndex="28"
                runat="server" Width="128px" CssClass="InputText"
                MaxLength="50" Height="20px"></asp:TextBox>
        </td>
        <td style="width: 25%;">
            <label id="lblTrdHlderFatcaPlaceofBirth">Place of Birth</label>
        </td>
        <td style="width: 25%;">
            <asp:TextBox ID="txtTrdHlderFatcaPlaceofBirth" TabIndex="29"
                runat="server" Width="128px" CssClass="InputText"
                MaxLength="50" Height="20px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>
            <label id="lblTrdHldrTINCountry">Country of TIN</label>
        </td>
        <td>
            <asp:TextBox ID="txtTrdHldrTINCountry" TabIndex="30"
                runat="server" Width="128px" CssClass="InputText"
                MaxLength="50" Height="20px"></asp:TextBox>
            <font color="red">*</font>
        </td>
        <td>
            <label id="lblTrdHldrTINNo">TIN No.</label>
        </td>
        <td>
            <asp:TextBox ID="txtTrdHldrTINNo" TabIndex="31"
                runat="server" Width="128px" CssClass="InputText"
                MaxLength="30" Height="20px"></asp:TextBox>
            <font color="red">*</font>
        </td>
    </tr>
    <tr>
        <td>
            <label id="lblTrdHlderTINType">TIN Type</label>
        </td>
        <td>
            <asp:TextBox ID="txtTrdHlderTINType" TabIndex="32"
                runat="server" Width="128px" CssClass="InputText"
                MaxLength="30" Height="20px"></asp:TextBox>
            <font color="red">*</font>
        </td>
        <td colspan="2"></td>
    </tr>
</table>
                <!-- End -->
                </td>
                        </tr>
                <table style="width: 100%;">
                    <tr>
                        <td style="text-align: right; padding-right: 5px;">
                            <input id="cmdSave"
                                tabindex="19"
                                onclick="return ValidateThirdHolder();"
                                value="Save"
                                type="submit"
                                runat="server" />

                            <input id="cmdUpdate"
                                tabindex="19"
                                onclick="return ValidateThirdHolder();"
                                value="Update"
                                type="submit"
                                runat="server" />

                            <input id="cmdCancel"
                                tabindex="19"
                                onclick="return ValidateThirdHolder();"
                                value="Delete"
                                type="submit"
                                runat="server" />
                        </td>
                    </tr>
                </table>
                </tbody>
           </table>

     
                     
            </asp:Panel>
            </tr>
                
                

            </table>

        </form>
    </div>

</body>
</html>


