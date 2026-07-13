<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm_CDSL_AdditionalNominee.aspx.cs" Inherits="eDPBOS.CDSL.frm_CDSL_AdditionalNominee" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Default</title>
<meta content="False" name="vs_showGrid"/>
<meta content="Microsoft Visual Studio 7.0" name="GENERATOR"/>
<meta content="C#" name="CODE_LANGUAGE"/>
<meta content="JavaScript" name="vs_defaultClientScript"/>
<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema"/>
<link href="css/eDPBOSS.css" type="text/css" rel="stylesheet"/>
<link href="css/menu.css" type="text/css" rel="stylesheet"/>
<link href="css/tabsheet.css" type="text/css" rel="stylesheet"/>
<script language="javascript" src="Script/Ind_Acct_tabsheet.js"></script>
<script language="Javascript" src="script/menu.js"></script>
<script language="Javascript" src="script/util.js"></script>
<script language="Javascript" src="../Core/scripts/menu.js"></script>
<script language="Javascript" src="../Core/scripts/util.js"></script>
<script language="Javascript" src="../core/scripts/DefaultValues.js"> </script>
<script language="Javascript" src="scripts/util.js"></script>
<script language="Javascript" src="scripts/CLI_SimpleAcct.js"></script>
	<script language="Javascript">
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

        function RequireBankAccNo() {
            

            if (document.all("txtThirdNomineeOtherBankCode").value.toString() != "") {
                document.all("spnThirdNomineeOtherBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnThirdNomineeOtherBankAcctNo").style.display = "none";
            }
        }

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

        function setHiddenShareForCurrentSerial() {

            var serial = parseInt(document.getElementById("<%= hdnSerialNumber.ClientID %>").value, 10);
            var share = document.getElementById("<%= txtThirdNomineeSharePercentage.ClientID %>").value;

            if (serial >= 4 && serial <= 10) {
                var hdn = document.getElementById("hdnNominee" + serial + "SharePercentage");
                if (hdn) {
                    hdn.value = share;
                }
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
        function isEmpty(v) {
            return v == null || v.trim() === "";
        }

        function ValidateNominee() {

            var hasError = false;

            function addLocalError(msg) {
                hasError = true;
                addError(msg);
            }

            // ================= SERIAL =================
            var serial = document.getElementById("<%= hdnSerialNumber.ClientID %>").value;
            if (isEmpty(serial))
                addLocalError(" Nominee: Serial No required");

            // ================= NAME =================
            var firstName = document.getElementById("<%= txtThirdNomineeFirstName.ClientID %>").value.trim();
            if (firstName === "")
                addLocalError(" Nominee: First name Required");
            else if (!/^[A-Za-z ]+$/.test(firstName))
                addLocalError(" Nominee: Name must contain alphabets only");

            var lastName = document.getElementById("<%= txtThirdNomineeLastName.ClientID %>").value.trim();
            if (lastName === "")
                addLocalError(" Nominee: Last Name Required");
            else if (!/^[A-Za-z ]+$/.test(lastName))
                addLocalError(" Nominee: Name must contain alphabets only");

            // ================= ADDRESS =================
            if (isEmpty(document.getElementById("<%= txtThirdNomineeAddress1.ClientID %>").value))
                addLocalError(" Nominee: Address Required");

            if (isEmpty(document.getElementById("<%= txtThirdNomineeCity.ClientID %>").value))
                addLocalError(" Nominee: City Required");

            if (document.all("txtThirdNomineeState").value == "") {
                sErrMsg = "Nominee: State Required";
                addLocalError(sErrMsg);
            }
            // ================= COUNTRY =================
            var country = document.getElementById("<%= txtThirdNomineeCountry.ClientID %>").value.trim();
            if (country === "")
                addLocalError(" Nominee: Country Required");

            // ================= PIN =================
            var pin = document.getElementById("<%= txtThirdNomineePin.ClientID %>").value.trim();
            if (pin === "")
                addLocalError(" Nominee : PIN is required");
            else if (country.toUpperCase() === "INDIA" && !/^\d{6}$/.test(pin))
                addLocalError(" Nominee : PIN should be of 6 digits");

            // ================= MOBILE =================
            var mobile = document.getElementById("<%= txtThirdNomineePhone.ClientID %>").value.trim();
    var isd = document.getElementById("<%= txtThirdNomineeISDCode.ClientID %>").value;

    if (mobile === "")
        addLocalError(" Nominee: Mobile No is Required");
    else if (isd == "91" && mobile.length !== 10)
        addLocalError(" Nominee: Invalid Mobile No. Enter 10 digit number");

    // ================= EMAIL =================
    var email = document.getElementById("<%= txtThirdNomineeEmailId.ClientID %>").value.trim();
    if (email === "")
        addLocalError(" Nominee: Email Id is Required");
    else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email))
        addLocalError(" Nominee: Invalid Email format");

    // ================= AADHAAR =================
    var aadhaar = document.getElementById("<%= txtThirdNomineeUid.ClientID %>").value.trim();
    if (aadhaar !== "" && !/^\d{12}$/.test(aadhaar))
        addLocalError(" Nominee : Adhar card No should be 12 digit.");

    // ================= PAN =================
    var pan = document.getElementById("<%= txtThirdNomineePan.ClientID %>").value.trim();
    if ((document.all("txtThirdNomineePan").value.trim() != "") && (document.all("txtThirdNomineePan").value.length != 10)) {
        sErrMsg = "Nominee: Invalid PAN no ";
        addLocalError(sErrMsg);
    }

    if (document.all("txtThirdNomineeOtherBankCode").value.toString() != "") {
        if (document.all("txtThirdNomineeOtherBankAcctNo").value.toString() == "") {
                    sErrMsg = "Nominee: Bank Account Number required ";
                    addLocalError(sErrMsg);
        }
    }

    // ================= RELATION =================
    if (document.getElementById("<%= ddlThirdNomineeRelationshipCode.ClientID %>").value == "-1")
        addLocalError(" Nominee : Relation with Holder required");

    // ================= DOB (MINOR) =================
    var isMinor = document.getElementById("<%= chkThirdNomineeIsMinor.ClientID %>").checked;
    var dob = document.getElementById("<%= txtThirdNomineeDob.ClientID %>").value;

    if (isMinor) {
        if (dob === "dd/mm/yyyy" || dob === "")
            addLocalError(" Nominee: Nominee DOB Required.");
        else if (!isValidDateDDMMYYYY(dob))
            addLocalError(" Nominee: Invalid DOB format");
    }

    // ================= SHARE % =================
            var share = document.getElementById("<%= txtThirdNomineeSharePercentage.ClientID %>").value;
            if (share === "" || Number(share) <= 0)
                addLocalError(" Nominee Share Percentage Should Be Greater than Zero");
            if (Number(share) > 100)
                addLocalError(" Nominee Share Percentage Should Not Be Greater than 100");
            // ================= FINAL =================
            return !hasError;
        }

        function ValidateGuardianSection() {

            var hasError = false;

            function addLocalError(msg) {
                hasError = true;
                addError(msg);
            }

            // ================= NAME =================
            if (isEmpty(document.getElementById("<%= txtThrdNomineeGuardianFirstName.ClientID %>").value)) {
                addLocalError(" Nominee: Minor Nominee Guardian: First Name required");
            }

            // ================= LAST NAME =================
            if (document.all("hdnClientMode").value != "MODIFY_EXST") {
                if (isEmpty(document.getElementById("<%= txtThrdNomineeGuardianLastName.ClientID %>").value)) {
                    addLocalError(" Nominee: Minor Nominee Guardian: Last Name required");
                }
            }

            // ================= ADDRESS =================
            if (isEmpty(document.getElementById("<%= txtThrdNomineeGuardianAddress1.ClientID %>").value)) {
                addLocalError(" Nominee: Minor Nominee Guardian: Address required");
            }

            // ================= CITY =================
            if (isEmpty(document.getElementById("<%= txtThrdNomineeGuardianCity.ClientID %>").value)) {
                addLocalError(" Nominee: Minor Nominee Guardian: City required");
            }

            // ================= STATE =================
            if (isEmpty(document.getElementById("<%= hdnThrdNomGuarStateIsoCode.ClientID %>").value)) {
                addLocalError(" Nominee: Minor Nominee Guardian: State required");
            }

            // ================= COUNTRY =================
            var country = document.getElementById("<%= txtThrdNomineeGuardianCountry.ClientID %>").value;
    if (isEmpty(country) || country == "0") {
        addLocalError(" Nominee: Minor Nominee Guardian: Country required");
    }

    // ================= PIN =================
    var pin = document.getElementById("<%= txtThrdNomineeGuardianPin.ClientID %>").value.trim();
    if (pin === "") {
        addLocalError(" Nominee: Minor Nominee Guardian: PIN number required");
    }
    else if (country.toUpperCase() === "INDIA" && !/^\d{6}$/.test(pin)) {
        addLocalError(" Nominee: Minor Nominee Guardian: PIN should be of 6 digits");
    }

    // ================= RELATIONSHIP =================
    if (document.getElementById("<%= ddlThirdNomineeGuardianRelationship.ClientID %>").value == "-1") {
        addLocalError(" Nominee: Minor Nominee Guardian: Relation required");
    }

    // ================= PHONE =================
    if (isEmpty(document.getElementById("<%= txtThirdNomineeGuarPhone.ClientID %>").value)) {
        addLocalError("Guardian: Enter Phone Number");
    }

    // ================= PAN =================
    <%--var pan = document.getElementById("<%= txtThirdMinorNomineeGuardianPan.ClientID %>").value.trim();
    if (pan !== "" && !/^[A-Z]{5}[0-9]{4}[A-Z]$/.test(pan.toUpperCase())) {
        addLocalError(" Nominee: Minor Nominee Guardian: Invalid PAN");
    }--%>

    // ================= AADHAAR + VAULT =================
    <%--var aadhaar = document.getElementById("<%= txtThirdMinorNomineeGuardianAadhar.ClientID %>").value.trim();
            var vault = document.getElementById("<%= txtThirdMinorNomineeGuardianVaultRefNo.ClientID %>").value.trim();

            if (aadhaar !== "" && !/^\d{12}$/.test(aadhaar)) {
                addLocalError("Guardian: Adhar card No should be 12 digit.");
            }

            if (aadhaar !== "" && vault === "") {
                addLocalError("Nominee Detail :Adharvaultreference Number for Thired Nominee Guardian is Reuired");
            }

            if (aadhaar === "" && vault !== "") {
                addLocalError("Nominee Detail :Adhar Number for Thired Nominee Guardian is Reuired");
            }--%>

            // ================= FINAL =================
            return !hasError;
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

        function cmdSave_onClick() {

            //alert("cmdSave");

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

        function eventHandler(type, maskChars) {
            ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
            ErrorHandlerFunctionName = "eventHandler";

            if (maskChars == "undefined")
                maskChars = "";


            switch (type) {
                case "DATE":
                    //if ((event.keyCode >= 48 && event.keyCode <= 57)
                    //    || event.keyCode == 47 || event.keyCode == 45) {

                    //}
                    //else {
                    //    event.keyCode = 0;
                    //}
                    var ele = event.srcElement;
                    var v = ele.value;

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

        function cmbAddressesSameAs3_onchange() {
            if (document.all("cmbAddressesSameAs3").selectedIndex == 0) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = "";
                document.getElementById("txtThrdNomineeGuardianAddress2").value = "";
                document.getElementById("txtThrdNomineeGuardianAddress3").value = "";
                document.getElementById("txtThrdNomineeGuardianCity").value = "";
                document.getElementById("txtThrdNomineeGuardianPin").value = "";
                document.getElementById("txtThrdNomineeGuardianState").value = "";
                document.getElementById("txtThrdNomineeGuardianCountry").value = "";

                document.getElementById("hdnThrdNomGuarCitySeqNo").value = "";
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = "";
                document.getElementById("hdnThirdMinorNomGuarCountryISOCode").value = "";
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 1) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = window.parent.document.all("txtNRILAddress1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = window.parent.document.all("txtNRILAddress2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = window.parent.document.all("txtNRILAddress3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = window.parent.document.all("txtNRILCity").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = window.parent.document.all("txtNRILPin").value;
                //  document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("ddlNRILState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = window.parent.document.getElementById("txtNRILCountry").value;
                if (window.parent.document.all("txtNRILCountry").value.toUpperCase() == "INDIA") {
                    document.getElementById("txtThrdNomineeGuardianState").value = window.parent.document.getElementById("ddlNRILState").value;
                } else {
                    document.getElementById("txtThrdNomineeGuardianState").value = window.parent.document.getElementById("txtNRILState").value;
                }

                document.getElementById("hdnThrdNomGuarCitySeqNo").value = window.parent.document.getElementById("hdnNRILCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = window.parent.document.getElementById("hdnNRILStateIsoCode").value;
                document.getElementById("hdnThirdMinorNomGuarCountryISOCode").value = window.parent.document.getElementById("hdnNRILocalCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 2) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = window.parent.document.all("txtHldrAddress1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = window.parent.document.all("txtHldrAddress2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = window.parent.document.all("txtHldrAddress3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = window.parent.document.all("txtHldrCity").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = window.parent.document.all("txtHldrPIN").value;
                //document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("ddlState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = window.parent.document.getElementById("hdnFirstHolderCountryISOCode").value;

                if (window.parent.document.all("lstAccntType").value == 21) {
                    document.getElementById("txtThrdNomineeGuardianState").value = window.parent.document.getElementById("ddlState").value;
                } else {
                    document.getElementById("txtThrdNomineeGuardianState").value = window.parent.document.getElementById("txtState").value;
                }
                document.getElementById("hdnThrdNomGuarCitySeqNo").value = window.parent.document.getElementById("hdnFirstHoldCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = window.parent.document.getElementById("hdnFirstHoldStateIsoCode").value;
                document.getElementById("hdnThirdMinorNomGuarCountryISOCode").value = window.parent.document.getElementById("hdnNRILocalCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 3) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = window.parent.document.all("txtMinorNomGrdAdd1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = window.parent.document.all("txtMinorNomGrdAdd2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = window.parent.document.all("txtMinorNomGrdAdd3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = window.parent.document.all("txtMinorNomGrdAdd4").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = window.parent.document.all("txtMinorNomGrdPIN").value;
                document.getElementById("txtThrdNomineeGuardianState").value = window.parent.document.getElementById("txtMinorNomGrdState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = window.parent.document.getElementById("txtMinorNomGrdCountry").value;
                document.getElementById("hdnThrdNomGuarCitySeqNo").value = window.parent.document.getElementById("hdnFrstNomGuarCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = window.parent.document.getElementById("hdnFrstNomGuarStateIsoCode").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = window.parent.document.getElementById("hdnFirstMinorNomGuarCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 4) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = window.parent.document.all("txtSecNomineeGuardianAddress1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = window.parent.document.all("txtSecNomineeGuardianAddress2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = window.parent.document.all("txtSecNomineeGuardianAddress3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = window.parent.document.all("txtSecNomineeGuardianCity").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = window.parent.document.getElementById("txtSecNomineeGuardianPin").value;
                document.getElementById("txtThrdNomineeGuardianState").value = window.parent.document.getElementById("txtSecNomineeGuardianState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = window.parent.document.getElementById("txtSecNomineeGuardianCountry").value;
                document.getElementById("hdnThrdNomGuarCitySeqNo").value = window.parent.document.getElementById("hdnSecNomGuarCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = window.parent.document.getElementById("hdnSecNomGuarStateIsoCode").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = window.parent.document.getElementById("hdnSecMinorNomGuarCountryISOCode").value;
            }


        }

        function chkThirdNomineeResidualSecuritiesFlag_onClick() {
            if (document.all("chkThirdNomineeResidualSecuritiesFlag").checked == true) {

                window.parent.document.all("chkResidualSecuritiesFlag").checked = false;
                window.parent.document.all("chkSecNomineeResidualSecuritiesFlag").checked = false;

                window.parent.document.all("chkResidualSecuritiesFlag").disabled = true;
                window.parent.document.all("chkSecNomineeResidualSecuritiesFlag").disabled = true;
            }
            else {
                window.parent.document.all("chkResidualSecuritiesFlag").disabled = false;
                window.parent.document.all("chkSecNomineeResidualSecuritiesFlag").disabled = false;
            }
        }
        
        function validate_FinancialTab_BankDetails() {
            
            if ((document.all("txtThirdNomineeOtherBankName").value == "" || document.all("ddlThirdNomineeOtherBankAcctType").value == "-1")) {
                alert("Financial Detail: select bank name and account type, if account number is available");
                return false;
            }
            return true;
        }


        //function cmdSave_onClick() {
        //   // alert("CmdSave clicked");
        //    return true;
        //}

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

        function chkThirdNomineeAddress_onclick() {
            if (document.all("chkThrdNGAddress").checked) {
                //document.getElementById("txtThirdNomineeState").value = document.getElementById("ddlState").value.trim();
                document.getElementById("txtThirdNomineeCountry").value = window.parent.document.getElementById("txtHldrCountry").value.trim();
                document.getElementById("txtThirdNomineeFax").value = window.parent.document.getElementById("txtHldrFAX").value.trim();
                document.getElementById("txtThirdNomineePin").value = window.parent.document.getElementById("txtHldrPIN").value.trim();
                document.getElementById("txtThirdNomineePhone").value = window.parent.document.getElementById("txtHldrPriPhone").value.trim();
                //document.getElementById("ddlThirdNomineePhoneIndicator").value = document.getElementById("lstHldrPriPhoneInd").value.trim();
                document.getElementById("txtThirdNomineeAddress1").value = window.parent.document.getElementById("txtHldrAddress1").value;
                document.getElementById("txtThirdNomineeAddress2").value = window.parent.document.getElementById("txtHldrAddress2").value;
                document.getElementById("txtThirdNomineeAddress3").value = window.parent.document.getElementById("txtHldrAddress3").value;
                document.getElementById("txtThirdNomineeCity").value = window.parent.document.getElementById("txtHldrCity").value;
                if (window.parent.document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                    document.getElementById("txtThirdNomineeState").value = window.parent.document.getElementById("ddlState").value;
                } else {
                    document.getElementById("txtThirdNomineeState").value = window.parent.document.getElementById("txtState").value;
                }
                document.getElementById("hdnThrdNomCitySeqNo").value = window.parent.document.getElementById("hdnFirstHoldCitySeqNo").value;
                document.getElementById("hdnThrdNomStateIsoCode").value = window.parent.document.getElementById("hdnFirstHoldStateIsoCode").value;
                document.getElementById("hdnThirdNomineeCountryISOCode").value = window.parent.document.getElementById("hdnFirstHolderCountryISOCode").value;
            }
            else {
                // do notthing 
            }
		}

        function chkThirdMinor_onclick(isMinorFlag) {

            if (isMinorFlag == true) {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";
                //document.all("txtThirdNomineeDob").disabled = false;

                //var chkMinorCtrl = document.all("chkMinor");
                //if (chkMinorCtrl && chkMinorCtrl.checked == true)
                //    document.all("chkFirstThirdGuardianSameFlag").disabled = false;

                document.all("ChkFirstNomineeIncapacitationFlag").disabled = true;
                document.all("ChkFirstNomineeIncapacitationFlag").checked = false;

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
                document.all("ChkFirstNomineeIncapacitationFlag").disabled = false;
            }
		}

        function btnCountryThirdNomineelist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtThirdNomineeCountry").value = retVal.CountryName;
                document.getElementById("txtThirdNomineeISDCode").value = retVal.ISDCode;
                document.getElementById("hdnThirdNomineeCountryISOCode").value = retVal.CountryCodeIso;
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


        function btnISDThirdNomineePhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdNomineeISDCode").value = retVal.ISDCode;
            }
		}

        function CDSLBankSearchThirdNominee() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm", oArg);
            if (retVal != null) {

                if (event.srcElement.name == 'cmdThirdNomineeOtherBankSearch') {
                    document.all("txtThirdNomineeOtherBankName").value = retVal.BankName;
                    document.all("txtThirdNomineeOtherBankCode").value = retVal.BankCode;

                }
            }
		}

        function btnCountryThrdNomineeGuarlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtThrdNomineeGuardianCountry").value = retVal.CountryName;
                document.getElementById("hdnThirdMinorNomGuarCountryISOCode").value = retVal.CountryCodeIso;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
            }
		}

        function btnISDThirdNomineeGuarPhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdNomineeGuarISDCode").value = retVal.ISDCode;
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


            //Foreign Address
            //if (document.getElementById("txtNRIFPIN").value.length == 6) {
            //    GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("txtNRIFPIN").value, 'txtNRIFCity,txtNRIFState,null');
            //} else {
            //    return;
            //}
        }
    </script>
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
	
</head>
	
<body>
    <form id="form1" runat="server">
		<input id="hdnThirdNomineeCountryISOCode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden"
							value="IN" name="hdnThirdNomineeCountryISOCode" runat="server"/>
        <asp:HiddenField ID="hdnSerialNumber" runat="server" />
		<input id="hdnThrdNomStateIsoCode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnThrdNomStateIsoCode" runat="server"/>
		<input id="hdnThrdNomCitySeqNo" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnThrdNomCitySeqNo" runat="server"/>
		<input id="hdnClientMode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnClientMode"
							runat="server"/>
		<input id="hdnCommand" style="WIDTH: 56px; HEIGHT: 16px" type="hidden" size="4" name="hdnCommand"
				runat="server"/>&nbsp;<input id="hdbBoStatus" style="WIDTH: 56px; HEIGHT: 16px" type="hidden" size="4" name="hdbBoStatus"
				runat="server"/>
		<input id="hdnSelectedItem" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
				runat="server"/>
		<input id="hdnSessionUser" style="WIDTH: 52px; HEIGHT: 19px" type="hidden" size="3" name="hdnSessionUser"
				runat="server"/>
		<input id="hdnThirdNomineeCity" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnThirdNomineeCity" runat="server"/>
		<input id="hdnThrdNomGuarCitySeqNo" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnThrdNomGuarCitySeqNo" runat="server"/>
		<input id="hdnThrdNomGuarStateIsoCode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnThrdNomGuarStateIsoCode" runat="server"/>
		<input id="hdnThrdNomineeGuardianCity" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1"
							name="hdnThrdNomineeGuardianCity" runat="server"/>
		 <input id="hdnThirdMinorNomGuarCountryISOCode" style="WIDTH: 8px; HEIGHT: 22px" type="hidden"
							value="IN" name="hdnThirdMinorNomGuarCountryISOCode" runat="server"/>

        <input type="hidden" id="hdnNominee4SharePercentage"  value="0" runat="server"/>
<input type="hidden" id="hdnNominee5SharePercentage"  value="0" runat="server"/>
<input type="hidden" id="hdnNominee6SharePercentage"  value="0" runat="server"/>
<input type="hidden" id="hdnNominee7SharePercentage"  value="0" runat="server"/>
<input type="hidden" id="hdnNominee8SharePercentage"  value="0" runat="server"/>
<input type="hidden" id="hdnNominee9SharePercentage"  value="0" runat="server"/>
<input type="hidden" id="hdnNominee10SharePercentage" value="0" runat="server"/>


		<asp:Label ID="lblMsg" runat="server" Width="120px" ForeColor="White"></asp:Label><asp:Label ID="lblClient" runat="server" Width="120px" Font-Size="XX-Small" ForeColor="White"
							Font-Bold="True" EnableViewState="False"></asp:Label>
        				<tr>
					<td width="20%" colspan="2"><strong>Additional Nominee Details :</strong></td>
				                    </tr>
                        <tr>
                        <td valign="top"  align="left">
                            <div style="overflow: auto; width: 100%; height: 100%" id="divResult">
                                <asp:Xml ID="XMlViewECSDetails" runat="server" TransformSource="css/ViewCDSLAdditionalNomineeDetails.xslt"></asp:Xml>
                            </div>
                            &nbsp;
                        </td>
                    </tr>
        <tr>
    <td>
            <input accesskey="N" style="width: 130px; height: 20px" id="cmdAddNewNominee" class="InputButton"
                tabindex="19"  value="+ Add New Nominee" type="submit" name="cmdAddNewNominee" runat="server"/>&nbsp;
        </td>
</tr>
        <table id="tblnominee3" runat="server" style="display:none;">
				<tr id="pnlNomineeDetails3" runat="server">
					<td valign="top" colspan="4">
						<table cellspacing="1" cellpadding="1" width="100%" border="0">
							
							<tr>
								<td colspan="3">
									<input id="chkThrdNGAddress" onclick="chkThirdNomineeAddress_onclick()" tabindex="1" type="checkbox"
										name="chkThrdNGAddress" runat="server"/>&nbsp;&nbsp;Same as address</td>
							</tr>
                                                                <tr>
    <td style="width: 92px; height: 24px">Select No. </td>
    <td style="width: 379px; height: 24px"><font color="red"><SELECT style="WIDTH: 160px" id="lstSerialNumber" tabIndex="14" name="lstSerialNumber" runat="server" onchange="document.getElementById('hdnSerialNumber').value = this.value;">
													<OPTION selected></OPTION>
												</SELECT><FONT color="red">*</FONT></font></td>
</tr>
                                    <tr>
							<tr>
								<td>Title &amp; First Name</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeTitle" style="WIDTH: 41px; HEIGHT: 20px" tabindex="2" onkeyup="this.value = this.value.toUpperCase();"
										maxlength="10" size="1" name="txtThirdNomineeTitle" runat="server">&nbsp; <input class="InputText" id="txtThirdNomineeFirstName" onblur="NameTxtOnChange(this);" onkeyup="this.value = this.value.toUpperCase();"
										style="WIDTH: 262px; HEIGHT: 20px" tabindex="3" maxlength="100" size="38" name="txtThirdNomineeFirstName" runat="server">&nbsp;<font color="red">*</font></td>
							</tr>
							<tr>
								<td>Mid Name</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeMiddleName" onblur="NameTxtOnChange(this);" onkeyup="this.value = this.value.toUpperCase();"
										style="WIDTH: 262px; HEIGHT: 20px" tabindex="4" maxlength="20" size="38" name="txtThirdNomineeMiddleName"
										runat="server"></td>
							</tr>
							<tr>
								<td>Last Name &amp; Suffix
								</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeLastName" onblur="NameTxtOnChange(this);" style="WIDTH: 228px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
										tabindex="5" maxlength="20" size="32" name="txtThirdNomineeLastName" runat="server">
									&nbsp;<input class="InputText" id="txtThirdNomineeSuffix" style="WIDTH: 69px; HEIGHT: 20px" tabindex="6" onkeyup="this.value = this.value.toUpperCase();"
										maxlength="10" size="6" name="txtThirdNomineeSuffix" runat="server"> &nbsp;<font color="red">*</font></td>
							</tr>
							<tr>
								<td>Building</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeAddress1" style="WIDTH: 262px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
										tabindex="7" maxlength="55" size="38" name="txtThirdNomineeAddress1" runat="server">&nbsp;<font color="red">*</font></td>
							</tr>
							<tr>
								<td>Street</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeAddress2" style="WIDTH: 262px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
										tabindex="8" maxlength="55" size="38" name="txtThirdNomineeAddress2" runat="server">&nbsp;</td>
							</tr>
							<tr>
								<td>Area/Locality</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeAddress3" style="WIDTH: 262px; HEIGHT: 20px" onkeyup="this.value = this.value.toUpperCase();"
										tabindex="9" maxlength="55" size="38" name="txtThirdNomineeAddress3" runat="server">&nbsp;</td>
							</tr>
							<tr>
								<td width="20%">Country</td>
								<td width="30%">
									<input class="InputText" id="txtThirdNomineeCountry" style="WIDTH: 128px; HEIGHT: 20px"
										tabindex="13" maxlength="25" size="16" name="txtThirdNomineeCountry" value="India"
										runat="server">&nbsp;<font color="red">*</font> <input class="InputButton" id="btnCountryThirdNomineelist" style="WIDTH: 20px; HEIGHT: 20px"
										onclick="btnCountryThirdNomineelist_onclick()" tabindex="13" type="button" value="..." name="btnCountryThirdNomineelist" runat="server">
								</td>
								<td colspan="2" width="50%">
									PIN <input class="InputText" id="txtThirdNomineePin" onkeypress="eventHandler('NUMBER','')" onblur="PIN_onBlur('THN');" style="WIDTH: 94px; HEIGHT: 20px"
										tabindex="11" maxlength="6" size="10" name="txtThirdNomineePin" runat="server">&nbsp;<font color="red">*</font></td>
							</tr>
							<tr>
								<td width="20%">State</td>
								<td width="30%">
									<input class="InputText" id="txtThirdNomineeState" style="WIDTH: 128px; HEIGHT: 20px" tabindex="12"
										maxlength="25" size="16" name="txtThirdNomineeState" runat="server">&nbsp;<font color="red">*</font></td>
								<td colspan="2" width="50%">
									City <input class="InputText" id="txtThirdNomineeCity" style="WIDTH: 128px; HEIGHT: 20px" tabindex="10"
										maxlength="25" size="16" name="txtThirdNomineeCity" runat="server"> <input class="InputButton" id="btnThirdNomineeCity" style="WIDTH: 20px; HEIGHT: 20px" onclick="btnCityHlist_onclick1('txtThirdNomineePin,txtThirdNomineeCity,hdnThrdNomCitySeqNo,hdnThrdNomStateIsoCode')"
										tabindex="5" type="button" value="..." name="btnThirdNomineeCity" runat="server">&nbsp;<font color="red">*</font></td>
							</tr>
							<tr>
								<td>Email</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeEmailId" style="WIDTH: 262px; HEIGHT: 20px"
										tabindex="14" maxlength="50" size="37" name="txtThirdNomineeEmailId" runat="server">&nbsp;<font color="red">*</font></td>
							</tr>
							<tr>
								<td>ISD Code
								</td>
								<td colspan="3">
									<input class="InputText" id="txtThirdNomineeISDCode" style="WIDTH: 40px; HEIGHT: 20px"
										tabindex="7" name="txtThirdNomineeISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDThirdNomineePhoneHlist" style="WIDTH: 20px; HEIGHT: 20px"
										onclick="btnISDThirdNomineePhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDThirdNomineePhoneHlist" runat="server">
									Phone
									<%--<select id="ddlThirdNomineePhoneIndicator" style="WIDTH: 97px" tabIndex="15" name="ddlThirdNomineePhoneIndicator" runat="server"></select>--%>
									<input class="InputText" id="txtThirdNomineePhone" style="WIDTH: 141px; HEIGHT: 20px" tabindex="16"
										onkeypress="eventHandler('NUMBER','')" maxlength="17" size="18" name="txtThirdNomineePhone" runat="server">&nbsp;<font color="red">*</font></td>
							</tr>
							<tr>
								<td>Fax</td>
								<td style="WIDTH: 154px">
									<input class="InputText" id="txtThirdNomineeFax" style="WIDTH: 99px; HEIGHT: 20px" tabindex="17" onkeyup="this.value = this.value.toUpperCase();"
										maxlength="17" size="11" name="txtThirdNomineeFax" runat="server"></td>
								<td class="auto-style1"></td>
							</tr>
							<tr>
								<td>Pan</td>
								<td style="WIDTH: 154px">
									<input class="InputText" id="txtThirdNomineePan" style="WIDTH: 99px; HEIGHT: 20px" tabindex="18" onkeyup="this.value = this.value.toUpperCase();"
										maxlength="25" onkeypress="eventHandler('PAN','')" size="11" name="txtThirdNomineePan" runat="server"></td>
							</tr>
							 <!-- Mayur D. | 23052025 | CDSL Nominee Circular  -->
                  <tr><td> Driving License Number</td>
                                    <td> <asp:TextBox ID="txtThirdNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText" onkeyup="this.value = this.value.toUpperCase();"
                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                                 <tr><td>Passport Number</td>
                                    <td> <asp:TextBox ID="txtThirdNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText" onkeyup="this.value = this.value.toUpperCase();"
                            MaxLength="20" Height="20px"></asp:TextBox></td></tr>
                   
                 <!-- Mayur D. | 23052025 | CDSL Nominee Circular end  -->
							<tr>
								<td class="auto-style1">AadharId</td>
								<td>
									<input class="InputText" id="txtThirdNomineeUid" style="WIDTH: 150px; HEIGHT: 20px" tabindex="19"
										maxlength="12" onkeypress="eventHandler('NUMBER','')" size="12" name="txtThirdNomineeUid" runat="server">
								</td>
								<td>
									<input style="WIDTH: 80px; HEIGHT: 20px" id="btnGetTokenThirdNominee" class="inputButton"
										runat="server" tabindex="34" value="Get Token" type="button" name="btnGetTokenThirdNominee">
								</td>
							</tr>
							<tr>
								<td id="tdThirdNomVault" style="WIDTH: 100px">Aadhar Vault Ref. Number</td>
								<td>
									<input class="InputText" id="txtThirdNomineeAadharRefNo"  style="WIDTH: 150px; HEIGHT: 20px"
										tabindex="17" maxlength="75" size="12" name="txtThirdNomineeAadharRefNo" runat="server"></td>
								<td>
									<input style="WIDTH: 80px; HEIGHT: 20px" id="btnGetAadharThirdNominee" class="inputButton"
										runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharThirdNominee"></td>
							</tr>
							<!-- Chandani Start -->
							<tr>
								<td style="WIDTH: 123px; HEIGHT: 22px" width="123" align="left">
									<label id="lblThrdNomineeOtherBankAcctNo">Bank Acct No</label></td>
								<td style="HEIGHT: 22px" align="left">
									<asp:TextBox ID="txtThirdNomineeOtherBankAcctNo" TabIndex="20" runat="server" Width="106" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										MaxLength="17" Height="20px"></asp:TextBox><span id="spnThirdNomineeOtherBankAcctNo" style="DISPLAY: none"><font color="red">
											* </font></span>
								</td>
							</tr>
							<tr>
								<td>Bank Name</td>
								<td colspan="3">
									<input class="inputtext" id="txtThirdNomineeOtherBankName" onblur="return validate_FinancialTab_BankDetails();"
										style="WIDTH: 262px; HEIGHT: 20px" tabindex="21" readonly size="38" name="txtThirdNomineeOtherBankName"
										runat="server"> <input class="InputButton" id="cmdThirdNomineeOtherBankSearch" style="WIDTH: 20px; HEIGHT: 20px"
										onclick="CDSLBankSearchThirdNominee()" tabindex="22" type="button" value="..." name="cmdThirdNomineeOtherBankSearch"
										runat="server"></td>
							</tr>
							<tr>
								<td>
									<label class="BankCode" id="lblThrdNomineeOtherBankCode">Bank Code</label>
								</td>
								<td>
									<asp:TextBox ID="txtThirdNomineeOtherBankCode" TabIndex="23" runat="server" Width="125px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
							</tr>
							<tr class="pmlaSupport">
								<td style="WIDTH: 166px; HEIGHT: 22px" width="166">
									<label id="lblThrdNomineeBankAcctType">Account Type</label></td>
								<td style="HEIGHT: 22px">
									<select style="WIDTH: 121px" id="ddlThirdNomineeOtherBankAcctType" tabindex="24" name="ddlThirdNomineeOtherBankAcctType"
										runat="server">
									</select></td>
							</tr>
							<tr>
								<td>
									<label class="ClientId" id="lblThrdNomineeOtherClientId">Client Id</label>
								</td>
								<td>
									<asp:TextBox ID="txtThirdNomineeOtherClientId" TabIndex="25" runat="server" Width="125px" CssClass="InputText" onkeyup="this.value = this.value.toUpperCase();"
										MaxLength="16" Height="20px" Columns="35"></asp:TextBox></td>
							</tr>
							<tr>
								<td>
									<label class="NomineeSharePercentage" id="lblThrdNomineeSharePercentage">Nominee 
										Share Percentage </label>
								</td>
								<td>
									<asp:TextBox ID="txtThirdNomineeSharePercentage" TabIndex="26" runat="server" Width="72px" CssClass="InputText"
										MaxLength="5" onkeypress="eventHandler('NUMBER','')" Height="20px" Columns="35"></asp:TextBox></td>
							</tr>
							<tr>
								<td width="50%" colspan="2" class="auto-style3">
									<input id="chkThirdNomineeResidualSecuritiesFlag" tabindex="27" type="checkbox" name="chkThirdNomineeResidualSecuritiesFlag"
										runat="server" onclick="return chkThirdNomineeResidualSecuritiesFlag_onClick();">Residual 
									Securities Flag</td>
							</tr>
							<!-- Chandani End -->
                 <!--Mayur D. 10June 2025  -->
                    
                     <tr>
                         <asp:Panel ID="lblnmthrdDemiseDate" runat="server" Visible="false">
                            
									<td colspan="1" class="auto-style8">Demise Date</td>
                <td class="auto-style8">
                   <input language="javascript" class="InputText" id="txtThirdNomineeDemiseDate" 
								style="WIDTH: 85px; HEIGHT: 20px;" tabindex="12" maxlength="10" size="8" value="dd/mm/yyyy"
								name="txtThirdNomineeDemiseDate" runat="server">  </td>
                         </asp:Panel>
								</tr>

              
             <!--Mayur D. 10June 2025  End -->
						</table>
					</td>
					<td valign="top" colspan="3" rowspan="12">
						<table id="Table3" cellspacing="1" cellpadding="1" width="360" border="0" runat="server">
							<tr>
								<td>Relationship with Account Holder
								</td>
								<td>
									<select language="javascript" id="ddlThirdNomineeRelationshipCode" style="WIDTH: 125px"
										tabindex="28" name="ddlThirdNomineeRelationshipCode" runat="server">
									</select>&nbsp;<font color="red">*</font></td>
							</tr>
                            <tr>
                                <td style="text-align:left;"><label id="lblFirstNomineeIncapacitationFlag">Nominee Mark for Incapacitation</label></td>
     
                                <td>
                                    <input id="ChkFirstNomineeIncapacitationFlag" tabindex="12"
                                        type="checkbox" name="ChkFirstNomineeIncapacitationFlag" runat="server"></td>
                            </tr>
							<tr>
								<td>Is Nominee 3 Minor</td>
								<td>
									<input id="chkThirdNomineeIsMinor" onclick="chkThirdMinor_onclick(this.checked)" tabindex="29"
										type="checkbox" name="chkThirdNomineeIsMinor" runat="server">&nbsp;&nbsp; 
									DOB&nbsp; <input class="InputText" id="txtThirdNomineeDob" style="WIDTH: 85px; HEIGHT: 20px" tabindex="30"
										maxlength="10" size="8" value="dd/mm/yyyy" onkeypress="eventHandler('DATE','')" name="txtThirdNomineeDob" runat="server"></td>
							</tr>
							<tr id="pnlMinorNomineeGuardianDetails3" style="DISPLAY: none">
								<td valign="top" align="left" colspan="2">
									<table width="360">
										<tr>
											<td align="left" colspan="2"><strong>Minor Nominee's Guardian Details</strong></td>
										</tr>
										<tr>
											<td align="left" height="20">Address Same as
											</td>
											<td>
												<select language="javascript" id="cmbAddressesSameAs3" style="WIDTH: 224px" tabindex="31"
													onchange="return cmbAddressesSameAs3_onchange()" name="cmbAddressesSameAs3" runat="server">
													<option value="0" selected>Select Address</option>
													<option value="1">Same As Permanent Address</option>
													<option value="2">Same As Correspondance Address</option>
													<option value="3">Same As Nominee1 Address</option>
													<option value="4">Same As Nominee2 Address</option>
												</select>
											</td>
										</tr>
										<tr>
											<td style="HEIGHT: 20px" align="left">Title &amp; First&nbsp;Name</td>
											<td style="HEIGHT: 20px" align="left">
												<input class="InputText" id="txtThrdNomineeGuardianTitle" style="WIDTH: 41px; HEIGHT: 20px"
													tabindex="32" maxlength="10" size="1" name="txtThrdNomineeGuardianTitle" runat="server">&nbsp;
												<asp:TextBox ID="txtThrdNomineeGuardianFirstName" TabIndex="33" runat="server" Width="250px"
													Height="20px" MaxLength="100" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox><font color="red">*</font></td>
										</tr>
										<tr>
											<td style="HEIGHT: 20px" align="left">Mid Name</td>
											<td style="HEIGHT: 20px" align="left">
												<asp:TextBox ID="txtThrdNomineeGuardianMiddleName" TabIndex="34" runat="server" Width="250px"
													Height="20px" MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox></td>
										</tr>
										<tr>
											<td style="HEIGHT: 20px" align="left">Last Name &amp; Suffix
											</td>
											<td style="HEIGHT: 20px" align="left">
												<asp:TextBox ID="txtThrdNomineeGuardianLastName" TabIndex="35" runat="server" Width="216px" Height="20px"
													MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox>
												&nbsp;<input class="InputText" id="txtThrdNomineeGuardianSuffix" style="WIDTH: 68px; HEIGHT: 20px"
													tabindex="36" maxlength="10" size="5" name="txtThrdNomineeGuardianSuffix" runat="server">
												<font color="red">*</font></td>
										</tr>
										<tr>
											<td style="HEIGHT: 18px" align="left">Address/Building</td>
											<td style="HEIGHT: 18px" align="left">
												<asp:TextBox ID="txtThrdNomineeGuardianAddress1" TabIndex="37" runat="server" Width="250px" Height="20px"
													MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox><font color="red">*</font></td>
										</tr>
										<tr>
											<td style="HEIGHT: 16px" align="left">Street/Area</td>
											<td style="HEIGHT: 16px" align="left">
												<asp:TextBox ID="txtThrdNomineeGuardianAddress2" TabIndex="38" runat="server" Width="250px" Height="20px"
													MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
										</tr>
										<tr>
											<td style="HEIGHT: 23px" align="left">Locality</td>
											<td style="HEIGHT: 23px" align="left">
												<asp:TextBox ID="txtThrdNomineeGuardianAddress3" TabIndex="39" runat="server" Width="250px" Height="20px"
													MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
										</tr>
										<tr>
											<td align="left">Country</td>
											<td align="left">
												<input class="InputText" id="txtThrdNomineeGuardianCountry" style="WIDTH: 100px; HEIGHT: 20px"
													value="India" tabindex="43" maxlength="25" size="16" name="txtThrdNomineeGuardianCountry"
													runat="server"><font color="red">*</font> <input class="InputButton" id="btnCountryThrdNomineeGuarlist" style="WIDTH: 20px; HEIGHT: 20px"
													onclick="btnCountryThrdNomineeGuarlist_onclick()" tabindex="13" type="button" value="..." name="btnCountryThrdNomineeGuarlist" runat="server">
												PIN&nbsp;
												<asp:TextBox ID="txtThrdNomineeGuardianPin" onkeypress="eventHandler('NUMBER','')" onblur="PIN_onBlur('THNG');" TabIndex="41" runat="server"
													Width="72px" Height="20px" MaxLength="6" CssClass="InputText" Columns="6"></asp:TextBox><font color="#ff0000">*</font></td>
										</tr>
										<tr>
											<td align="left">State</td>
											<td align="left"><font color="red"> <input class="InputText" id="txtThrdNomineeGuardianState" style="WIDTH: 128px; HEIGHT: 20px"
														tabindex="42" maxlength="25" size="16" name="txtThrdNomineeGuardianState" runat="server"><font color="red">*</font></font></td>
										</tr>
										<tr>
											<td style="HEIGHT: 14px" align="left">City</td>
											<td style="HEIGHT: 14px" align="left">
												<asp:TextBox ID="txtThrdNomineeGuardianCity" TabIndex="40" runat="server" Width="128px" Height="20px"
													MaxLength="25" CssClass="inputText" Columns="35"></asp:TextBox>
												&nbsp;<input class="InputButton" id="btnThrdNomineeGuardianCity" style="WIDTH: 20px; HEIGHT: 20px"
													onclick="btnCityHlist_onclick1('txtThrdNomineeGuardianPin,txtThrdNomineeGuardianCity,hdnThrdNomGuarCitySeqNo,hdnThrdNomGuarStateIsoCode')"
													tabindex="5" type="button" value="..." name="btnThrdNomineeGuardianCity" runat="server"><font color="#ff0000">*</font></td>
										</tr>
										<tr>
											<td>ISD Code
											</td>
											<td colspan="3">
												<input class="InputText" id="txtThirdNomineeGuarISDCode" style="WIDTH: 40px; HEIGHT: 20px"
													tabindex="7" name="txtThirdNomineeGuarISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDThirdNomineeGuarPhoneHlist" style="WIDTH: 20px; HEIGHT: 20px"
													onclick="btnISDThirdNomineeGuarPhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDThirdNomineeGuarPhoneHlist" runat="server">
												Phone <input class="InputText" id="txtThirdNomineeGuarPhone" style="WIDTH: 141px; HEIGHT: 20px"
													tabindex="16" maxlength="17" onkeypress="eventHandler('NUMBER','')" size="18" name="txtThirdNomineeGuarPhone" runat="server"></td>
										</tr>
										<tr>
											<td>Relationship with Nominee
											</td>
											<td>
												<select language="javascript" id="ddlThirdNomineeGuardianRelationship" style="WIDTH: 125px"
													tabindex="44" name="ddlThirdNomineeGuardianRelationship" runat="server">
												</select>&nbsp;<font color="red">*</font></td>
										</tr>
										<tr>
											<td align="left"></td>
											<td align="left"></td>
										</tr>
									</table>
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
                    tabindex="24" value="Delete" type="submit" name="cmdCancel" runat="server">
                <input style="width: 20px; height: 19px" id="hdnToken" size="1" type="hidden" name="hdnToken"
                runat="server">
                <input style="width: 20px; height: 19px" id="hdnAcctId" size="1" type="hidden" name="hdnAcctId"
                runat="server">
                <input style="width: 20px; height: 19px" id="hdnMode" size="1" type="hidden" name="hdnMode"
runat="server">
            </td>
           
        </tr>
</table>
    </form>
</body>
</html>
