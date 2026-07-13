<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm_CDSL_HolderNewDetails.aspx.cs" Inherits="eDPBOS.CDSL.frm_CDSL_HolderNewDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
	<link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
<link href="css/menu.css" type="text/css" rel="stylesheet">
<link href="css/tabsheet.css" type="text/css" rel="stylesheet">
<script language="javascript" src="Script/Ind_Acct_tabsheet.js"></script>
<script language="Javascript" src="script/menu.js"></script>
<script language="Javascript" src="script/util.js"></script>
<script language="Javascript" src="../Core/scripts/menu.js"></script>
<script language="Javascript" src="../Core/scripts/util.js"></script>
<script language="Javascript" src="../core/scripts/DefaultValues.js"> </script>
<script language="Javascript" src="scripts/util.js"></script>
<script language="Javascript" src="scripts/CLI_SimpleAcct.js"></script>
<style>
.image_position { WIDTH: 200px; HEIGHT: 200px }
.auto-style1 { WIDTH: 20% }
.auto-style2 { WIDTH: 19% }
.auto-style3 { WIDTH: 18% }
.auto-style4 { WIDTH: 17% }
.auto-style6 { WIDTH: 67px }
.auto-style7 { WIDTH: 67px; HEIGHT: 22px }
    .auto-style8 {
        height: 25px;
    }
</style>
	<script>
        var gErrorHtml = "";
        var mainWindow = window.parent;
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
        function isValidDateDDMMYYYY(dateString) {
            if (!dateString || dateString === "dd/mm/yyyy") return false;

            var parts = dateString.split("/");
            if (parts.length !== 3) return false;

            var day = parseInt(parts[0], 10);
            var month = parseInt(parts[1], 10);
            var year = parseInt(parts[2], 10);

            if (isNaN(day) || isNaN(month) || isNaN(year)) return false;
            if (day < 1 || day > 31) return false;
            if (month < 1 || month > 12) return false;
            if (year < 1900 || year > 2100) return false;

            return true;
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
        function getErrorTable() {
            return document.getElementById("Tblerror");
        }


        function addError(msg) {
            window.parent.populateErrorTable(msg);

            //if (gErrorHtml !== "") {
            //    gErrorHtml += "<br/>";
            //}
            //gErrorHtml += msg;
            //var tbl = getErrorTable();
            //if (!tbl) return;

            //var row = tbl.insertRow(-1);      // -1 = append row (works in IE)
            //var cell = row.insertCell(0);
            //cell.innerText = msg;             // innerText is fine for IE
            //cell.innerText = "<font color = red size = 1 >" + msg + "</font>";

        }
        function cmdSave_onClick() {

            

            // 1) clear previous errors
           // clearErrors();
           // setHiddenShareForCurrentSerial();
            var overallValid = true;

            // 2) run nominee validation

            if (!ValidateThirdHolder()) {
                overallValid = false;
            }
            // 3) if minor, run guardian validation

            //alert("overallValid" + overallValid);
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
       
        function isEmpty(v) {
            return v == null || v.trim() === "";
        }

        // Date validation helper
        
        function ValidateThirdHolder() {
            // Clear any previous errors
            clearErrors();

            var hasError = false;

            // Helper to track errors
            function addValidationError(msg) {
                hasError = true;
                addError(msg);
            }

            /* ========== SERIAL NUMBER ========== */
            var serialNo = document.getElementById('<%= lstSerialNumber.ClientID %>').value.trim();
            if (serialNo === "") {
                addValidationError("Holder: Please select Serial Number.");
            }

            /* ========== HOLDER NAME ========== */
            var firstName = document.getElementById('<%= txtTrdHldrName.ClientID %>').value.trim();
            var lastName = document.getElementById('<%= txtTrdHldrLstName.ClientID %>').value.trim();

            if (firstName === "") {
                addValidationError("Holder: First Name is required.");
            } else if (!/^[A-Za-z ]+$/.test(firstName)) {
                addValidationError("Holder: First Name must contain alphabets only.");
            }

            if (lastName === "") {
                addValidationError("Holder: Last Name is required.");
            } else if (!/^[A-Za-z ]+$/.test(lastName)) {
                addValidationError("Holder: Last Name must contain alphabets only.");
            }

            /* ========== FATHER / HUSBAND NAME ========== */
            var fhName = document.getElementById('<%= txtTrdHldrFHName.ClientID %>').value.trim();
            if (fhName === "") {
                addValidationError("Holder: Father/Husband Name is required.");
            }

            /* ========== ADDRESS ========== */
            var address = document.getElementById('<%= txtThrdAddrBldg.ClientID %>').value.trim();
            if (address === "") {
                addValidationError("Holder: Address/Building is required.");
            }

            /* ========== CITY ========== */
            var city = document.getElementById('<%= txtThrdAddrCity.ClientID %>').value.trim();
            if (city === "") {
                addValidationError("Holder: City is required.");
            }

            /* ========== PIN ========== */
            var pin = document.getElementById('<%= txtThrdAddrPin.ClientID %>').value.trim();
            if (pin === "") {
                addValidationError("Holder: PIN Code is required.");
            } else if (!/^\d{6}$/.test(pin)) {
                addValidationError("Holder: PIN must be 6 digits.");
            }

            /* ========== DOB ========== */
            var dob = document.getElementById('<%= txtThirdHolderDOB.ClientID %>').value.trim();
            if (dob === "" || dob === "dd/mm/yyyy") {
                addValidationError("Holder: Date of Birth is required.");
            } else if (!isValidDateDDMMYYYY(dob)) {
                addValidationError("Holder: Invalid Date of Birth format (dd/mm/yyyy).");
            }

            /* ========== PAN ========== */
            var pan = document.getElementById('<%= txtTrdHldrPAN.ClientID %>').value.trim().toUpperCase();
        var panExempt = document.getElementById('<%= ChkThirdHldrPanExemption.ClientID %>').checked;

        if (!panExempt) {
            if (pan === "" || pan === "EXMPT1234E") {
                addValidationError("Holder: PAN is required.");
            } else if (!/^[A-Z]{5}[0-9]{4}[A-Z]$/.test(pan)) {
                addValidationError("Holder: Invalid PAN format (e.g. ABCDE1234F).");
            }
        }

        /* ========== PAN FLAG ========== */
        var panFlag = document.getElementById('<%= lst3rdPanFlag.ClientID %>').value;
        if (panFlag === "" || panFlag === null || panFlag === "0") {
            addValidationError("Holder: Please select PAN Flag.");
        }

        /* ========== MOBILE ========== */
        var mobile = document.getElementById('<%= txtThirdMobileNo.ClientID %>').value.trim();
        if (mobile !== "" && !/^\d{10}$/.test(mobile)) {
            addValidationError("Holder: Mobile Number must be 10 digits.");
        }

        /* ========== EMAIL ========== */
        var email = document.getElementById('<%= txtThrdAddrEmail.ClientID %>').value.trim();
        if (email !== "") {
            var mailFormat = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!mailFormat.test(email)) {
                addValidationError("Holder: Invalid Email ID format.");
            }
        }

        /* ========== AADHAAR ========== */
        var aadhaar = document.getElementById('<%= txtAadharIdThirdHolder.ClientID %>').value.trim();
        if (aadhaar !== "" && !/^\d{12}$/.test(aadhaar)) {
            addValidationError("Holder: Aadhaar must be 12 digits.");
        }

        /* ========== FATCA ========== */
        var fatcaChecked = document.getElementById('<%= chkTrdHldrFATCAIncome.ClientID %>').checked;

        if (fatcaChecked) {
            var tinCountry = document.getElementById('<%= txtTrdHldrTINCountry.ClientID %>').value.trim();
            var tinNo = document.getElementById('<%= txtTrdHldrTINNo.ClientID %>').value.trim();
                var tinType = document.getElementById('<%= txtTrdHldrTINType.ClientID %>').value.trim();

                if (tinCountry === "") {
                    addValidationError("Holder FATCA: Country of TIN is required.");
                }
                if (tinNo === "") {
                    addValidationError("Holder FATCA: TIN Number is required.");
                }
                if (tinType === "") {
                    addValidationError("Holder FATCA: TIN Type is required.");
                }
            }

            /* ========== FINAL ERROR CHECK ========== */
            if (hasError) {
                //showErrorDialog();
                return false;
            }

            return true;
        }
        


        function eventHandler(type, maskChars) {
            ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
            ErrorHandlerFunctionName = "eventHandler";

            if (maskChars == "undefined")
                maskChars = "";


            switch (type) {
                case "DATE":
                    if ((event.keyCode >= 48 && event.keyCode <= 57)
                        || event.keyCode == 47 || event.keyCode == 45) {
                        e.onkeydown = new Function("date_onkeydown();");
                    }
                    else {
                        event.keyCode = 0;
                    }
                    break;

                    // allow only numbers, / and -
                    if ((event.keyCode >= 48 && event.keyCode <= 57)
                        || event.keyCode == 47 || event.keyCode == 45) {
                        // auto insert /
                        if (v.length == 2 || v.length == 5) {
                            ele.value = v + "/";
                        }

                        // stop input beyond dd/mm/yyyy
                        if (v.length >= 10) {
                            event.keyCode = 0;
                        }
                    }
                    else {
                        event.keyCode = 0;
                    }
                    break;
                case "EMAIL":
                    // to upper 
                    //alert("["+event.srcElement.id+"]");					
                    if (maskChars.length > 0)
                        mask(maskChars);
                    break;
                case "NUMBER":
                    if ((event.keyCode >= 48 && event.keyCode <= 57)) {
                        // valid input char						
                    }
                    else {
                        event.keyCode = 0;
                    }
                    if (maskChars != null) {
                        if (maskChars.length > 0)
                            mask(maskChars);
                    }
                    break;
                case "SLIP":
                    if ((event.keyCode >= 48 && event.keyCode <= 57)
                        || (event.keyCode >= 97 && event.keyCode <= 123)
                        || (event.keyCode >= 65 && event.keyCode <= 122)
                    ) {
                        if (event.keyCode >= 97 && event.keyCode <= 123) {
                            event.keyCode = event.keyCode - 97 + 65;
                        }
                    }
                    else {
                        event.keyCode = 0;  //Invalid Character.
                    }
                    break;
                case "STRING":
                    if (event.keyCode >= 97 && event.keyCode <= 123) {
                        event.keyCode = event.keyCode - 97 + 65;
                    }
                    if (maskChars != null) {
                        if (maskChars.length > 0)
                            mask(maskChars);
                    }
                    break;
                case "PHONE":
                    if (event.keyCode >= 97 && event.keyCode <= 123) {
                        event.keyCode = event.keyCode - 97 + 65;
                    }
                    if (maskChars.length > 0)
                        mask(maskChars);
                    break;
                case "PAN":
                    var ele = event.srcElement;
                    if (event.keyCode >= 97 && event.keyCode <= 123) {
                        event.keyCode = event.keyCode - 97 + 65;
                    }

                    if (event.keyCode < 48 || event.keyCode > 57) {
                        if (event.keyCode < 65 || event.keyCode > 90) {
                            event.keyCode = 0;
                        }
                    }

                    if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length > 4 && ele.value.length <= 8)
                        || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length == 9)
                        || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length >= 0 && ele.value.length <= 4)
                    ) {
                        if (event.keyCode >= 97 && event.keyCode <= 123) {
                            event.keyCode = event.keyCode - 97 + 65;
                        }
                    }
                    else {
                        event.keyCode = 0;  //Invalid Character.
                    }
                    if (maskChars.length > 0)
                        mask(maskChars);
                    break;
            }

            return;
        }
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
                    alert("DOB required");
                    return false;
                }
            }

            //2nd Holder
            if (mCtrl.name == "cmdVerifyPANSec") {
                if (document.all("txtSecondHldrNamePan").value.trim() == "") {
                    alert("Second Holder name on Pan Card required");
                    return false;
                }

                if (document.all("txtSecondHolderDOB").value.trim() == "dd/mm/yyyy") {
                    alert("Second Holder DOB required");
                    return false;
                }
            }

            //3rd Holder
            if (mCtrl.name == "cmdVerifyPANTrd") {
                if (document.all("txtThirdHldrNamePan").value.trim() == "") {
                    alert("Third Holder name on Pan Card required");
                    return false;
                }

                if (document.all("txtThirdHolderDOB").value.trim() == "dd/mm/yyyy") {
                    alert("Third Holder DOB required");
                    return false;
                }
            }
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
                PANHlderDOB = "txtSecondHolderDOB";
            }
            else if (mCtrl.name == "cmdVerifyPANTrd") {
                PANCtrl = "txtTrdHldrPAN";
                //PANHlderName = "txtTrdHldrName";
                PANHlderName = "txtThirdHldrNamePan";
                PANHlderDOB = "txtThirdHolderDOB";
            }

            var PANNo = document.getElementById(PANCtrl).value;
            var PANHldrName = document.getElementById(PANHlderName).value;
            var PANHldrDOB = document.getElementById(PANHlderDOB).value;

            if (PANNo != "" && PANNo.length == 10)
                ValidatePANOnline(PANNo, 'CDSL', PANHldrName, PANHldrDOB);
            else {
                alert("Invalid PAN Number, Enter valid PAN Number.");
                document.getElementById(PANCtrl).value = "";
                if (!document.getElementById(PANCtrl).disabled)
                    document.getElementById(PANCtrl).focus();
            }
            //alert("Unable to verify PAN online due to Digital Certificate details are not configured.");	

            mCtrl.disabled = true;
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
       /* function clearErrorTable() {
            var oTable;
            oTable = document.all("Tblerror");
            for (curr_row = oTable.rows.length - 1; curr_row >= 0; curr_row--)
                oTable.deleteRow(curr_row);
        }*/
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
        function btnISDThirdHPhonelist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdHoldISDCodePhone").value = retVal.ISDCode;
            }
		}
        function btnISDThirdHMobilelist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdHoldISDCodeMobile").value = retVal.ISDCode;
            }
		}
        function CopyThirdHldrName() {
            if (document.all("chkThirdHolder").checked)
                document.all("txtThirdHldrNamePan").value = document.all("txtTrdHldrName").value;
            else
                document.all("txtThirdHldrNamePan").value = "";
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
        function ClearDetailsForHUF() {
            document.all("optNominee").disabled = false;
            var retval;
            if (document.all("txtSecHldrName").value != "" || document.all("txtTrdHldrName").value != "" || document.all("txtNGFrtName").value != "") {
                retVal = confirm("All the values inserted into Holder/Nominee will be cleared,\n Do you want to continue?");
                if (retVal) {
                    document.all("txtSecHldrTitle").value = "";
                    document.all("txtSecHldrName").value = "";
                    document.all("txtTrdHldrTitle").value = "";
                    document.all("txtTrdHldrTitle").value = "";
                    document.all("txtSecHldrMidName").value = "";
                    document.all("txtTrdHldrMidName").value = "";
                    document.all("txtSecHldrLstName").value = "";
                    document.all("txtSecHldrSuffx").value = "";
                    document.all("txtTrdHldrLstName").value = "";
                    document.all("txtTrdHldrSuffx").value = "";
                    document.all("txtTrdHldrFHName").value = "";
                    document.all("txtSecHldrFHName").value = "";
                    document.all("txtSecHldrPAN").value = "";
                    document.all("ChkSecHldrPanExemption").checked = false;
                    document.all("txtTrdHldrPAN").value = "";
                    document.all("ChkThirdHldrPanExemption").checked = false;
                    document.all("txtSecHldrCW").value = "";
                    document.all("txtTrdHldrCW").value = "";
                    document.all("txtThirdHolderDOB").value = "";
                    document.all("txtTrdHldrTitle").value = "";
                    document.all("txtTrdHldrName").value = "";
                    document.all("txtSecAddrBldg").value = "";
                    document.all("txtSecAddrStreet").value = "";
                    document.all("txtSecAddrLocality").value = "";
                    document.all("txtSecAddrCity").value = "";
                    document.all("txtSecAddrPin").value = "";
                    document.all("txtSecAddrPhone").value = "";
                    document.all("txtSecAddrEmail").value = "";
                    document.all("txtTrdHldrLstName").value = "";
                    document.all("txtTrdHldrFHName").value = "";
                    document.all("txtThrdAddrBldg").value = "";
                    document.all("txtThrdAddrStreet").value = "";
                    document.all("txtThrdAddrLocality").value = "";
                    document.all("txtThrdAddrCity").value = "";
                    document.all("txtThrdAddrPin").value = "";
                    document.all("txtThrdAddrPhone").value = "";
                    document.all("txtThrdAddrEmail").value = "";
                    document.all("txtAadharIdSecondHolder").value = "";
                    document.all("txtAadharIdThirdHolder").value = "";
                    document.all("txtAadharVaultRefSecHolder").value = "";
                    document.all("txtAadharVaultRefThirdHolder").value = "";

                    document.all("optNGNone").click();
                    document.all("optNGNone").click();

                    return true;
                }
                else {
                    document.all("lstProduct").value = 1;
                    return false;
                }
            }
        }
        function ClearDetailsForHUF() {
            document.all("optNominee").disabled = false;
            var retval;
            if (document.all("txtSecHldrName").value != "" || document.all("txtTrdHldrName").value != "" || document.all("txtNGFrtName").value != "") {
                retVal = confirm("All the values inserted into Holder/Nominee will be cleared,\n Do you want to continue?");
                if (retVal) {
                    document.all("txtSecHldrTitle").value = "";
                    document.all("txtSecHldrName").value = "";
                    document.all("txtTrdHldrTitle").value = "";
                    document.all("txtTrdHldrTitle").value = "";
                    document.all("txtSecHldrMidName").value = "";
                    document.all("txtTrdHldrMidName").value = "";
                    document.all("txtSecHldrLstName").value = "";
                    document.all("txtSecHldrSuffx").value = "";
                    document.all("txtTrdHldrLstName").value = "";
                    document.all("txtTrdHldrSuffx").value = "";
                    document.all("txtTrdHldrFHName").value = "";
                    document.all("txtSecHldrFHName").value = "";
                    document.all("txtSecHldrPAN").value = "";
                    document.all("ChkSecHldrPanExemption").checked = false;
                    document.all("txtTrdHldrPAN").value = "";
                    document.all("ChkThirdHldrPanExemption").checked = false;
                    document.all("txtSecHldrCW").value = "";
                    document.all("txtTrdHldrCW").value = "";
                    document.all("txtThirdHolderDOB").value = "";
                    document.all("txtTrdHldrTitle").value = "";
                    document.all("txtTrdHldrName").value = "";
                    document.all("txtSecAddrBldg").value = "";
                    document.all("txtSecAddrStreet").value = "";
                    document.all("txtSecAddrLocality").value = "";
                    document.all("txtSecAddrCity").value = "";
                    document.all("txtSecAddrPin").value = "";
                    document.all("txtSecAddrPhone").value = "";
                    document.all("txtSecAddrEmail").value = "";
                    document.all("txtTrdHldrLstName").value = "";
                    document.all("txtTrdHldrFHName").value = "";
                    document.all("txtThrdAddrBldg").value = "";
                    document.all("txtThrdAddrStreet").value = "";
                    document.all("txtThrdAddrLocality").value = "";
                    document.all("txtThrdAddrCity").value = "";
                    document.all("txtThrdAddrPin").value = "";
                    document.all("txtThrdAddrPhone").value = "";
                    document.all("txtThrdAddrEmail").value = "";
                    document.all("txtAadharIdSecondHolder").value = "";
                    document.all("txtAadharIdThirdHolder").value = "";
                    document.all("txtAadharVaultRefSecHolder").value = "";
                    document.all("txtAadharVaultRefThirdHolder").value = "";

                    document.all("optNGNone").click();
                    document.all("optNGNone").click();

                    return true;
                }
                else {
                    document.all("lstProduct").value = 1;
                    return false;
                }
            }
        }
        function PIN_onBlur(Holder_ID) {
            switch (Holder_ID) {
                case "FH"://1st holder
                    if (document.getElementById("txtHldrPIN").value.length == 6 && document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA") {
                        document.getElementById("txtHldrCity").value = "";
                        document.getElementById("txtState").value = "";
                        document.getElementById("hdnFirstHoldCitySeqNo").value = "";
                        document.getElementById("hdnFirstHoldStateIsoCode").value = "";
                        document.getElementById("hdnHldrCity").value = "";
                        if (document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA") {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtHldrPIN").value, 'hdnHldrCity,ddlState,hdnFirstHoldCitySeqNo,hdnFirstHoldStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnHldrCity").value, document.getElementById("btnCityHlist"), document.getElementById("txtHldrCity"));
                        } else {

                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtHldrPIN").value, 'hdnHldrCity,txtState,hdnFirstHoldCitySeqNo,hdnFirstHoldStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnHldrCity").value, document.getElementById("btnCityHlist"), document.getElementById("txtHldrCity"));
                        }
                    } else {
                        document.getElementById("txtHldrCity").value = "";
                        document.getElementById("txtState").value = "";
                        document.getElementById("hdnFirstHoldCitySeqNo").value = "";
                        document.getElementById("hdnFirstHoldStateIsoCode").value = "";
                        document.getElementById("hdnHldrCity").value = "";
                    }
                    break;
                case "SH":
                    //2nd holder
                    document.getElementById("txtSecAddrCity").value = "";
                    document.getElementById("hdnSecHoldCitySeqNo").value = "";
                    document.getElementById("hdnSecAddrCity").value = "";
                    if (document.getElementById("txtSecAddrPin").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtSecAddrPin").value, 'hdnSecAddrCity,null,hdnSecHoldCitySeqNo,null');
                        FillCitiDropdownForPin(document.getElementById("hdnSecAddrCity").value, document.getElementById("btnSecAddrCity"), document.getElementById("txtSecAddrCity"));
                    } else {
                        document.getElementById("txtSecAddrCity").value = "";
                        document.getElementById("hdnSecHoldCitySeqNo").value = "";
                        document.getElementById("hdnSecAddrCity").value = "";
                        //return;
                    }

                    break;
                case "TH":
                    //3rd holder
                    
                    document.getElementById("txtThrdAddrCity").value = "";
                    document.getElementById("hdnThrdHoldCitySeqNo").value = "";
                    document.getElementById("hdnThrdAddrCity").value = "";
                    if (document.getElementById("txtThrdAddrPin").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtThrdAddrPin").value, 'hdnThrdAddrCity,null,hdnThrdHoldCitySeqNo,null');
                        FillCitiDropdownForPin(document.getElementById("hdnThrdAddrCity").value, document.getElementById("btnThrdAddrCity"), document.getElementById("txtThrdAddrCity"));
                    } else {
                        document.getElementById("txtThrdAddrCity").value = "";
                        document.getElementById("hdnThrdHoldCitySeqNo").value = "";
                        document.getElementById("hdnThrdAddrCity").value = "";
                        //return;
                    }
                    break;
                case "FHG":
                    //holder Guardian
                    document.getElementById("txtGardianCity").value = "";
                    document.getElementById("txtGardianState").value = "";
                    document.getElementById("hdnGuardianCitySeqNo").value = "";
                    document.getElementById("hdnGuardianStateIsoCode").value = "";
                    document.getElementById("hdnGardianCity").value = "";
                    if (document.getElementById("txtGardianPIN").value.length == 6 && document.getElementById("txtGardianCountry").value.toUpperCase() == "INDIA") {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtGardianPIN").value, 'hdnGardianCity,txtGardianState,hdnGuardianCitySeqNo,hdnGuardianStateIsoCode');
                        FillCitiDropdownForPin(document.getElementById("hdnGardianCity").value, document.getElementById("btnGardianCity"), document.getElementById("txtGardianCity"));
                    } else {
                        document.getElementById("txtGardianCity").value = "";
                        document.getElementById("txtGardianState").value = "";
                        document.getElementById("hdnGuardianCitySeqNo").value = "";
                        document.getElementById("hdnGuardianStateIsoCode").value = "";
                        document.getElementById("hdnGardianCity").value = "";
                        //return;
                    }

                    break;
                case "FHLADD":
                    //Permanent Address
                    document.getElementById("txtNRILCity").value = "";
                    document.getElementById("txtNRILState").value = "";
                    document.getElementById("hdnNRILCitySeqNo").value = "";
                    document.getElementById("hdnNRILStateIsoCode").value = "";
                    document.getElementById("hdnNRILCity").value = "";
                    if (document.getElementById("txtNRILPin").value.length == 6 && document.getElementById("txtNRILCountry").value.toUpperCase() == "INDIA") {
                        if (document.getElementById("txtNRILCountry").value.toUpperCase() == "INDIA") {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtNRILPin").value, 'hdnNRILCity,ddlNRILState,hdnNRILCitySeqNo,hdnNRILStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnNRILCity").value, document.getElementById("btnNRILCity"), document.getElementById("txtNRILCity"));
                        }
                        else {
                            GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtNRILPin").value, 'hdnNRILCity,txtNRILState,hdnNRILCitySeqNo,hdnNRILStateIsoCode');
                            FillCitiDropdownForPin(document.getElementById("hdnNRILCity").value, document.getElementById("btnNRILCity"), document.getElementById("txtNRILCity"));
                        }
                    } else {
                        document.getElementById("txtNRILCity").value = "";
                        document.getElementById("txtNRILState").value = "";
                        document.getElementById("hdnNRILCitySeqNo").value = "";
                        document.getElementById("hdnNRILStateIsoCode").value = "";
                        document.getElementById("hdnNRILCity").value = "";
                        //return;
                    }
                    break;
                case "FHCADD":

                    break;
                case "FHN":
                    //1st nominee
                    document.getElementById("txtNGCity").value = "";
                    document.getElementById("txtNGState").value = "";
                    document.getElementById("hdnFrstNomCitySeqNo").value = "";
                    document.getElementById("hdnFrstNomStateIsoCode").value = "";
                    document.getElementById("hdnNGCity").value = "";
                    if (document.getElementById("txtNGPIN").value.length == 6 && document.getElementById("txtNGCountry").value.toUpperCase() == "INDIA") {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtNGPIN").value, 'hdnNGCity,txtNGState,hdnFrstNomCitySeqNo,hdnFrstNomStateIsoCode');
                        FillCitiDropdownForPin(document.getElementById("hdnNGCity").value, document.getElementById("btnNGCity"), document.getElementById("txtNGCity"));
                    } else {
                        document.getElementById("txtNGCity").value = "";
                        document.getElementById("txtNGState").value = "";
                        document.getElementById("hdnFrstNomCitySeqNo").value = "";
                        document.getElementById("hdnFrstNomStateIsoCode").value = "";
                        document.getElementById("hdnNGCity").value = "";
                        //return;
                    }

                    break;
                case "SHN":
                    //2nd nominee
                    document.getElementById("txtSecNomineeCity").value = "";
                    document.getElementById("txtSecNomineeState").value = "";
                    document.getElementById("hdnSecNomCitySeqNo").value = "";
                    document.getElementById("hdnSecNomStateIsoCode").value = "";
                    document.getElementById("hdnSecNomineeCity").value = "";
                    if (document.getElementById("txtSecNomineePin").value.length == 6 && document.getElementById("txtSecNomineeCountry").value.toUpperCase() == "INDIA") {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtSecNomineePin").value, 'hdnSecNomineeCity,txtSecNomineeState,hdnSecNomCitySeqNo,hdnSecNomStateIsoCode');
                        FillCitiDropdownForPin(document.getElementById("hdnSecNomineeCity").value, document.getElementById("btnSecNomineeCity"), document.getElementById("txtSecNomineeCity"));
                    } else {
                        document.getElementById("txtSecNomineeCity").value = "";
                        document.getElementById("txtSecNomineeState").value = "";
                        document.getElementById("hdnSecNomCitySeqNo").value = "";
                        document.getElementById("hdnSecNomStateIsoCode").value = "";
                        document.getElementById("hdnSecNomineeCity").value = "";
                        //return;
                    }

                    break;
                case "THN":
                    //3rd nominee
                    document.getElementById("txtThirdNomineeCity").value = "";
                    document.getElementById("txtThirdNomineeState").value = "";
                    document.getElementById("hdnThrdNomCitySeqNo").value = "";
                    document.getElementById("hdnThrdNomStateIsoCode").value = "";
                    document.getElementById("hdnThirdNomineeCity").value = "";
                    if (document.getElementById("txtThirdNomineePin").value.length == 6 && document.getElementById("txtThirdNomineeCountry").value.toUpperCase() == "INDIA") {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtThirdNomineePin").value, 'hdnThirdNomineeCity,txtThirdNomineeState,hdnThrdNomCitySeqNo,hdnThrdNomStateIsoCode');
                        FillCitiDropdownForPin(document.getElementById("hdnThirdNomineeCity").value, document.getElementById("btnThirdNomineeCity"), document.getElementById("txtThirdNomineeCity"));
                    } else {
                        document.getElementById("txtThirdNomineeCity").value = "";
                        document.getElementById("txtThirdNomineeState").value = "";
                        document.getElementById("hdnThrdNomCitySeqNo").value = "";
                        document.getElementById("hdnThrdNomStateIsoCode").value = "";
                        document.getElementById("hdnThirdNomineeCity").value = "";
                        //return;
                    }

                    break;
                case "FHNG":
                    //1st nominee Guardian
                    document.getElementById("txtMinorNomGrdAdd4").value = "";
                    document.getElementById("txtMinorNomGrdState").value = "";
                    document.getElementById("hdnFrstNomGuarCitySeqNo").value = "";
                    document.getElementById("hdnFrstNomGuarStateIsoCode").value = "";
                    document.getElementById("hdnMinorNomGrdAdd4").value = "";
                    if (document.getElementById("txtMinorNomGrdPIN").value.length == 6 && document.getElementById("txtMinorNomGrdCountry").value.toUpperCase() == "INDIA") {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtMinorNomGrdPIN").value, 'hdnMinorNomGrdAdd4,txtMinorNomGrdState,hdnFrstNomGuarCitySeqNo,hdnFrstNomGuarStateIsoCode');
                        FillCitiDropdownForPin(document.getElementById("hdnMinorNomGrdAdd4").value, document.getElementById("btnMinorNomGrdAdd4"), document.getElementById("txtMinorNomGrdAdd4"));
                    } else {
                        document.getElementById("txtMinorNomGrdAdd4").value = "";
                        document.getElementById("txtMinorNomGrdState").value = "";
                        document.getElementById("hdnFrstNomGuarCitySeqNo").value = "";
                        document.getElementById("hdnFrstNomGuarStateIsoCode").value = "";
                        document.getElementById("hdnMinorNomGrdAdd4").value = "";
                        //return;
                    }
                    break;
                case "SHNG":
                    //2nd nominee Guardian
                    document.getElementById("txtSecNomineeGuardianCity").value = "";
                    document.getElementById("txtSecNomineeGuardianState").value = "";
                    document.getElementById("hdnSecNomGuarCitySeqNo").value = "";
                    document.getElementById("hdnSecNomGuarStateIsoCode").value = "";
                    document.getElementById("hdnSecNomineeGuardianCity").value = "";
                    if (document.getElementById("txtSecNomineeGuardianPin").value.length == 6 && document.getElementById("txtSecNomineeGuardianCountry").value.toUpperCase() == "INDIA") {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtSecNomineeGuardianPin").value, 'hdnSecNomineeGuardianCity,txtSecNomineeGuardianState,hdnSecNomGuarCitySeqNo,hdnSecNomGuarStateIsoCode');
                        FillCitiDropdownForPin(document.getElementById("hdnSecNomineeGuardianCity").value, document.getElementById("btnSecNomineeGuardianCity"), document.getElementById("txtSecNomineeGuardianCity"));
                    } else {
                        document.getElementById("txtSecNomineeGuardianCity").value = "";
                        document.getElementById("txtSecNomineeGuardianState").value = "";
                        document.getElementById("hdnSecNomGuarCitySeqNo").value = "";
                        document.getElementById("hdnSecNomGuarStateIsoCode").value = "";
                        document.getElementById("hdnSecNomineeGuardianCity").value = "";
                        //return;
                    }
                    break;
                case "THNG":
                    //3rd nominee Guardian
                    document.getElementById("txtThrdNomineeGuardianCity").value = "";
                    document.getElementById("txtThrdNomineeGuardianState").value = "";
                    document.getElementById("hdnThrdNomGuarCitySeqNo").value = "";
                    document.getElementById("hdnThrdNomGuarStateIsoCode").value = "";
                    document.getElementById("hdnThrdNomineeGuardianCity").value = "";
                    if (document.getElementById("txtThrdNomineeGuardianPin").value.length == 6 && document.getElementById("txtThrdNomineeGuardianCountry").value.toUpperCase() == "INDIA") {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtThrdNomineeGuardianPin").value, 'hdnThrdNomineeGuardianCity,txtThrdNomineeGuardianState,hdnThrdNomGuarCitySeqNo,hdnThrdNomGuarStateIsoCode');
                        FillCitiDropdownForPin(document.getElementById("hdnThrdNomineeGuardianCity").value, document.getElementById("btnThrdNomineeGuardianCity"), document.getElementById("hdnThrdNomineeGuardianCity"));
                    } else {
                        document.getElementById("txtThrdNomineeGuardianCity").value = "";
                        document.getElementById("txtThrdNomineeGuardianState").value = "";
                        document.getElementById("hdnThrdNomGuarCitySeqNo").value = "";
                        document.getElementById("hdnThrdNomGuarStateIsoCode").value = "";
                        document.getElementById("hdnThrdNomineeGuardianCity").value = "";
                        // return;
                    }
                    break;
                //default:
            }
        }
            function GetKRAStatus(sourcectrlname, targetctrlname) {
                if (document.all(sourcectrlname).value != "") {
                    var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');

                    if (KeyValue.toString().toUpperCase() == "TRUE") {
                        GET_DECRIPTION_FOR_CODE('', 'GETKYCSTATUS', document.all(sourcectrlname).value, targetctrlname + ',null,null');
                    }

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
        function hdnBranch_onChange() {
            document.all("txtBranch").value = "";
        }
        function cmdAddNew_onClick() {
            var bConfirm;
            var sMessage;
            sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
            bConfirm = confirm(sMessage);
            return bConfirm;
        }
        function body_onload() {
            refNo = parseInt(document.all("hdnRefPOAId").value);
            refNoSign = parseInt(document.all("hdnRefNoSign").value);
            refCMIDs = parseInt(document.all("hdnRefCMIDs").value);
            var custid_maxlength = getKeyValueSetting('CBS_CUSTID_LENGTH', 'CDSL');
            document.all("txtCustIdFirstHolder").maxLength = custid_maxlength;
            document.all("txtCustIdSecondHolder").maxLength = custid_maxlength;
            document.all("txtCustIdThirdHolder").maxLength = custid_maxlength;

            lstReportFormatOnClick();
            EnableIPVDetails();

            //CDSL DP - 119    
            var AcType = document.all("hdnAcctType").value;
            var AcSubType = document.all("hdnAcctSubType").value;

            if ((AcType == 21 && AcSubType == 82)) {
                document.all("trPMS1").style.display = "inline";
                document.all("trPMS2").style.display = "inline";
                document.all("trPMS3").style.display = "inline";
            }
            else {
                document.all("trPMS1").style.display = "none";
                document.all("trPMS2").style.display = "none";
                document.all("trPMS3").style.display = "none";
            }
            //End

            document.all("hdnVoluntaryNonBSDA").value = getKeyValueSetting('VoluntaryNonBSDA', 'SYS');
            if (document.all("hdnVoluntaryNonBSDA").value == "TRUE") {
                document.all("VoluntaryNonBSDA").style.display = 'inline';
            } else {
                document.all("VoluntaryNonBSDA").style.display = 'none';
            }

            //fnTabClick('0');
            if (document.all("hdnCurrenttab").value.length == 0 || document.all("hdnCurrenttab").value == "") {
                document.all("hdnCurrenttab").value = 0;
            }
            else {
                document.all("hdnCurrenttab").value;
            }
            fnTabClick(document.all("hdnCurrenttab").value);

            if (document.all("hdnCurrentNom").value.length == 0 || document.all("hdnCurrentNom").value == "") {
                document.all("hdnCurrentNom").value = 1;
            }
            else {
                document.all("hdnCurrentNom").value;
            }

            if (document.all("optNominee").checked == true && document.all("hdnCurrenttab").value == "2") {
                opttblNomineeList_onclick(document.all("hdnCurrentNom").value);
            }

            Tab_onclick(true, false, false);
            document.all("txtAcctType").style.display = "NONE"
            document.all("txtGardianAccType").style.display = "NONE"


            //document.all("pnlNRILocalAddess").style.display="none";
            var Aadhar_Details = getKeyValueSetting('SUPPORT_AADHAR_DETAILS_FIELDS', 'CDSL');
            document.getElementById("tdAdharVaultRefNo").style.display = "none";
            document.getElementById("tdAdharSecondHeaderVaultRefNo").style.display = "none";

            if (Aadhar_Details == "Y") {
                document.getElementById("tdAdharVaultRefNo").style.display = "inline";
                document.getElementById("tdAdharSecondHeaderVaultRefNo").style.display = "inline";
            }

            if (document.all("hdnCommand").value == "VIEW") {
                document.all("chkPermanentAddr").disabled = true;
                document.all("cmdDelete").disabled = true;
                document.all("btnScanPOAImage").disabled = true;
                document.all("btnAttachPOAImage").disabled = true;
                document.all("btnAttachClientImage").disabled = true;
                document.all("btnScanClientImage").disabled = true;

                document.all("cmdCopyDetails").disabled = true;
                document.all("Button1").disabled = true;
                document.all("cmdBusinessNatureHelp").disabled = true;
                document.all("cmdSearchGroup").disabled = true;
                //document.all("cmdBankSearch").disabled = true;	
                document.all("cmdDivBankSearch").disabled = true;
                document.all("cmdBillScheme").disabled = true;
                document.all("cmdChrgsBnkSearch").disabled = true;
                document.all("cmdRelSearch").disabled = true;
                document.all("cmdBranchSearch").disabled = true;
                // Divident Bank Details.				
                //document.all("chkDivBankECS").checked = false;	

                document.all("txtMinorNomGrdName").disabled = true;
                document.all("txtMinorNomGrdMiddleName").disabled = true;
                document.all("txtMinorNomGrdLastName").disabled = true;
                document.all("txtMinorNomGrdAdd1").disabled = true;
                document.all("txtMinorNomGrdAdd2").disabled = true;
                document.all("txtMinorNomGrdAdd3").disabled = true;
                document.all("txtMinorNomGrdAdd4").disabled = true;
                document.all("txtMinorNomGrdPIN").disabled = true;
                document.all("txtMinorNomGrdState").disabled = true;
                document.all("txtMinorNomGrdCountry").disabled = true;
                document.all("ddlNomineeGuardianRelationship").disabled = true;
                document.all("chkGardianAddress").disabled = true;
                document.all("chkNGAddress").disabled = true;
                document.all("cmdAddClientSignatory").disabled = true;
                //document.all("lstPOANumber").disabled = true;
                //document.all("lstImageNoClient").disabled = true;
                //document.all("lstImageSrc").disabled = true;
                document.all("cmdFranchise").disabled = true;
                //Mayur D. | 11062025 | CDSL Nominee Circular 
                document.all("lblBSDAConsentDate").style.display = "inline";
                document.all("txtBSDAConsentDate").style.display = "inline";
                document.all("txtBSDAConsentDate").disabled = true;
                document.all("lblDemiseDate").style.display = "inline";
                document.all("txtDemiseDate").style.display = "inline";
                document.all("txtDemiseDate").disabled = true;
                document.all("lblFrozenFor").style.display = "inline";
                document.all("selFrozenFor").style.display = "inline";
                document.all("selFrozenFor").readOnly = "readonly";
                document.all("lblFrozenStatus").style.display = "inline";
                document.all("selFrozenStatus").style.display = "inline";
                document.all("selFrozenStatus").readOnly = "readonly";
                //Mayur D. | 11062025 | CDSL Nominee Circular |end|
                /*document.all("lblnmfrtDemiseDate").style.display = "inline";
                document.all("txtFirstNomineeDemiseDate").style.display = "inline";
                document.all("txtFirstNomineeDemiseDate").disabled = true;
                document.all("lblnmsecDemiseDate").style.display = "inline";
                document.all("txtSecondNomineeDemiseDate").style.display = "inline";
                document.all("txtSecondNomineeDemiseDate").disabled = true;
                document.all("lblnmthrdDemiseDate").style.display = "inline";
                document.all("txtThirdNomineeDemiseDate").style.display = "inline";*/
                document.all("chkBSDA").disabled = true;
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
            if (document.all("optNGNone").checked == true) {
                document.all("rowNegativeNDtls").style.display = "inline";
                document.all("txtNomineeDOB").value == "dd/mm/yyyy";
                //Mayur D. 05June2025
                document.all("lblFlgNMDeState").style.display = "none";
                document.all("lstFlgNMDeState").style.display = "none";
                //Mayur D. 05June2025 end
            }
            try {
                document.all("hdnBranch").focus();
            }
            catch (e) { }
            if (document.all("optNominee").checked) {
                //opttblNomineeList_onclick('1');
                opttblNomineeList_onclick(document.all("hdnCurrentNom").value);
                document.all("tblNomineeList").style.display = "block";
                document.all("tblNomineeList").style.display = "inline";
                //document.all("optNomineeTable1").checked = "true";
                var nomchk = document.all("hdnCurrentNom").value;
                document.all("optNomineeTable" + nomchk).checked = "true";

                document.all("pnlGardianDetails").style.display = "none";
                document.all("pnlNomineeDetails").style.display = "inline";
                document.all("pnlNomineeDetails2").style.display = "inline";
                document.all("pnlNomineeDetails3").style.display = "inline";

                chkMinor_onclick(document.all("chkNomineeIsMinor").checked);
                chkSecMinor_onclick(document.all("chkSecNomineeIsMinor").checked);
                chkThirdMinor_onclick(document.all("chkThirdNomineeIsMinor").checked);
                document.all("rowNegativeNDtls").style.display = "none";
            }
            else if (document.all("optGuardian").checked) {

                document.all("pnlGardianDetails").style.display = "inline";
                document.all("pnlNomineeDetails").style.display = "none";
                document.all("pnlNomineeDetails2").style.display = "none";
                document.all("pnlNomineeDetails3").style.display = "none";
                document.all("txtNomineeDOB").value == "dd/mm/yyyy";
                document.all("rowNegativeNDtls").style.display = "none";
                //Mayur D. 05June2025
                document.all("lblFlgNMDeState").style.display = "none";
                document.all("lstFlgNMDeState").style.display = "none";
                //Mayur D. 05June2025 end
            }
            else if (document.all("optNGNone").checked) {

                //document.all("optNominee").checked=true;
                document.all("pnlGardianDetails").style.display = "none";
                document.all("pnlNomineeDetails").style.display = "none";
                document.all("pnlNomineeDetails2").style.display = "none";
                document.all("pnlNomineeDetails3").style.display = "none";
                //document.all("pnlNGDetails").style.display="none";
                document.all("txtNomineeDOB").value == "dd/mm/yyyy";
                document.all("rowNegativeNDtls").style.display = "inline";
            }

            //document.all("pnlCrrAddress").style.display="inline";
            /*
            document.all("pnlCrrAddress").style.display="none";
            document.all("pnlNRILocalAddess").style.display="none";
            document.all("pnlNRIFrgnAddress").style.display="none";	*/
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
                errDlg.style.visibility = "visible";
                cmd_DisplayErrDialog_onclick();
            }
            else {
                //populatelstAccntType();
            }

            document.getElementById("cmdPaymentDetails").value = "+";
            cmdShowPayment_Click("+");
            EnableDisablePayment();

            // document.getElementById("lstNomineeRelation").value = "0";
            //lstNomineeRelation_onchange();
            //alert(document.all("lstAccntType").value);
            //alert(document.all("lstAcctSubType").value);
            lstImageNoClient_OnClick();
            lstPOANumber_OnClick();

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
            else {
                document.all("ChkFirstHldrPanExemption").checked = false;
                document.all("txtHldrPAN").readOnly = false;
            }
            if (document.all("txtSecHldrPAN").value == "EXMPT1234E") {
                document.all("ChkSecHldrPanExemption").checked = true;
                document.all("txtSecHldrPAN").readOnly = true;
            }
            else {
                document.all("ChkSecHldrPanExemption").checked = false;
                document.all("txtSecHldrPAN").readOnly = false;
            }
            if (document.all("txtTrdHldrPAN").value == "EXMPT1234E") {
                document.all("ChkThirdHldrPanExemption").checked = true;
                document.all("txtTrdHldrPAN").readOnly = true;
            }
            else {
                document.all("ChkThirdHldrPanExemption").checked = false;
                document.all("txtTrdHldrPAN").readOnly = false;
            }

            GetKRAStatus('txtHldrPAN', 'spnFirstHldrPanKraStatus');
            GetKRAStatus('txtSecHldrPAN', 'spnSecHldrPanKraStatus');
            GetKRAStatus('txtTrdHldrPAN', 'spnThirdHldrPanKraStatus');

            chkTrustSupport_click('OnLoad');
            if (!document.all("cmdBranchSearch").disabled)
                document.all("cmdBranchSearch").focus();
            try {
                if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText == '13029500') {
                    document.getElementById("tblDISFATCA").style.display = "";
                    document.getElementById("tblfatcainfo").style.display = "";

                    document.getElementById("tblSecHldrfatcainfo").style.display = "";
                    document.getElementById("tblThirdHldrfatcainfo").style.display = "";
                }
                if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText == '13029500') {
                    document.getElementById("tdKYCRefNo").style.display = "inline";
                }
                if (window.parent.frames("Header").document.all("lblCDSLDpId").innerText == '13014200') {
                    document.getElementById("tblfatcainfo").style.display = "";
                    document.getElementById("tblSecHldrfatcainfo").style.display = "";
                    document.getElementById("tblThirdHldrfatcainfo").style.display = "";
                }
            }
            catch (ex) { }
            FatcaDetailsShowHide(document.all("chkFATCAIncome").checked);
            SecHldrFatcaDetailsShowHide(document.all("chkSecHldrFATCAIncome").checked);
            ThirdHldrFatcaDetailsShowHide(document.all("chkTrdHldrFATCAIncome").checked);

            var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'CDSL');
            if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
                document.all("btnGetTokenFirstHolder").style.display = 'inline';
                document.all("btnGetTokenSecondHolder").style.display = 'inline';
                document.all("btnGetTokenThirdHolder").style.display = 'inline';
                document.all("btnGetTokenFirstNominee").style.display = 'inline';
                document.all("btnGetTokenSecondNominee").style.display = 'inline';
                document.all("btnGetTokenThirdNominee").style.display = 'inline';

                document.all("btnGetAadharFirstHolder").style.display = 'inline';
                document.all("btnGetAadharSecondHolder").style.display = 'inline';
                document.all("btnGetAadharThirdHolder").style.display = 'inline';
                document.all("btnGetAadharFirstNominee").style.display = 'inline';
                document.all("btnGetAadharSecondNominee").style.display = 'inline';
                document.all("btnGetAadharThirdNominee").style.display = 'inline';
            }
            else {
                document.all("btnGetTokenFirstHolder").style.display = 'none';
                document.all("btnGetTokenSecondHolder").style.display = 'none';
                document.all("btnGetTokenThirdHolder").style.display = 'none';
                document.all("btnGetTokenFirstNominee").style.display = 'none';
                document.all("btnGetTokenSecondNominee").style.display = 'none';
                document.all("btnGetTokenThirdNominee").style.display = 'none';
                document.all("btnGetAadharFirstHolder").style.display = 'none';
                document.all("btnGetAadharSecondHolder").style.display = 'none';
                document.all("btnGetAadharThirdHolder").style.display = 'none';
                document.all("btnGetAadharFirstNominee").style.display = 'none';
                document.all("btnGetAadharSecondNominee").style.display = 'none';
                document.all("btnGetAadharThirdNominee").style.display = 'none';
            }

            if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
            } else {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
            }

            if (document.all("txtNRILCountry").value.toUpperCase() == "INDIA") {
                document.all("txtNRILState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            } else {
                document.all("txtNRILState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
            }

            if (document.all("hdnClientMode").value == "NEW") {
                if (document.getElementById("txtHldrCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FH");
                }
                if (document.getElementById("txtNGCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FHN");
                }
                if (document.getElementById("txtMinorNomGrdCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FHNG");
                }
                if (document.getElementById("txtGardianCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FHG");
                }
                if (document.getElementById("txtSecNomineeCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("SHN");
                }
                if (document.getElementById("txtSecNomineeGuardianCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("SHNG");
                }
                if (document.getElementById("txtThirdNomineeCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("THN");
                }
                if (document.getElementById("txtThrdNomineeGuardianCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("THNG");
                }
                if (document.getElementById("txtNRILCountry").value.toUpperCase() == "INDIA") {
                    PIN_onBlur("FHLADD");
                }
                PIN_onBlur("SH");
                PIN_onBlur("TH");
                PIN_onBlur("FHCADD");
            }

            //IBL PAN
            var ValidatePANOnline = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'CDSL');
            if (ValidatePANOnline == "Y") {

                document.all("trtxtHolder").style.display = "inline";
                document.all("trchkHolder").style.display = "inline";
                document.all("trchkFirstHolder").style.display = "inline";
                document.all("trtxtFirstHolder").style.display = "inline";
                document.all("trHolderDOB").style.display = "inline";
            }
            else {
                document.all("trtxtHolder").style.display = "none";
                document.all("trchkHolder").style.display = "none";
                document.all("trchkFirstHolder").style.display = "none";
                document.all("trtxtFirstHolder").style.display = "none";
                document.all("trHolderDOB").style.display = "none";
            }
            //IBL PAN
        }
        function cmd_DisplayErrDialog_onclick() {
            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "inline";
            else
                errDlg.style.display = "none";
        }
    </script>
</head>
<body>
    <%--<div id="Div1" style="Z-INDEX: 102; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; FILTER: CheckerBoard; BORDER-LEFT: #ffffcc 1px solid; BACKGROUND-COLOR: #ffffcc; VISIBILITY: hidden; BORDER-TOP: #ffffcc 1px solid; TOP: 5px; BORDER-RIGHT: #ffffcc 1px solid; LEFT: 28px"
	runat="server">
	<table id="TblerrorHeader">
		<tr>
			<th>
				<font color="#0000f">Validation summary </font>
			</th>
			<th>
				<a id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" name="DisplayErrDialog">
					<span style="CURSOR: hand"><u>V</u></span> </a>
			</th>
		</tr>
		<tr>
			<th>
				<table id="Tblerror" style="DISPLAY: none" runat="server">
				</table>
			</th>
		</tr>
	</table>
</div>--%>
    <form id="form1" runat="server">
        <input id="hdnThrdNomCitySeqNo"
       type="hidden"
       name="hdnThrdNomCitySeqNo"
       runat="server"
       style="WIDTH: 24px; HEIGHT: 19px" />

        </asp:CheckBoxList><input id="hdnSeniorCitizenAge" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" name="hdnSeniorCitizenAge"
				runat="server">
        <input id="hdnSelectedItem" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
				runat="server">
        <input id="hdnSerialNumber"
       type="hidden"
       name="hdnSerialNumber"
       runat="server"
       style="WIDTH: 24px; HEIGHT: 19px" />

        <input id="hdnSessionUser" style="WIDTH: 52px; HEIGHT: 19px" type="hidden" size="3" name="hdnSessionUser"
				runat="server">
        <input id="hdnCommand" style="WIDTH: 56px; HEIGHT: 16px" type="hidden" size="4" name="hdnCommand"
				runat="server">&nbsp;<input id="hdbBoStatus" style="WIDTH: 56px; HEIGHT: 16px" type="hidden" size="4" name="hdbBoStatus"
				runat="server">
        <input id="hdnPreviousTimeStamp" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1"
				name="hdnPreviousTimeStamp" runat="server">
        
        <input id="hdnThrdAddrCity" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnThrdAddrCity"
							runat="server">
        <input id="hdnThrdHoldCitySeqNo" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnThrdHoldCitySeqNo" runat="server">
        <input id="hdnRefPOAId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
									name="hdnRefPOAId" runat="server">
        <input style="WIDTH: 0px; HEIGHT: 0px" accesskey="1" onclick="this.blur(); fnTabClick('0'); setFocusOnControl(hdnBranch)"
				type="button">
              <input style="width: 20px; height: 19px" id="hdnToken" size="1" type="hidden" name="hdnToken"
                runat="server">
<input style="width: 20px; height: 19px" id="hdnAcctID" size="1" type="hidden" name="hdnAcctID"
                runat="server">
<input style="width: 20px; height: 19px" id="hdnMode" size="1" type="hidden" name="hdnMode"
runat="server">
        <input type="hidden" id="hdnSrNo" name="hdnSrNo" runat="server" />
        				<tr>
					<td><strong>Additional Holder Details</strong></td>
					<td colspan="2"></td>
				</tr>
                <tr>
                <td valign="top"  align="left">
<div style="overflow: auto; width: 100%; height: 100%" id="divResult">
<asp:Xml ID="XMlViewECSDetails" runat="server" TransformSource="css/View_CDSL_Add_New_Holder.xslt"></asp:Xml>
</div>

    <td>
<input accesskey="N" style="width: 130px; height: 20px" id="cmdAddNewHolder" class="InputButton"
            tabindex="19"  value="+ Add New Holder" type="submit" name="cmdAddNewHolder" runat="server">&nbsp;
</td>
                    <div id="errorDialog" style="display: none; visibility: hidden; background-color: #fff3cd; border: 2px solid #dc3545; padding: 15px; margin: 10px 0;">
        <h4 style="color: #dc3545; margin-top: 0;">Validation Errors</h4> </div>
&nbsp;
</td></tr>
            <div>
            
                <table id="tabContent" runat="server" cellspacing="0" cellpadding="0" width="100%" border="0"  style="display:none;">
				    <tr>
					    <td width="15%">&nbsp;</td>
					    <td width="35%">&nbsp;</td>
					    <td width="50%">&nbsp;</td>
				    </tr>
				
 
    <tr>

 
         <td style="text-align: left; white-space: nowrap;">
    <label for="lstSerialNumber">Select No.</label>
    <select
                 id="lstSerialNumber"
                 name="lstSerialNumber"
                 tabindex="14"
                 style="width: 160px; margin-left: 8px;"
                 runat="server" onchange="document.getElementById('hdnSrNo').value = this.value;">
    <option value=""></option>
    </select>
    <span style="color: red">*</span>
    </td>
 
    
    </tr>

				    <tr>
					    <td>Title &amp; Name</td>
					    <td colspan="2">
						    <input class="InputText" id="txtTrdHldrTitle" style="WIDTH: 41px; HEIGHT: 20px" tabindex="1" onkeyup="this.value = this.value.toUpperCase();"
							    maxlength="10" size="1" name="txtTrdHldrTitle" runat="server">&nbsp; 
						    <input class="InputText" id="txtTrdHldrName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
							    tabindex="2" maxlength="100" size="38" name="Text36" runat="server">&nbsp;
					    </td>
				    </tr>
				    <tr>
					    <td>Middle Name</td>
					    <td colspan="2">
						    <input class="InputText" id="txtTrdHldrMidName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
							    tabindex="3" maxlength="20" size="38" name="Text37" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>Last Name &amp; Suffix</td>
					    <td colspan="2">
						    <input class="InputText" id="txtTrdHldrLstName" onblur="NameTxtOnChange(this);" style="WIDTH: 234px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
							    tabindex="4" maxlength="20" size="33" name="Text38" runat="server">&nbsp; 
						    <input class="InputText" id="txtTrdHldrSuffx" style="WIDTH: 69px; HEIGHT: 20px" tabindex="5" onkeyup="this.value = this.value.toUpperCase();"
							    maxlength="10" size="6" name="txtTrdHldrSuffx" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>Father/Hus Name</td>
					    <td colspan="2">
						    <input class="InputText" id="txtTrdHldrFHName" onblur="NameTxtOnChange(this);" style="WIDTH: 262px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
							    tabindex="6" maxlength="50" size="38" name="Text39" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>Address/Building</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThrdAddrBldg" style="WIDTH: 262px; HEIGHT: 20px" tabindex="7" onkeyup="this.value = this.value.toUpperCase();"
							    maxlength="55" size="38" name="txtThrdAddrBldg" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>Street/Area</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThrdAddrStreet" style="WIDTH: 262px; HEIGHT: 20px" tabindex="8" onkeyup="this.value = this.value.toUpperCase();"
							    maxlength="55" size="38" name="txtThrdAddrStreet" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>Locality</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThrdAddrLocality" style="WIDTH: 262px; HEIGHT: 20px" tabindex="9" onkeyup="this.value = this.value.toUpperCase();"
							    maxlength="55" size="38" name="txtThrdAddrLocality" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>City</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThrdAddrCity" style="WIDTH: 128px; HEIGHT: 20px" tabindex="10" onkeyup="this.value = this.value.toUpperCase();"
							    maxlength="25" size="16" name="txtThrdAddrCity" runat="server"> 
						    <input class="InputButton" id="btnThrdAddrCity" style="WIDTH: 20px; HEIGHT: 20px" onclick="btnCityHlist_onclick1('txtThrdAddrPin,txtThrdAddrCity,hdnThrdHoldCitySeqNo')"
							    tabindex="11" type="button" value="..." name="btnThrdAddrCity" runat="server">&nbsp;PIN
						    <input class="InputText" id="txtThrdAddrPin" onblur="PIN_onBlur('TH');" style="WIDTH: 94px; HEIGHT: 20px"
							    tabindex="12" onkeypress="eventHandler('NUMBER','')"  maxlength="6" size="10" name="txtThrdAddrPin" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>ISD Code</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThirdHoldISDCodePhone" style="WIDTH: 40px; HEIGHT: 20px"
							    tabindex="13" name="txtThirdHoldISDCodePhone" value="91" runat="server">&nbsp;
						    <input class="InputButton" id="btnISDThirdHPhonelist" style="WIDTH: 20px; HEIGHT: 20px"
							    onclick="btnISDThirdHPhonelist_onclick()" tabindex="14" type="button" value="..." name="btnISDThirdHPhonelist" runat="server">
						    Phone <input class="InputText" id="txtThrdAddrPhone" style="WIDTH: 141px; HEIGHT: 20px" tabindex="15"
							    maxlength="17" onkeypress="eventHandler('NUMBER','')" size="18" name="txtThrdAddrPhone" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>ISD Code</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThirdHoldISDCodeMobile" style="WIDTH: 40px; HEIGHT: 20px"
							    tabindex="16" name="txtThirdHoldISDCodeMobile" value="91" runat="server">&nbsp;
						    <input class="InputButton" id="btnISDThirdHMobilelist" style="WIDTH: 20px; HEIGHT: 20px"
							    onclick="btnISDThirdHMobilelist_onclick()" tabindex="17" type="button" value="..." name="btnISDThirdHMobilelist" runat="server">
						    Mobile No <input class="InputText" id="txtThirdMobileNo" style="WIDTH: 141px; HEIGHT: 20px" tabindex="18"
							    maxlength="10" onkeypress="eventHandler('NUMBER','')" size="18" name="txtThirdMobileNo" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>EMail Id</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThrdAddrEmail" style="WIDTH: 262px; HEIGHT: 20px" tabindex="19"
							    maxlength="50" size="38" name="txtThrdAddrEmail" runat="server">
					    </td>
				    </tr>
				    <tr id="trchkHolder">                    
					    <td></td>
					    <td colspan="2">
						    <input id="chkThirdHolder" tabindex="20" onclick="CopyThirdHldrName()" 
						     type="checkbox" name="chkThirdHolder" runat="server"><font size="1">Same as Holder Name</font>
					    </td>
				    </tr>
				    <tr id="trtxtHolder">                    
					    <td>Name on Pan Card</td>
					    <td colspan="2">
						    <asp:TextBox ID="txtThirdHldrNamePan" TabIndex="21" runat="server" Width="250px" CssClass="InputText"
											    MaxLength="100" Height="20px"></asp:TextBox>&nbsp
					    </td>
				    </tr>
				     <tr id="trHolderDOB">                    
					    <td>DOB</td>
					    <td colspan="2">
						    <input class="InputText" id="txtThirdHolderDOB" style="WIDTH: 85px; HEIGHT: 20px" tabindex="22"
								    maxlength="10"  size="8" value="dd/mm/yyyy" onkeydown="date_onkeydown()" name="txtThirdHolderDOB" runat="server">&nbsp
					    </td>
				    </tr>
                  <%-- <tr id="trHolderDOB">
                     <td>DOB</td>
                        <td colspan="3">
                           <input class="InputText" id="txtSecondHolderDOB" style="width: 85px; height: 20px" tabindex="13"
                                   maxlength="10" size="8" value="dd/mm/yyyy" name="txtThirdHolderDOB" runat="server">
                                    </td>
                                    <td>
                                        <input class="InputText" id="txtThirdHolderDOB" style="width: 85px; height: 20px" tabindex="13"
                                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtThirdHolderDOB" runat="server">&nbsp
                                    </td>
                                </tr>--%>

				    <tr>
					    <td>PAN/GIR<br>
						    <span id="spnThirdHldrPanKraStatus" style="COLOR: red"></span>
					    </td>
					    <td colspan="2">
						    <input class="InputText" id="txtTrdHldrPAN" onblur="GetKRAStatus('txtTrdHldrPAN','spnThirdHldrPanKraStatus');"
							    style="WIDTH: 99px; HEIGHT: 20px" tabindex="23" maxlength="10" onchange="txtPAN_onChange(this)" onkeyup="this.value = this.value.toUpperCase();"
							    onkeypress="eventHandler('PAN','')" size="11" name="txtTrdHldrPAN" runat="server">&nbsp;
						    <input class="inputButton" id="cmdVerifyPANTrd" style="WIDTH: 40px; HEIGHT: 20px" disabled
							    accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="24" type="button" value="Verify" name="cmdVerifyPANTrd">&nbsp; 
						    PAN Exemption <input id="ChkThirdHldrPanExemption" onclick="chkPANExemption_onChange('THIRD')" tabindex="25"
							    type="checkbox" name="ChkThirdHldrPanExemption" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>Pan Flag</td>
					    <td colspan="2">
						    <asp:DropDownList Style="heigth: 20px" ID="lst3rdPanFlag" TabIndex="26" Width="300" runat="server">
						    </asp:DropDownList>
					    </td>
				    </tr>
				    <tr>
					    <td>Circle/Ward</td>
					    <td colspan="2">
						    <input class="InputText" id="txtTrdHldrCW" style="WIDTH: 99px; HEIGHT: 20px" tabindex="27" onkeyup="this.value = this.value.toUpperCase();"
							    maxlength="15" size="11" name="Text40" runat="server">
					    </td>
				    </tr>
				    <tr>
					    <td>Aadhar Id</td>
					    <td colspan="2">
						    <input class="InputText" id="txtAadharIdThirdHolder" tabindex="28" maxlength="12" name="txtAadharIdThirdHolder"
							    runat="server"> &nbsp;
						    <input style="WIDTH: 80px; HEIGHT: 20px" id="btnGetTokenThirdHolder" class="inputButton"
							    runat="server" tabindex="29" value="Get Token" type="button" name="btnGetTokenThirdHolder">
					    </td>
				    </tr>
				    <tr id="tdAdharSecondHeaderVerify">
					    <td>Is Aadhar Verified</td>
					    <td colspan="2">
						    <input type="checkbox" id="chkThrdHoldAadharVerify" name="chkThrdHoldAadharVerify" runat="server">
					    </td>
				    </tr>
				    <tr id="tdAdharSecondHeaderVaultRefNo">
					    <td>Aadhar Vault Ref. No.</td>
					    <td colspan="2">
						    <input class="InputText" maxlength="75" id="txtAadharVaultRefThirdHolder"  name="txtAadharVaultRefThirdHolder"
							    runat="server"> &nbsp;
						    <input style="WIDTH: 80px; HEIGHT: 20px" id="btnGetAadharThirdHolder" class="inputButton"
							    runat="server" tabindex="30" value="Get Aadhar" type="button" name="btnGetAadharThirdHolder">
					    </td>
				    </tr>
				    <tr>
					    <td>Ann Income</td>
					    <td colspan="2">
						    <select id="lstThrdHldrAnnualIncome" style="WIDTH: 144px" tabindex="31" name="lstThrdHldrAnnualIncome"
							    runat="server">
						    </select>
					    </td>
				    </tr>
				    <tr>
					    <td>Mode of Operation</td>
					    <td colspan="2">
						    <SELECT id="lstModeOfOpr" style="WIDTH: 156px;heigth: 20px" tabindex="32" name="lstModeOfOpr" runat="server">
							    <OPTION value="0" selected>Sole Holder</OPTION>
							    <OPTION value="1">Jointly</OPTION>
							    <OPTION value="2">Anyone or Survivor</OPTION>
							    <OPTION value="3">First holder</OPTION>
						    </SELECT>
					    </td>
				    </tr>
				
				    <!-- Third Holder FATCA Details Section - Inside same table with colspan="3" -->
				    <tr>
					    <td colspan="3">
						    <table style="DISPLAY: inline" id="tblThirdHldrfatcainfo" width="100%">
							    <tr>
								    <td><strong> Holder FATCA Details</strong></td>
							    </tr>
							    <tr>
								    <td>
									    <input id="chkTrdHldrFATCAIncome" tabindex="33" type="checkbox" name="chkTrdHldrFATCAIncome"
										    runat="server" onclick="ThirdHldrFatcaDetailsShowHide(this.checked)"> 
									    <label for="lblTrdHldrFATCAIncome">Tax Resident of any country other than India?</label>
								    </td>
							    </tr>
						    </table>
					    </td>
				    </tr>
				
				    <tr>
					    <td colspan="3">
						    <table style="DISPLAY: inline" runat="server" id="tblThirdHldrfatcaDetail" width="100%">
							    <tr>
								    <td width="20%">
									    <label id="lblTrdHldrFatcaCountryofBirth">Country of Birth</label>
								    </td>
								    <td width="30%">
									    <asp:TextBox ID="txtTrdHldrFatcaCountryofBirth" TabIndex="34" runat="server" Width="200px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										    MaxLength="50" Height="20px"></asp:TextBox>
								    </td>
								    <td width="20%">
									    <label id="lblTrdHlderFatcaPlaceofBirth">Place of Birth</label>
								    </td>
								    <td width="30%">
									    <asp:TextBox ID="txtTrdHlderFatcaPlaceofBirth" TabIndex="35" runat="server" Width="200px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										    MaxLength="50" Height="20px"></asp:TextBox>
								    </td>
							    </tr>
							    <tr>
								    <td>
									    <label id="lblTrdHldrTINCountry">Country of TIN</label>
								    </td>
								    <td>
									    <asp:TextBox ID="txtTrdHldrTINCountry" TabIndex="36" runat="server" Width="200px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										    MaxLength="50" Height="20px"></asp:TextBox><font color="red">*</font>
								    </td>
								    <td>
									    <label id="lblTrdHldrTINNo">TIN No.</label>
								    </td>
								    <td>
									    <asp:TextBox ID="txtTrdHldrTINNo" TabIndex="37" runat="server" Width="200px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										    MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
								    </td>
							    </tr>
							    <tr>
								    <td>
									    <label id="lblTrdHldrTINType">TIN Type</label>
								    </td>
								    <td colspan="3">
									    <asp:TextBox ID="txtTrdHldrTINType" TabIndex="38" runat="server" Width="200px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										    MaxLength="30" Height="20px"></asp:TextBox><font color="red">*</font>
								    </td>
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
                    tabindex="24" value="Delete" type="submit" name="cmdCancel" onclick="return cmdSave_onClick();" runat="server">
<input style="width: 20px; height: 19px" id="Hidden1" size="1" type="hidden" name="hdnToken"
                runat="server">
<input style="width: 20px; height: 19px" id="Hidden2" size="1" type="hidden" name="hdnAcctId"
                runat="server">
<input style="width: 20px; height: 19px" id="Hidden3" size="1" type="hidden" name="hdnMode"
runat="server">
</td>
</tr>
</table><!-- CLOSE main third-holder table -->

        </div> <!-- CLOSE main div -->

    </form>
</body>
</html>