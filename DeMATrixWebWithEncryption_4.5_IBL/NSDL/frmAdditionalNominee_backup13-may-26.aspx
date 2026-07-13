<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmAdditionalNominee.aspx.cs" Inherits="eDPBOS.NSDL.frmAdditionalNominee" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Additional Nominee Registration</title>
    <style>
        xml, XML, Xml {
            display: none !important;
            visibility: hidden !important;
            opacity: 0 !important;
            position: absolute !important;
            left: -9999px !important;
        }


    </style>
    <meta name="vs_showGrid" content="True">
<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
<meta name="CODE_LANGUAGE" content="C#">
<meta name="vs_defaultClientScript" content="JavaScript">
<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">

<link rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
<link rel="stylesheet" type="text/css" href="css/menu.css">
<link rel="stylesheet" type="text/css" href="css/tabsheet.css">

<script language="Javascript" src="../core/scripts/DefaultValues.js"></script>
<script language="Javascript" src="../Core/scripts/util.js"></script>
<script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
<script language="Javascript" src="Scripts/IndividualAccnt.js"></script>
<script language="Javascript" src="scripts/validations.js"></script>
<script language="Javascript" src="../core/scripts/menu.js"></script>


<!-- NSDL Specific Scripts (different module, not duplicates) -->
<script language="Javascript" src="../NSDL/scripts/util.js"></script>
<script language="Javascript" src="../NSDL/scripts/validations.js"></script>

    

    <script language="Javascript">

        


        
            


        function validateTotalNomineeShareIsNotZero() {

            var total = 0;

            // first 3 nominees (adjust IDs if different)
            var s1 = window.parent.document.getElementById("txtFirstNomineeSharePercentage");
            var s2 = window.parent.document.getElementById("txtSecondNomineeSharePercentage");
            var s3 = window.parent.document.getElementById("txtThirdNomineeSharePercentage");

            if (s1) total += parseFloat(s1.value) || 0;
            if (s2) total += parseFloat(s2.value) || 0;
            if (s3) total += parseFloat(s3.value) || 0;
            for (var i = 4; i <= 10; i++) {
                //var hdn = window.parent.document.getElementById("hdnNominee" + i + "SharePercentage");
                var hdn = document.getElementById("hdnNominee" + i + "SharePercentage");
                if (hdn) {
                    total += parseFloat(hdn.value) || 0;
                }
            }

            if (total > 100) {
                var serror = "Total nominee share percentage must be 100. Current total percentage : " + total;
                addError(serror);
                
                return false;
            }
            return true;
        }

        function ToggleThirdNomineeShareStar() {

            // get parent checkbox using window.parent
            var chk = window.parent.document.getElementById("chkSharePercentageEqualityFlag");

            var star = document.getElementById("spnThirdNomineeShareStar");

            if (!chk || !star) return;

            if (chk.checked) {
                star.style.display = "none";   // hide star
            } else {
                star.style.display = "inline"; // show star
            }
        }

        window.onload = ToggleThirdNomineeShareStar;


        function datemasking(e) {
            e = e || window.event;                   // IE compatible
            var key = e.keyCode || e.which;          // Get key code

            // Allow: digits 0-9
            if (key >= 48 && key <= 57) return true;

            // Allow: slash (/) and hyphen (-)
            if (key == 47 || key == 45) return true;

            // Block everything else
            e.keyCode = 0;
            return false;
        }



        function CopyLocalAddressToNominee3() {
            if (document.all("chkCopyToNG3Address").checked) {
                document.all("txtThirdNomineeAddress1").value
                    = window.parent.document.all("txtLAddress1").value;
                document.all("txtThirdNomineeAddress2").value
                    = window.parent.document.all("txtLAddress2").value;
                document.all("txtThirdNomineeAddress3").value
                    = window.parent.document.all("txtLAddress3").value;
                document.all("txtThirdNomineeAddress4").value
                    = window.parent.document.all("txtLAddress4").value;
                document.all("txtThirdNomineePin").value
                    = window.parent.document.all("txtLPIN").value;
                document.getElementById("txtThirdNomineeMobileNo").value = window.parent.document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtThirdNomineeEmailId").value = window.parent.document.getElementById("txtEmail").value;
                document.getElementById("txtThirdNomineeFax").value = window.parent.document.getElementById("txtLFax").value;
                document.getElementById("txtThirdNomineePhoneNo").value = window.parent.document.getElementById("txtLPhone").value;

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

        function maskDOB(input) {
            var v = input.value;

            // Automatically add slashes
            if (v.length == 2 || v.length == 5) {
                input.value = v + "/";
            }

            // Allow only numbers and slash
            input.value = input.value.replace(/[^0-9\/]/g, '');
        }

        function cmdAddNewNominee_onClick() {
            var tblnominee3 = document.all("tblnominee3");
            tblnominee3.style.display = "inline";
            return true;
        }

        function getErrorTable() {
            return document.getElementById("Tblerror");
        }

        function clearSummary() {
            var tbl = getErrorTable();
            if (!tbl) return;

            // Remove all existing rows (IE-friendly)
            while (tbl.rows.length > 0) {
                tbl.deleteRow(0);
            }
        }


        // global error collector
        var gErrorHtml = "";

        // clear previous errors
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
        function addError(msg) {
            //window.parent.populateErrorTable(msg);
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

        function ddlThrdNomineeGrdCountry_onchange() {

            if (document.all("ddlThrdNomineeGrdCountry").value == "356") {
                document.all("ddlThrdNomineeGrdState").value = "27";
                document.all("ddlThrdNomineeGrdState").disabled = false;
            }
            else {
                document.all("ddlThrdNomineeGrdState").value = " ";
                document.all("ddlThrdNomineeGrdState").disabled = true;
            }
            
                    
               
        }


        function btntxtThirdMinorNomineeGuardianIsdCode_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdMinorNomineeGuardianIsdCode").value = retVal.ISDCode;
            }
        }

        function btnThirdfNomineeISDCode_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameMobileHolder.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdfNomineeISDCode").value = retVal.ISDCode;
            }
        }


        function txtThirdMinorNomineeGuardianAddr4_onChange() {
            if (!ValidateName(document.all("txtThirdMinorNomineeGuardianAddr4").value)) {
                alert("Invalid Guardian City");
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = "";
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").focus();
            }
        }

        function GetKRAStatus(sourcectrlname, targetctrlname) {
            //document.all(targetctrlname).value = "";
            //if (document.all(sourcectrlname).value != "") {
            //    var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');
            //    if (KeyValue.toString().toUpperCase() == "TRUE")
            //        GET_DECRIPTION_FOR_CODE('', 'GETKYCSTATUS', document.all(sourcectrlname).value, targetctrlname + ',null,null');
            //}
            var src = document.all(sourcectrlname);
            var tgt = document.all(targetctrlname);

            // If controls are missing, just exit
            if (!src || !tgt) return;

            // Clear target – if it's span/label, use innerHTML
            if (typeof tgt.value !== "undefined")
                tgt.value = "";
            else
                tgt.innerHTML = "";

            // No PAN entered → nothing to do
            if (!src.value)
                return;

            // Read key
            var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');

            // ✅ SAFETY: if setting is missing, just skip calling KRA
            if (KeyValue && (KeyValue + '').toUpperCase() == "TRUE") {
                GET_DECRIPTION_FOR_CODE(
                    '',
                    'GETKYCSTATUS',
                    src.value,
                    targetctrlname + ',null,null'
                );
            }
        }


        function txtPAN_onChange(mCtrl) {
            

            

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
            return true;
        }


        function chkThirdNomineeIsMinor_onclick(isMinorFlagthird) {
            

            if (isMinorFlagthird == true) {

                document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";
                document.all("txtThirdNomineeDob").disabled = false;

                var chkMinorCtrl = document.all("chkMinor");
                if (chkMinorCtrl && chkMinorCtrl.checked == true)
                    document.all("chkFirstThirdGuardianSameFlag").disabled = false;

                document.all("ChkFirstNomineeIncapacitationFlag").disabled = true;
                document.all("ChkFirstNomineeIncapacitationFlag").checked = false;

            }
            else {

                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
                document.all("txtThirdNomineeDob").disabled = true;
                document.all("chkFirstThirdGuardianSameFlag").checked = false;
                document.all("chkFirstThirdGuardianSameFlag").disabled = true;
                document.all("ChkFirstNomineeIncapacitationFlag").disabled = false;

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
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = window.parent.document.all("txtLAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = window.parent.document.all("txtLAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = window.parent.document.all("txtLAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = window.parent.document.all("txtLAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = window.parent.document.all("txtLPIN").value;
                document.getElementById("txtThirdMinorNomineeGuardianMobile").value = window.parent.document.getElementById("txtFstMobileNo").value;
                document.getElementById("txtThirdMinorNomineeGuardianEmail").value = window.parent.document.getElementById("txtEmail").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = window.parent.document.getElementById("txtLFax").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = window.parent.document.getElementById("txtLPhone").value;

            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 2) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = window.parent.document.all("txtFAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = window.parent.document.all("txtFAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = window.parent.document.all("txtFAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = window.parent.document.all("txtFAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = window.parent.document.all("txtFZIP").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = window.parent.document.getElementById("txtFPhone").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = window.parent.document.getElementById("txtFFax").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 3) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = window.parent.document.all("txtNGAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = window.parent.document.all("txtNGAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = window.parent.document.all("txtNGAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = window.parent.document.all("txtNGAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = window.parent.document.all("txtNGZIP").value;
                document.getElementById("txtThirdMinorNomineeGuardianMobile").value = window.parent.document.getElementById("txtFirstNomineeMobileNo").value;
                document.getElementById("txtThirdMinorNomineeGuardianEmail").value = window.parent.document.getElementById("txtFirstNomineeEmailId").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = window.parent.document.getElementById("txtFirstNomineeFax").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = window.parent.document.getElementById("txtFirstNomineePhoneNo").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 4) {
                document.getElementById("txtThirdMinorNomineeGuardianAddr1").value = window.parent.document.all("txtSecondNomineeAddress1").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr2").value = window.parent.document.all("txtSecondNomineeAddress2").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr3").value = window.parent.document.all("txtSecondNomineeAddress3").value;
                document.getElementById("txtThirdMinorNomineeGuardianAddr4").value = window.parent.document.all("txtSecondNomineeAddress4").value;
                document.getElementById("txtThirdMinorNomineeGuardianPin").value = window.parent.document.all("txtSecondNomineePin").value;
                document.getElementById("txtThirdMinorNomineeGuardianMobile").value = window.parent.document.getElementById("txtSecondNomineeMobileNo").value;
                document.getElementById("txtThirdMinorNomineeGuardianEmail").value = window.parent.document.getElementById("txtSecondNomineeEmailId").value;
                document.getElementById("txtThirdMinorNomineeGuardianFax").value = window.parent.document.getElementById("txtSecondNomineeFax").value;
                document.getElementById("txtThirdMinorNomineeGuardianPhone").value = window.parent.document.getElementById("txtSecondNomineePhoneNo").value;

            }


        }

        function RequireBankAccNo() {
            //if (document.all("txtFirstNomineeBankCode").value.toString() != "") {
            //    document.all("spnFirstNomineeBankAcctNo").style.display = "inline";
            //}
            //else {
            //    document.all("spnFirstNomineeBankAcctNo").style.display = "none";
            //}

            //if (document.all("txtSecondNomineeBankCode").value.toString() != "") {
            //    document.all("spnSecondNomineeBankAcctNo").style.display = "inline";
            //}
            //else {
            //    document.all("spnSecondNomineeBankAcctNo").style.display = "none";
            //}

            if (document.all("txtThirdNomineeBankCode").value.toString() != "") {
                document.all("spnThirdNomineeBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnThirdNomineeBankAcctNo").style.display = "none";
            }

            if (document.all("txtThirdNomineeBankCode").value.toString() != "") {
                document.all("spnThirdNomineeBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnThirdNomineeBankAcctNo").style.display = "none";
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

 

        function DisableSharePercentEqualityFlag_onChange() {
            ToggleThirdNomineeShareStar();
            if (document.all("txtThirdNomineeSharePercentage").value != "") {
                //document.all("chkSharePercentageEqualityFlag").disabled = true;

            }
            else {
                //document.all("chkSharePercentageEqualityFlag").disabled = false;
            }
        }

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


        function ddlThirdfNomineeCountry_onchange() {

            if (document.all("ddlThirdfNomineeCountry").value == "356") {
                document.all("ddlThirdfNomineeState").value = "27";
                document.all("ddlThirdfNomineeState").disabled = false;
            }
            else {
                document.all("ddlThirdfNomineeState").value = " ";
                document.all("ddlThirdfNomineeState").disabled = true;
            }
            
                    
                
        }


        function txtThirdNomineeAddress4_onChange() {
            if (!ValidateName(document.all("txtThirdNomineeAddress4").value)) {
                alert("Invalid Nominee City");
                document.getElementById("txtThirdNomineeAddress4").value = "";
                document.getElementById("txtThirdNomineeAddress4").focus();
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


        function validateDates() {
            sDateErrors = "";
            
            
            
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

        function cmd_DisplayErrDialog_onclick() {

            var errDlg = document.all("Tblerror");
            if (errDlg.style.display == "none")
                errDlg.style.display = "inline";
            else
                errDlg.style.display = "none";
            //	showPopupErrorDialog();		
        }

        function clearErrorTable() {
            var oTable;
            oTable = document.all("Tblerror");
            for (curr_row = oTable.rows.length - 1; curr_row >= 0; curr_row--) {
                oTable.deleteRow(curr_row);
            }
        }

        //function cmdSave_onClick() {
        //   // alert('Hi');
        //}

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


        //function populateErrorTable(sErrMsg) {
        //    var newErrorRow;
        //    var newErrorCell;
        //    var oTable;
        //    oTable = document.all("Tblerror");
        //    var innrHtml = "";
        //    innrHtml = "<font color=red size=1>" + sErrMsg + "</font>";
        //    if (isNewValidation(innrHtml)) {
        //        newErrorRow = oTable.insertRow();
        //        newErrorCell = newErrorRow.insertCell();
        //        newErrorCell.innerHTML = innrHtml;
        //    }
        //    IsValidEntryForm = false;
        //}


        // ------------------ Helper: Empty Check ------------------
        function isEmpty(v) {
            return v == null || v.trim() === "";
        }

        // ------------------ Helper: Popup Error ------------------
        function showError(msg) {
            alert(msg);
            return false;
        }

        // ------------------ Helper: Validate DD/MM/YYYY ------------------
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

        
        function ValidateNominee() {

           

            var hasError = false;

            // local wrapper so we track if any errors exist
            function addLocalError(msg) {
                hasError = true;
                addError(msg);     // this writes to Tblerror
            }

            // ========== SERIAL NUMBER ==========
            var serial = document.getElementById("<%= hdnSerialNumber.ClientID %>").value;

            if (isEmpty(serial))
                addLocalError("Select No. cannot be blank.");


            // ========== NAME ==========
            var name = document.getElementById("<%= txtThirdNomineeName.ClientID %>").value;
            if (isEmpty(name)) addLocalError("NOMINEE : Name required");
            else if (!/^[A-Za-z ]+$/.test(name)) addLocalError("Nominee Name must contain alphabets only.");

            // ========== ADDRESS ==========
            if (isEmpty(document.getElementById("<%= txtThirdNomineeAddress1.ClientID %>").value))
                addLocalError("NOMINEE : Address/Bldg field Required");

            if (isEmpty(document.getElementById("<%= txtThirdNomineeAddress4.ClientID %>").value))
                addLocalError("NOMINEE : City field Required");

            // ========== PIN ==========
            var pin = document.getElementById("<%= txtThirdNomineePin.ClientID %>").value;
            if (isEmpty(pin)) addLocalError("NOMINEE : PIN field is required");
            else if (!/^\d{6}$/.test(pin)) addLocalError("NOMINEE : PIN field must be 6 digit");

            // ========== COUNTRY ==========
            var country = document.getElementById("<%= ddlThirdfNomineeCountry.ClientID %>").value;
            if (isEmpty(country)) addLocalError("NOMINEE: Country Required");

            if (document.all("ddlThirdfNomineeState").value.trim().toString() == "" || document.all("ddlThirdfNomineeState").value.toString() == "-1" || document.all("ddlThirdfNomineeState").value.toString() == "0") {
                if (document.all("ddlThirdfNomineeCountry").value == "356") {
                    sErrMsg = "NOMINEE: State Required";
                    addLocalError(sErrMsg);
                }
            }

            // ========== MOBILE ==========
            var mobile = document.getElementById("<%= txtThirdNomineeMobileNo.ClientID %>").value;
            if (isEmpty(mobile)) addLocalError("NOMINEE: MobileNo Required");
            else if (document.all("txtThirdNomineeMobileNo").value.length > 10 && document.all("txtThirdfNomineeISDCode").value == 91) addLocalError("Address :Invalid Mobile No. Please Enter atleast 10 digit mobile no.");
            else if (document.all("txtThirdNomineeMobileNo").value.length < 10 && document.all("txtThirdfNomineeISDCode").value == 91) addLocalError("Invalid Mobile No. Please Enter atleast 10 digit mobile no.");
            // ========== EMAIL ==========
            var email = document.getElementById("<%= txtThirdNomineeEmailId.ClientID %>").value;
            if (isEmpty(email)) addLocalError("NOMINEE: Email Id Required");
            else {
                var mailFormat = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!mailFormat.test(email))
                    addLocalError("Invalid Email format.");
            }

            

            // ========== AADHAR ==========
            var aadhaar = document.getElementById("<%= txtThirdNomineeAadhar.ClientID %>").value;
            if (!isEmpty(aadhaar) && !/^\d{12}$/.test(aadhaar))
                        addLocalError("NOMINEE :  Adhar card No should be 12 digit.");




            if (!window.parent.document.getElementById("chkSharePercentageEqualityFlag").checked) {
                var share = document.getElementById("<%= txtThirdNomineeSharePercentage.ClientID %>").value;

                if (isEmpty(share) || share == 0) {
                    hasError = true;
                    addLocalError("Nominee Share Percentage Should Be Greater than Zero");
                }
                else if (share > 100) {
                    
                    
                        addLocalError("Nominee Share Percentage Should Be Less than 100");
                    
                }
            }
            if (window.parent.document.getElementById("chkSharePercentageEqualityFlag").checked == true) {
                var share = document.getElementById("<%= txtThirdNomineeSharePercentage.ClientID %>").value;  
                if (document.getElementById("<%= txtThirdNomineeSharePercentage.ClientID %>").value != "") {
                    sErrMsg = "Nominee Share Percentage should not be required as the Share Equality flag is checked.";
                    addLocalError(sErrMsg);
                }
            }
            

            // ========== PAN ==========
    var chkPan = document.getElementById("<%= chkThirdNomineePanNo.ClientID %>").checked;
    var pan = document.getElementById("<%= txtThirdNomineePan.ClientID %>").value;

    if (chkPan) {
        if (isEmpty(pan)) addLocalError("PAN No. is required.");
        else if (document.all("txtThirdNomineePan").value.length != 10)
            addLocalError("NOMINEE: Invalid PAN no");
            }
            //if (!/^[A-Z]{5}[0-9]{4}[A-Z]$/.test(pan.toUpperCase()))
            //addLocalError("NOMINEE: Invalid PAN no");
            //}

            if (document.all("ddlThirdNomineeRelationshipCode").value.toString() == "" ||
                document.all("ddlThirdNomineeRelationshipCode").value.toString() == "-1") {

                addLocalError("NOMINEE : Relation required ");

            }

    // ========== DOB IF MINOR ==========
    var minor = document.getElementById("<%= chkThirdNomineeIsMinor.ClientID %>").checked;
    var dob = document.getElementById("<%= txtThirdNomineeDob.ClientID %>").value;

    if (minor) {
        if (isEmpty(dob) || dob === "dd/mm/yyyy")
            addLocalError("NOMINEE : DOB Required");
        else if (!isValidDateDDMMYYYY(dob))
            addLocalError("Nominee :  Date Of Birth format");
    }

    // ========== BANK ACCOUNT NUMBER ==========
    var bankAcct = document.getElementById("<%= txtThirdNomineeBankAcctNo.ClientID %>").value;
    //if (isEmpty(bankAcct))
    //    addLocalError("NOMINEE: Bank Account Number required");
    if (document.all("txtThirdNomineeBankCode").value.toString() != "") {
        if (document.all("txtThirdNomineeBankAcctNo").value.toString() == "") {
             sErrMsg = "NOMINEE: Bank Account Number required ";
             addLocalError(sErrMsg);
        }
    }
   

            // ========== SHARE % ==========

    <%--var share = document.getElementById("<%= txtThirdNomineeSharePercentage.ClientID %>").value;
    if (!isEmpty(share) && (isNaN(share) || share < 0 || share > 100))
        addLocalError("Nominee Share Percentage Should Be Greater than Zero");--%>

            // ---------------- FINAL CHECK ----------------
    if (document.all("txtThirdNomineePan").value.toString() == "" && document.all("txtThirdNomineeAadhar").value.toString() == "" && document.all("txtThirdNomineeDrivingLicense").value.toString() == "" && document.all("txtThirdNomineePassport").value.toString() == "") {

         sErrMsg = "NOMINEE: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
        addLocalError(sErrMsg);

    }
            if (hasError) {
                return false;   // important: NO alert here
            }
            return true;
        }

        function ValidateGuardianSection() {

            var hasError = false;

            function addLocalError(msg) {
                hasError = true;
                addError(msg);
            }

            var isValid = true;

            // Guardian Name
            var name = document.getElementById("<%= txtThirdMinorNomineeGuardianName.ClientID %>").value;
            if (isEmpty(name)) {
                // from file: " MINOR NOMINEE : Name required "
                addLocalError(" MINOR NOMINEE : Guardian Name required ");
                isValid = false;
            }

            // Address 1
            var a1 = document.getElementById("<%= txtThirdMinorNomineeGuardianAddr1.ClientID %>").value;
            if (isEmpty(a1)) {
                // from file: " MINOR NOMINEE : Address/Bldg required "
                addLocalError(" MINOR NOMINEE : Address/Bldg required ");
                isValid = false;
            }

            // City
            var a4 = document.getElementById("<%= txtThirdMinorNomineeGuardianAddr4.ClientID %>").value;
            if (isEmpty(a4)) {
                // from file: " MINOR NOMINEE : City field Required "
                addLocalError(" MINOR NOMINEE : City field Required ");
                isValid = false;
            }

            // PIN
            var pin = document.getElementById("<%= txtThirdMinorNomineeGuardianPin.ClientID %>").value;
            if (isEmpty(pin)) {
                addLocalError(" MINOR NOMINEE : PIN field is required ");
                isValid = false;
            } else if (isNaN(document.all("txtThirdMinorNomineeGuardianPin").value.toString().trim())) {
                addLocalError(" MINOR NOMINEE: Guardian Address PIN must be numeric");
                isValid = false;
            }

            // ISD Code  (no direct guardian-ISD message in file, keep your text)
            var isd = document.getElementById("<%= txtThirdMinorNomineeGuardianIsdCode.ClientID %>").value;
            if (!isEmpty(isd) && !/^\d{1,3}$/.test(isd)) {
                addLocalError("Guardian ISD Code must be numeric (1–3 digits).");
                isValid = false;
            }

            // Mobile  (guardian-specific text not present; keep your own)
            var mob = document.getElementById("<%= txtThirdMinorNomineeGuardianMobile.ClientID %>").value;
            if (!isEmpty(mob) && !/^\d{10,13}$/.test(mob)) {
                addLocalError("Guardian Mobile number must be 10–13 digits.");
                isValid = false;
            }

            // Phone
            var phone = document.getElementById("<%= txtThirdMinorNomineeGuardianPhone.ClientID %>").value;
            if (!isEmpty(phone) && !/^\d{6,15}$/.test(phone)) {
                addLocalError("Guardian Phone number must be 6–15 digits.");
                isValid = false;
            }

            // Fax
            var fax = document.getElementById("<%= txtThirdMinorNomineeGuardianFax.ClientID %>").value;
    if (!isEmpty(fax) && !/^\d{6,15}$/.test(fax)) {
        addLocalError("Guardian Fax must be 6–15 digits.");
        isValid = false;
    }

    // Email (no dedicated guardian-email message in file, keep generic)
    var email = document.getElementById("<%= txtThirdMinorNomineeGuardianEmail.ClientID %>").value;
    if (!isEmpty(email)) {
        var mailFormat = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!mailFormat.test(email)) {
            addLocalError("Invalid Guardian Email format.");
            isValid = false;
        }
    }

    // Aadhaar
    var aad = document.getElementById("<%= txtThirdMinorNomineeGuardianAadhar.ClientID %>").value;
    if (!isEmpty(aad) && !/^\d{12}$/.test(aad)) {
        // from file: "Guardian: Adhar card No should be 12 digit."
        addLocalError("Guardian: Adhar card No should be 12 digit.");
        isValid = false;
    }

    // Vault Reference
    var vault = document.getElementById("<%= txtThirdMinorNomineeGuardianVaultRefNo.ClientID %>").value;
    if (!isEmpty(vault) && vault.length < 5) {
        // using file text for guardian vault ref:
        // "Nominee Detail :Adhar vault ref. Number for Thired Nominee Guardian is Required"
        addLocalError("Nominee Detail :Adhar vault ref. Number for Thired Nominee Guardian is Required");
        isValid = false;
    }

    // PAN
    var panChecked = document.getElementById("<%= ChkThrdNomineeGrdPan.ClientID %>").checked;
    var pan = document.getElementById("<%= txtThirdMinorNomineeGuardianPan.ClientID %>").value;

    if (panChecked) {
        if (isEmpty(pan)) {
            // no exact “Guardian PAN required” in file – keep your intent
            addLocalError("Guardian PAN No. is required.");
            isValid = false;
        } else if (document.all("txtThirdMinorNomineeGuardianPan").value.length != 10) {
            // from file: " MINOR NOMINEE : Invalid PAN no "
            addLocalError(" MINOR NOMINEE : Invalid PAN no ");
            isValid = false;
        }
    }

    // Country
    var country = document.getElementById("<%= ddlThrdNomineeGrdCountry.ClientID %>").value;
    if (isEmpty(country) || country === "0") {
        // from file: " MINOR NOMINEE: Country Required"
        addLocalError(" MINOR NOMINEE: Country Required");
        isValid = false;
    }

    // State (still commented – but correct message from file added)
    <%-- 
    var state = document.getElementById("<%= ddlThrdNomineeGrdState.ClientID %>").value;
    if (isEmpty(state)) {
        // from file: " MINOR NOMINEE: State Required"
        addLocalError(" MINOR NOMINEE: State Required");
        isValid = false;
    }
    --%>
            if (document.all("ddlThrdNomineeGrdState").value.trim().toString() == "" || document.all("ddlThrdNomineeGrdState").value.toString() == "-1" || document.all("ddlThrdNomineeGrdState").value.toString() == "0") {
                if (document.all("ddlThrdNomineeGrdCountry").value == "356") {
                    sErrMsg = "MINOR NOMINEE: State Required";
                    addLocalError(sErrMsg);
                }
            }
            if (hasError) return false;
            return true;
        }

        function setHiddenShareForCurrentSerial() {

            var serial = parseInt(document.getElementById("<%= hdnSerialNumber.ClientID %>").value, 10);
            var share = document.getElementById("<%= txtThirdNomineeSharePercentage.ClientID %>").value;

            if (serial >= 4 && serial <= 10) {
                //var hdn = window.parent.document.getElementById("hdnNominee" + serial + "SharePercentage");
                var hdn = document.getElementById("hdnNominee" + serial + "SharePercentage");
                if (hdn) {
                    hdn.value = share;
                    //alert("hdnNominee" + serial + "SharePercentage : " + share);
                }
            }
        }


        function cmdSave_onClick() {

           

            // 1) clear previous errors
            clearErrors();
            setHiddenShareForCurrentSerial();
            var overallValid = true;

            // 2) run nominee validation
            if (!ValidateNominee()) {
                overallValid = false;
            }

            // 3) if minor, run guardian validation
            var isMinor = document.getElementById("<%= chkThirdNomineeIsMinor.ClientID %>").checked;
            if (isMinor) {
                if (!ValidateGuardianSection()) {
                    overallValid = false;
                }
            }
            
            // 4) if any errors, show them on parent and cancel submit
            if (!overallValid) {
                if (gErrorHtml !== "") {
                    ShowErrorsOnParent(gErrorHtml);   // <-- uses messages collected via addError
                }
                return false; // stop postback
            }

      
            
            //HideParentErrorDialog();

            return true; // allow postback
        }

        function HideParentErrorDialog() {
            try {
                if (window.parent && window.parent.document) {

                    var parentDoc = window.parent.document;
                    var errorDialog = parentDoc.getElementById("errorDialog");
                    var tblError = parentDoc.getElementById("Tblerror");

                    // Hide container
                    if (errorDialog) {
                        errorDialog.style.visibility = "hidden";
                        errorDialog.style.display = "none";
                    }

                    // Hide inner table
                    if (tblError) {
                        tblError.style.display = "none";

                        // Optional: clear old rows
                        var tbody = (tblError.tBodies && tblError.tBodies.length > 0)
                            ? tblError.tBodies[0]
                            : tblError;

                        while (tbody.rows && tbody.rows.length > 0) {
                            tbody.deleteRow(0);
                        }
                    }
                }
            } catch (e) {
                alert("HideParentErrorDialog error: " + e.message);
            }
        }


        function ShowErrorsOnParent(errorHtml) {
            try {
                if (window.parent && window.parent.document) {
                    var parentDoc = window.parent.document;
                    var errorDialog = parentDoc.getElementById("errorDialog");
                    var tblError = parentDoc.getElementById("Tblerror");

                    // 1) Show the outer dialog
                    if (errorDialog) {
                        errorDialog.style.visibility = "visible"; // <- REQUIRED
                        errorDialog.style.display = "block";   // or "" if you prefer
                    }

                    // 2) Show and fill the inner table
                    if (tblError) {
                        tblError.style.display = "block";  // override display:none

                        // IE-safe: work on TBODY and use rows, not innerHTML on TABLE
                        var tbody = (tblError.tBodies && tblError.tBodies.length > 0)
                            ? tblError.tBodies[0]
                            : tblError;

                        // Clear existing rows
                        while (tbody.rows && tbody.rows.length > 0) {
                            tbody.deleteRow(0);
                        }

                        // Add one row + cell with the messages
                        var row = tbody.insertRow(-1);
                        var cell = row.insertCell(0);
                        cell.innerHTML = errorHtml;  // all messages (with <br/> etc.)
                    }
                }
            } catch (e) {
                alert("ShowErrorsOnParent error: " + e.message);
            }
        }


    </script>

    <script language="Javascript">

        function cmdDivIFSCSearchThirdNominee_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("frameIFSCSearch.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdNomineeBankCode").value = retVal.IFSC;
                document.getElementById("txtThirdNomineeBankAcctName").value = retVal.BankName;
            }

            

        }


      

        function FirstThirdGaurdianSame() {

            


            if (document.all("chkFirstThirdGuardianSameFlag").checked) {
                document.all("chkThirdNomineeIsMinor").checked = true;
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";
                document.all("txtThirdMinorNomineeGuardianName").value
                    = window.parent.document.all("txtMinorNomGrdName").value;
                document.all("txtThirdMinorNomineeGuardianAddr1").value
                    = window.parent.document.all("txtMinorNomGrdAdd1").value;
                document.all("txtThirdMinorNomineeGuardianAddr2").value
                    = window.parent.document.all("txtMinorNomGrdAdd2").value;
                document.all("txtThirdMinorNomineeGuardianAddr3").value
                    = window.parent.document.all("txtMinorNomGrdAdd3").value;
                document.all("txtThirdMinorNomineeGuardianAddr4").value
                    = window.parent.document.all("txtMinorNomGrdAdd4").value;
                document.all("txtThirdMinorNomineeGuardianPin").value
                    = window.parent.document.all("txtMinorNomGrdPIN").value;
                document.all("txtThirdMinorNomineeGuardianMobile").value
                    = window.parent.document.all("txtFirstMinorNomineeGuardianMobile").value;
                document.all("txtThirdMinorNomineeGuardianPhone").value
                    = window.parent.document.all("txtFirstMinorNomineeGuardianPhone").value;
                document.all("txtThirdMinorNomineeGuardianFax").value
                    = window.parent.document.all("txtFirstMinorNomineeGuardianFax").value;
                document.all("txtThirdMinorNomineeGuardianEmail").value
                    = window.parent.document.all("txtFirstMinorNomineeGuardianEmail").value;
                document.all("txtThirdMinorNomineeGuardianAadhar").value
                    = window.parent.document.all("txtFirstMinorNomineeGuardianAadhar").value;
                document.all("txtThirdMinorNomineeGuardianPan").value
                    = window.parent.document.all("txtFirstMinorNomineeGuardianPan").value;
                if (window.parent.document.all("ChkFirstNomineeGrdPan").checked == true) {
                    document.all("ChkThrdNomineeGrdPan").checked = true;
                }
                else {
                    document.all("ChkThrdNomineeGrdPan").checked = false;
                }

                //document.all("txtThirdMinorNomineeGuardianName").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianAddr1").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianAddr2").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianAddr3").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianAddr4").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianPin").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianMobile").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianPhone").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianFax").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianEmail").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianAadhar").readOnly = true;
                //document.all("txtThirdMinorNomineeGuardianPan").readOnly = true;
                //document.all("cmbAddressesSameAs3").readOnly = true;
                //document.all("ChkThrdNomineeGrdPan").readOnly = true;
                //document.all("chkThirdNomineeIsMinor").disabled = true;


            }
            else {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
                document.all("txtThirdNomineeDob").disabled = false;
                document.all("chkThirdNomineeIsMinor").checked = false;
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

        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                    // check for input control 
                    if (e.tagName.toUpperCase() != "INPUT" && e.tagName.toUpperCase() != "TEXTAREA") {
                        continue;
                    }
        
            }
        }
        
    </script>
</head>
<body language="javascript" onload="addhandlers(document.all)">
     <%--<div style="z-index: 100; border-bottom: #ffffcc 1px solid; position: absolute; filter: CheckerBoard; border-left: #ffffcc 1px solid; background-color: #ffffcc; width: 300px; visibility: hidden; border-top: #ffffcc 1px solid; top: 0px; border-right: #ffffcc 1px solid; left: 28px"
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
</div>--%>
    <div style="z-index: 1; left: 40px; visibility: visible; width: 95%; position: absolute; top: 10px">
        <form id="InwardSlips" method="post" runat="server">
            <table width="100%">

                <asp:HiddenField ID="hdnSerialNumber" runat="server" />
                <input style="width: 20px; height: 19px" id="hdnToken" size="1" type="hidden" name="hdnToken"
                runat="server">
                <input style="width: 20px; height: 19px" id="hdnAcctId" size="1" type="hidden" name="hdnAcctId"
                runat="server">
                <input style="width: 20px; height: 19px" id="hdnMode" size="1" type="hidden" name="hdnMode"
                runat="server">
                <!-- Hidden fields for nominee share percentage 4 to 10 -->
                <input type="hidden" id="hdnNominee4SharePercentage"  value="0" runat="server"/>
                <input type="hidden" id="hdnNominee5SharePercentage"  value="0" runat="server"/>
                <input type="hidden" id="hdnNominee6SharePercentage"  value="0" runat="server"/>
                <input type="hidden" id="hdnNominee7SharePercentage"  value="0" runat="server"/>
                <input type="hidden" id="hdnNominee8SharePercentage"  value="0" runat="server"/>
                <input type="hidden" id="hdnNominee9SharePercentage"  value="0" runat="server"/>
                <input type="hidden" id="hdnNominee10SharePercentage" value="0" runat="server"/>

                <tr width="100%">
                    <td style="width: 761px; height: 16px; margin-top:200px;" align="left">
                        <asp:Label ID="lblTitle" runat="server" ForeColor="Blue" Width="200px" Font-Bold="True" Font-Size="X-Small"
                            CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"> Additional Nominee Details</asp:Label><asp:Label ID="lblMessage" runat="server" ForeColor="Red" Width="330px" Visible="false">Label</asp:Label></td>
                </tr>
                <tr>
                    <td valign="top"  align="left">
                        <div style="overflow: auto; width: 100%; height: 100%" id="divResult">
                            <asp:Xml ID="XMlViewECSDetails" runat="server" TransformSource="css/ViewAdditionalNomineeDetails.xslt"></asp:Xml>
                        </div>
                        &nbsp;
                    </td>
                </tr>   
                <tr>
                    <td>
                            <input accesskey="N" style="width: 130px; height: 20px" id="cmdAddNewNominee" class="InputButton"
                                tabindex="19"  value="+ Add New Nominee" type="submit" name="cmdAddNewNominee" runat="server">&nbsp;
                        </td>
                </tr>
                <tr>
                    <td><table>
                    <%--<tr>
                        <td style="width: 92px; height: 24px">Select No. </td>
                        <td style="width: 379px; height: 24px"><font color="red"><SELECT style="WIDTH: 160px" id="lstSerialNumber" tabIndex="14" name="lstBnkAccntType" runat="server" onchange="document.getElementById('hdnSerialNumber').value = this.value;">
															<OPTION selected></OPTION>
														</SELECT><FONT color="red">*</FONT></font></td>
                    </tr>--%>
                    <tr>
                        <%--<td style="width: 88px; height: 17px">Nominee Name
                        </td>
                        <td style="width: 59px; height: 17px" colspan="3">
                            <input style="width: 264px; height: 20px" id="Text1" class="InputText" tabindex="28"
                                maxlength="135" size="38" name="txtNomineeName" runat="server"></td>--%>
                    </tr>
                    <%--<tr>
                        <td>
                            <input accesskey="N" style="width: 80px; height: 20px" id="cmdSave" class="InputButton" 
                                tabindex="19"  onclick="return cmdSave_onClick();" value="Save" type="submit" name="cmdSave" runat="server">&nbsp;
                        </td>
                        <td>
                            <input accesskey="S" style="width: 80px; height: 20px" id="cmdUpdate" class="InputButton"
                                tabindex="20"  value="Update" type="submit" name="cmdUpdate"
                                runat="server">&nbsp;
                             <input accesskey="C" style="width: 80px; height: 20px" id="cmdCancel" class="InputButton"
                                tabindex="24" value="Delete" type="submit" name="cmdDelete" runat="server">
                        </td>
                       
                    </tr>--%>
                </table></td>
                </tr>
                <tr>
                    <td>
                        <table id="tblnominee3" runat="server" style="display:none;">
                        <tr>
                            <td valign="top" rowspan="8" align="left">
                                <table id="pnlNGDetails3" border="0" cellspacing="1" cellpadding="1" width="100%" name="pnlNGDetails3">
                                    <tr>
                                        <td width="20%"></td>
                                        <td width="80%"></td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" class="auto-style4"><%--<strong>Nominee 3</strong>--%>
                                           <%-- <input style="width: 80px; height: 20px" id="btnThirdNomineeChange" class="inputButton"
                                                tabindex="30" onclick="cmdNomineeChange_onclick()" value="Change" type="button" name="btnThirdNomineeChange" runat="server">--%>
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
    <td style="width: 92px; height: 24px">Select No. </td>
    <td style="width: 379px; height: 24px"><font color="red"><SELECT style="WIDTH: 160px" id="lstSerialNumber" tabIndex="14" name="lstSerialNumber" runat="server" onchange="document.getElementById('hdnSerialNumber').value = this.value;">
													<OPTION selected></OPTION>
												</SELECT><FONT color="red">*</FONT></font></td>
</tr>
                                    <tr>
                                        <td class="Label">UCIC</td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeUCIC"
                                                         runat="server"
                                                         MaxLength="10"
                                                         CssClass="TextBox"
                                                         onkeypress="return AllowOnlyDigits(event);">
                                            </asp:TextBox>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td>Name
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeName" TabIndex="1" runat="server" Width="250px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
                                                MaxLength="45" Height="20px" Columns="45"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>Address/Bldg</td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress1" TabIndex="2" runat="server" Width="250px" CssClass="InputText"  onkeyup="this.value = this.value.toUpperCase();"
                                                MaxLength="100" Height="20px" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>Street/Area</td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress2" TabIndex="3" runat="server" Width="250px" CssClass="InputText"  onkeyup="this.value = this.value.toUpperCase();"
                                                MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="locality">Locality </label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress3" TabIndex="4" runat="server" Width="250px" CssClass="InputText"  onkeyup="this.value = this.value.toUpperCase();"
                                                MaxLength="36" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="city">City</label></td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeAddress4" TabIndex="5" runat="server" Width="250px" CssClass="inputText"  onkeyup="this.value = this.value.toUpperCase();"
                                                MaxLength="36" Height="20px" Columns="35" onchange="return txtThirdNomineeAddress4_onChange();"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>PIN</td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineePin" TabIndex="6" runat="server" Width="72px" CssClass="InputText" onkeypress="return isDigit(String.fromCharCode(event.keyCode || event.which));" 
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
                                    <%--<tr class="pmlaSupport">
										<td style="WIDTH: 80px"><label for="ddlNGCountry">Country</label>
										</td>
										<td><asp:dropdownlist style="HEIGTH: 20px" id="ddlNGCountry" tabIndex="39" Width="150" Runat="server"></asp:dropdownlist></td>
									</tr>--%>
                                    <tr>
                                        <td>
                                            <label class="MobileNo">Mobile No</label>
                                        </td>
                                        <td>
                                                     &nbsp;<asp:Textbox id="txtThirdfNomineeISDCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
                                                    value="91" name="txtISDCode" runat="server"></asp:Textbox>&nbsp;
                                                            <input class="btnThirdfNomineeISDCode" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" 
                                                                    onclick="btnThirdfNomineeISDCode_onclick()"
                                                    tabindex="9" type="button" value="..." name="btnthirdmobholder" runat="server"/>
                                            <asp:TextBox ID="txtThirdNomineeMobileNo" TabIndex="7" runat="server" Width="175px" CssClass="InputText" onkeypress="return isDigit(String.fromCharCode(event.keyCode || event.which));"
                                                MaxLength="13" Height="20px" Columns="35"></asp:TextBox>&nbsp;<font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="PhoneNo">Phone No</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineePhoneNo" TabIndex="8" runat="server" Width="175px" CssClass="InputText" onkeypress="return isDigit(String.fromCharCode(event.keyCode || event.which));"
                                                MaxLength="24" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label class="Fax">Fax</label>
                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtThirdNomineeFax" TabIndex="9" runat="server" Width="175px" CssClass="InputText"  onkeyup="this.value = this.value.toUpperCase();"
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
                                            <asp:TextBox ID="txtThirdNomineeVaultRefNumber" Enabled="true" MaxLength="75" TabIndex="11" runat="server"  onkeyup="this.value = this.value.toUpperCase();"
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
                                    <tr>
                                        <td style="width: 80px">PAN No.<br>
                                            <span style="color: red" id="spnThrdNomineePanKraStatus"></span>
                                        </td>
                                        <td>
                                            <input id="chkThirdNomineePanNo" tabindex="12" onclick="return OnThrdNomineePanCheck_Click();"
                                                type="checkbox" name="chkThirdNomineePanNo" runat="server">
                                            <asp:TextBox onblur="if(this.value!='') GetKRAStatus('txtThirdNomineePan','spnThrdNomineePanKraStatus');" ID="txtThirdNomineePan"
                                                TabIndex="13" runat="server" Width="80px" CssClass="InputText" MaxLength="10" Height="20px"
                                                onchange="txtPAN_onChange(this)"  onkeypress="eventHandler('PAN', '')" Enabled="False"></asp:TextBox>&nbsp;
                                            <input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANThrdNominee" class="inputButton"
                                                tabindex="13" onclick="cmdVerifyPAN_onclick(this)" value="Verify" type="button" name="cmdVerifyPANThrdNominee">
                                        </td>
                                    </tr>
                                     <tr><td> Driving License Number</td>
                                                    <td> <asp:TextBox ID="txtThirdNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText"  onkeyup="this.value = this.value.toUpperCase();"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                                 <tr><td>Passport Number</td>
                                                    <td> <asp:TextBox ID="txtThirdNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText"  onkeyup="this.value = this.value.toUpperCase();"
                                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                    <tr>
                                        <td style="width: 123px; height: 22px" width="123" align="left">Bank Acct No</td>
                                        <td style="height: 22px" align="left">
                                            <asp:TextBox ID="txtThirdNomineeBankAcctNo" TabIndex="13" runat="server" Width="106" CssClass="InputText"  onkeyup="this.value = this.value.toUpperCase();"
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
                                            <asp:TextBox ID="txtThirdNomineeBankCode" TabIndex="15" runat="server" Width="125px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
                                                onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
                                    </tr>
                                    <tr class="pmlaSupport">
                                        <td style="width: 166px; height: 22px" width="166">Account Type</td>
                                        <td style="height: 22px">
                                            <select style="width: 121px" id="ddlThirdNomineeBankAcctType" tabindex="16" name="ddlThirdNomineeBankAcctType"  onkeyup="this.value = this.value.toUpperCase();"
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
                                                MaxLength="6" onkeypress="eventHandler('NUMBER', '')" Height="20px" Columns="35" onchange="DisableSharePercentEqualityFlag_onChange();"></asp:TextBox><span id="spnThirdNomineeShareStar" style="color:red">*</span></td>
                                    </tr>
                                    <%-- <tr>
										<td width="50%" colSpan="2" class="auto-style3"><input id="chkSharePercentageEqualityFlag" tabIndex="50"  type="checkbox" name="chkSharePercentageEqualityFlag"
												runat="server" >Share Percentage Equality Flag</td>
										
									</tr>   --%>
                                    <tr>
                                        <td width="50%" colspan="2" class="auto-style3">
                                            <input id="chkFirstThirdGuardianSameFlag" tabindex="19" type="checkbox" name="chkFirstThirdGuardianSameFlag"
                                                onclick="FirstThirdGaurdianSame()" runat="server">First Guardian Flag 
													same</td>
                                    </tr>
                                </table>
                            </td>
                            <td valign="top" align="right">
                                <!--style="DISPLAY: none" -->
                                <table id="pnlNomineeDetails3" border="0" cellspacing="1" cellpadding="1" width="100%">
                                    <tr>
                                        <td style="text-align:left;">Relationship</td>
                                        <td>
                                            <asp:DropDownList ID="ddlThirdNomineeRelationshipCode" TabIndex="20" runat="server" Width="100px" Height="20px"  onchange="return ddlThirdNomineeRelationshipCode_onChange();">
                                            </asp:DropDownList><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td style="text-align:left;"><label id="lblFirstNomineeIncapacitationFlag">Nominee Mark for Incapacitation</label></td>
     
                                        <td>
                                            <input id="ChkFirstNomineeIncapacitationFlag" tabindex="12"
                                                type="checkbox" name="ChkFirstNomineeIncapacitationFlag" runat="server"></td>
                                    </tr>
                                    <tr>
                                        <td style="text-align:left;">Minor (Nominee)</td>
                                        <td>
                                            <input id="chkThirdNomineeIsMinor" tabindex="21" type="checkbox" onclick="chkThirdNomineeIsMinor_onclick(this.checked)"
                                                name="chkThirdNomineeIsMinor" runat="server"></td>
                                    </tr>
                                    <tr>
                                        <td style="text-align:left;">Minor Nominee's&nbsp;DOB</td>
                                        <td>
                                            <input style="width: 77px; height: 20px" id="txtThirdNomineeDob" class="inputText" tabindex="22" onkeyup="maskDOB(this)"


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
                                
                    </td>
                </tr>
                 <tr>
                            <td valign="top" align="left">
                                <!--style="DISPLAY: none"-->
                                <table id="pnlMinorNomineeGuardianDetails3" style="display: none" width="100%" runat="server">
                                    <tr>
                                        <td colspan="2" align="left"><strong>Minor Nominee's Guardian Details</strong></td>
                                    </tr>
                                    <tr>
                                        <td align="left" height="20">Address Same as
                                        </td>
                                        <td>
                                            <select language="javascript" id="cmbAddressesSameAs3" style="width: 224px" onchange="return cmbAddressesSameAs3_onchange()"
                                                name="cmbAddressesSameAs3" runat="server" ClientIDMode="Static">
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
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianPin" TabIndex="28" runat="server" Width="72px" CssClass="InputText" onkeypress="return isDigit(String.fromCharCode(event.keyCode || event.which));"
                                                MaxLength="6" Height="20px" Columns="6"></asp:TextBox><font color="red">*</font></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Mobile No</td>
                                        <td align="left">
                                                      &nbsp;<asp:Textbox id="txtThirdMinorNomineeGuardianIsdCode" style="WIDTH: 40px; HEIGHT: 20px" tabindex="9"
                                                    value="91" name="txtThirdMinorNomineeGuardianIsdCode" runat="server"></asp:Textbox>&nbsp;
                                                            <input class="InputButton" id="btntxtThirdMinorNomineeGuardianIsdCode" style="WIDTH: 20px; HEIGHT: 20px" 
                                                                    onclick="btntxtThirdMinorNomineeGuardianIsdCode_onclick()"
                                                    tabindex="9" type="button" value="..." name="btntxtThirdMinorNomineeGuardianIsdCode" runat="server"/>
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianMobile" TabIndex="29" runat="server" Width="175px" onkeypress="return isDigit(String.fromCharCode(event.keyCode || event.which));"
                                                CssClass="InputText" MaxLength="13" Height="20px" Columns="6"></asp:TextBox></td>
                                    </tr>
                                    <tr>
                                        <td align="left">Phone No</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianPhone" TabIndex="30" runat="server" Width="175px" onkeypress="return isDigit(String.fromCharCode(event.keyCode || event.which));"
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
                                            <input style="width: 80px; height: 20px" id="Button2" class="inputButton"
                                                runat="server" tabindex="34" value="Get Token" type="button" name="btnGetTokenThirdMinorNomineeGuar">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td id="tdThrdNomGuardVault" align="left">Aadhar Vault Reference Number</td>
                                        <td align="left">
                                            <asp:TextBox ID="txtThirdMinorNomineeGuardianVaultRefNo" Enabled="true" MaxLength="75" TabIndex="35"
                                                runat="server" Width="106" CssClass="InputText" Height="20px" Columns="6"></asp:TextBox>
                                            <input style="width: 80px; height: 20px" id="Button3" class="inputButton"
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
                                    <tr>
                                        <td style="width: 80px">PAN No.<br>
                                            <span style="color: red" id="spnThrdNomineeGrdPanKraStatus"></span>
                                        </td>
                                        <td>
                                            <input id="ChkThrdNomineeGrdPan" tabindex="12" onclick="return OnThrdNomineegrdPanCheck_Click();"
                                                type="checkbox" name="ChkThrdNomineeGrdPan" runat="server">
                                            <asp:TextBox onblur="if(this.value!='') GetKRAStatus('txtThirdNomineePan','spnThrdNomineePanKraStatus');"
                                                ID="txtThirdMinorNomineeGuardianPan" TabIndex="13" runat="server" Width="80px" CssClass="InputText"
                                                MaxLength="10" Height="20px" onchange="txtPAN_onChange(this)" onkeypress="eventHandler('PAN', '')" Enabled="False"></asp:TextBox>&nbsp;
													<input accesskey="G" style="width: 40px; height: 20px" id="cmdVerifyPANThrdNomineegrd"
                                                        class="inputButton" tabindex="13" onclick="cmdVerifyPAN_onclick(this)" value="Verify"
                                                        type="button" name="cmdVerifyPANThrdNomineegrd">
                                        </td>
                                    </tr>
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
                                </table>
                            </td>
                        </tr>
            </table>
            <table style="width:100%;">
                <tr>
                        <td style="text-align: right; padding-right: 5px;">

                            <input accesskey="N" style="width: 80px; height: 20px" id="cmdSave" class="InputButton" 
                                tabindex="19"  onclick="return cmdSave_onClick();" value="Save" type="submit" name="cmdSave" runat="server">&nbsp;
                            <input accesskey="S" style="width: 80px; height: 20px" id="cmdUpdate" class="InputButton"
                                tabindex="20"  value="Update" type="submit" name="cmdUpdate" onclick="return cmdSave_onClick();"
                                runat="server">&nbsp;
                             <input accesskey="C" style="width: 80px; height: 20px" id="cmdCancel" class="InputButton"
                                tabindex="24" value="Delete" type="submit" name="cmdCancel" runat="server">
                        </td>
                       
                    </tr>
            </table>
            
        </form>

         



    </div>
</body>
</html>
