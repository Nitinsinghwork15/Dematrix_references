/// <reference path="CLI_SimpleAcct.js" />
var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;
var warningMsg = "";

// Function adds a bunch of event handlers to every element in a form.
// It doesn't bother checking to see if the element supports the event handler,
// it just adds them all.  Note that the event handlers 
///Handler classifies each document 
///element in  STRING , NUMERIC  & DATE FIELD 
function eventHandler(type, maskChars) {
    ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
    ErrorHandlerFunctionName = "eventHandler";

    if (maskChars == "undefined")
        maskChars = "";


    switch (type) {
        case "DATE":
            if ((event.keyCode >= 48 && event.keyCode <= 57)
                || event.keyCode == 47 || event.keyCode == 45) {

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
            if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46) {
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
        //Added by Kajal on 28/06/2017 for GSTIN Number Masking
        case "GSTIN":
            var ele = event.srcElement;
            if (event.keyCode >= 97 && event.keyCode <= 123) {
                event.keyCode = event.keyCode - 97 + 65;
            }

            if (event.keyCode < 48 || event.keyCode > 57) {
                if (event.keyCode < 65 || event.keyCode > 90) {
                    event.keyCode = 0;
                }
            }

            if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 0 && ele.value.length <= 1)
                || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length >= 2 && ele.value.length <= 6)
                || (event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length >= 7 && ele.value.length <= 10)
                || (event.keyCode >= 65 && event.keyCode <= 92 && ele.value.length == 11)
                || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 12)
                || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 13)
                || (event.keyCode >= 48 && event.keyCode <= 92 && ele.value.length == 14)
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
function mask(maskArray) {
    ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
    ErrorHandlerFunctionName = "mask";

    var i;
    for (i = 0; i < maskArray.length; ++i) {
        if (maskArray.charCodeAt(i) == event.keyCode) {
            event.keyCode = 0;
        }
    }

}

function ValidateEmailId(Ctrl, sEmailId) {
    ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
    ErrorHandlerFunctionName = "ValidateEmailId";

    if (sEmailId.length == 0)
        return;

    if ((sEmailId.indexOf("@") == 0) ||
        (sEmailId.indexOf("@") < 0) ||
        (sEmailId.indexOf(".") < 0) ||
        (sEmailId.indexOf("@@") >= 0) ||
        (sEmailId.indexOf("@.") >= 0) ||
        (sEmailId.indexOf(".@") >= 0) ||
        (sEmailId.indexOf("..") >= 0) ||
        (sEmailId.indexOf("_@") >= 0) ||
        (sEmailId.indexOf("@_") >= 0) ||
        (sEmailId.indexOf("_.") >= 0) ||
        (sEmailId.indexOf("._") >= 0) ||
        (sEmailId.indexOf("__") >= 0) ||
        (sEmailId.indexOf("#") > 0) || (sEmailId.indexOf("~") > 0) || (sEmailId.indexOf("`") > 0) ||
        (sEmailId.indexOf("!") > 0) || (sEmailId.indexOf("$") > 0) || (sEmailId.indexOf("%") > 0) ||
        (sEmailId.indexOf("^") > 0) || (sEmailId.indexOf("&") > 0) || (sEmailId.indexOf("*") > 0) ||
        (sEmailId.indexOf("(") > 0) || (sEmailId.indexOf(")") > 0) || (sEmailId.indexOf("[") > 0) ||
        (sEmailId.indexOf("{") > 0) || (sEmailId.indexOf("}") > 0) || (sEmailId.indexOf("]") > 0) ||
        (sEmailId.indexOf(",") > 0) || (sEmailId.indexOf(";") > 0) || (sEmailId.indexOf(":") > 0) ||
        (sEmailId.indexOf("'") > 0) || (sEmailId.indexOf("?") > 0) || (sEmailId.indexOf("/") > 0) ||
        (sEmailId.indexOf("+") > 0) || (sEmailId.indexOf("=") > 0) || (sEmailId.indexOf("|") > 0) ||
        (sEmailId.indexOf("\\") > 0) || (sEmailId.indexOf("<") > 0) || (sEmailId.indexOf(">") > 0)
    ) {
        alert("Invalid Email Id");
        Ctrl.focus();
        return;
    }

    var FirstOccur = sEmailId.indexOf("@");
    var LastOccur = sEmailId.lastIndexOf("@");

    if (FirstOccur != LastOccur) {
        alert("Invalide Email Id");
        Ctrl.focus();
        return;
    }

    var LastDOTOccur = sEmailId.lastIndexOf(".");
    var LastATOccur = sEmailId.lastIndexOf("@");

    if (((LastDOTOccur + 1) == sEmailId.length) ||
        ((LastATOccur + 1) == sEmailId.length)) {
        alert("Invalid Email Id");
        Ctrl.focus();
    }
    if (sEmailId.indexOf(".") == 0) {
        alert("Invalid Email Id, Email id should not start with dot.");
        Ctrl.focus();
    }
    else if (sEmailId.indexOf(" ", 0) > 0) {
        alert("Invalid Email Id, Space(s) are not allowed");
        Ctrl.focus();
    }
    return;
}

function addhandlers(f) {
    ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
    ErrorHandlerFunctionName = "addhandlers";

    for (var i = 0; i < f.length; i++) {
        var e = f[i];

        // check for input control 
        if (e.tagName.toUpperCase() != "INPUT") {
            continue;
        }
        // Dates        
        if (e.name == "txtHolderDOB" ||
            e.name == "txtNomineeDOB" ||
            e.name == "txtSecNomineeDob" ||
            e.name == "txtThirdNomineeDob" ||
            e.name == "txtRBIApprovalDate" ||
            e.name == "txtPOASetUpdate" ||
            e.name == "txtPOAFromDate" ||
            e.name == "txtPOAToDate" ||
            e.name == "txtHldrRBIAppDate" ||
            e.name == "txtHldrDOB" ||
            e.name == "txtAcctOpeningDate" ||
            e.name == "txtReceiptDate" || e.name == "txtSecondHolderDOB" || e.name == "txtThirdHolderDOB" ||
            e.name == "txtFirstNomineeDOB" || e.name == "txtSecondNomineeDOB" || e.name == "txtThirdNomineeeDOB" || e.name == "txtGrdDOB") {
            e.onkeydown = new Function("date_onkeydown();");
            continue;
        }
        // numbers         
        else if (e.name == "txtCash" ||
            e.name == "txtChequeAmt" ||
            e.name == "txtDepositAmt" ||
            e.name == "txtFees" ||
            e.name == "txtGroup" ||
            e.name == "txtPOAUsrTxt3" ||
            e.name == "hdnBranch" ||
            e.name == "txtNRILUsrTxt3" ||
            e.name == "txtNRIFUserTxt3" ||
            e.name == "txtGrdUsrTxt3" ||
            e.name == "txtAadharIdFirstHolder" ||
            e.name == "txtAadharIdSecondHolder" ||
            e.name == "txtAadharIdThirdHolder" ||
            e.name == "txtNUID" ||
            e.name == "txtSecNomineeUid" ||
            e.name == "txtThirdNomineeUid" ||
            e.name == "txtSecMobileNo" ||
            e.name == "txtThirdMobileNo"  || e.name == "txtPMSMobNo" || e.name == "txtPMSISDCode"

        ) {
            e.onkeypress = new Function("eventHandler('NUMBER','')");
            continue;
        }
        else if (e.name == "txtFPhone" ||
            e.name == "txtCPIN" ||
            e.name == "txtNGPIN" ||
            e.name == "txtNRIFPIN" ||
            e.name == "txtNRILPin" ||
            e.name == "txtPOAPIN" ||
            e.name == "hdnGroup" ||
            e.name == "txtHldrPIN" ||
            e.name == "txtSecAddrPin" ||
            e.name == "txtThrdAddrPin" ||
            e.name == "txtMinorNomGrdPIN" ||
            e.name == "txtSecNomineePin" ||
            e.name == "txtThirdNomineePin" ||
            e.name == "txtSecNomineeGuardianPin" ||
            e.name == "txtThrdNomineeGuardianPin"
        ) {
            var genericMask = "\.";
            e.onkeypress = new Function("eventHandler('NUMBER','" + genericMask + "');");
            continue;
        }
        else if (e.name == "txtFPhone" ||
            e.name == "txtHldrPriPhone" ||
            e.name == "txtOtherClientId" ||
            e.name == "txtSecNomineeOtherClientId" ||
            e.name == "txtThirdNomineeOtherClientId" ||
            e.name == "txtHldrSecPhone" ||
            e.name == "txtNGPhone" ||
            e.name == "txtSecAddrPhone" ||
            e.name == "txtThrdAddrPhone" ||
            e.name == "txtNRIFPhone" ||
            e.name == "txtNRILAltPhone" ||
            e.name == "txtNRILPhone" ||
            e.name == "txtPOAAltPh" ||
            e.name == "txtPOAPriPh" ||
            e.name == "txtNGFax" ||
            e.name == "txtFPhone" ||
            e.name == "txtHldrPriPhone" ||
            e.name == "txtHldrSecPhone" ||
            e.name == "txtNGPhone" ||
            e.name == "txtNRIFPhone" ||
            e.name == "txtNRILAltPhone" ||
            e.name == "txtNRILPhone" ||
            e.name == "txtPOAAltPh" ||
            e.name == "txtPOAPriPh" ||
            e.name == "txtHldrPriPhone" ||
            e.name == "txtHldrSecPhone" ||
            e.name == "txtHldrFAX" ||
            e.name == "txtNGPhone" ||
            e.name == "txtGrdAltPhn" ||
            e.name == "txtNRILPhone" ||
            e.name == "txtNRILAltPhone" ||
            e.name == "txtNRILFax" ||
            e.name == "txtNRIFPhone" ||
            e.name == "txtNRIFAltPhone" ||
            e.name == "txtNRIFFax" ||
            e.name == "txtCPhone" ||
            e.name == "txtCFAX" ||
            e.name == "txtPOAPriPh" ||
            e.name == "txtPOAAltPh" ||
            e.name == "txtPOAFAX" ||
            e.name == "txtPMSMobNo"

        ) {
            var genericMask = "!#$%^&*\\';:()~{}<>[]\\\\?+=|\"@";
            e.onkeypress = new Function("eventHandler('PHONE','" + genericMask + "');");
            continue;
        }
        else if (e.name == "txtSecHldrPAN" ||
            e.name == "txtTrdHldrPAN" ||
            e.name == "txtGrdPAN" ||
            e.name == "txtHldrPAN" ||
            e.name == "txtPOAPANGIR" ||
            e.name == "txtNPAN" ||
            e.name == "txtSecNomineePan" ||
            e.name == "txtThirdNomineePan"
        ) {
            e.onkeypress = new Function("eventHandler('PAN','')");
            continue;
        }
        else if (e.name == "txt1stHldGSTIN") {
            e.onkeypress = new Function("eventHandler('GSTIN','')");
            continue;
        }
        else if (e.name == "txtPOAEmail" ||
            e.name == "txtHldrEmail" ||
            e.name == "txtSecAddrEmail" ||
            e.name == "txtThrdAddrEmail" ||
            e.name == "txtPOAEmail" ||
            e.name == "txtCE_mail" ||
            e.name == "txtCeMail" ||
            e.name == "txtNRILEmail" ||
            e.name == "txtNGEmail" ||
            e.name == "txtCustodianEmailId" ||
            e.name == "txtSecNomineeEmailId" ||
            e.name == "txtThirdNomineeEmailId" ||
            e.name == "txtHldrSecondaryEmail" ||
            e.name == "txtPMSEmail"
        ) {

			/*
			var genericMask  = "!#$%^&*\\'{}<>?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
			continue;
			*/
            var genericMask = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";
            e.onkeypress = new Function("eventHandler('EMAIL','" + genericMask + "');");

            if (e.name == "txtPOAEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtPOAEmail'),document.all('txtPOAEmail').value)");
            if (e.name == "txtHldrEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtHldrEmail'),document.all('txtHldrEmail').value)");
            if (e.name == "txtSecAddrEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtSecAddrEmail'),document.all('txtSecAddrEmail').value)");
            if (e.name == "txtThrdAddrEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtThrdAddrEmail'),document.all('txtThrdAddrEmail').value)");
            if (e.name == "txtPOAEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtPOAEmail'),document.all('txtPOAEmail').value)");
            if (e.name == "txtCE_mail")
                e.onblur = new Function("ValidateEmailId(document.all('txtCE_mail'),document.all('txtCE_mail').value)");
            if (e.name == "txtCeMail")
                e.onblur = new Function("ValidateEmailId(document.all('txtCeMail'),document.all('txtCeMail').value)");
            if (e.name == "txtNRILEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtNRILEmail'),document.all('txtNRILEmail').value)");
            if (e.name == "txtNGEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtNGEmail'),document.all('txtNGEmail').value)");
            if (e.name == "txtCustodianEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtCustodianEmailId'),document.all('txtCustodianEmailId').value)");
            if (e.name == "txtSecNomineeEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtSecNomineeEmailId'),document.all('txtSecNomineeEmailId').value)");
            if (e.name == "txtThirdNomineeEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtThirdNomineeEmailId'),document.all('txtThirdNomineeEmailId').value)");
            if (e.name == "txtPMSEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtPMSEmail'),document.all('txtPMSEmail').value)");

            continue;
        }
        else if (e.name == "txtHldrCity" ||
            e.name == "txtNGCity" ||
            e.name == "txtNRIFCity" ||
            e.name == "txtPOACity" ||
            e.name == "txtPOACountry" ||
            e.name == "txtNGCountry" ||
            e.name == "txtHldrCountry" ||
            e.name == "txtCountry" ||
            e.name == "txtNRILCountry" ||
            e.name == "txtNRIFCountry" ||
            e.name == "txtPOAState" ||
            e.name == "txtNGState" ||
            e.name == "txtMinorNomGrdAdd4" ||
            e.name == "txtMinorNomGrdState" ||
            e.name == "txtMinorNomGrdCountry" ||
            e.name == "txtHldrState" ||
            e.name == "txtState" ||
            e.name == "txtNRIFState" ||
            e.name == "txtPOACity" ||
            e.name == "txtNRILCity" ||
            e.name == "txtSecNomineeCity" ||
            e.name == "txtSecNomineeState" ||
            e.name == "txtSecNomineeCountry" ||
            e.name == "txtSecNomineeGuardianCity" ||
            e.name == "txtSecNomineeGuardianState" ||
            e.name == "txtSecNomineeGuardianCountry" ||
            e.name == "txtThirdNomineeCity" ||
            e.name == "txtThirdNomineeState" ||
            e.name == "txtThirdNomineeCountry" ||
            e.name == "txtThrdNomineeGuardianCity" ||
            e.name == "txtThrdNomineeGuardianState" ||
            e.name == "txtThrdNomineeGuardianCountry") {
            var genericMask = "!#$%^&*\\'\"{}~<>1234567890?+=|";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }
        else if (e.name == "txtBillScheme") {
            e.onkeypress = new Function("eventHandler('SLIP')");
        }
        else if (//e.name == "txtBankAcctNo" ||
            e.name == "txtDivBankAccntNo"
            || e.name == "txtChrBankAccntNo"
            || e.name == "txtChrBankAccntNo"
        ) {

            var genericMask = "~!@#$%^&*_\\'{}<>`?+=-|/,.()";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }
        else if ((e.name == "txtChrBankCode")) {
            var genericMask = "`!#$%&;:~*^()+_-[]/\{}\\<>,.=?@";
            e.onkeypress = new Function("eventHandler('STRING','" + (genericMask + '"') + "');");
            continue;
        }
        else if ((e.name == "txtNatureOfBusiness")) {
            var genericMask = "~!@#$%^&*_\\'{}<>?+=|";
            e.onkeypress = new Function("eventHandler('STRING','" + (genericMask + '"') + "');");
            continue;
        }
        else {
            var genericMask = "~!@#$%^&*_\\'{}<>?+=|";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }
    }
    return true;

}

//------------------------------------------------

function isNewValidation(strValidationMsg) {
    ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
    ErrorHandlerFunctionName = "isNewValidation";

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
//------------------------------------------------	
function ValidateName(sName) {
    ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
    ErrorHandlerFunctionName = "ValidateName";

    var str = 1;
    try {
        str = 1 * sName;
        //alert(str);
        if (isPositiveInteger(str) == true) {

            //alert("Invalid Name");
            return false;
        }
        else {
            return true;
        }
    }
    catch (e) {
        alert("Exception in ValidateName()");
        return false;
    }

}
// validate 
function validate() {
    ErrorHandlerPageName = "CDSL/Scripts/CLI_SimpleAcct.js";
    ErrorHandlerFunctionName = "validate";
    var sErrMsg = "";
    clearErrorTable();
    document.all("cmdSaveCopy").style.display = "None";

    //End.




   



    if (document.all("chkTrustSupport").checked && !document.all("chkSMSFlag").checked) {
        sErrMsg = "General : SMS Alert is Mandatory for TRUST Registration.";
        populateErrorTable("General : SMS Alert is Mandatory for TRUST Registration.");
    }
    if (document.getElementsByName("lstHolderNo").length != 0) {
        if (document.all("chkSMSFlag").checked == false) {
            if (!(document.all("lstAccntType").value == 21 && (document.all("lstAcctSubType").value == 44
                || document.all("lstAcctSubType").value == 79 || document.all("lstAcctSubType").value == 80)
            )
            )
                sErrMsg = "General: SMS alert is mandatory for client having POA,\nSelect SMS Flag Checkbox";
            populateErrorTable(sErrMsg);
        }
    }
    ////Mayur D. | 23052025 | CDSL Nominee Circular | 
   
    //if (document.all("txtNUID").value.toString() == "" && document.all("txtFirstNomineePassport").value.toString() == "" && document.all("txtFirstNomineeDrivingLicense").value.toString() == "" && document.all("txtNPAN").value.toString() == "") {

    //    sErrMsg = "First Nominee: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
    //    populateErrorTable(sErrMsg);
    //}
    //Mayur D. | 23052025 | CDSL Nominee Circular | end
    if (document.all("chkSMSFlag").checked) {
        // Skipping validation for commodity accounts
        if (!(document.all("lstAccntType").value == 21 && (document.all("lstAcctSubType").value == 44
            || document.all("lstAcctSubType").value == 79 || document.all("lstAcctSubType").value == 80)
        )
        ) {
            var priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
            var altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
            var priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
            var altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();

			/*if(priPhone !="M")
			{
				populateErrorTable("General : To Select SMS Flag, Select one of the primary or alternate Phone as Mobile.");
				document.all("chkSMSFlag").checked = false;
			}*/
            if (priPhone == "M") {
                if (priPhone == "M" && (document.getElementById("txtHldrCountry").value.trim().toUpperCase() == "INDIA")) {
                    if (priPhoneValue.length != 10) {
                        populateErrorTable("General : To Select SMS Flag, Mobile No in Pri Ph Ind&No must be 10 digits long");
                        document.all("chkSMSFlag").checked = false;
                    }
                }
				/*else if(altPhone == "M")
				{
					if(altPhoneValue.length != 10)
					{
						populateErrorTable("General : To Select SMS Flag, Mobile in Alt Ph Ind&No No must be 10 digits long");
						document.all("chkSMSFlag").checked = false;
					}
				}*/
            }
        }
        else {
           // if (!document.all("chkBSDA").checked) {
            if (!document.all("ddlBSDAFlag").checked) {
                sErrMsg = "General: SMS alert is not allowed for commodity accounts.";
                populateErrorTable(sErrMsg);
            }

        }
    }

    

    //Added by kajal on 26/12/2017
    if (document.getElementById("lstHldrPriPhoneInd").value === "M" && document.getElementById("txtHldrPriPhone").value !== "") {
        if (document.getElementById("txtHldrPriPhone").value === document.getElementById("txtSecMobileNo").value) {
            var Confirm = confirm("General : Primary Mobile no and Second holder Mobile no must not be same\n\n\n Do you want to continue ?")
            if (Confirm == false) {
                return false;
            }
        }
        if (document.getElementById("txtHldrPriPhone").value === document.getElementById("txtThirdMobileNo").value) {
            var Confirm = confirm("General : Primary Mobile no and Third holder Mobile no must not be same\n\n\n Do you want to continue ?")
            if (Confirm == false) {
                return false;
            }
        }
    }
    if (document.getElementById("lstHldrSecPhoneInd").value === "M" && document.getElementById("txtHldrSecPhone").value !== "") {
        if (document.getElementById("txtHldrSecPhone").value === document.getElementById("txtSecMobileNo").value) {
            var Confirm = confirm("General : Alternate Mobile no and Second holder Mobile no must not be same\n\n\n Do you want to continue ?")
            if (Confirm == false) {
                return false;
            }
        }
        if (document.getElementById("txtHldrSecPhone").value === document.getElementById("txtThirdMobileNo").value) {
            var Confirm = confirm("General : Alternate Mobile no and Third holder Mobile no must not be same\n\n\n Do you want to continue ?")
            if (Confirm == false) {
                return false;
            }
        }
    }
    if (document.getElementById("txtSecMobileNo").value !== "" && document.getElementById("txtThirdMobileNo").value) {
        if (document.getElementById("txtSecMobileNo").value === document.getElementById("txtThirdMobileNo").value) {
            var Confirm = confirm("General : Second Holder Mobile no and Third holder Mobile no must not be same\n\n\n Do you want to continue ?")
            if (Confirm == false) {
                return false;
            }
        }
    }

    if ((document.getElementById("txtHldrEmail").value !== "" && document.getElementById("txtSecAddrEmail").value) && (document.getElementById("txtHldrEmail").value == document.getElementById("txtSecAddrEmail").value)) {
        var Confirm = confirm("General : First Holder Email and Second holder Email must not be same\n\n\n Do you want to continue ?")
        if (Confirm == false) {
            return false;
        }
    }
    if ((document.getElementById("txtSecAddrEmail").value !== "" && document.getElementById("txtThrdAddrEmail").value) && (document.getElementById("txtSecAddrEmail").value == document.getElementById("txtThrdAddrEmail").value)) {
        var Confirm = confirm("General : Second Holder Email and Third holder Email must not be same\n\n\n Do you want to continue ?")
        if (Confirm == false) {
            return false;
        }
    }
    if ((document.getElementById("txtThrdAddrEmail").value !== "" && document.getElementById("txtHldrEmail").value) && (document.getElementById("txtThrdAddrEmail").value == document.getElementById("txtHldrEmail").value)) {
        var Confirm = confirm("General : Third Holder Email and First holder Email must not be same\n\n\n Do you want to continue ?")
        if (Confirm == false) {
            return false;
        }
    }
    //end

    if (document.getElementById("lstHldrPriPhoneInd").value != "") {

        var priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
        var priPhoneValue = document.getElementById("txtHldrPriPhone").value.trim();
        if (priPhone == "M" && document.getElementById("txtHldrCountry").value.trim().toUpperCase() == "INDIA") {
            if (priPhoneValue.length == 10) {
                var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'CDSL');
                var arr = new Array();
                var iCnt = 0;

                if (sMobNumbers != "") {
                    arr = sMobNumbers.split(",");
                    var j = 0;
                    for (j = 0; j < arr.length; j++) {
                        if (arr[j] == priPhoneValue.substring(0, 1)) {
                            iCnt = 1;
                        }
                    }
                    if (iCnt == 0) {
                        sErrMsg = "General : Invalid Primary Phone number";
                        populateErrorTable(sErrMsg);
                    }
                }
            }
            else {
                sErrMsg = "General : Invalid Primary Phone number";
                populateErrorTable(sErrMsg);
            }
        }
    }

    //CDSL DP - 119 Circular 2023
    if((document.all("lstAccntType").value == 21 && document.all("lstAcctSubType").value == 82))
    {
            if (document.all("txtPMSFirstName").value.trim() == "") {
                sErrMsg = "General : PMS First Name Required";
                populateErrorTable(sErrMsg);
            }
            
            if (document.all("txtPMSMiddleName").value.trim() == "") {
                sErrMsg = "General : PMS Middle Name Required";
                populateErrorTable(sErrMsg);
            } 

            if (document.all("txtPMSLastName").value.trim() == "") {
                sErrMsg = "General : PMS Last Name Required";
                populateErrorTable(sErrMsg);
            } 

            if (document.all("txtPMSSebiRegNo").value.trim() == "") {
                sErrMsg = "General : PMS PMS Sebi Register No. Required";
                populateErrorTable(sErrMsg);
            } 

            if (document.all("txtPMSEmail").value.trim() == "") {
                sErrMsg = "General : PMS Email Id Required";
                populateErrorTable(sErrMsg);
            }     

            /*if (document.all("txtPMSEmail").value.trim() != "") {
                var PMSEmail = document.all("txtPMSEmail").value.trim();  
                var Filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;  
                if (!Filter.test(PMSEmail.value)) {
                    sErrMsg = "General : Invalid PMS Email Id";
                    populateErrorTable(sErrMsg); 
                }
            }*/

            if (document.all("txtPMSMobNo").value.trim() == "") {
                sErrMsg = "General : PMS Mobile No. Required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtPMSMobNo").value.trim() != "") {
               if (document.all("txtPMSMobNo").value.trim().length < 10) {
                    sErrMsg = "General : 10 digit PMS Mobile No. Required";
                    populateErrorTable(sErrMsg);
                }
            }            

            if ((document.all("txtPMSISDCode").value.trim() == "" && document.all("txtPMSMobNo").value.trim() != "")) {
                sErrMsg = "General : PMS ISD Code Required";
                populateErrorTable(sErrMsg);
            }        
       }

       if ((document.all("txtHldrName").value.trim() != "" && document.all("txtSecHldrName").value.trim() != "")) {
                if(document.all("lstCommunPreference").value.trim() == "0"){
                    sErrMsg = "General : Communication Preference Required";
                    populateErrorTable(sErrMsg);
                }
       }
       //End

	/*if(document.getElementById("lstHldrSecPhoneInd").value != "")
	{
		var altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();
		var altPhoneValue = document.getElementById("txtHldrSecPhone").value.trim();
		
		if(altPhone == "M")
		{
			if(altPhoneValue.length == 10)
			{
				var sMobNumbers=getKeyValueSetting('MOBILE_NO_START_DIGIT','CDSL') ;
					var arr = new Array();
					var iCnt=0;
					
					if(sMobNumbers != "")
					{
						arr = sMobNumbers.split(",");
						var j=0;
						for(j=0;j < arr.length; j++)
						{
							if(arr[j] == altPhoneValue.substring(0,1))
							{
								iCnt=1;
							}
						}
						if(iCnt == 0)
						{
							sErrMsg =  "General : Invalid Alternate Phone number";
	 						populateErrorTable(sErrMsg);
						}
					}
				}
				else
				{
					sErrMsg =  "General : Invalid Alternate Phone number";
	 				populateErrorTable(sErrMsg);
				}
			}
	}*/
    //Validation for Estatement
    if ((document.all("ChkEStatement").checked == true) && (document.all("txtHldrEmail").value == "")) {
        sErrMsg = "General : Please Enter first holder Email to Subscribe for E-Statement. ";
        populateErrorTable(sErrMsg);
    }

    var priPhone = document.getElementById("lstNRILPhnInd").value.trim();
    var altPhone = document.getElementById("lstNRILAltPhnInd").value.trim();
    var priPhoneValue = document.getElementById("txtNRILPhone").value.trim();
    var altPhoneValue = document.getElementById("txtNRILAltPhone").value.trim();
    /*
	if(priPhone =="M" || altPhone =="M")
	{
		if(priPhone == "M")
		{
			if(priPhoneValue.length != 10)
			{
				populateErrorTable("Address : Mobile No in Pri Ph Ind&No must be 10 digits long");
			}
		}
		else if(altPhone == "M")
		{
			if(altPhoneValue.length != 10)
			{
				populateErrorTable("Address : Mobile in Alt Ph Ind&No No must be 10 digits long");
			}
		}
	}*/

	/*if(priPhone)
	{
		if(priPhone == "M")
		{
			if(priPhoneValue.length == 10)
			{
				var sMobNumbers=getKeyValueSetting('MOBILE_NO_START_DIGIT','CDSL') ;
				var arr = new Array();
				var iCnt=0;

				if(sMobNumbers != "")
				{
					arr = sMobNumbers.split(",");
					var j=0;
					for(j=0;j < arr.length; j++)
					{
						if(arr[j] == priPhoneValue.substring(0,1))
						{
							iCnt=1;
						}
					}
					if(iCnt == 0)
					{
						sErrMsg =  "Address : Invalid Primary Phone number";
						populateErrorTable(sErrMsg);
					}
				}
			}
			else
			{
				sErrMsg =  "Address : Invalid Primary Phone number";
	 			populateErrorTable(sErrMsg);
			}
		}
	} */

    if (altPhone) {
        if (altPhone == "M" && document.getElementById("txtNRILCountry").value.trim().toUpperCase() == "INDIA") {
            if (altPhoneValue.length == 10) {
                var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'CDSL');
                var arr = new Array();
                var iCnt = 0;

                if (sMobNumbers != "") {
                    arr = sMobNumbers.split(",");
                    var j = 0;
                    for (j = 0; j < arr.length; j++) {
                        if (arr[j] == altPhoneValue.substring(0, 1)) {
                            iCnt = 1;
                        }
                    }
                    if (iCnt == 0) {
                        sErrMsg = "Address : Invalid Primary Phone number";
                        populateErrorTable(sErrMsg);
                    }
                }
            }
            else {
                sErrMsg = "Address : Invalid Primary Phone number";
                populateErrorTable(sErrMsg);
            }
        }
    }

    warningMsg = "";
    var fees;
    fees = document.all("txtFees").value;
    var Deposit;
    Deposit = document.all("txtDepositAmt").value;
    var cashAmount;
    cashAmount = document.all("txtCash").value;
    var chequeAmount;
    chequeAmount = document.all("txtChequeAmt").value;
    var adhar_card
    adhar_card = document.all("txtAadharIdFirstHolder").value.trim();
    if (adhar_card != "" && adhar_card.length != 12) {
        var sErrMsg = "General : Adhar card No should be 12 digit."
        populateErrorTable(sErrMsg);
    }
    adhar_card = document.all("txtAadharIdSecondHolder").value.trim();
    if (adhar_card != "" && adhar_card.length != 12) {
        var sErrMsg = "Holder : Adhar card No of Second Holder should be 12 digit."
        populateErrorTable(sErrMsg);
    }
    adhar_card = document.all("txtAadharIdThirdHolder").value.trim();
    if (adhar_card != "" && adhar_card.length != 12) {
        var sErrMsg = "Holder : Adhar card No of Third Holder should be 12 digit."
        populateErrorTable(sErrMsg);
    }
    ///////////////
    adhar_card = document.all("txtNUID").value.trim();
    if (adhar_card != "" && adhar_card.length != 12) {
        var sErrMsg = "First Nominee : Adhar card No should be 12 digit."
        populateErrorTable(sErrMsg);
    }
    adhar_card = document.all("txtSecNomineeUid").value.trim();
    if (adhar_card != "" && adhar_card.length != 12) {
        var sErrMsg = "Second Nominee : Adhar card No should be 12 digit."
        populateErrorTable(sErrMsg);
    }
    adhar_card = document.all("txtThirdNomineeUid").value.trim();
    if (adhar_card != "" && adhar_card.length != 12) {
        var sErrMsg = "Third Nominee : Adhar card No should be 12 digit."
        populateErrorTable(sErrMsg);
    }
    ///*Mayur D. |Circular Change|22May2025|*/

    //if (document.all("txtNGPhone").value.toString() == "") {

    //   sErrMsg = "First Nominee: Mobile No is Required";
    //   populateErrorTable(sErrMsg);

    //}
    //if (document.all("txtNGEmail").value.toString() == "" ) {

    //   sErrMsg = "First Nominee: Email Id is Required";
    //   populateErrorTable(sErrMsg);

    //}
     /* Mayur D. |Circular Changes|22May2025|end */
    // MIN REQUIRED FIELS 		
    if (document.all("txtHldrName").value.toString() == "") {
        sErrMsg = "General : Name required";
        //alert(sErrMsg);
        populateErrorTable(sErrMsg);
    }
    if (document.all("hdnClientMode").value != "MODIFY_EXST") {
        if (document.all("txtHldrLastName").value.trim() == "") {

            sErrMsg = "General : Last Name required";
            //alert(sErrMsg);
            populateErrorTable(sErrMsg);
        }
    }
    if (document.all("hdnBranch").value.trim() == "") {
        sErrMsg = "General : Branch is required";
        //alert(sErrMsg);
        populateErrorTable(sErrMsg);
    }
    if (document.all("txtReceiptDate").value.trim() == "dd/mm/yyyy") {
        sErrMsg = "General : Receipt Date is required";
        populateErrorTable(sErrMsg);
    }
    else {
        if (isDate(document.all("txtReceiptDate").value.trim()) != 1) {
            sErrMsg = "General : Receipt date is incorrect";
            populateErrorTable(sErrMsg);
        }
        else {
            var CurrentDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
            if (!compareDates(document.all("txtReceiptDate").value.trim(), CurrentDate)) {
                sErrMsg = "General : Receipt date must be less than future date.";
                populateErrorTable(sErrMsg);
            }
        }
    }
    //Fatca Validation
    //16-1-2017
    if (document.all("chkFATCAIncome").checked == true) {
        if (
            (document.all("txtTINCountry").value == "") ||
            (document.all("txtTINNo").value == "") || (document.all("txtTINType").value == "")) {
            sErrMsg = "General : Enter Fatca Details";
            populateErrorTable(sErrMsg);
        }
    }
    if (document.all("chkSecHldrFATCAIncome").checked == true) {
        if (
            (document.all("txtSechlderTINCountry").value == "") ||
            (document.all("txtSecHldrTINNo").value == "") || (document.all("txtSecHlderTINType").value == "")) {
            sErrMsg = "Holder : Enter Second Holder Fatca Details";
            populateErrorTable(sErrMsg);
        }
    }
    if (document.all("chkTrdHldrFATCAIncome").checked == true) {
        if (
            (document.all("txtTrdHldrTINCountry").value == "") ||
            (document.all("txtTrdHldrTINNo").value == "") || (document.all("txtTrdHldrTINType").value == "")) {
            sErrMsg = "Holder : Enter Third Holder Fatca Details";
            populateErrorTable(sErrMsg);
        }
    }
    var IsSeniorCitizenChecked = false;
    var chkBoxListSimple = document.getElementById("ChkSpecialAcct");
    var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
    var chkLabelSimple = chkBoxListSimple.getElementsByTagName("label");

    for (var i = 0; i < chkInputSimple.length; i++)
        if (chkInputSimple[i].checked && chkLabelSimple[i].innerText == "Senior Citizen")
            IsSeniorCitizenChecked = true;

    if (document.all("txtHldrDOB").value == "dd/mm/yyyy") {
        if (IsSeniorCitizenChecked) {
            sErrMsg = "General : Applicant's DOB is not entered, but selected as Senior Citizen.";
            populateErrorTable(sErrMsg);
        }
    }
    else {
        var no_of_days = document.getElementById("hdnSeniorCitizenAge").value;

        //Here we need to split the inputed dates to convert them into standard format
        var x = document.all("txtHldrDOB").value.split("/");

        //date format(year,month,date) 
        var userDate = new Date(x[2], (x[1] - 1), x[0]);
        var getDate = new Date();
        var dateDiff = Math.ceil((getDate.getTime() - userDate.getTime()) / (86400000));

        if (dateDiff > no_of_days && !IsSeniorCitizenChecked) {
            sDateErrors = "General : Applicant is " + dateDiff + " days old, but not selected as a Senior Citizen [" + no_of_days + " days]";
            populateErrorTable(sDateErrors);
        }
        if (dateDiff <= no_of_days && IsSeniorCitizenChecked) {
            sDateErrors = "General : Applicant is " + dateDiff + " days old, but selected as a Senior Citizen [" + no_of_days + " days]";
            populateErrorTable(sDateErrors);
        }
    }
	/*if(document.all("txtHldrPIN").value.trim() != "" && document.getElementById("txtHldrPIN").value.length <6)
		{  
			sErrMsg = "General: Correspondence Address PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}*/

    if (document.all("chkFirstHoldAadharVerify").checked == true && document.all("txtAadharIdFirstHolder").value == "") {
        sErrMsg = "General :Is Aadhar verified is checked, so, aadhar no cannot be blank";
        populateErrorTable(sErrMsg);
    }

    //if (document.all("chkBSDA").checked)
    if (document.all("ddlBSDAFlag").checked)
        if ((document.all("lstHldrPriPhoneInd").value == "M" && document.all("txtHldrPriPhone").value == "") ||
            (document.all("lstHldrSecPhoneInd").value == "M" && document.all("txtHldrSecPhone").value == "")) {
            var sErrMsg = "General : Mobile number is mandatory for BSDA clients."
            populateErrorTable(sErrMsg);
        }

    //if (document.all("chkBSDA").checked && !document.all("chkSMSFlag").checked) {
    if (document.all("ddlBSDAFlag").checked && !document.all("chkSMSFlag").checked) {
        var sErrMsg = "General : SMS flag is mandatory for BSDA clients."
        populateErrorTable(sErrMsg);
    }

    if (document.all("txtHldrEmail").value.trim() == "" && document.all("chkEmailRTA").checked) {
        var sErrMsg = "General : Email should be entered if Email Id Download To RTA is selected."
        populateErrorTable(sErrMsg);
    }

    if ((fees * 1) + (Deposit * 1) != (cashAmount * 1) + (chequeAmount * 1)) {
        sErrMsg = "Payment Details : Payment mismatch";
        //alert(sErrMsg);
        populateErrorTable(sErrMsg);
    }
    if (document.all("optBoth").checked && chequeAmount.trim() != "") {
        if (chequeAmount <= 0 || cashAmount <= 0 || chequeAmount <= 0) {
            sErrMsg = "Payment Details :  Incorrect payment details ";
            populateErrorTable(sErrMsg);
        }
    }
    if (document.all("optBoth").checked && cashAmount.trim() != "") {
        if (chequeAmount <= 0 || cashAmount <= 0 || chequeAmount <= 0) {
            sErrMsg = "Payment Details :  Incorrect payment details ";
            populateErrorTable(sErrMsg);
        }
    }
    if ((document.all("txtSecHldrName").value.trim() == "") && (document.all("txtTrdHldrName").value.trim() != "")) {
        sErrMsg = "Holder : Can not enter 3rd Holder Details without 2nd Holder details ";
        //alert(sErrMsg);
        populateErrorTable(sErrMsg);

    }



	/*if(document.all("txtSecAddrPin").value.trim() != "" && document.getElementById("txtSecAddrPin").value.length <6)
		{  
			sErrMsg = "Second Holder :  PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}*/
    if (isNaN(document.all("txtSecAddrPin").value.toString().trim())) {

        sErrMsg = "Second Holder : Second Holder PIN must be numeric";
        populateErrorTable(sErrMsg);
    }
    else {
        var i = 0;
        var strPin = document.all("txtSecAddrPin").value.toString().trim();
        for (i = 0; i < strPin.length; i++) {
            if (isNaN(strPin.charAt(i))) {
                sErrMsg = "Second Holder : Second Holder PIN must be numeric and a non decimal number";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }



    /*if(document.all("txtThrdAddrPin").value.trim() != "" && document.getElementById("txtThrdAddrPin").value.length <6)
    {  
        sErrMsg = "Third Holder :  PIN field must be 6 digit.";
        populateErrorTable(sErrMsg);	   
    }*/
    if (isNaN(document.all("txtThrdAddrPin").value.toString().trim())) {

        sErrMsg = "Third Holder : Third Holder PIN must be numeric";
        populateErrorTable(sErrMsg);
    }
    else {
        var i = 0;
        var strPin = document.all("txtThrdAddrPin").value.toString().trim();
        for (i = 0; i < strPin.length; i++) {
            if (isNaN(strPin.charAt(i))) {
                sErrMsg = "Third Holder : Third Holder PIN must be numeric and a non decimal number";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }



    if (document.all("lstAcctSubType").value != null && document.all("lstAcctSubType").value != "")
        if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("HUF") != -1) {
           // if (document.all("chkBSDA").checked) {
            if (document.all("ddlBSDAFlag").checked) {
                sErrMsg = "General : BSDA is not applicable for HUF";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtHldrName").value.trim() != "" && !document.all("ChkFirstHldrPanExemption").checked && document.all("txtHldrPAN").value != "") {
                var sPAN = document.all("txtHldrPAN").value.substring(3, 4);
                if (sPAN != "H") {
                    sErrMsg = "Financial Dtls :  Invalid PAN No for 1st Hldr, for HUF Account Subtype fourth character of PAN must be 'H'";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("txtSecHldrName").value.trim() != "" && !document.all("ChkSecHldrPanExemption").checked && document.all("txtSecHldrPAN").value != "") {
                var sPAN = document.all("txtSecHldrPAN").value.substring(3, 4);
                if (sPAN != "H") {
                    sErrMsg = "Financial Dtls :  Invalid PAN No for 2nd Hldr, for HUF Account Subtype fourth character of PAN must be 'H'";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("txtTrdHldrName").value.trim() != "" && !document.all("ChkThirdHldrPanExemption").checked && document.all("txtTrdHldrPAN").value != "") {
                var sPAN = document.all("txtTrdHldrPAN").value.substring(3, 4);
                if (sPAN != "H") {
                    sErrMsg = "Financial Dtls :  Invalid PAN No for 3rd Hldr, for HUF Account Subtype fourth character of PAN must be 'H'";
                    populateErrorTable(sErrMsg);
                }
            }
        }
    if (document.all("hdnClientId").value.length != 16) {
        if ((document.all("lstHldrPriPhoneInd").value.trim() == "") && (document.all("txtHldrPriPhone").value.trim() != "")) {
            sErrMsg = "General: Select Primary Phone Indicator";
            populateErrorTable(sErrMsg);
        }
    }

    if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() == "")) {
        sErrMsg = "General: Enter Primary Phone No";
        populateErrorTable(sErrMsg);

    }

    if ((document.all("lstHldrPriPhoneInd").value.trim() != "") && (document.all("txtHldrPriPhone").value.trim() != "") && (document.all("txtISDCode").value.trim() == "")) {
        sErrMsg = "General: Enter ISD Code for Primary Phone No";
        populateErrorTable(sErrMsg);

    }
    //if ((document.all("lstHldrSecPhoneInd").value.trim() == "") && (document.all("txtHldrSecPhone").value.trim() != ""))
    //{
    //	sErrMsg =  "General: Select Alternate Phone Indicator";
    //		populateErrorTable(sErrMsg);

    //}		
    if ((document.all("lstHldrSecPhoneInd").value.trim() != "") && (document.all("txtHldrSecPhone").value.trim() == "")) {
        sErrMsg = "General: Enter Alternate Phone Number";
        populateErrorTable(sErrMsg);
    }

    //MK
    if (document.all("txtHldrEmail").value.trim() == "") {
        sErrMsg = "General: Enter Primary Email";
        populateErrorTable(sErrMsg);

    }

    if (document.all("lstHldrAnnualIncome").value.trim() == "") {
        sErrMsg = "General: Enter Annual Income";
        populateErrorTable(sErrMsg);

    }

    if (document.all("lstBonafideFlag").value.trim() == "") {
        sErrMsg = "General: Enter Bonafide Flag";
        populateErrorTable(sErrMsg);

    }
    if (document.all("lstProduct").value == 8 && document.all("optNominee").checked == true) {
        sErrMsg = "General : Nominee entries are not allowed for this product.";
        populateErrorTable(sErrMsg);
    }
    /*
    if(document.all("lstProduct").value == 8 && document.all("optNominee").checked == true)
    {
     sErrMsg =  "General : Nominee entries are not allowed for this product.";
       populateErrorTable(sErrMsg);
    }
    */
    //Signatories

    if (document.all("hdnClientId").value.length != 16) {
        if ((document.all("lstPOAPriPhInd").value.trim() == "") && (document.all("txtPOAPriPh").value.trim() != "")) {
            sErrMsg = "Signatories: Select Primary Phone Indicator";
            populateErrorTable(sErrMsg);
        }
    }

    if ((document.all("lstPOAPriPhInd").value.trim() != "") && (document.all("txtPOAPriPh").value.trim() == "")) {
        sErrMsg = "Signatories: Enter Primary Phone No";
        populateErrorTable(sErrMsg);

    }
    if ((document.all("lstPOAAltPhInd").value.trim() == "") && (document.all("txtPOAAltPh").value.trim() != "")) {
        sErrMsg = "Signatories: Select Alternate Phone Indicator";
        populateErrorTable(sErrMsg);

    }
    if ((document.all("lstPOAAltPhInd").value.trim() != "") && (document.all("txtPOAAltPh").value.trim() == "")) {
        sErrMsg = "Signatories: Enter Alternate Phone Number";
        populateErrorTable(sErrMsg);
    }

    //Local Address Phone
    if (document.all("hdnClientId").value.length != 16) {
        //if ((document.all("lstNRILPhnInd").value.trim() == "") && (document.all("txtNRILPhone").value.trim() != ""))
        //{
        //	sErrMsg =  "Address Local: Select Primary Phone Indicator";
        //		populateErrorTable(sErrMsg);
        //}
    }

	/*if ((document.all("lstNRILPhnInd").value.trim() != "") && (document.all("txtNRILPhone").value.trim() == ""))
	{
		sErrMsg =  "Address Local: Enter Primary Phone No";
 		populateErrorTable(sErrMsg);
 			
	}		
	if ((document.all("lstNRILAltPhnInd").value.trim() == "") && (document.all("txtNRILAltPhone").value.trim() != ""))
	{
		sErrMsg =  "Address Local: Select Alternate Phone Indicator";
 		populateErrorTable(sErrMsg);
 			
	}		*/
    if ((document.all("lstNRILAltPhnInd").value.trim() != "") && (document.all("txtNRILAltPhone").value.trim() == "")) {
        sErrMsg = "Address Local: Enter Alternate Phone Number";
        populateErrorTable(sErrMsg);
    }

    //Forign Address Phone
    if (document.all("hdnClientId").value.length != 16) {
        //if ((document.all("lstNRIFPhoneInd").value.trim() == "") && (document.all("txtNRIFPhone").value.trim() != ""))
        //{
        //	sErrMsg =  "Address Foreign: Select Primary Phone Indicator";
        //		populateErrorTable(sErrMsg);
        //}
    }

    if ((document.all("lstNRIFPhoneInd").value.trim() != "") && (document.all("txtNRIFPhone").value.trim() == "")) {
        sErrMsg = "Address Foreign: Enter Primary Phone No";
        populateErrorTable(sErrMsg);

    }
    //if ((document.all("lstNRIFAltPhoneInd").value.trim() == "") && (document.all("txtNRIFAltPhone").value.trim() != ""))
    //{
    //	sErrMsg =  "Address Foreign: Select Alternate Phone Indicator";
    //		populateErrorTable(sErrMsg);

    //}		
    if ((document.all("lstNRIFAltPhoneInd").value.trim() != "") && (document.all("txtNRIFAltPhone").value.trim() == "")) {
        sErrMsg = "Address Foreign: Enter Alternate Phone Number";
        populateErrorTable(sErrMsg);
    }


    if (document.getElementById("chkNomineeIsMinor").checked) {
		/*if(document.getElementById("txtMinorNomGrdPIN").maxLength == 6 && document.getElementById("txtMinorNomGrdPIN").value.length < 6)
		{  
			sErrMsg = "Holder/Nominee Details :Minor Nominee's Guardian's PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}*/

        if (document.getElementById("txtMinorNomGrdPIN").maxLength == 10 && document.getElementById("txtMinorNomGrdPIN").value.length < 1) {
            sErrMsg = "Holder/Nominee Details :Minor Nominee's Guardian's PIN field must be between 1 to 10 digit.";
            populateErrorTable(sErrMsg);
        }
    }

	/* Account Types: 
		21: Individual
		24: NRI
		27: Foreign National	
	*/

    if (document.all("lstAccntType").value != 27 && document.all("lstAccntType").value != 21) {
        if (document.getElementById("txtNRILPin").value.length < 1) {
            sErrMsg = "Addresses: Permanent address PIN field must be between 1 to 10 digit.";
            populateErrorTable(sErrMsg);
        }


        if (document.getElementById("txtNRIFPIN").value.length < 1) {
            sErrMsg = "Addresses: Foreign address PIN field must be between 1 to 10 digit.";
            populateErrorTable(sErrMsg);
        }

    }

    var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS', 'CDSL');

    if (document.all("hdnClientId").value.length != 16) {
        if ((document.all("txtNatureOfBusiness").value.trim().toString() == "") && (sMANDATORY_FIU_FIELDS == 'Y')) {
            sErrMsg = "General : Nature Of Business required";
            populateErrorTable(sErrMsg);
        }
    }
    /*	var sMANDATORY_NEGATIVE_NOMINATION = getKeyValueSetting('MANDATORY_NEGATIVE_NOMINATION','CDSL') ;
    	
        if(sMANDATORY_NEGATIVE_NOMINATION == 'Y')
        if(document.all("lstProduct").value != 8 && document.all("lstProduct").value != 48)
        if(document.all("optNGNone").checked)
    //	if(document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("Negative Nomination") != -1)
        if(document.all("txtNegativeNRemark").value.trim().toString() == "" || !document.all("chkNegativeNomination").checked)
        {				
            sErrMsg =  "Holder/Nominee Details : Negative nomination details required.";
            populateErrorTable(sErrMsg);		 
        }
    */
    document.all("chkNegativeNomination").checked = false;
    document.all("txtNegativeNRemark").value = "";

	/*
	Allowed Combinations are:
	INDIVIDUAL - 2  reSIDENT IND 
	HUF 2 - RESI IND
	NRI
		2 - RESIDENT INDIVIDUAL
		3 - NRI WITH REPATRIATION
		4 - NRI WITHOUT REPATRIATION
	*/

    var TaxDeductionStatus = "";
    TaxDeductionStatus = document.all("lstHldrTaxDedStat").value;
    var AcctType = "";
    AcctType = document.all("lstAccntType").value;

	/* Account Types: 
		21: Individual
		24: NRI
		27: Foreign National	
	*/
    //alert("AcctType :"+AcctType );

    if (AcctType == "21") {
        //for individual account code only Residential individula will be allowed
        if (TaxDeductionStatus != "2") {
            sErrMsg = "Financial Details : Invalid Tax Deduction Status for selected Account Type.";
            populateErrorTable(sErrMsg);
        }
    }
    else if (AcctType == "24") {

        if (TaxDeductionStatus != "2" && TaxDeductionStatus != "3" && TaxDeductionStatus != "4" && TaxDeductionStatus != "10") {

            sErrMsg = "Financial Details : Invalid Tax Deduction Status for selected Account Type.";
            populateErrorTable(sErrMsg);
        }

    }
    else if (AcctType == "27") {
        if (TaxDeductionStatus != "10") {
            sErrMsg = "Financial Details : Invalid Tax Deduction Status for selected Account Type.";
            populateErrorTable(sErrMsg);
        }
    }
    //Added on 03-08
    if (document.all("txtBankCode").value != "") {
        //gggg
        if (document.all("txtBankCode").value.length != 9) {
            sErrMsg = "Financial Details : Bank code Should be of 9 digit";
            populateErrorTable(sErrMsg);
        }

    }
    if (document.all("txtDivBankCode").value != "") {
        //gggg
        if (document.all("txtDivBankCode").value.length != 9) {
            sErrMsg = "Dividend Details : Dividend Bank code Should be of 9 digit";
            populateErrorTable(sErrMsg);
        }

    }

    //-------------------------------
    //if Charge bank selected then Ac No and Type should present	
    //REQUIREMENTS FOR CAPTURING ACCOUNT 	 

    if (document.all("chkRegisterOnly").checked == false) {

        if (document.all("txtHldrDOB").value.trim() == "dd/mm/yyyy") {
            sErrMsg = "General : Date of birth/inception Required";
            populateErrorTable(sErrMsg);
        }

        // uncommented by ravi after confirm with basavaraj			
        if (document.all("txtBankAcctNo").value.trim() == "" ||
            document.all("txtBankName").value.trim() == "") {
            //document.all("lstBankAcctType").value < 0) 	||
            //document.all("lstBankCurrency").value < 0) 				
            //alert(sErrMsg);
            //sErrMsg =  "Financial Details : Bank Details incomplete";			
            //populateErrorTable(sErrMsg);	 						
        }
        //added on 11-10-2006
        if (document.all("txtHldrAddress1").value.trim() == "" ||
            document.all("txtHldrCity").value.trim() == "" ||
            document.all("txtHldrPIN").value.trim() == "" ||
            document.all("txtHldrCountry").value.trim() == ""
        ) {

            sErrMsg = "General : Holder Correspondence address incomplete ";
            //alert(sErrMsg);
            populateErrorTable(sErrMsg);

        }
        var selectedAcctHolder = document.getElementById("lstAccntType").value;
        if ((document.all("txtHldrCountry").value.toUpperCase() == "INDIA") && (document.all("ddlState").value.trim() === "Select")) {
            sErrMsg = "Correspondence Address : State missing";
            populateErrorTable(sErrMsg);
        }
        if ((document.all("txtHldrCountry").value.toUpperCase() != "INDIA") && (document.all("txtState").value.trim() === "")) {
            sErrMsg = "Correspondence Address : State missing";
            populateErrorTable(sErrMsg);
        }
        //new validations start
        if (document.all("txtHldrPriPhone").value.trim() != "" && document.all("txtHldrSecPhone").value.trim() != "") {
            if (document.all("txtHldrPriPhone").value == document.all("txtHldrSecPhone").value) {
                sErrMsg = "General Details : Primary and Alternate phone cannot be same.";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("txtNRILPhone").value.trim() != "" && document.all("txtNRILAltPhone").value.trim() != "") {
            if (document.all("txtNRILPhone").value == document.all("txtNRILAltPhone").value) {
                sErrMsg = "Permanent Details: Primary and Alternate phone cannot be same.";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("txtNRIFPhone").value.trim() != "" && document.all("txtNRIFAltPhone").value.trim() != "") {
            if (document.all("txtNRIFPhone").value == document.all("txtNRIFAltPhone").value) {
                sErrMsg = "Foreign Address: Primary and Alternate phone cannot be same.";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("txtPOAPriPh").value.trim() != "" && document.all("txtPOAAltPh").value.trim() != "") {
            if (document.all("txtPOAPriPh").value == document.all("txtPOAAltPh").value) {
                sErrMsg = "POA Details : Primary and Alternate phone cannot be same.";
                populateErrorTable(sErrMsg);
            }
        }

		/*if(document.all("txtPOAPIN").value.trim() != "" && document.getElementById("txtPOAPIN").value.length <6)
		{  
			sErrMsg = "POA Details : PIN field must be 6 digit.";
			populateErrorTable(sErrMsg);	   
		}*/
        //new validations ends here

        //Validation for IFSC

        if (document.all("txtIFSC").value != "") {
            if (document.all("txtIFSC").value.length < 11) {
                if (document.all("txtIFSC").value.toUpperCase() != "D") {
                    sErrMsg = "Financial Details : Enter Valid IFSC Code.";
                    populateErrorTable(sErrMsg);
                }
            }
        }

        if (document.all("ChkFirstHldrPanExemption").checked == false) {
            if (document.all("txtHldrPAN").value == "" || document.all("txtHldrPAN").value.length < 10) {
                sErrMsg = "Financial Details : Invalid PAN for First Holder";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("hdnClientId").value.length != 16) {
            if ((document.all("txtDivBankCode").value == "" || document.all("txtDivBankAccntNo").value == "" || document.all("lstDivBankAcctType").value == '-1' || document.all("lstDivBankCurrency").value == '-1')) {
                sErrMsg = "Financial Details : Dividend details are incomplete.";
                populateErrorTable(sErrMsg);
            }
        }


        //added by kiran for adhar and adharvaultreference no validation on 29/3/2019
        var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'CDSL');
        if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
            if ((document.all("txtAadharIdFirstHolder").value.trim() == "") && (document.all("txtAadharVaultRefFirstHolder").value.trim() != "")) {
                sErrMsg = "General :Adhar Number for First Holder is Reuired";
                populateErrorTable(sErrMsg);
            }
            if ((document.all("txtAadharIdFirstHolder").value.trim() != "") && (document.all("txtAadharVaultRefFirstHolder").value.trim() == "")) {
                sErrMsg = "General :Adharvaultreference Number for First Holder is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtAadharIdSecondHolder").value.trim() == "") && (document.all("txtAadharVaultRefSecHolder").value.trim() != "")) {
                sErrMsg = "Holder Detail :Adhar Number for Second Holder is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtAadharIdSecondHolder").value.trim() != "") && (document.all("txtAadharVaultRefSecHolder").value.trim() == "")) {
                sErrMsg = "Holder Detail :Adharvaultreference Number for Second Holder is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtAadharIdThirdHolder").value.trim() != "") && (document.all("txtAadharVaultRefThirdHolder").value.trim() == "")) {
                sErrMsg = "Holder Detail :Adharvaultreference Number for Thired Holder is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtAadharIdThirdHolder").value.trim() == "") && (document.all("txtAadharVaultRefThirdHolder").value.trim() != "")) {
                sErrMsg = "Holder Detail :Adhar Number for Thired Holder is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtNUID").value.trim() != "") && (document.all("txtNAadharRefNo").value.trim() == "")) {
                sErrMsg = "Nominee Detail :Adharvaultreference Number for first Nominee is  Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtNUID").value.trim() == "") && (document.all("txtNAadharRefNo").value.trim() != "")) {
                sErrMsg = "Nominee Detail :Adhar Number for first Nominee is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtSecNomineeUid").value.trim() != "") && (document.all("txtSecNomineeAadharRefNo").value.trim() == "")) {
                sErrMsg = "Nominee Detail :Adharvaultreference Number for second Nominee is Reuired";
                populateErrorTable(sErrMsg);
            }
            if ((document.all("txtSecNomineeUid").value.trim() == "") && (document.all("txtSecNomineeAadharRefNo").value.trim() != "")) {
                sErrMsg = "Nominee Detail :Adhar Number for second Nominee is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtThirdNomineeUid").value.trim() == "") && (document.all("txtThirdNomineeAadharRefNo").value.trim() != "")) {
                sErrMsg = "Nominee Detail :Adhar Number for Thired Nominee is Reuired";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtThirdNomineeUid").value.trim() != "") && (document.all("txtThirdNomineeAadharRefNo").value.trim() == "")) {
                sErrMsg = "Nominee Detail :Adharvaultreference Number for Thired Nominee is Reuired";
                populateErrorTable(sErrMsg);
            }

        }

        //

        if (document.all("hdnClientMode").value != "MODIFY_EXST") {
            if (document.all("txtNRILAddress1").value.trim() == "") {
                sErrMsg = "Permanent Address : Building missing";
                populateErrorTable(sErrMsg);

            }
            if (document.all("txtNRILPin").value.trim() == "") {
                sErrMsg = "Permanent Address : PIN missing";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtNRILCity").value.trim() == "") {
                sErrMsg = "Permanent Address : City missing";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtNRILCountry").value.toUpperCase() == "INDIA") && (document.all("ddlNRILState").value.trim() === "Select")) {
                sErrMsg = "Permanent Address : State missing";
                populateErrorTable(sErrMsg);
            }
            if ((document.all("txtNRILCountry").value.toUpperCase() != "INDIA") && (document.all("txtNRILState").value.trim() === "")) {
                sErrMsg = "Permanent Address : State missing";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtNRILCountry").value.trim() == "") {
                sErrMsg = "Permanent Address : Country missing";
                populateErrorTable(sErrMsg);
            }
        }
    }

    // charges bank
    //Added on 03-08				
    if (document.all("txtChrBankMICR").value != "") {
        //gggg
        if (document.all("txtChrBankMICR").value.length != 9) {
            sErrMsg = "Charges Bank Details : MICR No Should be of 9 digit";
            populateErrorTable(sErrMsg);
        }

    }

    if (document.all("txtChrBankName").value.trim() != "") {
        if (document.all("txtChrBankAccntNo").value.trim() == "") {
            sErrMsg = "Other Details:Charge bank ac no required";
            //alert(sErrMsg);
            populateErrorTable(sErrMsg);
        }
        if (document.all("lstChrBankAccntType").value == "-1") {
            sErrMsg = "Other Details:Charge bank ac type required";
            //alert(sErrMsg);
            populateErrorTable(sErrMsg);

        }
    }
    if (document.all("txtChrBankAccntNo").value.trim() != "" || document.all("txtChrBankCode").value.trim() != "") {
        if (document.all("txtChrBankName").value.trim() == "") {
            sErrMsg = "Other Details:Charge bank name required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("txtChrBankCode").value.trim() == "") {
            sErrMsg = "Other Details:Charge bank code required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("lstChrBankAccntType").value == "-1") {
            sErrMsg = "Other Details:Charge bank ac type required";
            populateErrorTable(sErrMsg);
        }
    }
    //Add validation to validate trading id length should not be greadter than key value set in table
    if (document.all("txtTradingId").value != "") {
        var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH', 'CDSL');
        if (document.all("txtTradingId").value.length > sTradingIdLen) {
            sErrMsg = "Other Details:Trading Id should not be greater than " + sTradingIdLen + " digits";
            populateErrorTable(sErrMsg);
        }
    }
    //NRI VALIDATIONS 	     
    //FOREIGNER VALIDATIONS 	    	    
    // holder nominee check 
    //GUARDIAN 		
    if (document.all("optGuardian").checked) {
        if (
            document.all("txtGardianAdd1").value.trim() == "" ||
            document.all("txtGardianCity").value.trim() == "" ||
            document.all("txtGardianState").value == "" ||
            document.all("txtGardianCountry").value.trim() == "" ||
            document.all("txtGardianFrtName").value.trim() == "" ||
            document.all("txtGardianPIN").value.trim() == "" ||
            document.all("txtGardianLstName").value.trim() == "" ||
            document.all("lstGrdRelationshipCode").value.trim() == "" ||
            document.all("lstGrdRelationshipCode").value.toString() == "-1") {
            sErrMsg = "Guardian details not complete ";
            populateErrorTable(sErrMsg);
        }

        if (
            document.all("txtGardianState").value == "" ||
            document.all("txtGardianCountry").value == "") {
            sErrMsg = "Guardian details not complete ";
            populateErrorTable(sErrMsg);
        }

        /*if ((document.all("lstGardianPhnInd").value.trim() == "") && (document.all("txtGardianPhone").value.trim() != ""))
        {
            sErrMsg =  "Guardian: Select Phone Indicator";
                populateErrorTable(sErrMsg);
        }		*/
        if (document.all("txtGardianPhone").value.trim() == "") {
            sErrMsg = "Guardian: Enter Phone Number";
            populateErrorTable(sErrMsg);
        }
		/*
			if ((document.all("lstGrdAltPhnInd").value.trim() == "") && (document.all("txtGrdAltPhn").value.trim() != ""))
			{
				sErrMsg =  "Guardian: Select Alternate Phone Indicator";
 				populateErrorTable(sErrMsg);
            }		
			if  (document.all("txtGrdAltPhn").value.trim() == "")
			{
				sErrMsg =  "Guardian: Enter Alternate Phone Number";
 				populateErrorTable(sErrMsg);
			} */

        if (document.all("txtGardianFrtName").value != "" && (document.all("txtGrdPAN").value != "" && document.all("txtGrdPAN").value.length < 10)) {
            sErrMsg = "Guardian : Invalid PAN for Guardian";
            populateErrorTable(sErrMsg);
        }

        /*if(document.all("txtNomineeDOB").value != "dd/mm/yyyy")
        {
            var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
            var MinorNomineeDOB = document.all("txtNomineeDOB").value ;
            var retValCompare = getDateDiff(MinorNomineeDOB,BusinessDate);

            if(retValCompare <= 6570)
            {
                sErrMsg =  "Guardian: Either select Minor Nominee checkbox or change Nominee's DOB.";
                    populateErrorTable(sErrMsg);
            }
        }*/

        if (document.all("txtHldrDOB").value != "dd/mm/yyyy" && (!document.all("chkMentalDisFlag").checked)) {
            var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
            var HolderDOB = document.all("txtHldrDOB").value;
            var retValCompare = getDateDiff(HolderDOB, BusinessDate);

            if (retValCompare > 6570) {
                sErrMsg = "Guardian: Major holder can not have guardian.";
                populateErrorTable(sErrMsg);
            }
        }
    }
    /////////////////////////////	
    // Nominee details 
    //if (document.all("optNominee").checked)
    if ((document.all("txtNGFrtName").value.trim() == "") &&
        (document.all("txtNGAdd1").value.trim() != "" ||
            document.all("txtNGCity").value.trim() != "" ||
            document.all("txtNGState").value != "" ||
            document.all("txtNGPIN").value.trim() != "" ||
            document.all("txtNGLstName").value.trim() != "")) {
        sErrMsg = "First Nominee: First name Required";
        populateErrorTable(sErrMsg);
    }

    if (document.all("txtNGFrtName").value != "") {

        if (document.all("txtNGAdd1").value.trim() == "") {
            sErrMsg = "First Nominee: Address Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtNGCity").value.trim() == "") {
            sErrMsg = "First Nominee: City Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtNGState").value == "") {
            sErrMsg = "First Nominee: State Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtNGCountry").value.trim() == "") {
            sErrMsg = "First Nominee: Country Required";
            populateErrorTable(sErrMsg);
        }
        //Bank Acct No
        if (document.all("txtOtherBankCode").value.toString() != "") {
            if (document.all("txtOtherBankAcctNo").value.toString() == "") {
                sErrMsg = "First Nominee :Bank Account Number required ";
                populateErrorTable(sErrMsg);
            }
        }
        //if (document.all("txtNGFrtName").value == "")
        //{
        //	sErrMsg =  "Nominee First Name required";
        //	populateErrorTable(sErrMsg);	 								
        //}	
        if (document.all("hdnClientMode").value != "MODIFY_EXST") {
            if (document.all("txtNGLstName").value == "") {
                sErrMsg = "First Nominee: Last Name required";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("txtNGPIN").value == "") {
            sErrMsg = "First Nominee: Address PIN required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtNGPhone").value.toString() == "") {
            sErrMsg = "First Nominee: Mobile No is Required";
            populateErrorTable(sErrMsg);
        }

        // -------- Email Required --------
        if (document.all("txtNGEmail").value.toString() == "") {
            sErrMsg = "First Nominee: Email Id is Required";
            populateErrorTable(sErrMsg);
        }

        // -------- PAN / DL / Aadhaar / Passport --------
        if (document.all("txtNUID").value.toString() == "" &&
            document.all("txtFirstNomineePassport").value.toString() == "" &&
            document.all("txtFirstNomineeDrivingLicense").value.toString() == "" &&
            document.all("txtNPAN").value.toString() == "") {

            sErrMsg = "First Nominee: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
            populateErrorTable(sErrMsg);
        }

        pin_digit(document.all("txtNGPIN").value.toString().trim(), "First", false, document.all("txtNGCountry").value.toString().trim().toUpperCase());

        if ((document.all("txtNPAN").value.trim() != "") && (document.all("txtNPAN").value.length != 10)) {
            sErrMsg = "First Nominee: Invalid PAN no ";
            populateErrorTable(sErrMsg);
        }


        ClienId_Valid(document.all("txtOtherClientId").value.toString().trim(), "First");
        /*if (document.all("txtNGPIN").value != "")
        {
            if (document.all("txtNGPIN").value.length != 6)
             {
                sErrMsg =  "Nominee PIN should be 6 Digit";
                    populateErrorTable(sErrMsg);	 								
                 }	
        }*/

        //Nominee
        /*if ((document.all("lstNGPhnInd").value.trim() == "") && (document.all("txtNGPhone").value.trim() != ""))
        {
            sErrMsg = "First Nominee: Select Phone Indicator";
                populateErrorTable(sErrMsg);
        }		
        if ((document.all("lstNGPhnInd").value.trim() != "") && (document.all("txtNGPhone").value.trim() == ""))
        {
            sErrMsg = "First Nominee: Enter Phone Number";
                populateErrorTable(sErrMsg);
        }*/

        if (document.all("chkNomineeIsMinor").checked) {
            if (document.all("txtNomineeDOB").value == "dd/mm/yyyy") {
                sErrMsg = "First Nominee: Nominee DOB Required.";
                populateErrorTable(sErrMsg);
            }
            else if (document.all("txtNomineeDOB").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                var MinorNomineeDOB = document.all("txtNomineeDOB").value;
                var retValCompare = getDateDiff(MinorNomineeDOB, BusinessDate);

                if (retValCompare > 6570) {
                    sErrMsg = "First Nominee: Invalid Minors Nominee's DOB.";
                    populateErrorTable(sErrMsg);
                }
            }
        }
        else if (document.all("txtNomineeDOB").value != "dd/mm/yyyy") {
            var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
            var MinorNomineeDOB = document.all("txtNomineeDOB").value;
            var retValCompare = getDateDiff(MinorNomineeDOB, BusinessDate);

            if (retValCompare <= 6570) {
                sErrMsg = "First Nominee: Either select Minor Nominee checkbox or change Nominee's DOB.";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("lstNomineeRelation").value.toString() == "" ||
            document.all("lstNomineeRelation").value.toString() == "-1") {
            sErrMsg = "First Nominee : Relation with Holder required ";
            populateErrorTable(sErrMsg);
        }

    }

    if (document.all("optNominee").checked) {
        if (document.all("txtNGAdd1").value.trim() == "" &&
            document.all("txtNGCity").value.trim() == "" &&
            document.all("txtNGState").value == "" &&
            document.all("txtNGCountry").value.trim() == "" &&
            document.all("txtNGPIN").value.trim() == "" &&
            document.all("txtNGLstName").value.trim() == "" &&
            document.all("txtNGFrtName").value.trim() == "") {
            sErrMsg = "First Nominee Details Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtNGFrtName").value.toString() == "") {
            if (document.all("txtSecNomineeFirstName").value.toString() != "" || document.all("txtThirdNomineeFirstName").value.toString() != "")
                sErrMsg = "Nominee :Second or Third Nominee Details are there, Fill First Nominee Details";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeFirstName").value.toString() == "") {
            if ((document.all("txtNGFrtName").value.toString() != "") && (document.all("txtThirdNomineeFirstName").value.toString() != "")) {
                sErrMsg = "Nominee :Third Nominee Details are there, Fill Second Nominee Details";
                populateErrorTable(sErrMsg);
            }
        }
        /*Mayur D. |Circular Change|04122025|*/

        //if (document.all("txtSecNomineePhone").value.toString() == "") {

        //    sErrMsg = "Second Nominee: Mobile No is Required";
        //    populateErrorTable(sErrMsg);

        //}
        //if (document.all("txtSecNomineeEmailId").value.toString() == "") {

        //    sErrMsg = "Second Nominee: Email Id is Required";
        //    populateErrorTable(sErrMsg);

        //}

        //if (document.all("txtSecNomineeUid").value.toString() == "" && document.all("txtSecondNomineePassport").value.toString() == "" && document.all("txtSecondNomineeDrivingLicense").value.toString() == "" && document.all("txtSecNomineePan").value.toString() == "") {

        //    sErrMsg = "Second Nominee: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
        //    populateErrorTable(sErrMsg);
      // }
      //Mayur D. | 01122025 | CDSL Nominee Circular | end
        // Added By Chandani on 9-12-2016 for Second And Third Nominee Details 
        if (document.all("chkSecNomineeIsMinor").checked) {
            if (document.all("txtSecNomineeFirstName").value.trim() == "" &&
                document.all("txtSecNomineeAddress1").value.trim() == "" &&
                document.all("txtSecNomineeCity").value.trim() == "" &&
                document.all("txtSecNomineeState").value == "" &&
                document.all("txtSecNomineeCountry").value.trim() == "" &&
                document.all("txtSecNomineePin").value.trim() == "" &&
                document.all("txtSecNomineeLastName").value.trim() == "") {
                sErrMsg = "Second Nominee: Details Required, if Second Nominee Minor is selected";
                populateErrorTable(sErrMsg);
            }
        }
        ///*Mayur D. |Circular Change|04122025|*/

        //if (document.all("txtThirdNomineePhone").value.toString() == "") {

        //    sErrMsg = "Third Nominee: Mobile No is Required";
        //    populateErrorTable(sErrMsg);

        //}
        //if (document.all("txtThirdNomineeEmailId").value.toString() == "") {

        //    sErrMsg = "Third Nominee: Email Id is Required";
        //    populateErrorTable(sErrMsg);

        //}

        ////Mayur D. | 01122025 | CDSL Nominee Circular | 

        //if (document.all("txtThirdNomineeUid").value.toString() == "" && document.all("txtThirdNomineePassport").value.toString() == "" && document.all("txtThirdNomineeDrivingLicense").value.toString() == "" && document.all("txtThirdNomineePan").value.toString() == "") {

        //    sErrMsg = "Third Nominee: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
        //    populateErrorTable(sErrMsg);
        //}
        // //Mayur D. | 01122025 | CDSL Nominee Circular | end

        if (document.all("chkThirdNomineeIsMinor").checked) {
            if (document.all("txtThirdNomineeFirstName").value.trim() == "" &&
                document.all("txtThirdNomineeAddress1").value.trim() == "" &&
                document.all("txtThirdNomineeCity").value.trim() == "" &&
                document.all("txtThirdNomineeState").value == "" &&
                document.all("txtThirdNomineeCountry").value.trim() == "" &&
                document.all("txtThirdNomineePin").value.trim() == "" &&
                document.all("txtThirdNomineeLastName").value.trim() == "") {
                sErrMsg = "Third Nominee: Details Required, if Third Nominee Minor is selected";
                populateErrorTable(sErrMsg);
            }
        }
    }

    function ClienId_Valid(clientid, nominee) {
        if (clientid.length == 0 || clientid.length == 8 || clientid.length == 16) {
        }
        else {
            sErrMsg = "" + nominee + " Nominee :  Nominee Client Id Only 8 or 16 digits ";
            populateErrorTable(sErrMsg);
        }

    }
    function pin_digit(pin, nominee, ng, country) {
        if (country == "INDIA") {
            if (pin.length != 0 && pin.length != 6) {
                if (ng == false) {
                    sErrMsg = "" + nominee + " Nominee : PIN should be of 6 digits";
                    populateErrorTable(sErrMsg);
                }
                else {
                    sErrMsg = "" + nominee + " Nominee: Minor Nominee Gaurdian: PIN should be of 6 digits";
                    populateErrorTable(sErrMsg);
                }
            }
        }
    }
    // share percentage Validation
    if (document.all("txtNGFrtName").value.toString() != "") {

        if (Number(document.all("txtSharePercentage").value) < 0 || Number(document.all("txtSharePercentage").value) == 0) {

            sErrMsg = "First Nominee Share Percentage Should Be Greater than Zero";
            populateErrorTable(sErrMsg);
        }
    }
    if (document.all("txtSecNomineeFirstName").value.toString() != "") {

        if (Number(document.all("txtSecNomineeSharePercentage").value) < 0 || Number(document.all("txtSecNomineeSharePercentage").value) == 0) {

            sErrMsg = "Second Nominee Share Percentage Should Be Greater than Zero";
            populateErrorTable(sErrMsg);
        }
    }
    if (document.all("txtThirdNomineeFirstName").value.toString() != "") {

        if (Number(document.all("txtThirdNomineeSharePercentage").value) < 0 || Number(document.all("txtThirdNomineeSharePercentage").value) == 0) {

            sErrMsg = "Third Nominee Share Percentage Should Be Greater than Zero";
            populateErrorTable(sErrMsg);
        }
    }

    var FirstNomineeSharePercentage = 0;
    var SecondNomineeSharePercentage = 0;
    var ThirdNomineeSharePercentage = 0;
    var count2;
    if ((document.all("txtNGFrtName").value.toString().trim() != "") && (document.all("txtSecNomineeFirstName").value.toString().trim() == "") && (document.all("txtThirdNomineeFirstName").value.toString().trim() == "")) {
        FirstNomineeSharePercentage = document.all("txtSharePercentage").value;
        count2 = Number(FirstNomineeSharePercentage);
        if (count2 != 100) {
            sErrMsg = "First Nominee Share Percentage Should Be 100";
            populateErrorTable(sErrMsg);
        }
    }
    if ((document.all("txtNGFrtName").value.toString().trim() != "") && (document.all("txtSecNomineeFirstName").value.toString().trim() != "") && (document.all("txtThirdNomineeFirstName").value.toString().trim() == "")) {
        FirstNomineeSharePercentage = document.all("txtSharePercentage").value;
        SecondNomineeSharePercentage = document.all("txtSecNomineeSharePercentage").value;
        count2 = Number(FirstNomineeSharePercentage) + Number(SecondNomineeSharePercentage);
        if (count2 != 100) {
            sErrMsg = "Total Nominee Share Percentage Should Be 100";
            populateErrorTable(sErrMsg);
        }
    }
    if ((document.all("txtNGFrtName").value.toString().trim() != "") && (document.all("txtSecNomineeFirstName").value.toString().trim() != "") && (document.all("txtThirdNomineeFirstName").value.toString().trim() != "")) {
        FirstNomineeSharePercentage = document.all("txtSharePercentage").value;
        SecondNomineeSharePercentage = document.all("txtSecNomineeSharePercentage").value;
        ThirdNomineeSharePercentage = document.all("txtThirdNomineeSharePercentage").value;
        count2 = Number(FirstNomineeSharePercentage) + Number(SecondNomineeSharePercentage) + Number(ThirdNomineeSharePercentage);
        if (count2 != 100) {
            sErrMsg = "Total Nominee Share Percentage Should Be 100";
            populateErrorTable(sErrMsg);
        }
    }
    if ((document.all("txtNGFrtName").value.toString().trim() != "") || (document.all("txtSecNomineeFirstName").value.toString().trim() != "") || (document.all("txtThirdNomineeFirstName").value.toString().trim() != "")) {
        if ((document.all("chkResidualSecuritiesFlag").checked == false) && document.all("chkSecNomineeResidualSecuritiesFlag").checked == false && document.all("chkThirdNomineeResidualSecuritiesFlag").checked == false) {
            sErrMsg = "Nominee : Select Atleast one Residual Flag";
            populateErrorTable(sErrMsg);
        }
    }
    //
    // 2nd Nominee Validation Validation

    if ((document.all("txtSecNomineeFirstName").value.trim() == "") &&
        (document.all("txtSecNomineeAddress1").value.trim() != "" ||
            document.all("txtSecNomineeCity").value.trim() != "" ||
            document.all("txtSecNomineeState").value != "" ||
            document.all("txtSecNomineePin").value.trim() != "" ||
            document.all("txtSecNomineeLastName").value.trim() != "")) {
        sErrMsg = "Second Nominee: First name Required";
        populateErrorTable(sErrMsg);
    }

    //if (document.all("optNominee").checked)
    if (document.all("txtSecNomineeFirstName").value.trim() != "") {
        if (document.all("txtSecNomineeAddress1").value.trim() == "") {
            sErrMsg = "Second Nominee: Address Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeCity").value.trim() == "") {
            sErrMsg = "Second Nominee: City Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeState").value == "") {
            sErrMsg = "Second Nominee: State Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeCountry").value.trim() == "") {
            sErrMsg = "Second Nominee: Country Required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("hdnClientMode").value != "MODIFY_EXST") {
            if (document.all("txtSecNomineeLastName").value == "") {
                sErrMsg = "Second Nominee: Last Name Required";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("txtSecNomineePin").value == "") {
            sErrMsg = "Second Nominee : PIN  is required";
            populateErrorTable(sErrMsg);
        }

        pin_digit(document.all("txtSecNomineePin").value.toString().trim(), "Second", false, document.all("txtSecNomineeCountry").value.toString().trim().toUpperCase());

        if ((document.all("txtSecNomineePan").value.trim() != "") && (document.all("txtSecNomineePan").value.length != 10)) {
            sErrMsg = "Second Nominee: Invalid PAN no ";
            populateErrorTable(sErrMsg);
        }

        //Bank Acct No
        if (document.all("txtSecNomineeOtherBankCode").value.toString() != "") {
            if (document.all("txtSecNomineeOtherBankAcctNo").value.toString() == "") {
                sErrMsg = "Second Nominee: Bank Account Number required ";
                populateErrorTable(sErrMsg);
            }
        }
        ClienId_Valid(document.all("txtSecNomineeOtherClientId").value.toString().trim(), "Second");
        /*if (document.all("txtNGPIN").value != "")
        {
            if (document.all("txtNGPIN").value.length != 6)
             {
                sErrMsg =  "Nominee PIN should be 6 Digit";
                    populateErrorTable(sErrMsg);	 								
                 }	
        }*/

        //Nominee
        /* if ((document.all("ddlSecNomineePhoneIndicator").value.trim() == "") && (document.all("txtSecNomineePhone").value.trim() != "")) {
             sErrMsg = "Second Nominee: Select Phone Indicator";
             populateErrorTable(sErrMsg);
         }
         if ((document.all("ddlSecNomineePhoneIndicator").value.trim() != "") && (document.all("txtSecNomineePhone").value.trim() == "")) {
             sErrMsg = "Second Nominee: Enter Phone Number";
             populateErrorTable(sErrMsg);
         }*/
        if (document.all("lstSecNomineeRelationshipCode").value.toString() == "" ||
            document.all("lstSecNomineeRelationshipCode").value.toString() == "-1") {
            sErrMsg = "Seond Nominee : Relation with Holder required ";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineePhone").value.toString() == "") {

            sErrMsg = "Second Nominee: Mobile No is Required";
            populateErrorTable(sErrMsg);

        }
        if (document.all("txtSecNomineeEmailId").value.toString() == "") {

            sErrMsg = "Second Nominee: Email Id is Required";
            populateErrorTable(sErrMsg);

        }

        if (document.all("txtSecNomineeUid").value.toString() == "" && document.all("txtSecondNomineePassport").value.toString() == "" && document.all("txtSecondNomineeDrivingLicense").value.toString() == "" && document.all("txtSecNomineePan").value.toString() == "") {

            sErrMsg = "Second Nominee: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
            populateErrorTable(sErrMsg);
        }
        if (document.all("chkSecNomineeIsMinor").checked) {
            if (document.all("txtSecNomineeDob").value == "dd/mm/yyyy") {
                sErrMsg = "Second Nominee: Nominee DOB Required.";
                populateErrorTable(sErrMsg);
            }
            else if (document.all("txtSecNomineeDob").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                var MinorNomineeDOB = document.all("txtSecNomineeDob").value;
                var retValCompare = getDateDiff(MinorNomineeDOB, BusinessDate);

                if (retValCompare > 6570) {
                    sErrMsg = "Second Nominee: Invalid Minors Nominee's DOB.";
                    populateErrorTable(sErrMsg);
                }
            }
        }
        else if (document.all("txtSecNomineeDob").value != "dd/mm/yyyy") {
            var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
            var MinorNomineeDOB = document.all("txtSecNomineeDob").value;
            var retValCompare = getDateDiff(MinorNomineeDOB, BusinessDate);

            if (retValCompare <= 6570) {
                sErrMsg = "Second Nominee: Either select Minor Nominee checkbox or change Nominee's DOB.";
                populateErrorTable(sErrMsg);
            }
        }
    }
    //end of 2nd Nominee Validation
    // 3rd Nominee Validation
    if ((document.all("txtThirdNomineeFirstName").value.trim() == "") &&
        (document.all("txtThirdNomineeAddress1").value.trim() != "" ||
            document.all("txtThirdNomineeCity").value.trim() != "" ||
            document.all("txtThirdNomineeState").value != "" ||
            document.all("txtThirdNomineePin").value.trim() != "" ||
            document.all("txtThirdNomineeLastName").value.trim() != "")) {
        sErrMsg = "Third Nominee: First name Required";
        populateErrorTable(sErrMsg);
    }

    if (document.all("txtThirdNomineeFirstName").value.trim() != "") {

        if (document.all("txtThirdNomineeAddress1").value.trim() == "") {
            sErrMsg = "Third Nominee: Address Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThirdNomineeCity").value.trim() == "") {
            sErrMsg = "Third Nominee: City Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThirdNomineeState").value == "") {
            sErrMsg = "Third Nominee: State Required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThirdNomineeCountry").value.trim() == "") {
            sErrMsg = "Third Nominee: Country Required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("hdnClientMode").value != "MODIFY_EXST") {
            if (document.all("txtThirdNomineeLastName").value == "") {
                sErrMsg = "Third Nominee: Last Name Required";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("txtThirdNomineePin").value == "") {
            sErrMsg = "Third Nominee : PIN  is required";
            populateErrorTable(sErrMsg);
        }

        pin_digit(document.all("txtThirdNomineePin").value.toString().trim(), "Third", false, document.all("txtThirdNomineeCountry").value.toString().trim().toUpperCase());

        if ((document.all("txtThirdNomineePan").value.trim() != "") && (document.all("txtThirdNomineePan").value.length != 10)) {
            sErrMsg = "Third Nominee: Invalid PAN no ";
            populateErrorTable(sErrMsg);
        }

        //Bank Acct No
        if (document.all("txtThirdNomineeOtherBankCode").value.toString() != "") {
            if (document.all("txtThirdNomineeOtherBankAcctNo").value.toString() == "") {
                sErrMsg = "Third Nominee: Bank Account Number required ";
                populateErrorTable(sErrMsg);
            }
        }

        ClienId_Valid(document.all("txtThirdNomineeOtherClientId").value.toString().trim(), "Third");
        /*if (document.all("txtNGPIN").value != "")
        {
            if (document.all("txtNGPIN").value.length != 6)
             {
                sErrMsg =  "Nominee PIN should be 6 Digit";
                    populateErrorTable(sErrMsg);	 								
                 }	
        }*/

        //Nominee
        /*  if ((document.all("ddlThirdNomineePhoneIndicator").value.trim() == "") && (document.all("txtThirdNomineePhone").value.trim() != "")) {
              sErrMsg = "Third Nominee: Select Phone Indicator";
              populateErrorTable(sErrMsg);
          }
          if ((document.all("ddlThirdNomineePhoneIndicator").value.trim() != "") && (document.all("txtThirdNomineePhone").value.trim() == "")) {
              sErrMsg = "Third Nominee: Enter Phone Number";
              populateErrorTable(sErrMsg);
          }*/
        if (document.all("ddlThirdNomineeRelationshipCode").value.toString() == "" ||
            document.all("ddlThirdNomineeRelationshipCode").value.toString() == "-1") {
            sErrMsg = "Third Nominee : Relation with Holder required ";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThirdNomineePhone").value.toString() == "") {

            sErrMsg = "Third Nominee: Mobile No is Required";
            populateErrorTable(sErrMsg);

        }
        if (document.all("txtThirdNomineeEmailId").value.toString() == "") {

            sErrMsg = "Third Nominee: Email Id is Required";
            populateErrorTable(sErrMsg);

        }

        //Mayur D. | 01122025 | CDSL Nominee Circular | 

        if (document.all("txtThirdNomineeUid").value.toString() == "" && document.all("txtThirdNomineePassport").value.toString() == "" && document.all("txtThirdNomineeDrivingLicense").value.toString() == "" && document.all("txtThirdNomineePan").value.toString() == "") {

            sErrMsg = "Third Nominee: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
            populateErrorTable(sErrMsg);
        }
        if (document.all("chkThirdNomineeIsMinor").checked) {
            if (document.all("txtThirdNomineeDob").value == "dd/mm/yyyy") {
                sErrMsg = "Third Nominee: Nominee DOB Required.";
                populateErrorTable(sErrMsg);
            }
            else if (document.all("txtThirdNomineeDob").value != "dd/mm/yyyy") {
                var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                var MinorNomineeDOB = document.all("txtThirdNomineeDob").value;
                var retValCompare = getDateDiff(MinorNomineeDOB, BusinessDate);

                if (retValCompare > 6570) {
                    sErrMsg = "Third Nominee: Invalid Minors Nominee's DOB.";
                    populateErrorTable(sErrMsg);
                }
            }
        }
        else if (document.all("txtThirdNomineeDob").value != "dd/mm/yyyy") {
            var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
            var MinorNomineeDOB = document.all("txtThirdNomineeDob").value;
            var retValCompare = getDateDiff(MinorNomineeDOB, BusinessDate);

            if (retValCompare <= 6570) {
                sErrMsg = "Third Nominee: Either select Minor Nominee checkbox or change Nominee's DOB.";
                populateErrorTable(sErrMsg);
            }
        }
    }
    //end of 3rd Nominee Validation
    //First Nominee Guardian Details Validation
    if (document.all("chkNomineeIsMinor").checked) {
        //First Name
        if (document.all("txtMinorNomGrdName").value.trim() == "") {
            sErrMsg = "First Nominee: Minor Nominee Guardian: First Name required";
            populateErrorTable(sErrMsg);
        }
        //Last Name
        if (document.all("hdnClientMode").value != "MODIFY_EXST") {
            if (document.all("txtMinorNomGrdLastName").value.trim() == "") {
                sErrMsg = "First Nominee: Minor Nominee Guardian: Last Name required";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("txtMinorNomGrdAdd1").value.trim() == "") {
            sErrMsg = "First Nominee: Minor Nominee Guardian: Address required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtMinorNomGrdAdd4").value.trim() == "") {
            sErrMsg = "First Nominee: Minor Nominee Guardian: City required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtMinorNomGrdState").value.trim() == "") {
            sErrMsg = "First Nominee: Minor Nominee Guardian: State required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtMinorNomGrdCountry").value.trim() == "") {
            sErrMsg = "First Nominee: Minor Nominee Guardian: Country  required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtMinorNomGrdPIN").value.trim() == "") {
            sErrMsg = "First Nominee: Minor Nominee Guardian: PIN number required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("ddlNomineeGuardianRelationship").value.toString() == "" ||
            document.all("ddlNomineeGuardianRelationship").value.toString() == "-1") {
            sErrMsg = "First Nominee: Minor Nominee Guardian: Relation required ";
            populateErrorTable(sErrMsg);
        }
        pin_digit(document.all("txtMinorNomGrdPIN").value.toString().trim(), "First", true, document.all("txtMinorNomGrdCountry").value.toString().trim().toUpperCase());
    }
    // 2nd Minor nominee gaurdian Validation
    if (document.all("chkSecNomineeIsMinor").checked) {
        //First Name
        if (document.all("txtSecNomineeGuardianFirstName").value.trim() == "") {
            sErrMsg = "Second Nominee: Minor Nominee Guardian: First Name required";
            populateErrorTable(sErrMsg);
        }
        //Last Name
        if (document.all("hdnClientMode").value != "MODIFY_EXST") {
            if (document.all("txtSecNomineeGuardianLastName").value.trim() == "") {
                sErrMsg = "Second Nominee: Minor Nominee Guardian: Last Name required";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("txtSecNomineeGuardianAddress1").value.trim() == "") {
            sErrMsg = "Second Nominee: Minor Nominee Guardian: Address required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeGuardianCity").value.trim() == "") {
            sErrMsg = "Second Nominee: Minor Nominee Guardian: City required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeGuardianState").value.trim() == "") {
            sErrMsg = "Second Nominee: Minor Nominee Guardian: State required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeGuardianCountry").value.trim() == "") {
            sErrMsg = "Second Nominee: Minor Nominee Guardian: Country  required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtSecNomineeGuardianPin").value.trim() == "") {
            sErrMsg = "Second Nominee: Minor Nominee Guardian: PIN number required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("ddlSecNomineeGuardianRelationship").value.toString() == "" ||
            document.all("ddlSecNomineeGuardianRelationship").value.toString() == "-1") {
            sErrMsg = "Second Nominee: Minor Nominee Guardian: Relation required ";
            populateErrorTable(sErrMsg);
        }
        pin_digit(document.all("txtSecNomineeGuardianPin").value.toString().trim(), "Second", true, document.all("txtSecNomineeGuardianCountry").value.toString().trim().toUpperCase());
    }
    //end of 2nd Minor nominee gaurdian validation
    //3rd Minor nominee gaurdian validation
    if (document.all("chkThirdNomineeIsMinor").checked) {
        //First Name
        if (document.all("txtThrdNomineeGuardianFirstName").value.trim() == "") {
            sErrMsg = "Third Nominee: Minor Nominee Guardian: First Name required";
            populateErrorTable(sErrMsg);
        }
        //Last Name
        if (document.all("hdnClientMode").value != "MODIFY_EXST") {
            if (document.all("txtThrdNomineeGuardianLastName").value.trim() == "") {
                sErrMsg = "Third Nominee: Minor Nominee Guardian: Last Name required";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("txtThrdNomineeGuardianAddress1").value.trim() == "") {
            sErrMsg = "Third Nominee: Minor Nominee Guardian: Address required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThrdNomineeGuardianCity").value.trim() == "") {
            sErrMsg = "Third Nominee: Minor Nominee Guardian: City required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThrdNomineeGuardianState").value.trim() == "") {
            sErrMsg = "Third Nominee: Minor Nominee Guardian: State required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThrdNomineeGuardianCountry").value.trim() == "") {
            sErrMsg = "Third Nominee: Minor Nominee Guardian: Country  required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtThrdNomineeGuardianPin").value.trim() == "") {
            sErrMsg = "Third Nominee: Minor Nominee Guardian: PIN number required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("ddlThirdNomineeGuardianRelationship").value.toString() == "" ||
            document.all("ddlThirdNomineeGuardianRelationship").value.toString() == "-1") {
            sErrMsg = "Third Nominee: Minor Nominee Guardian: Relation required ";
            populateErrorTable(sErrMsg);
        }
        pin_digit(document.all("txtThrdNomineeGuardianPin").value.toString().trim(), "Third", true, document.all("txtThrdNomineeGuardianCountry").value.toString().trim().toUpperCase());
    }
    //end of Minor 3rd nominee gaurdian Validation
    //Statement Cycle code
    if (document.all("lstStmtFreq").value.toString() == "") {
        sErrMsg = "Statement frequency required";
        populateErrorTable(sErrMsg);
    }
    if (document.all("chkNRI").checked || document.all("chkForeigner").checked) {
        if (document.all("lstHldrTaxDedStat").value < 1) {
            sErrMsg = " Tax deduct status required";
            populateErrorTable(sErrMsg);
        }
        /*change by sachink on 04/07/2012 bcoz it's not mandatory 
        //RBI Approval Date
        if (document.all("txtHldrRBIAppDate").value.trim() == "dd/mm/yyyy" ||
                document.all("txtHldrRBIAppDate").value.trim()=="")  
            {
                sErrMsg =  "RBI Approval Date required";
                    populateErrorTable(sErrMsg);		  			 							
            }						
        //RBI Reference No
        if (document.all("txtHldrRBIRefNo").value.trim() == "")  
            {
                sErrMsg =  "RBI Reference Number required ";
                    populateErrorTable(sErrMsg);		  			 							
            }							
        */

        //Nationality Code
        if (document.all("lstHldrNationality").value.toString() == "") {
            sErrMsg = "Nationality required";
            populateErrorTable(sErrMsg);
        }

        //Occupation
        if (document.all("lstHldrOccupation").value.toString() == "") {
            sErrMsg = "Occupation Info required";
            populateErrorTable(sErrMsg);
        }
        //Address Req
        if (document.all("txtNRIFAddress1").value.trim() == "") {
            sErrMsg = "Foreign Address:Address1 required";
            populateErrorTable(sErrMsg);

        }

        if (document.all("txtNRIFCountry").value.trim() == "") {
            sErrMsg = "Foreign Address:Country required";
            populateErrorTable(sErrMsg);

        }

        if (document.all("txtNRIFCity").value.trim() == "") {
            sErrMsg = "Foreign Address:City required";
            populateErrorTable(sErrMsg);

        }

        /*if (document.all("txtNRIFPIN").value.toString().length < 6 )
            {
                sErrMsg =  "Foreign Address:6 Digit PIN required";
                    populateErrorTable(sErrMsg);		  			
                        	
            }
        */
        //if(document.all("chkNRI").checked)
        {
            if (document.all("txtHldrDOB").value.trim() == "dd/mm/yyyy") {
                sErrMsg = "General : Date of birth/inception Required";
                populateErrorTable(sErrMsg);

            }
        }

        if (document.all("chkForeigner").checked) {
            //SEBI Registration No	
            //change by sachink on 04/07/2012 bcoz it's not mandatory 
            /*if(document.all("txtHldrSEBIRegNo").value == "" )
                {
                    sErrMsg =  "SEBI Registration number required";
                        populateErrorTable(sErrMsg);	 										
                }
            */
            if (document.all("txtNRIFAddress1").value == "") {
                sErrMsg = "Foreign Address required";
                populateErrorTable(sErrMsg);
            }
        }
    }

    //-----------------------------------
    if (document.all("txtHldrRBIAppDate").value != "dd/mm/yyyy") {
        var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
        var ExecutionDate = document.all("txtHldrRBIAppDate").value;
        if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
            var retValCompare = compareDates(ExecutionDate, BusinessDate);
            if (!retValCompare) {
                sErrMsg = "Financial :RBI Approval Date must be less or equal to Business Date.";
                populateErrorTable(sErrMsg);

            }
        }
        else {
            sErrMsg = "Financial :RBI Approval Date incorrect format";
            populateErrorTable(sErrMsg);

        }
    }
    //Holder 
    if (document.getElementById("txt1stHldGSTIN").value != "") {
        if ((document.getElementById("txt1stHldGSTIN").value).length != 15) {
            sErrMsg = "Financial : GSTIN no should be of 15 digit";
            populateErrorTable(sErrMsg);
        }
    }

    if (document.all("txtHldrDOB").value != "dd/mm/yyyy") {
        var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
        var ExecutionDate = document.all("txtHldrDOB").value;

        if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
            var retValCompare = compareDates(ExecutionDate, BusinessDate);
            if (!retValCompare) {
                sErrMsg = "General :Applicant DOB must be less or equal to Business Date.";
                populateErrorTable(sErrMsg);

            }
            var DateDiff = getDateDiff(ExecutionDate, BusinessDate);

            if (document.all("lstAcctSubType").value != '4' &&
                document.all("lstAcctSubType").value != '47' &&
                document.all("lstAcctSubType").value != '50' &&
                document.all("lstAcctSubType").value != '55' &&
                document.all("lstAcctSubType").value != '56' &&
                document.all("lstAcctSubType").value != '62' &&
                document.all("lstAcctSubType").value != '63' &&
                document.all("lstAcctSubType").value != '80' &&
                document.all("lstAcctSubType").value != '82'
            ) {
                if (DateDiff < 6570 && !document.all("optGuardian").checked) {
                    sErrMsg = "Nominee : Enter Guardian Details";
                    populateErrorTable(sErrMsg);
                }
            }

            //----------------------------------------------------------
            if ((DateDiff < 6570) &&
                ((document.all("txtSecHldrTitle").value != "")
                    || (document.all("txtSecHldrName").value != "")
                    || (document.all("txtSecHldrMidName").value != "")
                    || (document.all("txtSecHldrLstName").value != "")
                    || (document.all("txtSecHldrFHName").value != "")
                    || (document.all("txtSecHldrPAN").value != "")
                    || (document.all("txtSecHldrCW").value != "")
                    || (document.all("txtTrdHldrTitle").value != "")
                    || (document.all("txtTrdHldrName").value != "")
                    || (document.all("txtTrdHldrMidName").value != "")
                    || (document.all("txtTrdHldrLstName").value != "")
                    || (document.all("txtTrdHldrFHName").value != "")
                    || (document.all("txtTrdHldrPAN").value != "")
                    || (document.all("txtTrdHldrCW").value != "")
                )
            ) {

                if (confirm("Since First holder is minor,\n Second and Third Holder Details are not allowed.\n Do you want to Clear these Details")) {
                    document.all("txtSecHldrTitle").value = "";
                    document.all("txtSecHldrName").value = "";
                    document.all("txtSecHldrMidName").value = "";
                    document.all("txtSecHldrLstName").value = "";
                    document.all("txtSecHldrFHName").value = "";
                    document.all("txtSecHldrPAN").value = "";
                    document.all("txtSecHldrCW").value = "";

                    document.all("txtSecAddrBldg").value = "";
                    document.all("txtSecAddrStreet").value = "";
                    document.all("txtSecAddrLocality").value = "";
                    document.all("txtSecAddrCity").value = "";
                    document.all("txtSecAddrPin").value = "";
                    document.all("txtSecAddrPhone").value = "";
                    document.all("txtSecAddrEmail").value = "";

                    document.all("txtSecHldrSuffx").value = "";
                    document.all("ChkSecHldrPanExemption").checked = false;
                    document.all("txtAadharIdSecondHolder").value = "";

                    document.all("txtTrdHldrTitle").value = "";
                    document.all("txtTrdHldrName").value = "";
                    document.all("txtTrdHldrMidName").value = "";
                    document.all("txtTrdHldrLstName").value = "";
                    document.all("txtTrdHldrFHName").value = "";
                    document.all("txtTrdHldrPAN").value = "";
                    document.all("txtTrdHldrCW").value = "";

                    document.all("txtThrdAddrBldg").value = "";
                    document.all("txtThrdAddrStreet").value = "";
                    document.all("txtThrdAddrLocality").value = "";
                    document.all("txtThrdAddrCity").value = "";
                    document.all("txtThrdAddrPin").value = "";
                    document.all("txtThrdAddrPhone").value = "";
                    document.all("txtThrdAddrEmail").value = "";

                    document.all("txtTrdHldrSuffx").value = "";
                    document.all("ChkThirdHldrPanExemption").checked = false;
                    document.all("txtAadharIdThirdHolder").value = "";
                    document.all("txtAadharVaultRefSecHolder").value = "";
                    document.all("txtAadharVaultRefThirdHolder").value = "";
                }
                else {
                    sErrMsg = "Holder/Nominee : Since First Holder is minor, Second & Third Holder Details are not allowed.";
                    populateErrorTable(sErrMsg);
                    //document.all("txtHldrDOB").value = "dd/mm/yyyy" ;
                }

            }
            //----------------------------------------------------------
        }
        else {
            sErrMsg = "General :Applicant DOB incorrect format";
            populateErrorTable(sErrMsg);
        }
    }
    //Nominee
    if (document.all("txtNomineeDOB").value != "dd/mm/yyyy") {
        var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
        var ExecutionDate = document.all("txtNomineeDOB").value;

        if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
            var retValCompare = compareDates(ExecutionDate, BusinessDate);
            if (!retValCompare) {
                sErrMsg = "Holder/Nominee :Nominee DOB must be less or equal to Business Date";
                populateErrorTable(sErrMsg);
            }
        }
        else {
            sErrMsg = "Holder/Nominee :Nominee DOB incorrect format";
            populateErrorTable(sErrMsg);
        }
    }
    //Check whether Second holder details are complete or not     
    if (document.all("txtSecHldrName").value == "" &&
        (
            document.all("txtSecHldrTitle").value != "" ||
            document.all("txtSecHldrMidName").value != "" ||
            document.all("txtSecHldrLstName").value != "" ||
            document.all("txtSecHldrSuffx").value != "" ||
            document.all("txtSecHldrFHName").value != "" ||
            document.all("txtSecHldrPAN").value != "" ||
            document.all("txtSecHldrCW").value != "" ||
            document.all("txtSecAddrBldg").value != "" ||
            document.all("txtSecAddrStreet").value != "" ||
            document.all("txtSecAddrLocality").value != "" ||
            document.all("txtSecAddrCity").value != "" ||
            document.all("txtSecAddrPin").value != "" ||
            document.all("txtSecAddrPhone").value != "" ||
            document.all("txtSecAddrEmail").value != "" ||
            document.all("txtAadharIdSecondHolder").value != "" ||
            document.all("txtCustIdSecondHolder").value != ""
        )
    ) {
        sErrMsg = "Holder :Second Holder Details Incomplete";
        populateErrorTable(sErrMsg);
    }
    if (document.all("txtSecHldrName").value != "" && document.all("chkSecHoldAadharVerify").checked == true && document.all("txtAadharIdSecondHolder").value == "") {
        sErrMsg = "Second Holder :Is Aadhar verified is checked, so, aadhar no cannot be blank";
        populateErrorTable(sErrMsg);
    }

    //Check whether Third holder details are complete or not 
    if (document.all("txtTrdHldrName").value == "" &&
        (
            document.all("txtTrdHldrTitle").value != "" ||
            document.all("txtTrdHldrMidName").value != "" ||
            document.all("txtTrdHldrLstName").value != "" ||
            document.all("txtTrdHldrSuffx").value != "" ||
            document.all("txtTrdHldrFHName").value != "" ||
            document.all("txtTrdHldrPAN").value != "" ||
            document.all("txtTrdHldrCW").value != "" ||
            document.all("txtThrdAddrBldg").value != "" ||
            document.all("txtThrdAddrStreet").value != "" ||
            document.all("txtThrdAddrLocality").value != "" ||
            document.all("txtThrdAddrCity").value != "" ||
            document.all("txtThrdAddrPin").value != "" ||
            document.all("txtThrdAddrPhone").value != "" ||
            document.all("txtThrdAddrEmail").value != "" ||
            document.all("txtAadharIdThirdHolder").value != "" ||
            document.all("txtCustIdThirdHolder").value != ""
        )
    ) {
        sErrMsg = "Holder :Third Holder Details Incomplete";
        populateErrorTable(sErrMsg);
    }

    if (document.all("txtTrdHldrName").value != "" && document.all("chkThrdHoldAadharVerify").checked == true && document.all("txtAadharIdThirdHolder").value == "") {
        sErrMsg = "Third Holder :Is Aadhar verified is checked, so, aadhar no cannot be blank";
        populateErrorTable(sErrMsg);
    }

    if (document.all("txtSecHldrName").value != "" && (document.all("txtSecHldrPAN").value == "" || document.all("txtSecHldrPAN").value.length < 10)) {
        sErrMsg = "Holder : Invalid PAN for Second Holder";
        populateErrorTable(sErrMsg);
    }

    //Added by chandni on 16-11-2017
    if (document.all("lstSecHldrAnnualIncome").value != 0) {
        if ((document.all("txtSecHldrName").value == "") && (document.all("txtSecHldrPAN").value == "" || document.all("txtSecHldrPAN").value.length < 10)) {
            sErrMsg = "Holder :Second Holder Details Incomplete";
            populateErrorTable(sErrMsg);
        }
    }
    if (document.all("lstThrdHldrAnnualIncome").value != 0) {
        if ((document.all("txtTrdHldrName").value == "") && (document.all("txtTrdHldrPAN").value == "" || document.all("txtTrdHldrPAN").value.length < 10)) {
            sErrMsg = "Holder :Third Holder Details Incomplete";
            populateErrorTable(sErrMsg);
        }
    }
    //End
    //Added by kajal on 5/01/2018
    if (document.all("txtSecHldrName").value != "" && document.all("lstSecHldrAnnualIncome").value == 0) {
        var Confirm = confirm("Second Holder : Annual income is not selected\n\n\n Do you want to continue ?")
        if (Confirm == false) {
            return false;
        }
    }
    if (document.all("txtTrdHldrName").value != "" && document.all("lstThrdHldrAnnualIncome").value == 0) {
        var Confirm = confirm("Second Holder : Annual income is not selected\n\n\n Do you want to continue ?")
        if (Confirm == false) {
            return false;
        }
    }
    //end

    if (document.all("txtTrdHldrName").value != "" && (document.all("txtTrdHldrPAN").value == "" || document.all("txtTrdHldrPAN").value.length < 10)) {
        sErrMsg = "Holder : Invalid PAN for Third Holder";
        populateErrorTable(sErrMsg);
    }

    // Signatory details.
    if (document.getElementsByName("txtReference").length != 0) {
        var Reference;
        Reference = document.getElementsByName("txtReference");
        var count = document.getElementsByName("txtReference").length
        //alert("count: "+count);

        for (var i = 0; i < count; i++) {
            if (Reference.item(i).value == "") {
                sErrMsg = "Signature : Reference missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }
    else {
        if (document.all("lstAcctSubType").value == "4" ||
            document.all("lstAcctSubType").value == "47" || document.all("lstAcctSubType").value == "80"
        ) // HUF 
        {
            if (document.getElementsByName("txtReference").length == 0) {
                sErrMsg = "Signature : Signatory is mandatory for HUF account subtype.";
                populateErrorTable(sErrMsg);
            }
        }
    }
    if (document.getElementsByName("txtReference").length != 0) {
        var RefNo;
        RefNo = document.getElementsByName("txtReference");
        var count = document.getElementsByName("txtReference").length
        for (var i = 0; i < count; i++) {
            if ((RefNo.item(i).value) * 1 == "0") {
                sErrMsg = "Signature :  Reference can not be zero. ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }

    if (document.getElementsByName("txtReference").length != 0) {
        var Reference;
        Reference = document.getElementsByName("txtReference");
        var count = document.getElementsByName("txtReference").length
        for (var i = 0; i < count; i++) {
            if (Reference.item(i).value == "") {
                sErrMsg = "Signatory : Reference missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }
    //   if (document.getElementsByName("txtSignatoryMidname").length != 0 )
    //{
    //	var SignatoryMidName; 
    //       SignatoryMidName = document.getElementsByName("txtSignatoryMidname");
    //	var count = document.getElementsByName("txtReference").length
    //	for(var i=0 ; i < count ;i++ )
    //	{ 			 				 				 			
    //           if (SignatoryMidName.item(i).value== "" )
    // 		{
    // 			sErrMsg =  "Signatory :  MidName missing " ;
    // 			populateErrorTable(sErrMsg);	 		
    // 			break;			
    // 		}	 					
    //	}	 
    //   }	

    if (document.getElementsByName("txtSignatoryLastname").length != 0) {
        var SignatoryLastName;
        SignatoryLastName = document.getElementsByName("txtSignatoryLastname");
        var count = document.getElementsByName("txtReference").length
        for (var i = 0; i < count; i++) {
            if (SignatoryLastName.item(i).value == "") {
                sErrMsg = "Signatory : Last Name missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }	
    
    if (document.getElementsByName("txtSignatoryName").length != 0) {
        var SignatoryName;
        SignatoryName = document.getElementsByName("txtSignatoryName");
        var count = document.getElementsByName("txtReference").length
        for (var i = 0; i < count; i++) {
            if (SignatoryName.item(i).value == "") {
                sErrMsg = "Signature :  Name missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }
    if (document.getElementsByName("txtCategoryText").length != 0) {
        var CategoryText;
        CategoryText = document.getElementsByName("txtCategoryText");
        var count = document.getElementsByName("txtReference").length
        for (var i = 0; i < count; i++) {
            if (CategoryText.item(i).value == "") {
                sErrMsg = "Signature : Category not mentioned ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }
    //Added by Kajal
    if (document.getElementsByName("txtReference").length != 0) {
        var txtIsAadharverifyText;
        txtIsAadharverifyText = document.getElementsByName("txtIsAadharverifyText");
        var count = document.getElementsByName("txtReference").length
        txtAadhar = document.getElementsByName("txtAadhar");

        for (var i = 0; i < count; i++) {
            if (txtIsAadharverifyText.item(i).value != "--Select--" && txtAadhar.item(i).value == "") {
                sErrMsg = "Signature : Is Aadhar verified selected, So aadhar No is mandatory ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }
    //end
    //POA  Details
    if (document.getElementsByName("lstPoaType").length == "0") {
        var sAcctSubType = document.all("lstAcctSubType").value;
        if (sAcctSubType == "42" || sAcctSubType == "47") {
            sErrMsg = "Signatories :  POA registration is mandatory for this type of account.";
            populateErrorTable(sErrMsg);
        }
    }
    // validate Holder Selection.	
    if (document.getElementsByName("lstHolderNo").length != 0) {
        var HolderNo;

        HolderNo = document.getElementsByName("lstHolderNo");
        var count = document.getElementsByName("lstHolderNo").length
        for (var i = 0; i < count; i++) {
            if (HolderNo.item(i).value == "0") {
                sErrMsg = "Signatories : Select Holder";
                populateErrorTable(sErrMsg);
                break;
            }
            //Signatory details
            if (HolderNo.item(i).value == "2") {
                var sSecLastName = document.all("txtSecHldrLstName").value.trim()
                var sSecMiddleName = document.all("txtSecHldrName").value.trim()
                var sSecName = document.all("txtTrdHldrLstName").value.trim()
                if ((sSecLastName.trim() + '' + sSecMiddleName.trim() + '' + sSecName.trim()) == "") {
                    sErrMsg = "Signatories :Second holder details are incomplete. You can't assign POA to Second Holder. ";
                    populateErrorTable(sErrMsg);
                    break;
                }
            }
            if (HolderNo.item(i).value == "3") {
                var sTrdLastName = document.all("txtTrdHldrLstName").value.trim()
                var sTrdMiddleName = document.all("txtTrdHldrName").value.trim()
                var sTrdName = document.all("txtTrdHldrMidName").value.trim()
                if ((sTrdLastName.trim() + '' + sTrdMiddleName.trim() + '' + sTrdName.trim()) == "") {
                    sErrMsg = "Signatories : Third holder details are incomplete.You can't assign POA to Third Holder. ";
                    populateErrorTable(sErrMsg);
                    break;
                }
            }

        }
    }

    



    // Validate POA Type Selection.
    if (document.getElementsByName("lstPoaType").length != 0) {
        var POAType;
        POAType = document.getElementsByName("lstPoaType");
        var count = document.getElementsByName("lstPoaType").length
        for (var i = 0; i < count; i++) {
            if (POAType.item(i).value == "0") {
                sErrMsg = "Signatories : Select POA Type";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }
    // Validate POA Type Selection.
    if (document.getElementsByName("txtPoaId").length != 0) {
        var POAId;
        POAId = document.getElementsByName("txtPoaId");
        var count = document.getElementsByName("txtPoaId").length
        var strCDSLDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText.trim();
        for (var i = 0; i < count; i++) {
            if (POAId.item(i).value.length < 16) {
                sErrMsg = "Signatories : POA Id should be 16 digit number.";
                populateErrorTable(sErrMsg);
                break;
            }
            else {
                var strPOAId = POAId.item(i).value.toString().trim();
                var strPOAId1 = strPOAId.substring(0, 1);
                var strPOAId2 = strPOAId.substring(1, 8);
                var CDSLDPID = strCDSLDpId.substring(1, 8);

                if (strPOAId1 != 2) {
                    sErrMsg = "Signatories : Invalid POA Id, POA Id should start with number 2.";
                    populateErrorTable(sErrMsg);
                }
                else if (strPOAId2 != CDSLDPID) {
                    sErrMsg = "Signatories : Invalid POA Id.";
                    populateErrorTable(sErrMsg);
                }
            }
        }
    }

    // validate User text1.
    if (document.getElementsByName("txtUserTxt1").length != 0) {
        var UserTxt1;
        UserTxt1 = document.getElementsByName("txtUserTxt1");
        var count = document.getElementsByName("txtUserTxt1").length
        for (var i = 0; i < count; i++) {
            if (document.getElementsByName("lstPoaType").length != 0) {
                var POAType;
                POAType = document.getElementsByName("lstPoaType");
                if (UserTxt1.item(i).value.trim().length == 0 && POAType.item(i).value == "B") {
                    sErrMsg = "Signatories : Please enter remarks for POA operation allowed(User Text1).";
                    populateErrorTable(sErrMsg);
                    break;
                }
            }

        }
    }
    // Email Details validations



    //added by kiran for ucc validation
    if (document.getElementsByName("lstConsentflag").length != 0) {
        var consentflag;
        consentflag = document.getElementsByName("lstConsentflag");
        var count = document.getElementsByName("lstConsentflag").length
        for (var i = 0; i < count; i++) {
            if (consentflag.item(i).value == "0") {
                sErrMsg = "Signatories : Select Consentflag";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }

    
    if (document.getElementsByName("txtExchangeId").length != 0) {
        var UCCexchangeID;
       
        UCCexchangeID = document.getElementsByName("txtExchangeId");
        var count = document.getElementsByName("txtExchangeId").length
        for (var i = 0; i < count; i++) {
            if (UCCexchangeID.item(i).value == "") {
                sErrMsg = "Signatories :ExchangeId missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }


    if (document.getElementsByName("txtUniqueClientCode").length != 0) {
        var UCC;
        UCC = document.getElementsByName("txtUniqueClientCode");
        var count = document.getElementsByName("txtUniqueClientCode").length
        for (var i = 0; i < count; i++) {
            if (UCC.item(i).value == "") {
                sErrMsg = "Signatories :Unique client code missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }

    if (document.getElementsByName("txtSegmentcode").length != 0) {
        var Segmentcode;
        Segmentcode = document.getElementsByName("txtSegmentcode");
        var count = document.getElementsByName("txtSegmentcode").length
        for (var i = 0; i < count; i++) {
            if (Segmentcode.item(i).value == "") {
                sErrMsg = "Signatories :Segmentcode missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }


    if (document.getElementsByName("txtCM_ID").length != 0) {
        var CMID;
        CMID = document.getElementsByName("txtCM_ID");
        var count = document.getElementsByName("txtCM_ID").length
        for (var i = 0; i < count; i++) {
            if (CMID.item(i).value == "") {
                sErrMsg = "Signatories :CMID missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }


    if (document.getElementsByName("txtTMCode").length != 0) {
        var TMCode;
        TMCode = document.getElementsByName("txtTMCode");
        var count = document.getElementsByName("txtTMCode").length
        for (var i = 0; i < count; i++) {
            if (TMCode.item(i).value == "") {
                sErrMsg = "Signatories :TMCode missing ";
                populateErrorTable(sErrMsg);
                break;
            }
        }
    }
    
    //
    
    var sEmailSupport = getKeyValueSetting('EMAIL_SUPPORT', 'CDSL');
    if (sEmailSupport == "Y") {
        var strEmailID1 = document.all('txtHldrEmail').value;
        var strEmailID2 = document.all('txtSecAddrEmail').value;
        var strEmailID3 = document.all('txtThrdAddrEmail').value;
        if (document.all("lstGroup").value.toString() != "") {
            if (document.all("lstGroup").value.toString() != "---Select Group---" || document.all("lstReportFormat").value.toString() != "0") {
                if (strEmailID1 == "" && strEmailID2 == "" && strEmailID3 == "") {
                    sErrMsg = "General: Email id is mandatory for Group Email Service";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("lstReportFormat").value.toString() == "0") {
                    sErrMsg = "Other Details: Select report format for Group Email Service";
                    populateErrorTable(sErrMsg);
                }
            }
        }
        if (document.all("lstReportFormat").value.toString() != "0") {
            if (document.all("lstGroup").value.toString() == "---Select Group---") {
                sErrMsg = "Other Details: Select Email Service Group";
                populateErrorTable(sErrMsg);
            }
        }
    }


    if (sErrMsg != "") {
        document.getElementById("errorDialog").style.visibility = "visible";
        cmd_DisplayErrDialog_onclick();
        var errDlg = parent.frames("main").Tblerror;
        if (errDlg.style.display == "none")
            errDlg.style.display = "inline";
        document.all("cmdSaveCopy").style.display = "inline";
        return (false);

    }
    else {
        // if nominee is not present
        if (document.all("lstProduct").value != 8 && document.all("lstProduct").value != 48) {
            if (document.all("optNominee").checked == false && document.all("optGuardian").checked == false) {
                /*
                if(!window.confirm("Nominee is not present. \nDo you want to continue?"))
                    {
                    return false ;
                    }
                */
                if ((document.all("lstAccntType").value == 21) && (document.all("lstAcctSubType").value == 4)) {
                }
                else {
                    warningMsg = warningMsg + "Nominee is not present.";
                }
            }
        }

        //DOCUMENT SUBMITTED 

        var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");
        var length = chkBoxes.length;
        var bAllRecived = true;
        for (var i = 0; i < length; i++) {

            if (!chkBoxes[i].checked) {
                bAllRecived = false;
                break;
            }
        }

        /*
        Uncomment this condition to make HUF's documents compulsory.
        This new condition is remocing the compusion.
    	
        if((document.all("lstAccntType").value != 21 || document.all("lstAcctSubType").value == 4) 
        && (document.all("lstAccntType").value != 21 || document.all("lstAcctSubType").value == 47))
        */
        //{

        if (!bAllRecived) {
            var retVal;
            /* code commented to display all the warnings in the same worning message
            retVal = confirm("Documents not submitted, continue saving ");		        
            if (!retVal)
            {
                return false;
            }*/

            warningMsg = warningMsg + "\n" + "Documents not submitted \nDo you want to continue?";
        }


        //}	
        /*
        Uncomment this condition to make HUF's documents compulsory.
        This new condition is remocing the compusion.
        else
        {
            //alert("inside ELSE");
            if(!bAllRecived)
            {	
            sErrMsg =  "Other Details: Documents are required";
            populateErrorTable(sErrMsg);	
            }
        }*/
        if (warningMsg != "") {
            if (!window.confirm(warningMsg)) {
                warningMsg = "";
                document.all("cmdSaveCopy").style.display = "inline";
                return (false);
            }
        }
        var strBankAcctCSV = "";
        //if(document.all("txtChrBankAccntNo").value !=  "")
        if (1 == 2) {
            var AcctType = document.all("lstChrBankAccntType").value;
            strBankAcctCSV = document.all("hdnSelectedItem").value + "," + document.all("txtChrBankAccntNo").value + "," + AcctType + "," + document.all("txtChrBankCode").value;

            var PANDetails = document.all("txtHldrPAN").value.trim() + "," + document.all("txtSecHldrPAN").value.trim() + "," + document.all("txtTrdHldrPAN").value.trim();
            var FirstHldrName = document.all("txtHldrName").value.trim() + " " + document.all("txtHldrMiddleName").value.trim() + " " + document.all("txtHldrLastName").value.trim();
            var SecondHldrName = document.all("txtSecHldrName").value.trim() + " " + document.all("txtSecHldrMidName").value.trim() + " " + document.all("txtSecHldrLstName").value.trim();
            var ThirdHldrName = document.all("txtTrdHldrName").value.trim() + " " + document.all("txtTrdHldrMidName").value.trim() + " " + document.all("txtTrdHldrLstName").value.trim();
            var HolderNames = FirstHldrName.trim().replace(/  /, " ") + "," + SecondHldrName.trim().replace(/  /, " ") + "," + ThirdHldrName.trim().replace(/  /, " ") + ",";

            strBankAcctCSV = strBankAcctCSV + "," + PANDetails + "," + HolderNames + ",";

            GET_DECRIPTION_FOR_CODE('', 'VALIDATEBANKACCTNO', strBankAcctCSV, 'hdnBankAcctNoChkMsg');
            var sMsg = document.all("hdnBankAcctNoChkMsg").value;
            if (sMsg != "") {
				/*
				if(sMsg.match("Bank") == null)
	 			{		 				
	 				populateErrorTable(sMsg);
	 				document.getElementById("errorDialog").style.visibility = "visible" ;
					document.all("cmdSaveCopy").style.display="inline";
					return(false) ;	
	 			}
	 			else
	 			{	 					
	 			*/
                var bConfirm = confirm(sMsg);
                if (!bConfirm) {
                    document.all("cmdSaveCopy").style.display = "inline";
                    return (false);
                }
                //}						
            }
        }

        if ((document.all("lstHldrPriPhoneInd").value == "M" || document.all("lstHldrSecPhoneInd").value == "M")
            && document.all("chkSMSFlag").checked == false) {
            var sSMSMsg = "Address : SMS Flag is not selected, Do you want to continue?";
            var bConfirmMsg = confirm(sSMSMsg);
            if (!bConfirmMsg) {
                document.all("cmdSaveCopy").style.display = "inline";
                return (false);
            }
        }

        //code to check email and mobile duplication for PAN
        var DuplicateEmailMobileMessages = "";
        var InputParameters = "";
        var FamiliyFlag = "";
        var FamilyRelationShipFlag = "";
        document.all("hdnDuplicateEmailMobileMsg").value = "";

        if (!document.all("chkRegisterOnly").checked) {

            if (document.all("txtHldrPAN").value != "") {
                //First Holder Email
                if (document.all("chkFstFamilyFlagEmail").checked)
                    FamiliyFlag = "Y";
                else
                    FamiliyFlag = "N";
                if (FamiliyFlag == "N") {
                    InputParameters = "EmailId" + "~" + document.all("txtHldrPAN").value + "~" + document.all("txtHldrEmail").value + "~" + FamiliyFlag + "~" + document.all("ddlFirstHolderEmailRelation").value + "~" + document.all("txtFirstHolderEmailPAN").value;

                    GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                    DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;
                }
                else {
                    FamilyRelationShipFlag = document.all("ddlFirstHolderEmailRelation").value;
                    if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "  First Holder Email Family Flag : Relationship Flag is mandatory and should not be SELF";
                    }

                    if (document.all("txtFirstHolderEmailName").value == "") {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "  First Holder Email Family Flag : Relation Name is mandatory";
                    }

                    if (document.all("txtHldrEmail").value == "") {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + " First Holder Email Family Flag is selected hence Email Id is mandatory";
                    }

                }

                //First Holder Mobile
                if (document.all("chkFstFamilyFlagMobile").checked)
                    FamiliyFlag = "Y";
                else
                    FamiliyFlag = "N";

                if (FamiliyFlag == "N") {
                    InputParameters = "Mobile" + "~" + document.all("txtHldrPAN").value + "~" + document.all("txtHldrPriPhone").value + "~" + FamiliyFlag + "~" + document.all("ddlFirstHolderMobileRelation").value + "~" + document.all("txtFirstHolderMobilePAN").value;
                    GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                    DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;
                }
                else {
                    FamilyRelationShipFlag = document.all("ddlFirstHolderMobileRelation").value;
                    if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "  First Holder Mobile Family Flag : Relationship Flag is mandatory and should not be SELF";
                    }

                    if (document.all("txtFirstHolderMobileName").value == "") {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "  First Holder Mobile Family Flag : Relation Name is mandatory";
                    }

                    if (document.all("txtHldrPriPhone").value == "") {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + " First Holder Mobile Family Flag is selected hence Mobile is mandatory";
                    }

                }
            }
            if (((DuplicateEmailMobileMessages.replace("\n", "")).replace("\n", "")) != "") {
                var bConfirmMsg = confirm(DuplicateEmailMobileMessages);
                if (!bConfirmMsg) {
                    populateErrorTable(DuplicateEmailMobileMessages);
                    document.all("cmdSaveCopy").style.display = "inline";
                    return (false);
                }
                else {
                    return (true);
                }
            }
        }

        document.all("cmdSaveCopy").style.display = "inline";
        return (true);
    }
}