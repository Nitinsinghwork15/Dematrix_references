var IsValidEntryForm = false;
var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;
var warningMsg = "";

// Function adds a bunch of event handlers to every element in a form.
// It doesn't bother checking to see if the element supports the event handler,
// it just adds them all.  Note that the event handlers 
///Handler classifies each document 
///element in  STRING , NUMERIC  & DATE FIELD
function eventHandler(type, maskChars) {
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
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
        case "NUMBER":
            if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode == 46) {// valid input char

            }
            else {// invalid character
                event.keyCode = 0;
            }
            if (maskChars.length > 0)
                mask(maskChars);
            break;
        case "EMAIL":
            if (maskChars.length > 0)
                mask(maskChars);
            break;
        case "STRING":
            // to upper 
            //alert("["+event.srcElement.id+"]");		
            if (event.keyCode >= 97 && event.keyCode <= 123) {
                event.keyCode = event.keyCode - 97 + 65;
            }
            if (maskChars.length > 0)
                mask(maskChars);
            break;
        case "PHONE":
            //SAME AS STRING INCLUDING SPACE , COMMA AND '-'
            //32,44,45 ,[]()
            if (event.keyCode >= 97 && event.keyCode <= 123) {
                event.keyCode = event.keyCode - 97 + 65;
            }
            if (maskChars.length > 0)
                mask(maskChars);
            break;

        case "SLIP":
            if ((event.keyCode >= 48 && event.keyCode <= 57)
                || (event.keyCode >= 97 && event.keyCode <= 122)
                || (event.keyCode >= 65 && event.keyCode <= 90)
            ) {
                if (event.keyCode >= 97 && event.keyCode <= 122) {
                    event.keyCode = event.keyCode - 97 + 65;
                }
            }
            else {
                event.keyCode = 0;  //Invalid Character.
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
		/*case "PAN1":
			var ele = event.srcElement;
			if(event.keyCode == 42 ||event.keyCode == 63 )
			{
				return ;
			}
			if (event.keyCode >= 97 && event.keyCode <= 123)
			{
				event.keyCode = event.keyCode - 97  + 65;				
			}	
			if ((event.keyCode >= 48 && event.keyCode <= 57 && ele.value.length > 4 && ele.value.length <= 8)
				||(event.keyCode >= 65 && event.keyCode <= 97 && ele.value.length ==9 )
				||(event.keyCode >= 65 && event.keyCode <= 97 && ele.value.length >= 0 && ele.value.length <= 4)
				)
			{
				if (event.keyCode >= 97 && event.keyCode <= 123)
				{
					event.keyCode = event.keyCode - 97  + 65;				
				}	
			}
			else
			{
				event.keyCode = 0;  //Invalid Character.
			}
			//if (maskChars.length > 0) 
			//mask(maskChars)	;
		break;*/
    }
    return;
}
function mask(maskArray) {
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "mask";

    var i;
    for (i = 0; i < maskArray.length; ++i) {
        if (maskArray.charCodeAt(i) == event.keyCode) {
            event.keyCode = 0;
        }
    }

}

function addhandlers(f) {
    var sAcctType = '';
    sAcctType = document.all("lstAccntType").value;
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "addhandlers";

    for (var i = 0; i < f.length; i++) {
        var e = f[i];

        // check for input control 
        if (e.tagName.toUpperCase() != "INPUT" && e.tagName.toUpperCase() != "TEXTAREA") {
            continue;
        }
        // Dates        
        if (e.name == "txtHolderDOB" ||
            e.name == "txtSecHldrDOB" ||
            e.name == "txtTrdHldrDOB" ||
            e.name == "txtNomineeDOB" ||
            e.name == "txtSecondNomineeDob" ||
            e.name == "txtThirdNomineeDob" ||
            e.name == "txtRBIApprovalDate" ||
            e.name == "txtAcctOpeningDate" ||
            e.name == "txtSIExecDate" ||
            e.name == "txtkartaDateofBirth" ||
            e.name == "txtNetWorthDt" || 
            e.name == "txtFirstNomineePanDOB" ||
            e.name == "txtSecondNomineePanDOB" ||
            e.name == "txtThirdNomineePanDOB" ||
            e.name == "txtthirdDOBnomineegrd" ||
            e.name == "txtsecondDOBnomineegrd" ||
            e.name == "txtfirstDOBnomineegrd" || e.name == "txtBSDAConsertDate") {
            //e.onkeypress = new Function ("eventHandler('DATE','')") ;		
            e.onkeydown = new Function("date_onkeydown();");

            continue;

        }
        // PAN Number	
        else if (e.name == "txtITPANo" ||
            e.name == "txtITPANo1" ||
            e.name == "txtSecPAN" ||
            e.name == "txtTrdPAN" ||
            e.name == "txtFirstNomineePan" ||
            e.name == "txtFirstMinorNomineeGuardianPan" ||
            e.name == "txtSecondNomineePan" ||
            e.name == "txtSecondMinorNomineeGuardianPan" ||
            e.name == "txtThirdNomineePan" ||
            e.name == "txtThirdMinorNomineeGuardianPan" ||
            e.name == "txtFirstHolderMobilePAN" ||
            e.name == "txtFirstHolderEmailPAN" ||
            e.name == "txtSecondHolderMobilePAN" ||
            e.name == "txtSecondHolderEmailPAN" ||
            e.name == "txtThirdHolderMobilePAN" ||
            e.name == "txtThirdHolderEmailPAN" ||
            e.name =="txtkartaPAN"
        ) {
            e.onkeypress = new Function("eventHandler('PAN','')");

            continue;

        }
        else if (e.name == "txt1stHldGSTIN") {
            e.onkeypress = new Function("eventHandler('GSTIN','')");
            continue;
        }
        // numbers         
        else if (e.name == "txtPDFees" ||
            e.name == "txtPDDepositAmt" ||
            e.name == "txtPDCash" ||
            e.name == "txtPDChequeAmount" ||
            e.name == "txtSrchClientID" ||
            e.name == "txtAadharIdFirstHolder" ||
            e.name == "txtAadharIdSecondHolder" ||
            e.name == "txtAadharIdThirdHolder" ||
            e.name == "txtFirstNomineeAadhar" ||
            e.name == "txtFirstMinorNomineeGuardianAadhar" ||
            e.name == "txtSecondNomineeAadhar" ||
            e.name == "txtThirdNomineeAadhar" ||
            e.name == "txtSecondMinorNomineeGuardianAadhar" ||
            e.name == "txtThirdMinorNomineeGuardianAadhar" ||
            e.name =="txtkartaAdhar" ||
            e.name == "txtNGAadharNum" ||
            e.name == "txtFirstNomineeSharePercentage" ||
            e.name == "txtSecondNomineeSharePercentage" ||
            e.name == "txtThirdNomineeSharePercentage" ||
            e.name == "TxtIncapacitationLmt"

        ) {
            e.onkeypress = new Function("eventHandler('NUMBER','')");
            continue;
        }
        else if (e.name == "txtRelId" ||
            e.name == "txtFZIP" ||
            e.name == "txtCPIN" ||
            e.name == "txtLPIN" ||
            e.name == "txtNGZIP" ||
            e.name == "txtBnkPIN" ||
            e.name == "txtCMICR" ||
            e.name == "txtBnkMICR" ||
            e.name == "txtGroupID" ||
            e.name == "txtIntroducerRefID" ||
            e.name == "txtBranchCode" ||
            e.name == "txtFstMobileNo" ||
            e.name == "txtSecMobileNo" ||
            e.name == "txtTrdMobileNo" ||
            e.name == "txtMinorNomGrdPIN" ||
            e.name == "txtMinorHldrNomPIN" ||
            e.name == "txtSecPin" ||
            e.name == "txtThrdPin" ||
            e.name == "txtSecondNomineePin" ||
            e.name == "txtSecondMinorNomineeGuardianPin" ||
            e.name == "txtThirdNomineePin" ||
            e.name == "txtThirdMinorNomineeGuardianPin" ||
            e.name == "txtFirstNomineeMobileNo" ||
            e.name == "txtSecondNomineeMobileNo" ||
            e.name == "txtThirdNomineeMobileNo" ||
            e.name == "txtFirstMinorNomineeGuardianMobile" ||
            e.name == "txtSecondMinorNomineeGuardianMobile" ||
            e.name == "txtThirdMinorNomineeGuardianMobile" ||
            e.name == "txtFirstNomineeSharePercentage" ||
            e.name == "txtSecondNomineeSharePercentage" ||
            e.name == "txtThirdNomineeSharePercentage" ||
            e.name == "txtPoaId"
        ) {
            e.onkeypress = new Function("eventHandler('NUMBER','.')");
            continue;
        }

        else if ((
            e.name == "txtSecondNomineeFaxNo" ||
            e.name == "txtThirdNomineeFaxNo")) {
            var genericMask = "[ 0-9()\-/\\]{10,16}";
            e.onkeypress = new Function("eventHandler('PHONE','" + genericMask + "');");
            continue;
        }

        else if ((e.name == "txtFPhone" ||
            e.name == "txtLFax" ||
            e.name == "txtLPhone" ||
            e.name == "txtCPhone" ||
            e.name == "txtFFax" //||
                 //e.name == "txtAadharVaultRefFirstHolder" ||
                 //e.name == "txtAadharVaultRefSecHolder" ||
                 //e.name == "txtAadharVaultRefThrdHolder"
            ) && sAcctType != "4"
            )
        {
            var genericMask = "\\\\!#$%^&*\\';:{}<>[]?+=|\"";
            e.onkeypress = new Function("eventHandler('PHONE','" + genericMask + "');");
            continue;
        }
        // To handle masking for foregin mobile numbers
        else if ((e.name == "txtFPhone" || e.name == "txtFFax") && sAcctType == "4") {
            var genericMask = "\\\\!#$%^&*\\';:{}<>[]?=|\"";
            e.onkeypress = new Function("eventHandler('PHONE','" + genericMask + "');");
            continue;
        }
        else if ((e.name == "txtEmail") || (e.name == "txtSecEmailId") || (e.name == "txtTrdEmailId") || (e.name == "txtFirstNomineeEmailId") || (e.name == "txtSecondNomineeEmailId") || (e.name == "txtThirdNomineeEmailId") || (e.name == "txtFirstMinorNomineeGuardianEmail") || (e.name == "txtFirstMinorNomineeGuardianEmail") || (e.name == "txtFirstMinorNomineeGuardianEmail")
            || (e.name == "txtFirstMinorNomineeGuardianEmail") || (e.name == "txtSecondMinorNomineeGuardianEmail") || (e.name == "txtThirdMinorNomineeGuardianEmail") || (e.name == "txtAlternateSecondHolderEmail") || (e.name == "txtAlternateThirdHolderEmail") || (e.name == "txtAlternateFirstHolderEmail")) {
            var genericMask = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";
            e.onkeypress = new Function("eventHandler('EMAIL','" + genericMask + "');");

            if (e.name == "txtEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtEmail'),document.all('txtEmail').value)");
            if (e.name == "txtSecEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtSecEmailId'),document.all('txtSecEmailId').value)");
            if (e.name == "txtTrdEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtTrdEmailId'),document.all('txtTrdEmailId').value)");
            if (e.name == "txtFirstNomineeEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtFirstNomineeEmailId'),document.all('txtFirstNomineeEmailId').value)");
            if (e.name == "txtSecondNomineeEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtSecondNomineeEmailId'),document.all('txtSecondNomineeEmailId').value)");
            if (e.name == "txtThirdNomineeEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtThirdNomineeEmailId'),document.all('txtThirdNomineeEmailId').value)");
            // Email Validation For Three Nominee
            //Added By Kajal on 07/10/2016
            if (e.name == "txtFirstMinorNomineeGuardianEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtFirstMinorNomineeGuardianEmail'),document.all('txtFirstMinorNomineeGuardianEmail').value)");
            if (e.name == "txtSecondMinorNomineeGuardianEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtSecondMinorNomineeGuardianEmail'),document.all('txtSecondMinorNomineeGuardianEmail').value)");
            if (e.name == "txtThirdMinorNomineeGuardianEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtThirdMinorNomineeGuardianEmail'),document.all('txtThirdMinorNomineeGuardianEmail').value)");
            // Second and Third holder Alternate Email id Validation
            if (e.name == "txtAlternateSecondHolderEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtAlternateSecondHolderEmail'),document.all('txtAlternateSecondHolderEmail').value)");
            if (e.name == "txtAlternateThirdHolderEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtAlternateThirdHolderEmail'),document.all('txtAlternateThirdHolderEmail').value)");
            if (e.name == "txtAlternateFirstHolderEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtAlternateFirstHolderEmail'),document.all('txtAlternateFirstHolderEmail').value)");
            continue;
        }

        else if (e.name == "txtShortName") {
            var genericMask = "!@#$%^&*_\\'{}\\\<>[]?+=|\"";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }
        else if (e.name == "txtPMLARemarks") {
            var genericMask = "!@#$%^&*_\\'{}\\\<>[]?+=|\"";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");

            continue;
        }


        else if ((e.name == "txtBnkAddress") ||
            (e.name == "txtBnkAddress2") ||
            (e.name == "txtBnkAddress3") ||
            (e.name == "txtBnkAddress4") ||
            (e.name == "txtNGAddress1") ||
            (e.name == "txtNGAddress2") ||
            (e.name == "txtNGAddress3") ||
            (e.name == "txtNGAddress4") ||
            (e.name == "txtCAddress1") ||
            (e.name == "txtCAddress2") ||
            (e.name == "txtCAddress3") ||
            (e.name == "txtCAddress4") ||
            (e.name == "txtLAddress1") ||
            (e.name == "txtLAddress2") ||
            (e.name == "txtLAddress3") ||
            (e.name == "txtLAddress4") ||
            (e.name == "txtFAddress1") ||
            (e.name == "txtFAddress2") ||
            (e.name == "txtFAddress3") ||
            (e.name == "txtFAddress4")
        ) {

            //  var genericMask  = "!#$%&*\\'{}\\\\>[]=\"";            
            var genericMask = "!#$%&;:~*\{}\\>=[]^+/";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }
        else if ((e.name == "txtCBankAcctNumber") || (e.name == "txtFirstNomineeClientId") || (e.name == "txtSecondNomineeClientId") || (e.name == "txtThirdNomineeClientId")) {
            var genericMask = "`!#$%&;:~*^\()+_-[]/{}\\<>,.=?@|";
            e.onkeypress = new Function("eventHandler('STRING','" + (genericMask + '"') + "');");
            continue;
        }

        else if ((e.name == "txtNatureOfBusiness")) {
            var genericMask = "`\\'!#$%&:~*^()+_-[]/\{}\\<>|.=?@";
            e.onkeypress = new Function("eventHandler('STRING','" + (genericMask + '"') + "');");
            continue;
        }
        else if ((e.name == "txtReference")) {
            if (document.all("hdnDPMVersion").value == "12.0") {
                var genericMask = "!*@{}.[]:-#$%^";
                e.onkeypress = new Function("eventHandler('NUMBER','" + genericMask + "');");
                continue;

            }
            else {
                var genericMask = "!*@{}[]:-#$%^";
                e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
                continue;
            }
        }
        else {
            var genericMask = "!@#$%^&*_\\'{}<>[]-?+=|/\"";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }
    }
    return true;

}
function ValidateCoparecenerName(mNameCtrl) {
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "ValidateName";

    var sName = mNameCtrl.value;
    var str = 1;
    sName = sName.replace(" ", "0");
    try {
        str = 1 * sName;
        //alert(str);
        if ((str != 0) && isPositiveInteger(str) == true) {

            alert("Invalid only Digits not allowed");
            mNameCtrl.focus();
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
function ValidateName(sName) {
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "ValidateName";

    var str = 1;
    sName = sName.replace(" ", "0");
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
function ValidateEmailId(Ctrl, sEmailId) {
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "ValidateEmailId";

    if (sEmailId.length == 0)
        return;
    //var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";    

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
        alert("Invalid Email Id");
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


// Activate our form by adding all possible event handlers!
function validateEntryForm() {
   
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "validateEntryForm";

    try {
        IsValidEntryForm = true;
        var sErrMsg = "";
        var sErrors = "";
        clearErrorTable();
        var Tblerror = document.all("Tblerror");
        if (document.all("txtHolderDOB") != null) {
            var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            var AppDob = document.all("txtHolderDOB").value;
            var retValCompare;
            if (AppDob != "dd/mm/yyyy" && AppDob != "") {
                retValCompare = getDateDiff(AppDob, BusinessDate);
                if (retValCompare > 6570 && document.all("optGuardian").checked == true) {
                    var retflag = confirm("Account Holder Is Major & you have selected Gaurdian for account; Do you Want to continue?" + "\n" + "(Continuation Will Clear The Gaurdian Details)");
                    if (retflag) {
                        document.all("optGuardian").disabled = true;
                        document.all("optNone").checked = true;
                        optNone_onclick();
                    }
                    else
                        return false;
                }
                else {
                    if (document.all("optGuardian").disabled == true)
                        document.all("optGuardian").disabled = false;
                    //return true;	
                }
            }
        }

        //1 MINIMUM REQUIRED FIELDS 
        //---------------------------------------
        // Client's name 	
        //174 police circular
        if (document.all("chkPMSClientAccFlage").checked == true && document.all("txtPMSSEBIRegNo").value.trim() == "") {
            sErrMsg = "General : PMS SEBI Registration No required";
            populateErrorTable(sErrMsg);
        }
        //if (document.all("chkPMSClientAccFlage").checked == false && document.all("txtPMSSEBIRegNo").value.toString() != "") {
        //    sErrMsg = "General : PMS SEBI Registration No required";
        //    populateErrorTable(sErrMsg);
        //}

        if (document.all("txtName").value.toString() == "") {
            sErrMsg = "General : Name required";
            populateErrorTable(sErrMsg);
        }


        if (document.all("txtFstMobileNo").value.length > 10 && document.all("txtISDCode").value == 91) {
            sErrMsg = "Address :Invalid Mobile No. Please Enter atleast 10 digit mobile no.";
            populateErrorTable(sErrMsg);

        }

        if (document.all("txtSecMobileNo").value.length > 10 && document.all("txtisdcode2holder").value == 91) {
            sErrMsg = "Holder Details :Invalid Mobile No. Please Enter atleast 10 digit mobile no.";
            populateErrorTable(sErrMsg);

        }
        if (document.all("txtTrdMobileNo").value.length > 10 && document.all("txtisdcode3holder").value == 91) {
            sErrMsg = "Holder Details :Invalid Mobile No. Please Enter atleast 10 digit mobile no.";
            populateErrorTable(sErrMsg);
        }
        
        // Short Name 	 				
        if (document.all("txtShortName").value.toString() == "") {
            sErrMsg = "General : Short name required ";
            populateErrorTable(sErrMsg);
        }
        if (document.all("lstAccntType").value.toString() == ""
            || document.all("lstAcctSubType").value.toString() == "") {
            sErrMsg = "General : Account type required";
            populateErrorTable(sErrMsg);
        }
        
        // //ManojK | 28th Nov 2025 | 10 Nominee incapacitation fields validation
        var val = document.getElementById("txtIncapacitationPerc").value.trim();
        if (val !== "") {
            var perc = parseFloat(val);

             if (perc > 100) {
                 sErrMsg = "General : Incapacitation Percentage cannot be more than 100.";
                 populateErrorTable(sErrMsg);
            }
            
            
           
        }



        if (document.all("txtBranchCode").value.toString() == "") {
            sErrMsg = "General : Branch required";
            populateErrorTable(sErrMsg);
        }
        
        if (((document.all("txtITPANo").value == "") || (document.all("txtITPANo").value.length != 10))) {
            sErrMsg = "Financial : Invalid PAN No for First Holder";
            populateErrorTable(sErrMsg);
        }
        else {
            var i = 0;
            var isValid = 1;
            var strPan = document.all("txtITPANo").value.toString().trim();
            var strPan1 = strPan.substring(0, 5);
            var strPan2 = strPan.substring(5, 9);
            var strPan3 = strPan.substring(9);

            for (i = 0; i < strPan1.length; i++) {
                if (strPan1.toUpperCase().charCodeAt(i) < 65 || strPan1.toUpperCase().charCodeAt(i) > 91) {
                    isValid = 0;
                    break;
                }
            }
            for (i = 0; i < strPan2.length; i++) {
                if (isNaN(strPan2.charAt(i))) {
                    isValid = 0;
                    break;
                }
            }
            if (strPan3.toUpperCase().charCodeAt(0) < 65 || strPan1.toUpperCase().charCodeAt(0) > 91) {
                isValid = 0;
            }

            if (isValid == 0) {
                sErrMsg = "Financial : Invalid PAN No for First Holder";
                populateErrorTable(sErrMsg);
            }
        }

        // 17-1-2017

        //added by kiran for adhar and Adhar vault ref. validations 29/3/2019
        var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'NSDL');
        if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
            if (document.all("txtAadharIdFirstHolder").value.toString() != "" && document.all("txtAadharVaultRefFirstHolder").value.toString() == "") {
                sErrMsg = "General :Adhar vault ref. Number for First Holder is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtAadharIdFirstHolder").value.toString() == "" && document.all("txtAadharVaultRefFirstHolder").value.toString() != "") {
                sErrMsg = "General :Adhar Number for First Holder is Required";
                populateErrorTable(sErrMsg);
            }


            if (document.all("txtAadharIdSecondHolder").value.toString() == "" && document.all("txtAadharVaultRefSecHolder").value.toString() != "") {
                sErrMsg = "Holder Detail :Adhar Number for Second Holder is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtAadharIdSecondHolder").value.toString() != "" && document.all("txtAadharVaultRefSecHolder").value.toString() == "") {
                sErrMsg = "Holder Detail :Adhar vault ref. Number for Second Holder is Required";
                populateErrorTable(sErrMsg);
            }


            if (document.all("txtAadharIdThirdHolder").value.toString() != "" && document.all("txtAadharVaultRefThrdHolder").value.toString() == "") {
                sErrMsg = "Holder Detail :Adhar vault ref. Number for Third Holder is Required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtAadharIdThirdHolder").value.toString() == "" && document.all("txtAadharVaultRefThrdHolder").value.toString() != "") {
                sErrMsg = "Holder Detail :Adhar Number for Third Holder is Required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtFirstNomineeAadhar").value.toString() == "" && document.all("txtFirstNomineeVaultRefNumber").value.toString() != "") {
                sErrMsg = "Nominee Detail :Adhar Number for First Nominee is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtFirstNomineeAadhar").value.toString() != "" && document.all("txtFirstNomineeVaultRefNumber").value.toString() == "") {
                sErrMsg = "Nominee Detail :Adhar vault ref. Number for First Nominee is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtSecondNomineeAadhar").value.toString() != "" && document.all("txtSecondNomineeVaultRefNumber").value.toString() == "") {
                sErrMsg = "Nominee Detail :Adhar vault ref. Number for second Nominee is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtSecondNomineeAadhar").value.toString() == "" && document.all("txtSecondNomineeVaultRefNumber").value.toString() != "") {
                sErrMsg = "Nominee Detail :Adhar Number for second Nominee is Required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtThirdNomineeAadhar").value.toString() == "" && document.all("txtThirdNomineeVaultRefNumber").value.toString() != "") {
                sErrMsg = "Nominee Detail :Adhar Number for Thired Nominee is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtThirdNomineeAadhar").value.toString() != "" && document.all("txtThirdNomineeVaultRefNumber").value.toString() == "") {
                sErrMsg = "Nominee Detail :Adhar vault ref. Number for Thired Nominee is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtFirstMinorNomineeGuardianAadhar").value.toString() != "" && document.all("txtFirstMinorNomineeGuardianVaultRefNo").value.toString() == "") {
                sErrMsg = "Nominee Detail :Adhar vault ref. Number for First Nominee Guardian is  Required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtFirstMinorNomineeGuardianAadhar").value.toString() == "" && document.all("txtFirstMinorNomineeGuardianVaultRefNo").value.toString() != "") {
                sErrMsg = "Nominee Detail :Adhar Number for First Nominee Guardian is Required";
                populateErrorTable(sErrMsg);
            }


            if (document.all("txtSecondMinorNomineeGuardianAadhar").value.toString() == "" && document.all("txtSecondMinorNomineeGuardianVaultRefNo").value.toString() != "") {
                sErrMsg = "Nominee Detail :Adhar Number for Second Nominee Guardian is Required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtSecondMinorNomineeGuardianAadhar").value.toString() != "" && document.all("txtSecondMinorNomineeGuardianVaultRefNo").value.toString() == "") {
                sErrMsg = "Nominee Detail :Adhar vault ref. Number for Second Nominee Guardian is Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtThirdMinorNomineeGuardianAadhar").value.toString() == "" && document.all("txtThirdMinorNomineeGuardianVaultRefNo").value.toString() != "") {
                sErrMsg = "Nominee Detail :Adhar Number for Thired Nominee Guardian is  Required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtThirdMinorNomineeGuardianAadhar").value.toString() != "" && document.all("txtThirdMinorNomineeGuardianVaultRefNo").value.toString() == "") {
                sErrMsg = "Nominee Detail :Adhar vault ref. Number for Thired Nominee Guardian is Required";
                populateErrorTable(sErrMsg);
            }

        }
        //End

        //added by kiran To validate karta's filed
        if (document.all("lstAccntType").value == 16) {
            if (document.all("txtNameOfKarta").value.toString() == "") {
                sErrMsg = "General:Name of Karta required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtkartaDateofBirth").value.toString() == "dd/mm/yyyy") {
                sErrMsg = "General:Date of Birth of Karta required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtNoOfMembers").value > "0" && document.all("txtNoOfMembers").value != document.all("hdnCorpRefNo").value) {
                sErrMsg = "General/POA Details: No. of Coparceners/Members in General  and No. of Coparceners/Members in POA Details  should be same ";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtkartaPAN").value.toString() == "") {
                sErrMsg = "General:PAN of Karta required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("optMaleKarta").checked == false && document.all("optFemaleKarta").checked == false && document.all("optnotAppalicableKrata").checked == false )  //byp

             {

                sErrMsg = "General: Gender of Karta required";
                populateErrorTable(sErrMsg);
            }
            var adhar_Karta = document.all("txtkartaAdhar").value.toString().trim();
            if (adhar_Karta != "" && adhar_Karta.length != 12) {
                 sErrMsg = "General : Adhar of Karta card No should be 12 digit."
                populateErrorTable(sErrMsg);
            }

        }
        //End
        var skillsSelect = document.getElementById("lstAcctSubType");
        var PINFlag = true;
        if (skillsSelect.options.length > 0) {
            var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
            if (selectedText.indexOf('NRI') >= 0 || selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0) {
                PINFlag = false;
            }
        }


        //3 FORM IS NOT REGISTER ONLY 
        //------------------------------------------------	
        // form applicant is not for registration validate all the details 	
        if (!document.all("chkRegisterOnly").checked) {
            var IsSeniorCitizenChecked = false;
            var chkBoxListSimple = document.getElementById("ChkSpecialAcct");
            var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
            var chkLabelSimple = chkBoxListSimple.getElementsByTagName("label");
            for (var i = 0; i < chkInputSimple.length; i++)
                if (chkInputSimple[i].checked && chkLabelSimple[i].innerText == "Senior Citizen")
                    IsSeniorCitizenChecked = true;

            if (!document.all("lstAccntType").value == 16 && document.all("txtHolderDOB").value == "dd/mm/yyyy") {
                populateErrorTable("General : Applicant's DOB is mandatory");

                if (IsSeniorCitizenChecked) {
                    sDateErrors = "General : Applicant's DOB is not entered, but selected as Senior Citizen.";
                    populateErrorTable(sDateErrors);
                }
            }
            else {
                var no_of_days = document.getElementById("hdnSeniorCitizenAge").value;

                //Here we need to split the inputed dates to convert them into standard format
                var x = document.all("txtHolderDOB").value.split("/");

                //date format(year,month,date) 
                var userDate = new Date(x[2], (x[1] - 1), x[0]);
                var getDate = new Date();
                var dateDiff = Math.ceil((getDate.getTime() - userDate.getTime()) / (86400000));
		        /*Validation msg should not display for senior citizen if DOB is 1950
                        if(dateDiff > no_of_days && !IsSeniorCitizenChecked)
                        {
                            sDateErrors = "General : Applicant is " + dateDiff + " days old, but not selected as a Senior Citizen [" + no_of_days + " days]";
                            populateErrorTable(sDateErrors);
                        }
                         */
                if (dateDiff <= no_of_days && IsSeniorCitizenChecked) {
                    sDateErrors = "General : Applicant is " + dateDiff + " days old, but selected as a Senior Citizen [" + no_of_days + " days]";
                    populateErrorTable(sDateErrors);
                }
            }
            var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS', 'NSDL');
            if ((document.all("txtNatureOfBusiness").value.trim().toString() == "") && (sMANDATORY_FIU_FIELDS == 'Y')) {
                if (document.all("lblClient").innerText == "") {
                    sErrMsg = "General : Nature Of Business required";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("lstAccntType").value == 16) {
                if (document.all("optMale").checked == false && document.all("optFemale").checked == false && document.all("optNotApplicable").checked == false) {
                   // sErrMsg = "General : Please select Gender"; //COMMENTED BYP
                   // populateErrorTable(sErrMsg);   //COMMENTED BYP
                }
            } else {
                if (document.all("optMale").checked == false && document.all("optFemale").checked == false && document.all("optNotApplicable").checked == false ) {
                    //sErrMsg = "General : Please select Gender"; //COMMENTED BYP
                   // populateErrorTable(sErrMsg); //COMMENTED BYP
                }
            }

            if (document.all("txtNetWorthDt").value.trim() != "dd/mm/yyyy") {
                if (document.all("txtNetWorth").value.trim() == "" || document.all("txtNetWorth").value.trim() == "") {
                    sErrMsg = "General : Net Worth required";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("txtNetWorth").value.trim() != "") {
                if (document.all("txtNetWorthDt").value.trim() == "dd/mm/yyyy") {
                    sErrMsg = "General : Net Worth Date required";
                    populateErrorTable(sErrMsg);
                }
            }

            /*SiddheshG|05032025|added condition for HUF account*/
            //Added By Sanjay For DPM NSDL 7.5
            if ((document.all("txtShortName").value.trim().toString() != "") && (document.all("txtSecHolderName").value.trim().toString() != "" && document.all("lstAccntType").value != 16 ))
            {
                if (document.all("lstModeOfOpr").value == "0")
                {
                    sErrMsg = "Holder Details : Please select Mode of Operation";
                    populateErrorTable(sErrMsg);
                }

                if (document.all("lstCommunications").value == "0") {
                    sErrMsg = "Holder Details : Please select Communications to be sent to";
                    populateErrorTable(sErrMsg);
                }
            }
             /*tmp2025*/

            if (document.all("lstModeOfOpr").value != "0") {              

                if ((document.all("txtShortName").value.trim().toString() != "") && (document.all("txtSecHolderName").value.trim().toString() == "")) {
                    sErrMsg = "Holder Details : For Single Holder Mode of Operation Not Allowed";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("lstCommunications").value != "0") {

                if ((document.all("txtShortName").value.trim().toString() != "") && (document.all("txtSecHolderName").value.trim().toString() == "")) {
                    sErrMsg = "Holder Details : For Single Holder Communications to be sent to Not Allowed";
                    populateErrorTable(sErrMsg);
                }
            }
            //End;
            if (document.all("chkBSDA").value == "Y" && document.all("txtFstMobileNo").value == "") {
                var sErrMsg = "General : Mobile number is mandatory for BSDA clients."
                populateErrorTable(sErrMsg);
            }


            if (document.all("chkBSDA").value == "Y" && !document.all("chkFstSMSFlag").checked) {
                var sErrMsg = "General : SMS flag is mandatory for BSDA clients."
                populateErrorTable(sErrMsg);
            }

            if (document.all("chkRGESS").checked && document.all("txtFstMobileNo").value == "") {
                var sErrMsg = "General : Mobile number is mandatory for RGESS clients."
                populateErrorTable(sErrMsg);
            }

            if (document.all("chkRGESS").checked && !document.all("chkFstSMSFlag").checked) {
                var sErrMsg = "General : SMS flag is mandatory for RGESS clients."
                populateErrorTable(sErrMsg);
            }


            if (!document.all("chkFirstEmailRTA").checked && document.all("txtEmail").value.trim() == "") {
                var sErrMsg = "General : First Holder Email is mandatory if No Email Download To RTA is not selected."
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtSecHolderName").value.trim() != "" && !document.all("chkSecondEmailRTA").checked && document.all("txtSecEmailId").value.trim() == "") {
                var sErrMsg = "Second Holder : Second Holder Email is mandatory if No Email Download To RTA is not selected."
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtTrdHolderName").value.trim() != "" && !document.all("chkThirdEmailRTA").checked && document.all("txtTrdEmailId").value.trim() == "") {
                var sErrMsg = "Third Holder : Third Holder Email is mandatory if No Email Download To RTA is not selected."
                populateErrorTable(sErrMsg);
            }
            var adhar_card
            adhar_card = document.all("txtAadharIdFirstHolder").value.trim();
            if (adhar_card != "" && adhar_card.length != 12) {
                var sErrMsg = "General : Adhar card No should be 12 digit."
                populateErrorTable(sErrMsg);
            }
            adhar_card = document.all("txtAadharIdSecondHolder").value.trim();
            if (adhar_card != "" && adhar_card.length != 12) {
                var sErrMsg = "Second Holder : Adhar card No should be 12 digit."
                populateErrorTable(sErrMsg);
            }
            adhar_card = document.all("txtAadharIdThirdHolder").value.trim();
            if (adhar_card != "" && adhar_card.length != 12) {
                var sErrMsg = "Third Holder : Adhar card No should be 12 digit."
                populateErrorTable(sErrMsg);
            }

            //Added by kajal
            if (document.all("lstAccntType").value == 16 && document.all("lstAcctSubType").value == 1) {
                if (document.all("txtNoOfMembers").value.toString() == "") {
                    sErrMsg = "General :  Number of Coparceners / Members Required";
                    populateErrorTable(sErrMsg);
                    /*SiddheshG|05032026|HUF Account Circular start */
                    if (document.all("txtSecHolderName").value.toString() == "") {
                    sErrMsg = "Second Holder : Name is Required for HUF Account.";
                    populateErrorTable(sErrMsg);
                    }
                    /*
                    if (document.all("txtSecMobileNo").value.toString() == "") {
                        sErrMsg = "Second Holder : Mobile No. is Required for HUF Account.";
                        populateErrorTable(sErrMsg);
                    }*/

                    if (document.all("txtSecEmailId").value.toString() == "") {
                        sErrMsg = "Second Holder : Email ID is Required for HUF Account.";
                        populateErrorTable(sErrMsg);
                    }

                    /*Third Holder HUF validation*/

                    if (document.all("txtTrdHolderName").value.toString() == "") {
                        sErrMsg = "Third Holder : Name is Required for HUF Account.";
                        populateErrorTable(sErrMsg);
                    }

                    if (document.all("txtTrdMobileNo").value.toString() == "") {
                        sErrMsg = "Third Holder : Mobile No. is Required for HUF Account.";
                        populateErrorTable(sErrMsg);
                    }

                    if (document.all("txtTrdEmailId").value.toString() == "") {
                        sErrMsg = "Third Holder : Email ID is Required for HUF Account.";
                        populateErrorTable(sErrMsg);
                    }
                    /*SiddheshG|05032026|HUF Account End */

                }
            }


            if ((document.all("lstAccntType").value == 16 && document.all("lstAcctSubType").value == 1) || document.all("lstAccntType").value == 1 || document.all("lstAccntType").value == 4 || document.all("lstAccntType").value == 7 || document.all("lstAccntType").value == 13) {
                if (document.all("txtUPID").value.toString() != "" && document.all("txtFstMobileNo").value.toString() == "") {
                    sErrMsg = "Address :  First Holder Mobile no. is mandatory As UPI ID is entered.";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtUPID").value.toString() != "" && document.all("chkFstSMSFlag").checked == false) {
                    sErrMsg = "Address :  First Holder SMS Flag is mandatory As UPI ID is entered.";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("hdnDPID").value == 'IN300214') {
                if ((document.all("txtAadharIdFirstHolder").value.trim() != "") && (document.all("txtNameAsAadharFirstHolder").value.trim() == "")) {
                    var sErrMsg = "General : Name as per Aadhar required."
                    populateErrorTable(sErrMsg);
                }

                if ((document.all("txtAadharIdSecondHolder").value.trim() != "") && (document.all("txtNameAsAadharSecHolder").value.trim() == "")) {
                    var sErrMsg = "Second Holder : Name as per Aadhar required."
                    populateErrorTable(sErrMsg);
                }

                if ((document.all("txtAadharIdThirdHolder").value.trim() != "") && (document.all("txtNameAsAadharThrdHolder").value.trim() == "")) {
                    var sErrMsg = "Third Holder : Name as per Aadhar required."
                    populateErrorTable(sErrMsg);
                }
            }
            //SiddheshG|05032025|HUF Account Circular - added the condition for HUF account for existing Validation of DOB 
            var tbdt = "";
            tbdt = getKeyValueSetting('ValidateSecThirdHolderDOB', 'NSDL');
            if (tbdt.toUpperCase() == "TRUE") {
                if (document.getElementById("txtSecPAN").value != "" && document.all("lstAccntType").value != 16) {
                    if (document.getElementById("txtSecHldrDOB").value == "dd/mm/yyyy") {
                        var sErrMsg = "Second Holder : Date of birth required."
                        populateErrorTable(sErrMsg);
                    }
                }
                if (document.getElementById("txtTrdPAN").value != "" && document.all("lstAccntType").value != 16) {
                    if (document.getElementById("txtTrdHldrDOB").value == "dd/mm/yyyy") {
                        var sErrMsg = "Third Holder : Date of birth required."
                        populateErrorTable(sErrMsg);
                    }
                }
            }



            var sMANDATORY_NEGATIVE_NOMINATION = getKeyValueSetting('MANDATORY_NEGATIVE_NOMINATION', 'NSDL');
            var sMANDATORY_NEGATIVE_NOMINATION_MODIFICATION = getKeyValueSetting('MANDATORY_NEGATIVE_NOMINATION_MODIFICATION', 'NSDL');
            var SelectedAcctType = "";
            var SelectedAcctSubType = "";
            var AcctType = document.getElementById("lstAccntType");
            var AcctSubType = document.getElementById("lstAcctSubType");
            if (AcctSubType.options.length > 0) {
                SelectedAcctSubType = AcctSubType.options[AcctSubType.selectedIndex].text;
            }
            if (AcctType.options.length > 0) {
                SelectedAcctType = AcctType.options[AcctType.selectedIndex].text;
            }

            if (document.all("lblClient").innerText == "") {
                if (document.all("lstAcctSubType").value != 3 && document.all("lstAcctSubType").value != 6 && (SelectedAcctType.search(/HUF/) == -1 || SelectedAcctSubType.search(/HUF/) == -1)) {
                    if (document.all("optNone").checked == true) {
                        if (sMANDATORY_NEGATIVE_NOMINATION == 'Y') {
                            if ((document.all("txtNegativeNRemark").value.trim().toString() == "") || (document.all("chkNegativeNomination").checked == false) && (sMANDATORY_NEGATIVE_NOMINATION == 'Y')) {
                                 if (document.getElementById("chkNegativeNomination").checked == false && (document.getElementById("txtSecHolderName").value.trim().toString() == '' && document.getElementById("txtTrdHolderName").value.trim().toString() == '')) {
                                    sErrMsg = "Holder/Nominee Details : Negative nomination details required.";
                                    populateErrorTable(sErrMsg);
                                }
                            }
                        }
                    }
                }
            }
            else {
                if (document.all("lstAcctSubType").value != 3 && document.all("lstAcctSubType").value != 6) {
                    if (document.all("optNone").checked == true) {
                        if (sMANDATORY_NEGATIVE_NOMINATION_MODIFICATION == 'Y') {
                            if ((document.all("txtNegativeNRemark").value.trim().toString() == "") || (document.all("chkNegativeNomination").checked == false) && (sMANDATORY_NEGATIVE_NOMINATION_MODIFICATION == 'Y')) {
                                sErrMsg = "Holder/Nominee Details : Negative nomination details required1.";
                                populateErrorTable(sErrMsg);
                            }
                        }
                    }
                }
            }
            if (document.all("lstFinancialStatus").value.toString() == "" || document.all("lstFinancialStatus").value.toString() == "--Select--" || document.all("lstFinancialStatus").value == 1) {
                sErrMsg = "General : Financial Status required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("hdnInwardMandetory").value.toString() == "Y") {
                if (document.all("txtARN").value == "") {
                    sErrMsg = "General : Document Inward Id required.";
                    populateErrorTable(sErrMsg);
                }
            }

            //General : Account type , Account sub-type 

            //document.getElementById("lstAccntType").value = accntType ;
            //document.all("lstAcctSubType").value= accntSubType ;	


            ///////////




		    /*if (document.all("txtHolderDOB").value.toString() == "dd/mm/yyyy" )
            {
                sErrMsg =  "General : Applicant's DOB required";
                populateErrorTable(sErrMsg);		 
            }*/
            //2 CHECK FIELD FORMATS & RULES
            //--------------------------------------	
            //Payment details 	 			 		
            fees = 0;
            deposit = 0;
            chequeAmount = 0;
            cashAmount = 0;
            fees = document.all("txtPDFees").value;
            deposit = document.all("txtPDDepositAmt").value;
            chequeAmount = document.all("txtPDChequeAmount").value;
            if (document.all("txtPDCash").value == "")
                cashAmount = 0;
            else
                cashAmount = document.all("txtPDCash").value.trim();
            if ((fees * 1 + deposit * 1) != (chequeAmount * 1 + cashAmount * 1)) {
                sErrMsg = "Payment Details :  Payment mismatch ";
                populateErrorTable(sErrMsg);
            }
            //
            if (document.all("lstPDPM").value.toUpperCase().trim() == "B" && chequeAmount.trim() != "") {
                if (chequeAmount <= 0 || cashAmount <= 0) {
                    sErrMsg = "Payment Details :  Incorrect payment details ";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("lstPDPM").value.toUpperCase().trim() == "B" && cashAmount != "") {
                if (chequeAmount <= 0 || cashAmount <= 0) {
                    sErrMsg = "Payment Details :  Incorrect payment details ";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("txtSecHolderName").value == "" &&
                (
                    document.all("txtAadharIdSecondHolder").value != "" ||
                    document.all("txtSecFHName").value != "" ||
                    document.all("txtSecEmailId").value != "" ||
                    document.all("txtSecMapinId").value != "" ||
                    document.all("txtSecMobileNo").value != "" ||
                    document.all("txtSecAddrBuild").value != "" ||
                    document.all("txtSecStreet").value != "" ||
                    document.all("txtSecLocality").value != "" ||
                    document.all("txtSecCity").value != "" ||
                    document.all("txtSecPin").value != "" ||
                    document.all("txtSecPhone").value != ""
                )
            ) {
                sErrMsg = "Holders  : Invalid second holder details, please enter valid second holder name and details ";
                populateErrorTable(sErrMsg);
            }
            //if 2nd and 3rd Holder Name present then Nominee can not be selected
            ///if (document.all("txtSecHolderName").value.trim() != "" &&	document.all("txtTrdHolderName").value.trim() != "" && document.all("OptNominee").checked)	
            ///{
            ///		sErrMsg =  "Holders  :  Nomiee can not be selected as 2nd and 3rd Holder Name present";
            ///	 	populateErrorTable(sErrMsg);		 
            ///}
            //2. If type is NRI or Foreign National check for credentials 
            if (document.all("lstAccntType").value == BENE_TYPE_NRI || document.all("lstAccntType").value == BENE_TYPE_FN) {
                // RBI reference number  
                if (document.all("txtRBIRefNo").value.toString() == "") {
                    sErrMsg = "Financial : RBI/IRDA reference number required ";
                    populateErrorTable(sErrMsg);
                }
                //RBI approval 
                if (document.all("txtRBIApprovalDate").value.toString() == "dd/mm/yyyy") {
                    sErrMsg = "Financial :  RBI/IRDA Approval date Required ";
                    populateErrorTable(sErrMsg);
                }
                else {
                    var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    var ExecutionDate = document.all("txtRBIApprovalDate").value;
                    if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                        var retValCompare = compareDates(ExecutionDate, BusinessDate);
                        if (!retValCompare) {
                            sErrors = sErrors + "<LI>" + "Error,RBI/IRDA Approval Date must be less or equal to Business Date.";
                        }
                    }
                }

		        /*
                   //Foreign address 
                   if (document.all("txtFAddress1").value.toString() == "" ||
                       document.all("txtFAddress4").value.toString() == "" )
                   {				
                       sErrMsg =  "Address : NRI Address required ";
                       populateErrorTable(sErrMsg);		 
                   }*/

            }
            if (document.all("lstAccntType").value == 16 && document.all("lstAcctSubType").value == 1) {
                if (document.all("txtRBIApprovalDate").value.toString() == "dd/mm/yyyy" && document.all("chkAncestralflg").checked == false) {
                    sErrMsg = "Financial :  Date of Formation Required otherwise check Ancestral flag";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtRBIApprovalDate").value.toString() != "dd/mm/yyyy" && document.all("chkAncestralflg").checked == true) {
                    sErrMsg = "Financial : Enter only one of Date of Formation and Ancestral flag";
                    populateErrorTable(sErrMsg);
                }
            }

     

            // RBI approval date  format 	
            var sdate = document.all("txtRBIApprovalDate").value.toString();
            if (sdate != "dd/mm/yyyy") {
                if (isDate(sdate) == 0) {
                    sErrMsg = "Financial :  RBI/IRDA Approval date format";
                    populateErrorTable(sErrMsg);
                }
            }



            /// code if client is minor
            if (document.all("txtHolderDOB").value.toString() != "dd/mm/yyyy") {
              
                var AppDob = document.all("txtHolderDOB").value;
                if ((isDate(AppDob, "dd-MM-yyyy")) || (isDate(AppDob, "dd/MM/yyyy"))) {
                    var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    var retValCompare = getDateDiff(AppDob, BusinessDate);
                    if (retValCompare < 6470 && document.all("optGuardian").checked == false) {
                        if (document.all("lstAccntType").value == 16 /*&& document.all("lstAcctSubType").value == 3*/) {
                            //sErrMsg =  "Holder/Nominee : For HUF Account Subtype, Applicant cannot be Minor.";
                            //populateErrorTable(sErrMsg);
                        }
                        else {
                            sErrMsg = "Holder/Nominee : Enter Guardian Details ";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    if (retValCompare < 6470)   // code to handle if account holder is minor.
                    {
                        //sErrMsg =  "Holder/Nominee : Since First Holder is minor, Second & Third Holder Details are not allowed.";
                        //populateErrorTable(sErrMsg);
                        if (document.all("txtSecHolderName").value != "" ||
                            document.all("txtSecFHName").value != "" ||
                            document.all("txtSecPAN").value != "" ||
                            document.all("txtSecMapinId").value != "" ||
                            document.all("txtSecMobileNo").value != "" ||
                            document.all("txtSecEmailId").value != "" ||
                            document.all("txtAlternateSecondHolderEmail").value != "" ||
                            document.all("txtAlternateThirdHolderEmail").value != "" ||
                            document.all("txtTrdHolderName").value != "" ||
                            document.all("txtTrdFHName").value != "" ||
                            document.all("txtTrdPAN").value != "" ||
                            document.all("txtTrdMapinId").value != "" ||
                            document.all("txtTrdMobileNo").value != "" ||
                            document.all("txtTrdEmailId").value != "") {

                            if (confirm("Since First holder is minor,\n Second and Third Holder Details are not allowed.\n Do you want to Clear these Details")) {
                                document.all("txtSecHolderName").value = "";
                                document.all("txtSecFHName").value = "";
                                document.all("txtSecPAN").value = "";
                                document.all("txtSecMapinId").value = "";
                                document.all("txtSecMobileNo").value = "";
                                document.all("txtSecEmailId").value = "";
                                document.all("txtAlternateSecondHolderEmail").value = "";
                                document.all("txtSecAddrBuild").value = "";
                                document.all("txtSecStreet").value = "";
                                document.all("txtSecLocality").value = "";
                                document.all("txtSecCity").value = "";
                                document.all("txtSecPin").value = "";
                                document.all("txtSecPhone").value = "";
                                document.all("txtSecHldrDOB").value = "dd/mm/yyyy";
                                document.all("txtAadharIdSecondHolder").value = "";
                                document.all("ddlSecCity").value = "";
                                document.all("ddlSecCountry").value = "";

                                document.all("txtAadharIdThirdHolder").value = "";
                                document.all("txtTrdHolderName").value = "";
                                document.all("txtTrdFHName").value = "";
                                document.all("txtTrdPAN").value = "";
                                document.all("txtTrdMapinId").value = "";
                                document.all("txtTrdMobileNo").value = "";
                                document.all("txtTrdEmailId").value = "";
                                document.all("txtAlternateThirdHolderEmail").value = "";
                                document.all("txtThrdAddrBuild").value = "";
                                document.all("txtThrdStreet").value = "";
                                document.all("txtThrdlocality").value = "";
                                document.all("txtThrdCity").value = "";
                                document.all("txtThrdPin").value = "";
                                document.all("txtThrdPhone").value = "";
                                document.all("txtTrdHldrDOB").value = "dd/mm/yyyy";
                                document.all("ddlThrdCity").value = "";
                                document.all("ddlThrdCountry").value = "";

                                document.all("chkSecondHolderPanNo").checked = false;
                                document.all("chkThirdHolderPanNo").checked = false;
                                document.all("chkSecSMSFlag").checked = false;
                                document.all("chkTrdSMSFlag").checked = false;

                            }

                            else {
                                sErrMsg = "Holder/Nominee : Since First Holder is minor, Second & Third Holder Details are not allowed.";
                                populateErrorTable(sErrMsg);
                                //document.all("txtHolderDOB").value = "dd/mm/yyyy" ;
                            }
                        }
                    }


                }
            }
            if ((document.all("txtSecHolderName").value != "") && ((document.all("txtSecPAN").value == "")) && document.all("hdnBenfStatusCode").value != "3") {
                sErrMsg = "Holders/Nominee  :  Missing PAN No for Second Holder";
                populateErrorTable(sErrMsg);
            }

            if (((document.all("txtSecHolderName").value != "") && ((document.all("txtSecPAN").value != "") && (document.all("txtSecPAN").value.length != 10)))) {
                sErrMsg = "Holders/Nominee  :  Invalid PAN No for Second Holder";
                populateErrorTable(sErrMsg);
            }
            else if (document.all("txtSecHolderName").value.trim() != "") {
                var i = 0;
                var isValid = 1;
                var strPan = document.all("txtSecPAN").value.toString().trim();
                var strPan1 = strPan.substring(0, 5);
                var strPan2 = strPan.substring(5, 9);
                var strPan3 = strPan.substring(9);

                for (i = 0; i < strPan1.length; i++) {
                    if (strPan1.toUpperCase().charCodeAt(i) < 65 || strPan1.toUpperCase().charCodeAt(i) > 91) {
                        isValid = 0;
                        break;
                    }
                }
                for (i = 0; i < strPan2.length; i++) {
                    if (isNaN(strPan2.charAt(i))) {
                        isValid = 0;
                        break;
                    }
                }
                if (strPan3.toUpperCase().charCodeAt(0) < 65 || strPan1.toUpperCase().charCodeAt(0) > 91) {
                    isValid = 0;
                }

                if (isValid == 0) {
                    sErrMsg = "Financial :  Invalid PAN No for Second Holder";
                    populateErrorTable(sErrMsg);
                }
            }

            if ((document.all("txtTrdPAN").value == "") &&
                (
                    document.all("txtTrdHolderName").value != "" ||
                    document.all("txtTrdMapinId").value != "" ||
                    document.all("txtTrdMobileNo").value != "" ||
                    document.all("txtTrdEmailId").value != "" ||
                    document.all("txtAadharIdThirdHolder").value != "" ||
                    document.all("txtTrdHldrDOB").value.toString() != "dd/mm/yyyy" ||
                    document.all("txtTrdFHName").value != "" ||
                    document.all("txtThrdAddrBuild").value != "" ||
                    document.all("txtThrdStreet").value != "" ||
                    document.all("txtThrdLocality").value != "" ||
                    document.all("txtThrdPin").value != "" ||
                    document.all("txtThrdPhone").value != "" ||
                    document.all("ddlThrdCity").value != "" ||
                    document.all("ddlThrdCountry").value != ""
                )
            ) {
                sErrMsg = "Holders/Nominee  :  Invalid Third Holder details, please enter valid Third Holder PAN No and details";
                populateErrorTable(sErrMsg);
            }


            if ((document.all("txtTrdHolderName").value.trim() != "") && ((document.all("txtTrdPAN").value != "") && (document.all("txtTrdPAN").value.length != 10))) {
                sErrMsg = "Holders/Nominee  :  Invalid PAN No for Third Holder";
                populateErrorTable(sErrMsg);
            }
            if (document.all("lstAccntType").value == 1 && document.all("lstAcctSubType").value == 3) {

                if (document.all("txtName").value.trim() != "" && document.all("txtITPANo").value != "") {
                    var strPANFirst = document.all("txtITPANo").value.substring(3, 4);
                    if (strPANFirst != "H") {
                        sErrMsg = "Financial Dtls :  Invalid PAN No for 1st Hldr, for HUF Account Subtype fourth character of PAN should be 'H'";
                        populateErrorTable(sErrMsg);
                    }

                }
                if (document.all("txtSecHolderName").value.trim() != "" && document.all("txtSecPAN").value != "") {
                    var strPANSec = document.all("txtSecPAN").value.substring(3, 4);
                    if (strPANSec != "H") {
                        sErrMsg = "Holders/Nominee :  Invalid PAN No for 2nd Hldr, for HUF Account Subtype fourth character of PAN should be 'H'";
                        populateErrorTable(sErrMsg);
                    }

                }
                if (document.all("txtTrdHolderName").value.trim() != "" && document.all("txtTrdPAN").value != "") {
                    var strPANTrd = document.all("txtTrdPAN").value.substring(3, 4);
                    if (strPANTrd != "H") {
                        sErrMsg = "Holders/Nominee :  Invalid PAN No for 3rd Hldr, for HUF Account Subtype fourth character should be 'H'";
                        populateErrorTable(sErrMsg);
                    }

                }
            }

            else if (document.all("txtTrdHolderName").value.trim() != "") {
                var i = 0;
                var isValid = 1;
                var strPan = document.all("txtTrdPAN").value.toString().trim();
                var strPan1 = strPan.substring(0, 5);
                var strPan2 = strPan.substring(5, 9);
                var strPan3 = strPan.substring(9);

                for (i = 0; i < strPan1.length; i++) {
                    if (strPan1.toUpperCase().charCodeAt(i) < 65 || strPan1.toUpperCase().charCodeAt(i) > 91) {
                        isValid = 0;
                        break;
                    }
                }
                for (i = 0; i < strPan2.length; i++) {
                    if (isNaN(strPan2.charAt(i))) {
                        isValid = 0;
                        break;
                    }
                }
                if (strPan3.toUpperCase().charCodeAt(0) < 65 || strPan1.toUpperCase().charCodeAt(0) > 91) {
                    isValid = 0;
                }

                if (isValid == 0) {
                    sErrMsg = "Financial :  Invalid PAN No for Third Holder";
                    populateErrorTable(sErrMsg);
                }
            }


            // sebi registration no is compulsory for fii account 
            //mayur
            if ((document.all("lstAccntType").value == 13)) {

                if (document.all("txtSebiRegNo").value.trim() == "") {
                    sErrMsg = "Financial :  SEBI Registration No. is required.";
                    populateErrorTable(sErrMsg);
                }


            }



            if (document.all("txtITPANo").value != "") {
                if (document.all("chkFirstHolderPanNo").checked == false && document.all("chkFirstHolderPanNo").disabled != true) {
                    sErrMsg = "Holders/Nominee :  Please select PAN flag of first holder";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("txtSecPAN").value != "") {
                if (document.all("chkSecondHolderPanNo").checked == false && document.all("chkSecondHolderPanNo").disabled != true) {
                    sErrMsg = "Holders/Nominee :  Please select PAN flag of second holder";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("txtTrdPAN").value != "") {
                if (document.all("chkThirdHolderPanNo").checked == false && document.all("chkThirdHolderPanNo").disabled != true) {
                    sErrMsg = "Holders/Nominee :  Please select PAN flag of Third holder";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("txtName").value.trim() != "") {
                var strName = document.all("txtName").value.trim();
                var bValid = HolderNameCheck(strName);
                if (!bValid) {
                    sErrMsg = "General :  Holder name contains the substring 'HUF'";
                    populateErrorTable(sErrMsg);
                }
                else {
                }
            }
            if (document.all("txtSecHolderName").value.trim() != "") {
                var strName = document.all("txtSecHolderName").value.trim();
                var bValid = HolderNameCheck(strName);
                if (!bValid) {
                    sErrMsg = "General :  Invalid Name for Second Holder, Should not have substring 'HUF'";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("txtTrdHolderName").value.trim() != "") {
                var strName = document.all("txtTrdHolderName").value.trim();
                var bValid = HolderNameCheck(strName);
                if (!bValid) {
                    sErrMsg = "General :  Invalid Name for Third Holder, Should not have substring 'HUF'";
                    populateErrorTable(sErrMsg);
                }
            }
            //Nominee 
            if (document.all("optNominee").checked) {

                // Added by Chandani 14-11-2016
                if (document.all("txtNGName").value.toString() == "") {
                    if (document.all("txtSecondNomineeName").value.toString() != "" || document.all("txtThirdNomineeName").value.toString() != "")
                        sErrMsg = "Nominee :Second or Third Nominee Details are there, Fill First Nominee Details";
                    populateErrorTable(sErrMsg);
                }

                if (document.all("txtNGName").value.toString() == "" || document.all("txtNGAddress1").value.toString() == "" || document.all("txtNGAddress4").value.toString() == "" || document.all("txtNGZIP").value.toString() == "" || document.all("lstRelation").value.toString() == "-1") {

                    sErrMsg = "FIRST NOMINEE Details Required ";
                    populateErrorTable(sErrMsg);

                }

                //Minor nominee	 	
                if (document.all("chkMinor").checked) {
                    var sDate;
                    sDate = document.all("txtNomineeDOB").value.toString();
                    if (sDate == "dd/mm/yyyy") {
                        sErrMsg = "FIRST NOMINEE : DOB Required ";
                        populateErrorTable(sErrMsg);
                    } else if (isDate(sDate) == 0) {
                        sErrMsg = "Nominee :  Date Of Birth format";
                        populateErrorTable(sErrMsg);
                    }

                    if (document.all("txtMinorNomGrdName").value == "") {
                        sErrMsg = "FIRST MINOR NOMINEE : Name required ";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtMinorNomGrdAdd1").value == "") {
                        sErrMsg = "FIRST MINOR NOMINEE : Address/Bldg field Required";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtMinorNomGrdAdd4").value == "") {
                        sErrMsg = "FIRST MINOR NOMINEE : City field Required";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtMinorNomGrdPIN").value == "") {
                        sErrMsg = "FIRST MINOR NOMINEE : Pin field Required";
                        populateErrorTable(sErrMsg);
                    }
                    // PAN 
                    if ((document.all("txtMinorNomGrdName").value.trim() != "") && ((document.all("txtFirstMinorNomineeGuardianPan").value != "") && (document.all("txtFirstMinorNomineeGuardianPan").value.length != 10))) {
                        sErrMsg = "FIRST MINOR NOMINEE : Invalid PAN no ";
                        populateErrorTable(sErrMsg);
                    }

                    //check for minor nominee and his dob 
                    var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    var NomineeDOB = document.all("txtNomineeDOB").value.toString();
                    if (document.all("txtNomineeDOB").value.toString() != "dd/mm/yyyy") {
                        var retValCompare = getDateDiff(NomineeDOB, BusinessDate);
                        if (retValCompare > 6570) {
                            sErrMsg = "FIRST NOMINEE : Invalid Minor Nominee's DOB.";
                            populateErrorTable(sErrMsg);
                        }
                    }

                    //PIN

                    if (document.all("txtMinorNomGrdPIN").value != "") {
                        if (document.all("txtMinorNomGrdPIN").value.toString().trim().length < 6 && PINFlag) {
                            sErrMsg = "FIRST MINOR NOMINEE : Guardian Address Required atleast 6 Digit PIN field";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    if (isNaN(document.all("txtMinorNomGrdPIN").value.toString().trim()) && PINFlag) {
                        sErrMsg = "FIRST MINOR NOMINEE : Guardian Address PIN must be numeric";
                        populateErrorTable(sErrMsg);
                    }
                    else {
                        if (PINFlag) {
                            var i = 0;
                            var strPin = document.all("txtMinorNomGrdPIN").value.toString().trim();
                            for (i = 0; i < strPin.length; i++) {
                                if (isNaN(strPin.charAt(i))) {
                                    sErrMsg = "FIRST MINOR NOMINEE : Guardian Address PIN must be numeric and a non decimal number";
                                    populateErrorTable(sErrMsg);
                                    break;
                                }
                            }
                        }
                    }



                    //Aadhar

                    Adhar_Valid(document.all("txtFirstMinorNomineeGuardianAadhar").value.toString().trim(), "FIRST", true);

                    //Mobile No

                    MobileNo_Valid(document.all("txtFirstMinorNomineeGuardianMobile").value.toString().trim(), "FIRST", true);

                     // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                    if (document.all("ddlFNMGaCountry").value.toString() == "" || document.all("ddlFNMGaCountry").value.toString() == "0") {

                        sErrMsg = "FIRST MINOR NOMINEE: Country Required";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("ddlFNMGaState").value.trim().toString() == "" || document.all("ddlFNMGaState").value.toString() == "-1" || document.all("ddlFNMGaState").value.toString() == "0") {
                        if (document.all("ddlFNMGaCountry").value == "356") {
                            sErrMsg = "FIRST MINOR NOMINEE: State Required";
                            populateErrorTable(sErrMsg);
                        }
                    }
                     // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
                }
            }
            //Guardian 
            // if nominee is not present
            if (document.all("optNominee").checked == false) {
		        /* commented to display all the warnings on the same pop up
                if(!window.confirm("Nominee is not present. \nDo you want to continue?"))
                    {
                    return(false);
                    }
                */
                if ((document.all("lstAccntType").value == 1) && (document.all("lstAcctSubType").value == 3)) { //////// no check
                }
                else {
                    var BusinessDate1 = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    var HoldeDOB = document.all("txtHolderDOB").value.toString();
                    //18th March 2025 | ManojK | Issue fixation for Incorrect validation while PAN verification of HUF account - DOB is not considered for HUF account instead date of formattion is validated with PAN no and Name on PAN
                    if (document.all("lstAccntType").value != 16) {
                        if (document.all("txtHolderDOB").value.toString() != "dd/mm/yyyy") {
                            var retValCompare = getDateDiff(HoldeDOB, BusinessDate1);
                            //alert(retValCompare );
                            if (retValCompare > 6470) {
                                //alert(1);
                                if ((document.all("lstAccntType").value == 4) && (document.all("lstAcctSubType").value == 3)) {
                                }
                                else {
                                    warningMsg = warningMsg + "Nominee is not present.";
                                }
                            }
                            else {
                                //alert(2);
                            }
                        }
                        else
                        {
                            if (!window.confirm("Applicant's DOB required for this type of holder account, Do you want to continue?")) {
                                return (false);
                            }
                            //return true;
                        }
                    }
                    else
                    {
                        if (document.all("txtRBIApprovalDate").value.toString() == "dd/mm/yyyy")
                        {
                            if (!window.confirm("Date of formattion is required for this type of holder account, Do you want to continue?"))
                            {
                                return (false);
                            }
                        }
                        
                    }
                    
                }
            }


            if (document.all("optGuardian").checked) {
                var sDate;
                sDate = document.all("txtHolderDOB").value.toString();
                if (sDate != "dd/mm/yyyy") {
                    if (isDate(sDate) == 0) {
                        sErrMsg = "Nominee :  Date format DOB";
                        populateErrorTable(sErrMsg);
                    }
                }
                else {
                    sErrMsg = "Nominee :  Applicant's DOB Required";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("chkMinorHldrNominee").checked) {
                    if (document.all("txtMinorHldrNomName").value.toString() == "") {
                        sErrMsg = "Holder : Enter Minor Holder Nominee's Name";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtMinorHldrNomAdd1").value.toString() == "" || document.all("txtMinorHldrNomAdd4").value.toString() == "") {
                        sErrMsg = "Holder: Enter Minor Holder Nominee's Address/Bldg.";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtMinorHldrNomAdd4").value.trim() != "") {
                        if (document.all("txtMinorHldrNomPIN").value.trim() == "") {
                            sErrMsg = "Holder :Minor Holder Nominee's PIN Code is required";
                            populateErrorTable(sErrMsg);
                        }
                        if (document.all("txtMinorHldrNomPIN").value != "") {
                            if (document.all("txtMinorHldrNomPIN").value.toString().trim().length < 6) {
                                sErrMsg = "Holder :Minor Holder Nominee's Address Required atleast 6 Digit PIN field";
                                populateErrorTable(sErrMsg);
                            }
                        }
                        if (document.all("txtMinorHldrNomPIN").value.toString().substring(0, 1) == "0" && PINFlag) {
                            sErrMsg = "Holder :Minor Holder Nominee's Address PIN should not start with '0'";
                            populateErrorTable(sErrMsg);
                        }
                        if (isNaN(document.all("txtMinorHldrNomPIN").value.toString().trim()) && PINFlag) {
                            sErrMsg = "Holder :Minor Holder Nominee's Address PIN must be numeric";
                            populateErrorTable(sErrMsg);
                        }
                        else {
                            if (PINFlag) {
                                var i = 0;
                                var strPin = document.all("txtMinorHldrNomPIN").value.toString().trim();
                                for (i = 0; i < strPin.length; i++) {
                                    if (isNaN(strPin.charAt(i))) {
                                        sErrMsg = "Holder :Minor Holder Nominee's Address PIN must be numeric and a non decimal number";
                                        populateErrorTable(sErrMsg);
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }

		        /*
                if(document.all("txtNGName").value.toString() == "")
                {
                    sErrMsg = "Nominee :  Name";
                    populateErrorTable(sErrMsg);		 		
                }
                if(document.all("txtNGAddress1").value.toString() == "")
                {
                    sErrMsg = "Nominee :  Address/Bldg";
                    populateErrorTable(sErrMsg);		 		
                }*/
            }


            if (document.all("lstAddressPref").value == "N") {
                if (document.all("txtFAddress1").value.trim() == "") {
                    sErrMsg = "Correspondance Address:  Address/Bldg field is required.";
                    populateErrorTable(sErrMsg);
                }
            }

            //if(document.all("lstAddressPref").value == "N")
            //{

            if (document.all("txtFAddress1").value.trim() != "" || document.all("txtFAddress2").value.trim() != "" ||
                document.all("txtFAddress3").value.trim() != "" || document.all("txtFAddress4").value.trim() != "" ||
                document.all("txtFFax").value.trim() != "" || document.all("txtFPhone").value.trim() != "" ||
                document.all("txtFZIP").value.trim() != "") {
                if (document.all("txtFAddress1").value.trim() == "") {
                    sErrMsg = "Correspondance Address:  Address/Bldg field is required.";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtFAddress4").value.trim() == "") {
                    sErrMsg = "Correspondance Address:  City field is required.";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtFZIP").value.trim() === "") {
                    sErrMsg = "Correspondance Address:  PIN field is required.";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("ddlFState").value.trim() === "") {
                sErrMsg = "Correspondance Address: State field is required.";
                populateErrorTable(sErrMsg);
            }
               /*     
            if (document.all("ddlFCountry").value.toString().trim() == "356") {
                if (document.all("ddlCState").value.toString().trim() == "") {
                    sErrMsg = "Correspondence Address : Correspondence Address State DPM field Required";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("ddlFCountry").value.toString().trim() == "") {
                    sErrMsg = "Correspondence Address : Please select Country";
                    populateErrorTable(sErrMsg);
            }*/
            //}
            // Correspondance address 6 digit Pin code validation is skipped for NRI and Foreign Nationals
            if (document.all("txtFZIP").value.trim() != "") {
                var sAcctType = document.all("lstAccntType").value;
                var sAcctSubType = document.all("lstAcctSubType").value;
                if (
                    (sAcctType == "4") || (sAcctType == "7")
                ) {

                }
                else {
                    if (document.getElementById("txtFZIP").value.length < 6) {
                        sErrMsg = "Correspondance Address:  PIN field must be 6 digit.";
                        populateErrorTable(sErrMsg);
                    }
                }
            }

            if (document.all("txtLPIN").value.trim() == "") {
                sErrMsg = "Local Address:  PIN field is required.";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtFstMobileNo").value.trim() == "") {
                sErrMsg = "Address: Enter First Holder Mobile Number";
                populateErrorTable(sErrMsg);

            }

            if (document.all("txtISDCode").value.trim() == "") {
                sErrMsg = "Address: Enter ISD Code For First Holder Mobile Number";
                populateErrorTable(sErrMsg);

            }

            if (document.all("txtISDCode").value.trim().length > 6) {
                sErrMsg = "Address: ISD Code Length Should Be 6";
                populateErrorTable(sErrMsg);

            }

            if (isNaN(document.all("txtISDCode").value.toString().trim())) {
                sErrMsg = "Address : ISD Code must be numeric";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtEmail").value.trim() == "") {
                sErrMsg = "Address: Email id required";
                populateErrorTable(sErrMsg);
            }   
            //Validation For state Code DPM 7.5 Cicular
            //if (document.all("ddlLState").value.toString() == "25") {
            //    sErrMsg = "Address : Local Address Invalid state code, Please select valid state code";
            //    populateErrorTable(sErrMsg);
            //}
			
			if (document.all("ddlFState").value.toString() == "DAMAN AND DIU") {
                sErrMsg = "Address : Correspondance Address Invalid GST state code, Please select valid state code";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtLPIN").value.trim() != "" && document.getElementById("txtLPIN").value.length < 6 && PINFlag) {
                sErrMsg = "Address : Local Address Required atleast 6 Digit PIN field";
                populateErrorTable(sErrMsg);
            }
            if (isNaN(document.all("txtFZIP").value.toString().trim()) && PINFlag) {

                sErrMsg = "Address : Correspondance Address PIN must be numeric";
                populateErrorTable(sErrMsg);
            }
            else {
                if (PINFlag) {
                    var i = 0;
                    var strPin = document.all("txtFZIP").value.toString().trim();
                    for (i = 0; i < strPin.length; i++) {
                        if (isNaN(strPin.charAt(i))) {
                            sErrMsg = "Address : Correspondance Address PIN must be numeric and a non decimal number";
                            populateErrorTable(sErrMsg);
                            break;
                        }
                    }
                }
            }



            if (isNaN(document.all("txtLPIN").value.toString().trim()) && PINFlag) {
                sErrMsg = "Address : Local Address PIN must be numeric";
                populateErrorTable(sErrMsg);
            }
            else {
                if (PINFlag) {
                    var i = 0;
                    var strPin = document.all("txtLPIN").value.toString().trim();
                    for (i = 0; i < strPin.length; i++) {
                        if (isNaN(strPin.charAt(i))) {
                            sErrMsg = "Address : Local Address PIN must be numeric and a non decimal number";
                            populateErrorTable(sErrMsg);
                            break;
                        }
                    }
                }
            }
            if (document.all("txtSecPin").value.trim() == "" && document.getElementById("txtSecAddrBuild").value != "") {
                sErrMsg = "Second Holder :  PIN field is required.";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtSecPin").value.trim() != "" && document.getElementById("txtSecPin").value.length < 6 && PINFlag) {
                sErrMsg = "Second Holder :  PIN field must be 6 digit.";
                populateErrorTable(sErrMsg);
            }
            if (isNaN(document.all("txtSecPin").value.toString().trim()) && PINFlag) {

                sErrMsg = "Second Holder : Second Holder PIN must be numeric";
                populateErrorTable(sErrMsg);
            }
            else {
                if (PINFlag) {
                    var i = 0;
                    var strPin = document.all("txtSecPin").value.toString().trim();
                    for (i = 0; i < strPin.length; i++) {
                        if (isNaN(strPin.charAt(i))) {
                            sErrMsg = "Second Holder : Second Holder PIN must be numeric and a non decimal number";
                            populateErrorTable(sErrMsg);
                            break;
                        }
                    }
                }
            }

            if (document.all("txtThrdPin").value.trim() == "" && document.getElementById("txtThrdAddrBuild").value != "") {
                sErrMsg = "Third Holder :  PIN field is required.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtThrdPin").value.trim() != "" && document.getElementById("txtThrdPin").value.length < 6 && PINFlag) {
                sErrMsg = "Third Holder :  PIN field must be 6 digit.";
                populateErrorTable(sErrMsg);
            }
            if (isNaN(document.all("txtThrdPin").value.toString().trim()) && PINFlag) {

                sErrMsg = "Third Holder : Third Holder PIN must be numeric";
                populateErrorTable(sErrMsg);
            }
            else {
                if (PINFlag) {
                    var i = 0;
                    var strPin = document.all("txtThrdPin").value.toString().trim();
                    for (i = 0; i < strPin.length; i++) {
                        if (isNaN(strPin.charAt(i))) {
                            sErrMsg = "Third Holder : Second Holder PIN must be numeric and a non decimal number";
                            populateErrorTable(sErrMsg);
                            break;
                        }
                    }
                }
            }

            // if client is NRI then NRI Address should be mandatory.
            if (document.all("lstAccntType").value == 4 &&
                document.all("txtFAddress1").value == "" &&
                document.all("txtFAddress4").value == "") {
                sErrMsg = "Correspondance Address:  Invalid Correspondance Address. Address/Bldg and City are compulsory.";
                populateErrorTable(sErrMsg);
            }



            //signatory table 		 				 			
            //alert(document.getElementsByName("txtReference").length);
            if (document.all("hdnDPMVersion").value == "12.0") {
                if (document.getElementsByName("txtReference").length != 0) {
                    var Reference;
                    Reference = document.getElementsByName("txtReference");
                    var SigReference;
                    SigReference = document.getElementsByName("txtSigReference");
                    var count = document.getElementsByName("txtReference").length
                    //alert("count: "+count);

                    for (var i = 0; i < count; i++) {
                        if (Reference.item(i).value == "" && SigReference.item(i).value == "") {
                            sErrMsg = "Signatory : Signatory Id or Reference missing ";
                            populateErrorTable(sErrMsg);
                            break;
                        }
                    }
                }

                if (document.getElementsByName("txtReference").length != 0) {
                    var RefNo;
                    RefNo = document.getElementsByName("txtReference");
                    var count = document.getElementsByName("txtReference").length
                    for (var i = 0; i < count; i++) {
                        if (RefNo.item(i).value != "") {
                            if ((RefNo.item(i).value) * 1 == "0") {
                                sErrMsg = "Signatory :  Reference can not be zero. ";
                                populateErrorTable(sErrMsg);
                                break;
                            }
                        }
                    }
                }
            }
            else {
                if (document.getElementsByName("txtReference").length != 0) {
                    var Reference;
                    Reference = document.getElementsByName("txtReference");
                    var count = document.getElementsByName("txtReference").length
                    //alert("count: "+count);

                    for (var i = 0; i < count; i++) {
                        if (Reference.item(i).value == "") {
                            sErrMsg = "Signatory : Reference missing ";
                            populateErrorTable(sErrMsg);
                            break;
                        }
                    }
                }
            }
            if (document.getElementsByName("txtSignatoryName").length != 0) {
                var SignatoryName;
                SignatoryName = document.getElementsByName("txtSignatoryName");
                var count = document.getElementsByName("txtReference").length
                for (var i = 0; i < count; i++) {
                    if (SignatoryName.item(i).value == "") {
                        sErrMsg = "Signatory :  Name missing ";
                        populateErrorTable(sErrMsg);
                        break;
                    }
                }
            }

            if (document.getElementsByName("txtCategoryText").length != 0) {
                var CategoryText;
                CategoryText = document.getElementsByName("txtCategoryText");
                var count = document.getElementsByName("txtReference").length
                var iFirstHldrAuthSignCnt = 0;
                var iSecondHldrAuthSignCnt = 0;
                var iThirdHldrAuthSignCnt = 0;

                for (var i = 0; i < count; i++) {
                    if (CategoryText.item(i).value == "") {
                        sErrMsg = "Signatory : Category not mentioned ";
                        populateErrorTable(sErrMsg);
                        break;
                    }
                    else {
                        if (CategoryText.item(i).value == "1st Holder Authorised signaroty") {
                            iFirstHldrAuthSignCnt++;
                        }
                        else if (CategoryText.item(i).value == "2nd Holder Authorised signaroty") {
                            iSecondHldrAuthSignCnt++;
                        }
                        else if (CategoryText.item(i).value == "3rd Holder Authorised signaroty") {
                            iThirdHldrAuthSignCnt++;
                        }
                    }
                }


                if (count == 0 && (
                    document.all("chkFirstHolderAuthFlag").checked ||
                    document.all("chkSecondHolderAuthFlag").checked ||
                    document.all("chkThirdHolderAuthFlag").checked)) {
                    sErrMsg = "Requires authorized signatory mapping details, if auth flag is selected.";
                    populateErrorTable(sErrMsg);
                }
                else {
		            /*if(document.all("chkFirstHolderAuthFlag").checked && iFirstHldrAuthSignCnt == 0)
                    {
                            sErrMsg =  "If auth flag for first holder is selected then Provide atleast one first holder first auth signatory";
                            populateErrorTable(sErrMsg);		 	 
                    }
                    if(document.all("chkSecondHolderAuthFlag").checked && iSecondHldrAuthSignCnt == 0)
                    {
                            sErrMsg =  "If auth flag for second holder is selected then Provide atleast one second holder first auth signatory";
                            populateErrorTable(sErrMsg);		 	 
                    }
                    if(document.all("chkThirdHolderAuthFlag").checked && iThirdHldrAuthSignCnt == 0)
                    {
                            sErrMsg =  "If auth flag for third holder is selected then Provide atleast one third holder first auth signatory";
                            populateErrorTable(sErrMsg);		 	 
                    }*/
                }
            }

            if (document.getElementsByName("txtCategoryText").length != 0 &&
                document.getElementsByName("txtReference").length != 0 &&
                document.getElementsByName("txtSignatoryName").length != 0) {

                var CategoryText;
                CategoryText = document.getElementsByName("txtCategoryText");
                var count = document.getElementsByName("txtReference").length
                var iFirstHldrAuthSignCnt = 0;
                var iSecondAuthSignCnt = 0;
                var iThirdHldrAuthSignCnt = 0;

                for (var i = 0; i < count; i++) {
                    if (CategoryText.item(i).value != "") {
                        if (CategoryText.item(i).value == "1st Holder Authorised signaroty") {
                            iFirstHldrAuthSignCnt++;
                        }
                        else if (CategoryText.item(i).value.trim() == "2nd Holder Authorised signaroty" || CategoryText.item(i).value.trim() == "2nd  Holder Authorised signaroty") {
                            iSecondAuthSignCnt++;
                        }

                        else if (CategoryText.item(i).value == "3rd Holder Authorised signaroty") {
                            iThirdHldrAuthSignCnt++;
                        }
                    }

                }

                if (iFirstHldrAuthSignCnt > 0 && document.all("chkFirstHolderAuthFlag").checked == false) {
                    sErrMsg = "Signatory : If first holder auth siganotory details are provided then auth flag for first holder must be selected ";
                    populateErrorTable(sErrMsg);
                }
                if (iSecondAuthSignCnt > 0 && document.all("chkSecondHolderAuthFlag").checked == false) {
                    sErrMsg = "Signatory : If second holder auth siganotory details are provided then auth flag for second holder must be selected ";
                    populateErrorTable(sErrMsg);
                }
                if (iThirdHldrAuthSignCnt > 0 && document.all("chkThirdHolderAuthFlag").checked == false) {
                    sErrMsg = "Signatory : If third holder auth siganotory details are provided then auth flag for third holder must be selected ";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("chkFirstHolderAuthFlag").checked ||
                document.all("chkSecondHolderAuthFlag").checked ||
                document.all("chkThirdHolderAuthFlag").checked) {
                var sCategoryText;
                sCategoryText = document.getElementsByName("txtCategoryText");
                var icount = document.getElementsByName("txtReference").length
                var iFirstCnt = 0;
                var iSecondCnt = 0;
                var iThirdCnt = 0;

                for (var i = 0; i < icount; i++) {
                    if (sCategoryText.item(i).value != "") {
                        if (sCategoryText.item(i).value == "1st Holder Authorised signaroty") {
                            iFirstCnt++;
                        }
                        else if (sCategoryText.item(i).value.trim() == "2nd Holder Authorised signaroty" || sCategoryText.item(i).value.trim() == "2nd  Holder Authorised signaroty") {
                            iSecondCnt++;
                        }

                        else if (sCategoryText.item(i).value == "3rd Holder Authorised signaroty") {
                            iThirdCnt++;
                        }
                    }

                }

                if (iFirstCnt < 1 && document.all("chkFirstHolderAuthFlag").checked == true) {
                    sErrMsg = "Signatory : If auth flag for first holder is selected then Provide atleast one first holder first auth signatory ";
                    populateErrorTable(sErrMsg);
                }
                if (iSecondCnt < 1 && document.all("chkSecondHolderAuthFlag").checked == true) {
                    sErrMsg = "Signatory : If auth flag for second holder is selected then Provide atleast one second holder first auth signatory";
                    populateErrorTable(sErrMsg);
                }
                if (iThirdCnt < 1 && document.all("chkThirdHolderAuthFlag").checked == true) {
                    sErrMsg = "Signatory : If auth flag for third holder is selected then Provide atleast one third holder first auth signatory";
                    populateErrorTable(sErrMsg);
                }
            }

            var cnt = document.getElementsByName("txtReference").length;
            //alert("cnt: "+cnt);
            if (cnt < 1) {
                if (document.all("hdnClientId").value == "" && document.all("hdnClientMode").value != "37_EXST") {
                    var sAcctType = document.all("lstAccntType").value;
                    var sSubAcctType = document.all("lstAcctSubType").value;
                    if (sAcctType == 1 && (sSubAcctType == 3 || sSubAcctType == 6)) {
                        sErrMsg = "Signatory : There Should be atleast 1 References specified.";
                        populateErrorTable(sErrMsg);
                    }
                }
            }

            //POA Details
            if (document.getElementsByName("lstPoaType").length != 0) {
                var count = document.getElementsByName("lstPoaType").length;
                for (var i = 0; i < count; i++) {
                    var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
                    var POAId = document.getElementsByName("txtPoaId")[i].value;
                    var POAType = document.getElementsByName("lstPoaType")[i].value;
                    var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
                    var DeactivationDate = document.getElementsByName("txtEffectiveTo")[i].value;
                    var RegistrationDate = document.getElementsByName("txtPOARegisterDt")[i].value;
                    var DeRegistrationDate = document.getElementsByName("txtPOADeRegisterDt")[i].value;
                    var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                    if (HolderIndicator == "0") {
                        sErrMsg = "POA Details : Select Holder for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                    if (POAType == "0") {
                        sErrMsg = "POA Details : Select POA Type for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                    if (POAId == "") {
                        sErrMsg = "POA Details : POA Id not mentioned for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                    if (CreationDate != "dd/mm/yyyy") {
                        if (isDate(CreationDate) == 0) {
                            sErrMsg = "POA Details : Invalid Effective From Date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                        //var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                        var retValComparePOA = compareDates(POABusinessDate, CreationDate);
		                /*if(!retValComparePOA)
                        {
                            sErrMsg =  "POA Details : Effective From date should be equal to or greater than business date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                        */
                    }

                    if (DeactivationDate != "dd/mm/yyyy") {
                        if (isDate(DeactivationDate) == 0) {
                            sErrMsg = "POA Details : Invalid Effective To Date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                    }

                    if (CreationDate == "dd/mm/yyyy") {
                        sErrMsg = "POA Details : Effective From Date not mentioned for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }

                    if (CreationDate == "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy") {
                        sErrMsg = "POA Details : Effective From date not mentioned for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                    if (CreationDate != "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy") {
                        var retValCompare = getDateDiff(CreationDate, DeactivationDate);
                        if (retValCompare < 0) {
                            sErrMsg = "POA Details : Effective From date cannot be greater than Effective To date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                    }

                    if (DeactivationDate != "dd/mm/yyyy") {

                        
                        var retValComparePOA = compareDates(POABusinessDate, DeactivationDate);
                        if (!retValComparePOA) {
                            sErrMsg = "POA Details : Effective To date should be equal to or greater than business date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                    }

                    //NSDL POA
                    if (RegistrationDate == "dd/mm/yyyy") {
                        sErrMsg = "POA Details : Registration request received date not mentioned for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }

                    if (RegistrationDate != "dd/mm/yyyy") {

                        if (isDate(RegistrationDate) == 0) {
                            sErrMsg = "POA Details : Registration request received date not mentioned for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }

                        if (areDatesNotEqual(CreationDate, RegistrationDate,"Compare")) {
                            sErrMsg = "POA Details : Effective From date should be greater than or equal to the Registration request received date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }

                        if (areDatesNotEqual(POABusinessDate, RegistrationDate,"Equal")) {
                            sErrMsg = "POA Details : Registration request received date should be equal to the Business Date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                    }

                    if (DeRegistrationDate != "dd/mm/yyyy") {
                        sErrMsg = "POA Details : Deregistration request received date not required while adding POA client mapping for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }

                    if (DeRegistrationDate != "dd/mm/yyyy") {
                        if (isDate(DeRegistrationDate) == 0) {
                            sErrMsg = "POA Details : Deregistration request received date not mentioned for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                    } 
                    //NSDL POA
                }
                var arrPOADetails = new Array();
                for (var i = 0; i < count; i++) {
                    var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
                    var POAId = document.getElementsByName("txtPoaId")[i].value;
                    var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;

                    var POADetails = HolderIndicator.trim() + POAId.trim() + CreationDate.trim();
                    arrPOADetails[i] = POADetails;
                }

                for (var i = 0; i < arrPOADetails.length; i++) {
                    for (var j = i + 1; j < arrPOADetails.length; j++) {
                        if (arrPOADetails[i] == arrPOADetails[j]) {
                            sErrMsg = "POA Details : POA is mapped already mapped to the same Holder for Row No " + (j + 1);
                            populateErrorTable(sErrMsg);
                        }
                    }
                }
            }

            //coparcener
            if (document.getElementsByName("lstGender").length != 0) {
                var count = document.getElementsByName("lstGender").length;
                for (var i = 0; i < count; i++) {
                    var CoparcenerName = document.getElementsByName("txtCoparcenerName")[i].value;
                    var DOB = document.getElementsByName("txtDOB")[i].value;
                    var RelationWithKarta = document.getElementsByName("txtRelationWithKarta")[i].value;
                    var lsCoparorMember = document.getElementsByName("lsCoparorMember")[i].value;

                    if (CoparcenerName == "" || CoparcenerName == null) {
                        sErrMsg = "Coparcener Details : Coparcener Name is mandatory Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                    if (DOB != "dd/mm/yyyy") {
                        if (isDate(DOB) == 0) {
                            sErrMsg = "Coparcener Details : Invalid DOB for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                        }
                    } else {
                        sErrMsg = "Coparcener Details : DOB is mandatory for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                    if (RelationWithKarta == "" || RelationWithKarta == null) {
                        sErrMsg = "Coparcener Details : Relation With Karta is mandatory for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                }
            }
            //end coparcener


            //General form validation 	 				 				 				 				 			
            //General : Occupation 
            if (document.all("lstOccupation").value.toString() == "") {
                sErrMsg = "General : Occupation required ";
                populateErrorTable(sErrMsg); 
            }           

            //-------------------------------------------------------------
            //Addresses 					 			
            //Addresses : Address1	 	
            if (document.all("lstAccntType").value != 4) {
                if (document.all("txtLAddress1").value.toString() == "") {
                    sErrMsg = "Address : Local Address Required Bldg/Street field";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtLAddress4").value.toString() == "") {
                    sErrMsg = "Address : Local Address Required City/State field";
                    populateErrorTable(sErrMsg);
                }
                
              
                if (document.all("txtCPIN").value.toString().trim().length > 0) {
                    if (document.all("txtCPIN").value.toString().trim().length != 6 && PINFlag) {
                        sErrMsg = "Address : Correspondance Address Required 6 Digit PIN field";
                        populateErrorTable(sErrMsg);
                    }

                    if (document.all("txtCPIN").value.toString().substring(0, 1) == "0" && PINFlag) {
                        sErrMsg = "Correspondance Address : PIN should not start with '0'";
                        populateErrorTable(sErrMsg);
                    }
                }
               
               
                if (document.all("txtFstMobileNo").value.toString().trim().length > 0 && document.all("txtFstMobileNo").value.toString().trim().length < 10) {
                    sErrMsg = "Address : Invalid First holder mobile number";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtFstMobileNo").value.toString().trim().length > 0 && document.all("txtFstMobileNo").value.toString().trim().length >= 10) {
                    var sMobNo = document.all("txtFstMobileNo").value.toString().trim();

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
                            sErrMsg = "Address : Invalid First holder mobile number";
                            populateErrorTable(sErrMsg);
                        }
                    }
                }

            }

         

            if (document.all("txtSecMobileNo").value.toString().trim().length > 0 && document.all("txtSecMobileNo").value.toString().trim().length < 10) {
                sErrMsg = "Holder/nominee Details : Invalid Second holder mobile number";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtSecMobileNo").value.toString().trim().length > 0 && document.all("txtSecMobileNo").value.toString().trim().length >= 10) {
                var sMobNo = document.all("txtSecMobileNo").value.toString().trim();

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
                        sErrMsg = "Holder/nominee Details : Invalid Second holder mobile number";
                        populateErrorTable(sErrMsg);
                    }
                }
            }
            if (document.all("txtTrdMobileNo").value.toString().trim().length > 0 && document.all("txtTrdMobileNo").value.toString().trim().length < 10) {
                sErrMsg = "Holder/nominee Details : Invalid Third holder mobile number";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtTrdMobileNo").value.toString().trim().length > 0 && document.all("txtTrdMobileNo").value.toString().trim().length >= 10) {
                var sMobNo = document.all("txtTrdMobileNo").value.toString().trim();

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
                        sErrMsg = "Holder/nominee Details : Invalid Third holder mobile number";
                        populateErrorTable(sErrMsg);
                    }
                }
            }
            if (document.all("txtFstMapinId").value.toString().trim().length > 0 && document.all("txtFstMapinId").value.toString().trim().length < 9) {
                sErrMsg = "General : Invalid First holder MAPIN Id";
                populateErrorTable(sErrMsg);
            }

            if (document.all("lstAcctSubType").value != null && document.all("lstAcctSubType").value != "")
                if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("HUF") != -1) {
                    if (document.all("chkBSDA").value == "Y") {
                        sErrMsg = "General : BSDA is not applicable for HUF";
                        populateErrorTable(sErrMsg);
                    }
                }

            if (document.all("txtSecMapinId").value.toString().trim().length > 0 && document.all("txtSecMapinId").value.toString().trim().length < 9) {
                sErrMsg = "Holder/nominee Details : Invalid second holder MAPIN Id";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtTrdMapinId").value.toString().trim().length > 0 && document.all("txtTrdMapinId").value.toString().trim().length < 9) {
                sErrMsg = "Holder/nominee Details : Invalid third holder MAPIN Id";
                populateErrorTable(sErrMsg);
            }
            //-------------------------------------------------------------	 				

            // Nominee Validation Added By Balaji on 07/10/2016

            function Adhar_Valid(aadharno, nominee, ng) {
                if (aadharno != "" && aadharno.length != 12) {
                    var sErrMsg = "" + nominee + " NOMINEE :  Adhar card No should be 12 digit.";

                    if (ng)  // Adhar Is For Guardian
                    {

                        var sErrMsg = "" + nominee + " MINOR NOMINEE : Adhar card No should be 12 digit.";
                    }
                    populateErrorTable(sErrMsg);
                }

            }
            function MobileNo_Valid(mobileno, nominee, ng) {

                if (mobileno.length > 0 && mobileno.length < 10) {
                    sErrMsg = "" + nominee + " NOMINEE :  Nominee Invalid  Mobile No";
                    if (ng) {
                        sErrMsg = "" + nominee + " MINOR NOMINEE :  Nominee Invalid  Mobile No";
                    }
                    populateErrorTable(sErrMsg);
                }
                if ((mobileno.length > 0 && (mobileno.length >= 10))) {
                    var sMobNo = mobileno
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
                            sErrMsg = "" + nominee + " NOMINEE : Nominee Invalid  Mobile No";
                            if (ng) {
                                sErrMsg = "" + nominee + " MINOR NOMINEE :  Nominee Invalid  Mobile No";
                            }
                            populateErrorTable(sErrMsg);
                        }
                    }
                }

            }
            function ClienId_Valid(clientid, nominee) {
                if (clientid.length == 0 || clientid.length == 8 || clientid.length == 16) {
                }
                else {
                    sErrMsg = "" + nominee + " NOMINEE :  Nominee Client Id Only 8 or 16 digits ";
                    populateErrorTable(sErrMsg);
                }

            }

            //3-11-2016
            if (document.all("optGuardian").checked) {
                //Name
                if (document.all("txtNGName").value.toString() == "") {
                    sErrMsg = "Guardian : Name required ";
                    populateErrorTable(sErrMsg);
                }
                //Address 1
                if (document.all("txtNGAddress1").value.toString() == "") {
                    sErrMsg = "Guardian : Address/Bldg required ";
                    populateErrorTable(sErrMsg);
                }

                //Relation 	 	

                //Address
                if (document.all("txtNGAddress4").value.toString() == "") {
                    sErrMsg = "Guardian : City required ";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtNGZIP").value.toString() == "") {
                    sErrMsg = "Guardian : Pin required ";
                    populateErrorTable(sErrMsg);
                }

                //PIN
                if (document.all("txtNGZIP").value != "") {
                    if (document.all("txtNGZIP").value.toString().trim().length < 6 && PINFlag) {
                        sErrMsg = "Guardian Dtls: Address Required atleast 6 Digit PIN field";
                        populateErrorTable(sErrMsg);
                    }
                }
                if (isNaN(document.all("txtNGZIP").value.toString().trim()) && PINFlag) {
                    sErrMsg = "Guardian Dtls: Address PIN must be numeric";
                    populateErrorTable(sErrMsg);
                }
                else {
                    if (PINFlag) {
                        var i = 0;
                        var strPin = document.all("txtNGZIP").value.toString().trim();
                        for (i = 0; i < strPin.length; i++) {
                            if (isNaN(strPin.charAt(i))) {
                                sErrMsg = "Guardian Dtls: Address PIN must be numeric and a non decimal number";
                                populateErrorTable(sErrMsg);
                                break;
                            }
                        }
                    }
                }

                if (document.all("txtNGZIP").value.toString() != "") {
                    if (document.all("txtNGZIP").value.toString().substring(0, 1) == "0" && PINFlag) {
                        sErrMsg = "Guardian Dtls: PIN should not start with '0'";
                        populateErrorTable(sErrMsg);
                    }
                }
                 // Name -: Nauman shaikh| 21/05/2025|CIRCULAR-7.91
                if (document.all("txtNGAadharNum").value.toString() == "") {
                    sErrMsg = "Guardian : Aadhar Number required ";
                    populateErrorTable(sErrMsg);
                }

                NGAadharNum_card = document.all("txtNGAadharNum").value.trim();
                if (NGAadharNum_card != "" && NGAadharNum_card.length != 12) {
                    var sErrMsg = "Guardian: Adhar card No should be 12 digit.";
                    populateErrorTable(sErrMsg);
                }
                // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                if (document.all("ddlNGCountry").value.toString() == "" || document.all("ddlNGCountry").value.toString() == "0") {

                    sErrMsg = "Guardian: Country Required";
                    populateErrorTable(sErrMsg);

                }
                if (document.all("ddlNGState").value.trim().toString() == "" || document.all("ddlNGState").value.toString() == "-1" || document.all("ddlNGState").value.toString() == "0") {
                    if (document.all("ddlNGCountry").value == "356") {
                        sErrMsg = "Guardian: State Required";
                        populateErrorTable(sErrMsg);
                    }
                }
                     // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
            }
            //end

            if (document.all("optNominee").checked) {

                // if (document.all("optNomineeTable1").checked)
                if (document.all("txtNGName").value.toString() != "") {   // First Nominee Is Seleceted



                    //PAN No
                    if ((document.all("txtNGName").value.trim() != "") && ((document.all("txtFirstNomineePan").value != "") && (document.all("txtFirstNomineePan").value.length != 10))) {
                        sErrMsg = "FIRST NOMINEE: Invalid PAN no ";
                        populateErrorTable(sErrMsg);
                    }
                    // Name
                    if (document.all("txtNGName").value.toString() == "") {
                        sErrMsg = "FIRST NOMINEE : Name required  ";
                        populateErrorTable(sErrMsg);
                    }
                    //Address 1
                    if (document.all("txtNGAddress1").value.toString() == "") {
                        sErrMsg = "FIRST NOMINEE : Address/Bldg field Required";
                        populateErrorTable(sErrMsg);
                    }

                    //Relation 	 	
                    if (document.all("lstRelation").value.toString() == "" ||
                        document.all("lstRelation").value.toString() == "-1") {
                        if (document.all("optNominee").checked) {
                            sErrMsg = "FIRST NOMINEE : Relation required ";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    // Address
                    if (document.all("txtNGAddress4").value.toString() == "") {
                        sErrMsg = "FIRST NOMINEE : City field Required";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtNGZIP").value.toString() == "") {
                        sErrMsg = "FIRST NOMINEE : PIN field is required";
                        populateErrorTable(sErrMsg);
                    }

                    //Aadhar

                    Adhar_Valid(document.all("txtFirstNomineeAadhar").value.toString().trim(), "FIRST", false);
                    //Bank Acct No
                    if (document.all("txtFirstNomineeBankCode").value.toString() != "") {
                        if (document.all("txtFirstNomineeBankAcctNo").value.toString() == "") {
                            sErrMsg = "FIRST NOMINEE :Bank Account Number required ";
                            populateErrorTable(sErrMsg);
                        }
                    }

                    //Mobile No
                    if (document.all("ddlFNMState").value == "356") {
                    MobileNo_Valid(document.all("txtFirstNomineeMobileNo").value.toString().trim(), "FIRST", false);
                    }
                    //Client Id

                    ClienId_Valid(document.all("txtFirstNomineeClientId").value.toString().trim(), "FIRST");

                    //Share Percentage Equality Flag

                    if (document.all("chkSharePercentageEqualityFlag").checked) {
                        //alert(document.all("txtFirstNomineeSharePercentage").disabled);
                        document.all("txtFirstNomineeSharePercentage").disabled = true;
                        document.all("txtSecondNomineeSharePercentage").disabled = true;
                        document.all("txtThirdNomineeSharePercentage").disabled = true;
                    }
                    else {
                        document.all("txtFirstNomineeSharePercentage").disabled = false;
                        document.all("txtSecondNomineeSharePercentage").disabled = false;
                        document.all("txtThirdNomineeSharePercentage").disabled = false;
                    }
                    //Added by kajal on 18-10-16
                    if ((document.all("chkSharePercentageEqualityFlag").checked)) {
                        //  if (((!document.all("optNomineeTable2").checked) && (!document.all("optNomineeTable3").checked)))
                        if (document.all("txtSecondNomineeName").value.toString() == "") {
                            sErrMsg = "Nominee 2 Details are Mandatory if Share Percentage Equality is selected";
                            populateErrorTable(sErrMsg);
                        }
                    }

                    //PIN
                    if (document.all("txtNGZIP").value != "") {
                        if (document.all("txtNGZIP").value.toString().trim().length < 6 && PINFlag) {
                            sErrMsg = "FIRST NOMINEE : PIN field must be 6 digit.";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    if (isNaN(document.all("txtNGZIP").value.toString().trim()) && PINFlag) {
                        sErrMsg = "FIRST NOMINEE: Address PIN must be numeric";
                        populateErrorTable(sErrMsg);
                    }
                    else {
                        if (PINFlag) {
                            var i = 0;
                            var strPin = document.all("txtNGZIP").value.toString().trim();
                            for (i = 0; i < strPin.length; i++) {
                                if (isNaN(strPin.charAt(i))) {
                                    sErrMsg = "FIRST NOMINEE: Address PIN must be numeric and a non decimal number";
                                    populateErrorTable(sErrMsg);
                                    break;
                                }
                            }
                        }
                    }

                    if (document.all("txtNGZIP").value.toString() != "") {
                        if (document.all("txtNGZIP").value.toString().substring(0, 1) == "0" && PINFlag) {
                            sErrMsg = "FIRST NOMINEE: PIN should not start with '0'";
                            populateErrorTable(sErrMsg);
                        }
                    }
                // Name -: Nauman shaikh| 20/05/2025|CIRCULAR-0058
                    if (document.all("txtFirstNomineeAadhar").value.toString() == "" && document.all("txtFirstNomineePassport").value.toString() == "" && document.all("txtFirstNomineeDrivingLicense").value.toString() == "" && document.all("txtFirstNomineePan").value.toString() == "") {
                       
                        sErrMsg = "First Nominee: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
                            populateErrorTable(sErrMsg);
                        
                    }
                    if (document.all("txtFirstNomineeMobileNo").value.toString() == "") {

                        sErrMsg = "First Nominee: MobileNo Required";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("txtFirstNomineeEmailId").value.toString() == "" ) {

                        sErrMsg = "First Nominee: Email Id Required";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("ddlFNMCountry").value.toString() == "" || document.all("ddlFNMCountry").value.toString() == "0") {

                        sErrMsg = "First Nominee: Country Required";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("ddlFNMState").value.trim().toString() == "" || document.all("ddlFNMState").value.toString() == "-1"|| document.all("ddlFNMState").value.toString() == "0") {
                        if (document.all("ddlFNMCountry").value == "356") {
                            sErrMsg = "First Nominee: State Required";
                            populateErrorTable(sErrMsg);
                        }
                    }
                     // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94

                    if (document.all("txtFirstNomineeMobileNo").value.length > 10 && document.all("txtFirstNomineeMobileNoISDCode").value == 91) {
                        sErrMsg = "First Nominee :Invalid Mobile No. Please Enter atleast 10 digit mobile no.";
                        populateErrorTable(sErrMsg);

                    }


                    if (document.all("txtFirstNomineeMobileNo").value.toString().trim().length > 0 && document.all("txtFirstNomineeMobileNo").value.toString().trim().length < 10 && document.all("txtFirstNomineeMobileNoISDCode").value == 91) {
                        sErrMsg = "First Nominee : Invalid First Nominee mobile number";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtFirstNomineeMobileNo").value.toString().trim().length > 0 && document.all("txtFirstNomineeMobileNo").value.toString().trim().length >= 10 && document.all("txtFirstNomineeMobileNoISDCode").value == 91) {
                        var sMobFNNo = document.all("txtFirstNomineeMobileNo").value.toString().trim();

                        var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'NSDL');
                        var arr = new Array();
                        var iCnt = 0;

                        if (sMobNumbers != "") {
                            arr = sMobNumbers.split(",");
                            var j = 0;
                            for (j = 0; j < arr.length; j++) {
                                if (arr[j] == sMobFNNo.substring(0, 1)) {

                                    iCnt = 1;
                                }
                            }
                            if (iCnt == 0) {
                                sErrMsg = "First Nominee : Invalid First Nominee mobile number";
                                populateErrorTable(sErrMsg);
                            }
                        }
                    }

                    if (document.all("txtFirstNomineeMobileNoISDCode").value.toString() == "") {

                        sErrMsg = "First Nominee: First Nominee ISD Code Required";
                        populateErrorTable(sErrMsg);

                    }
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //14-11-2014
                if (document.all("txtNGAddress1").value.toString() != "" || document.all("txtNGAddress4").value.toString() != "" || document.all("txtNGZIP").value.toString() != "" || document.all("lstRelation").value.toString() != "-1") {
                    if (document.all("txtNGName").value.toString() == "") {
                        sErrMsg = "FIRST NOMINEE : Name required  ";
                        populateErrorTable(sErrMsg);
                    }
                }
                // if (document.all("optNomineeTable1").checked)
                if (document.all("txtNGName").value.toString() != "") {
                    var FirstNomineeSharePercentage = 0;
                    var SecondNomineeSharePercentage = 0;
                    var ThirdNomineeSharePercentage = 0;
                    if (document.all("chkSharePercentageEqualityFlag").checked == false) {
                        if (document.all("txtFirstNomineeSharePercentage").value > 0)
                            FirstNomineeSharePercentage = document.all("txtFirstNomineeSharePercentage").value;
                        else {
                            sErrMsg = "First Nominee Share Percentage Should Be Greater than Zero";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    //if (document.all("optNomineeTable2").checked)
                    if (document.all("chkSharePercentageEqualityFlag").checked == false) {
                        if (document.all("txtSecondNomineeName").value.toString() != "") {
                            if (document.all("txtSecondNomineeSharePercentage").value > 0)

                                SecondNomineeSharePercentage = document.all("txtSecondNomineeSharePercentage").value;
                            else {
                                sErrMsg = "Second Nominee Share Percentage Should Be Greater than Zero";
                                populateErrorTable(sErrMsg);
                            }
                        }
                    }
                    //if (document.all("optNomineeTable3").checked)
                    if (document.all("chkSharePercentageEqualityFlag").checked == false) {
                        if (document.all("txtThirdNomineeName").value.toString() != "") {
                            if (document.all("txtThirdNomineeSharePercentage").value > 0)
                                ThirdNomineeSharePercentage = document.all("txtThirdNomineeSharePercentage").value;
                            else {
                                sErrMsg = "Third Nominee Share Percentage Should Be Greater than Zero";
                                populateErrorTable(sErrMsg);
                            }
                        }
                    }
                    if (document.all("chkSharePercentageEqualityFlag").checked == false) {
                        //debugger;
                        var FourthNomineeSharePercentage = 0;
                        var FifthNomineeSharePercentage = 0;
                        var SixthNomineeSharePercentage = 0;
                        var SeventhNomineeSharePercentage = 0;
                        var EigthNomineeSharePercentage = 0;
                        var NinthNomineeSharePercentage = 0;
                        var TenthNomineeSharePercentage = 0;

                        // Get the iframe
                        var iframe = document.getElementById("frmAddnNomineeDetls");
                        //alert("Out Iframe");
                        //// Make sure iframe is loaded
                       
                        //    alert("In Iframe");
                            // Access iframe's content
                            var iframeDoc = iframe.contentWindow.document;

                            // Now access hidden field inside xyz.aspx
                            var FourthNomPerc = iframeDoc.getElementById("hdnNominee4SharePercentage");
                            var FifthNomPerc = iframeDoc.getElementById("hdnNominee5SharePercentage");
                            var SixthNomPerc = iframeDoc.getElementById("hdnNominee6SharePercentage");
                            var SeventhNomPerc = iframeDoc.getElementById("hdnNominee7SharePercentage");
                            var EigthNomPerc = iframeDoc.getElementById("hdnNominee8SharePercentage");
                            var NinthNomPerc = iframeDoc.getElementById("hdnNominee9SharePercentage");
                            var TenthNomPerc = iframeDoc.getElementById("hdnNominee10SharePercentage");

                            //alert("hdnNominee4SharePercentage" + FourthNomPerc.value);
                            //alert(FifthNomPerc);
                            //alert(SixthNomPerc);
                            //alert(SeventhNomPerc);
                            //alert(EigthNomPerc);
                            //alert(NinthNomPerc);
                            //alert(TenthNomPerc);

                            if (FourthNomPerc && FourthNomPerc.value && parseFloat(FourthNomPerc.value) > 0) {
                                FourthNomineeSharePercentage = parseFloat(FourthNomPerc.value);
                            }
                            if (FifthNomPerc && FifthNomPerc.value && parseFloat(FifthNomPerc.value) > 0) {
                                FifthNomineeSharePercentage = parseFloat(FifthNomPerc.value);
                            }
                            if (SixthNomPerc && SixthNomPerc.value && parseFloat(SixthNomPerc.value) > 0) {
                                SixthNomineeSharePercentage = parseFloat(SixthNomPerc.value);
                            }
                            if (SeventhNomPerc && SeventhNomPerc.value && parseFloat(SeventhNomPerc.value) > 0) {
                                SeventhNomineeSharePercentage = parseFloat(SeventhNomPerc.value);
                            }
                            if (EigthNomPerc && EigthNomPerc.value && parseFloat(EigthNomPerc.value) > 0) {
                                EigthNomineeSharePercentage = parseFloat(EigthNomPerc.value);
                            }
                            if (NinthNomPerc && NinthNomPerc.value && parseFloat(NinthNomPerc.value) > 0) {
                                NinthNomineeSharePercentage = parseFloat(NinthNomPerc.value);
                            }
                            if (TenthNomPerc && TenthNomPerc.value && parseFloat(TenthNomPerc.value) > 0) {
                                TenthNomineeSharePercentage = parseFloat(TenthNomPerc.value);
                            }
                            
                       
                        //alert(FourthNomineeSharePercentage);
                        var count2 = Number(FirstNomineeSharePercentage) + Number(SecondNomineeSharePercentage) + Number(ThirdNomineeSharePercentage) + Number(FourthNomineeSharePercentage) + Number(FifthNomineeSharePercentage) + Number(SixthNomineeSharePercentage) + Number(SeventhNomineeSharePercentage) + Number(EigthNomineeSharePercentage) + Number(NinthNomineeSharePercentage) + Number(TenthNomineeSharePercentage) ;
                        //var count2 = Number(FirstNomineeSharePercentage) + Number(SecondNomineeSharePercentage) + Number(ThirdNomineeSharePercentage);
                        if (count2 != 100) {
                            sErrMsg = "Total Nominee Share Percentage Should Be 100.Current total : " + count2;
                            populateErrorTable(sErrMsg);
                        }
                    }
                }
                // Validation For Second Nominee Added By Balaji on 06/10/2016
                if (document.all("txtSecondNomineeName").value.toString() != "")
                // if (document.all("optNomineeTable2").checked)
                {
                    // Second Nominee Is Seleceted
                    //PAN

                    if ((document.all("txtSecondNomineeName").value.trim() != "") && ((document.all("txtSecondNomineePan").value != "") && (document.all("txtSecondNomineePan").value.length != 10))) {
                        sErrMsg = "SECOND NOMINEE : Invalid PAN no ";
                        populateErrorTable(sErrMsg);
                    }
                    //Name
                    //  if (document.all("txtSecondNomineeName").value.toString() == "") {
                    //    sErrMsg = "SECOND NOMINEE : Name required ";
                    //    populateErrorTable(sErrMsg);
                    // }
                    //Address 1
                    if (document.all("txtSecondNomineeAddress1").value.toString() == "") {
                        sErrMsg = "SECOND NOMINEE :  Address/Bldg field Required ";
                        populateErrorTable(sErrMsg);
                    }

                    //Relation 	 	
                    if (document.all("ddlSecondNomineeRelationshipCode").value.toString() == "" ||
                        document.all("ddlSecondNomineeRelationshipCode").value.toString() == "-1") {

                        sErrMsg = "SECOND NOMINEE :  Relation required  ";
                        populateErrorTable(sErrMsg);
                    }
                    //Address
                    if (document.all("txtSecondNomineeAddress4").value.toString() == "") {
                        sErrMsg = "SECOND NOMINEE :  City field Required ";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtSecondNomineePin").value.toString() == "") {
                        sErrMsg = "SECOND NOMINEE :  PIN field is required";
                        populateErrorTable(sErrMsg);
                    }
                    //Aadhar

                    Adhar_Valid(document.all("txtSecondNomineeAadhar").value.toString().trim(), "SECOND", false);

                    //Mobile No
                    //if (document.all("ddlSeconfNomineeCountry").value == "356") {
                    //MobileNo_Valid(document.all("txtSecondNomineeMobileNo").value.toString().trim(), "SECOND", false);
                    //}
                    //Client Id

                    ClienId_Valid(document.all("txtSecondNomineeClientId").value.toString().trim(), "SECOND");

                    //Bank Acct No
                    if (document.all("txtSecondNomineeBankCode").value.toString() != "") {
                        if (document.all("txtSecondNomineeBankAcctNo").value.toString() == "") {
                            sErrMsg = "SECOND NOMINEE: Bank Account Number required ";
                            populateErrorTable(sErrMsg);
                        }
                    }

                    //PIN
                    if (document.all("txtSecondNomineePin").value != "") {
                        if (document.all("txtSecondNomineePin").value.toString().trim().length < 6 && PINFlag) {
                            sErrMsg = "SECOND NOMINEE : Address Required atleast 6 Digit PIN field";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    if (isNaN(document.all("txtSecondNomineePin").value.toString().trim()) && PINFlag) {
                        sErrMsg = "SECOND NOMINEE : Address PIN must be numeric";
                        populateErrorTable(sErrMsg);
                    }
                    else {
                        if (PINFlag) {
                            var i = 0;
                            var strPin = document.all("txtSecondNomineePin").value.toString().trim();
                            for (i = 0; i < strPin.length; i++) {
                                if (isNaN(strPin.charAt(i))) {
                                    sErrMsg = "SECOND NOMINEE : Address PIN must be numeric and a non decimal number";
                                    populateErrorTable(sErrMsg);
                                    break;
                                }
                            }
                        }
                    }

                    if (document.all("txtSecondNomineePin").value.toString() != "") {
                        if (document.all("txtSecondNomineePin").value.toString().substring(0, 1) == "0" && PINFlag) {
                            sErrMsg = "SECOND NOMINEE : PIN should not start with '0'";
                            populateErrorTable(sErrMsg);
                        }
                    }


                    if (document.all("chkSecondNomineeIsMinor").checked) {
                        // Second Nominee Is Minor
                        //PAN 
                        if ((document.all("txtSecondMinorNomineeGuardianName").value.trim() != "") && ((document.all("txtSecondMinorNomineeGuardianPan").value != "") && (document.all("txtSecondMinorNomineeGuardianPan").value.length != 10))) {
                            sErrMsg = "SECOND MINOR NOMINEE: Invalid PAN no ";
                            populateErrorTable(sErrMsg);
                        }
                        //Name
                        if (document.all("txtSecondMinorNomineeGuardianName").value.toString() == "") {
                            sErrMsg = "SECOND MINOR NOMINEE : Name required ";
                            populateErrorTable(sErrMsg);
                        }
                        //Address 1
                        if (document.all("txtSecondMinorNomineeGuardianAddr1").value.toString() == "") {
                            sErrMsg = "SECOND MINOR NOMINEE : Address/Bldg field Required ";
                            populateErrorTable(sErrMsg);
                        }


                        //Address
                        if (document.all("txtSecondMinorNomineeGuardianAddr4").value.toString() == "") {
                            sErrMsg = "SECOND MINOR NOMINEE : City field Required";
                            populateErrorTable(sErrMsg);
                        }
                        if (document.all("txtSecondMinorNomineeGuardianPin").value.toString() == "") {
                            sErrMsg = "SECOND MINOR NOMINEE : PIN field is required ";
                            populateErrorTable(sErrMsg);
                        }
                        // Date of Birth
                        var sDate;
                        sDate = document.all("txtSecondNomineeDob").value.toString();
                        if (sDate == "dd/mm/yyyy") {
                            sErrMsg = "SECOND NOMINEE : DOB Required ";
                            populateErrorTable(sErrMsg);
                        } else if (isDate(sDate) == 0) {
                            sErrMsg = "Nominee :  Date Of Birth format";
                            populateErrorTable(sErrMsg);
                        }

                        //Aadhar

                        Adhar_Valid(document.all("txtSecondMinorNomineeGuardianAadhar").value.toString().trim(), "SECOND", true);

                        //Mobile No

                        MobileNo_Valid(document.all("txtSecondMinorNomineeGuardianMobile").value.toString().trim(), "SECOND", true);

                        //PIN
                        if (document.all("txtSecondMinorNomineeGuardianPin").value != "") {
                            if (document.all("txtSecondMinorNomineeGuardianPin").value.toString().trim().length < 6 && PINFlag) {
                                sErrMsg = "SECOND MINOR NOMINEE : Guardian Address Required atleast 6 Digit PIN field";
                                populateErrorTable(sErrMsg);
                            }
                        }
                        if (isNaN(document.all("txtSecondMinorNomineeGuardianPin").value.toString().trim()) && PINFlag) {
                            sErrMsg = "SECOND MINOR NOMINEE : Guardian Address PIN must be numeric";
                            populateErrorTable(sErrMsg);
                        }
                        else {
                            if (PINFlag) {
                                var i = 0;
                                var strPin = document.all("txtSecondMinorNomineeGuardianPin").value.toString().trim();
                                for (i = 0; i < strPin.length; i++) {
                                    if (isNaN(strPin.charAt(i))) {
                                        sErrMsg = "SECOND MINOR NOMINEE : Guardian Address PIN must be numeric and a non decimal number";
                                        populateErrorTable(sErrMsg);
                                        break;
                                    }
                                }
                            }
                        }

                        if (document.all("txtSecondMinorNomineeGuardianPin").value.toString() != "") {
                            if (document.all("txtSecondMinorNomineeGuardianPin").value.toString().substring(0, 1) == "0" && PINFlag) {
                                sErrMsg = "SECOND MINOR NOMINEE : Guardian PIN should not start with '0'";
                                populateErrorTable(sErrMsg);
                            }
                        }

                        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                        if (document.all("ddlSecNomineeGrdCountry").value.toString() == "" || document.all("ddlSecNomineeGrdCountry").value.toString() == "0") {

                            sErrMsg = "SECOND MINOR NOMINEE: Country Required";
                            populateErrorTable(sErrMsg);

                        }
                        if (document.all("ddlSecNomineeGrdState").value.trim().toString() == "" || document.all("ddlSecNomineeGrdState").value.toString() == "-1" || document.all("ddlSecNomineeGrdState").value.toString() == "0") {
                            if (document.all("ddlSecNomineeGrdCountry").value == "356") {
                                sErrMsg = "SECOND MINOR NOMINEE: State Required";
                                populateErrorTable(sErrMsg);
                            }
                        }
                     // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end

                    }
                    if (document.all("txtSecondNomineeDrivingLicense").value.toString() == "" && document.all("txtSecondNomineePassport").value.toString() == "" && document.all("txtSecondNomineeAadhar").value.toString() == "" && document.all("txtSecondNomineePan").value.toString() == "") {

                        sErrMsg = "SECOND NOMINEE: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("txtSecondNomineeMobileNo").value.toString() == "") {

                        sErrMsg = "SECOND NOMINEE: MobileNo Required";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("txtSecondNomineeEmailId").value.toString() == "") {

                        sErrMsg = "SECOND NOMINEE: Email Id Required";
                        populateErrorTable(sErrMsg);

                    }

                    if (document.all("ddlSeconfNomineeCountry").value.toString() == "" || document.all("ddlSeconfNomineeCountry").value.toString() == "0") {
                        sErrMsg = "SECOND NOMINEE: Country Required";
                        populateErrorTable(sErrMsg);
                    }

                      if (document.all("ddlSecondfNomineeState").value.trim().toString() == "" || document.all("ddlSecondfNomineeState").value.toString() == "-1"|| document.all("ddlSecondfNomineeState").value.toString() == "0") {
                          if (document.all("ddlSeconfNomineeCountry").value == "356") {
                              sErrMsg = "SECOND NOMINEE: State Required";
                              populateErrorTable(sErrMsg);
                          }

                      }


                //14-11-2016
                if (document.all("txtSecondNomineeAddress1").value.toString() != "" || document.all("txtSecondNomineeAddress4").value.toString() != "" || document.all("txtSecondNomineePin").value.toString() != "" || document.all("ddlSecondNomineeRelationshipCode").value.toString() != "-1") {

                    if (document.all("txtSecondNomineeName").value.toString() == "") {
                        sErrMsg = "SECOND NOMINEE : Name required ";
                        populateErrorTable(sErrMsg);
                    }
                    }

                // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94


                if (document.all("txtSecondNomineeMobileNo").value.length > 10 && document.all("txtSecondfNomineeISDCode").value == 91) {
                    sErrMsg = "SECOND NOMINEE :Invalid Mobile No. Please Enter atleast 10 digit mobile no.";
                    populateErrorTable(sErrMsg);

                }

                if (document.all("txtSecondNomineeMobileNo").value.toString().trim().length > 0 && document.all("txtSecondNomineeMobileNo").value.toString().trim().length < 10 && document.all("txtSecondfNomineeISDCode").value == 91) {
                    sErrMsg = "SECOND NOMINEE : Invalid Second Nominee mobile number";
                    populateErrorTable(sErrMsg);
                }
                if (document.all("txtSecondNomineeMobileNo").value.toString().trim().length > 0 && document.all("txtSecondNomineeMobileNo").value.toString().trim().length >= 10 && document.all("txtSecondfNomineeISDCode").value == 91) {
                    var sMobSNNo = document.all("txtSecondNomineeMobileNo").value.toString().trim();

                    var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'NSDL');
                    var arr = new Array();
                    var iCnt = 0;

                    if (sMobNumbers != "") {
                        arr = sMobNumbers.split(",");
                        var j = 0;
                        for (j = 0; j < arr.length; j++) {
                            if (arr[j] == sMobSNNo.substring(0, 1)) {

                                iCnt = 1;
                            }
                        }
                        if (iCnt == 0) {
                            sErrMsg = "SECOND NOMINEE: Invalid Second Nominee mobile number";
                            populateErrorTable(sErrMsg);
                        }
                    }
                }

                if (document.all("txtSecondfNomineeISDCode").value.toString() == "") {

                    sErrMsg = "SECOND NOMINEE: Second Nominee ISD Code Required";
                    populateErrorTable(sErrMsg);

                }
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END
                }
                //END
                if (document.all("txtThirdNomineeName").value.toString() != "")
                //if (document.all("optNomineeTable3").checked)
                {
                    // Third Nominee Is Seleceted
                    //PAN 
                    if ((document.all("txtThirdNomineeName").value.trim() != "") && ((document.all("txtThirdNomineePan").value != "") && (document.all("txtThirdNomineePan").value.length != 10))) {
                        sErrMsg = "THIRD NOMINEE: Invalid PAN no ";
                        populateErrorTable(sErrMsg);
                    }
                    //Name
                    //if (document.all("txtThirdNomineeName").value.toString() == "") {
                    ////     sErrMsg = "THIRD NOMINEE : Name required ";
                    //    populateErrorTable(sErrMsg);
                    // }
                    //Address 1
                    if (document.all("txtThirdNomineeAddress1").value.toString() == "") {
                        sErrMsg = "THIRD NOMINEE : Address/Bldg field Required";
                        populateErrorTable(sErrMsg);
                    }

                    //Relation 	 	
                    if (document.all("ddlThirdNomineeRelationshipCode").value.toString() == "" ||
                        document.all("ddlThirdNomineeRelationshipCode").value.toString() == "-1") {

                        sErrMsg = "THIRD NOMINEE : Relation required  ";
                        populateErrorTable(sErrMsg);

                    }
                    //Address
                    if (document.all("txtThirdNomineeAddress4").value.toString() == "") {
                        sErrMsg = "THIRD NOMINEE : City field Required ";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtThirdNomineePin").value.toString() == "") {
                        sErrMsg = "THIRD NOMINEE : PIN field is required";
                        populateErrorTable(sErrMsg);
                    }

                    //Bank Acct No
                    if (document.all("txtThirdNomineeBankCode").value.toString() != "") {
                        if (document.all("txtThirdNomineeBankAcctNo").value.toString() == "") {
                            sErrMsg = "THIRD NOMINEE: Bank Account Number required ";
                            populateErrorTable(sErrMsg);
                        }
                    }

                    //Aadhar

                    Adhar_Valid(document.all("txtThirdNomineeAadhar").value.toString().trim(), "THIRD", false);

                    //Mobile No
                    if (document.all("ddlThirdfNomineeCountry").value == "356") {
                    MobileNo_Valid(document.all("txtThirdNomineeMobileNo").value.toString().trim(), "THIRD", false);
                    } 
                    //Client Id

                    ClienId_Valid(document.all("txtThirdNomineeClientId").value.toString().trim(), "THIRD");

                    //PIN
                    if (document.all("txtThirdNomineePin").value != "") {
                        if (document.all("txtThirdNomineePin").value.toString().trim().length < 6 && PINFlag) {
                            sErrMsg = "THIRD NOMINEE : PIN field must be 6 digit.";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    if (isNaN(document.all("txtThirdNomineePin").value.toString().trim()) && PINFlag) {
                        sErrMsg = "THIRD NOMINEE: Address PIN must be numeric";
                        populateErrorTable(sErrMsg);
                    }
                    else {
                        if (PINFlag) {
                            var i = 0;
                            var strPin = document.all("txtThirdNomineePin").value.toString().trim();
                            for (i = 0; i < strPin.length; i++) {
                                if (isNaN(strPin.charAt(i))) {
                                    sErrMsg = "THIRD NOMINEE: Address PIN must be numeric and a non decimal number";
                                    populateErrorTable(sErrMsg);
                                    break;
                                }
                            }
                        }
                    }

                    if (document.all("txtThirdNomineePin").value.toString() != "") {
                        if (document.all("txtThirdNomineePin").value.toString().substring(0, 1) == "0" && PINFlag) {
                            sErrMsg = "THIRD NOMINEE: PIN should not start with '0'";
                            populateErrorTable(sErrMsg);
                        }
                    }

                    if (document.all("chkThirdNomineeIsMinor").checked) {
                        // Third Nominee Is Minor
                        //PAN 
                        if ((document.all("txtThirdMinorNomineeGuardianName").value.trim() != "") && ((document.all("txtThirdMinorNomineeGuardianPan").value != "") && (document.all("txtThirdMinorNomineeGuardianPan").value.length != 10))) {
                            sErrMsg = "THIRD MINOR NOMINEE : Invalid PAN no ";
                            populateErrorTable(sErrMsg);
                        }
                        //Name
                        if (document.all("txtThirdMinorNomineeGuardianName").value.toString() == "") {
                            sErrMsg = "THIRD MINOR NOMINEE : Name required ";
                            populateErrorTable(sErrMsg);
                        }
                        //Address 1
                        if (document.all("txtThirdMinorNomineeGuardianAddr1").value.toString() == "") {
                            sErrMsg = "THIRD MINOR NOMINEE : Address/Bldg required ";
                            populateErrorTable(sErrMsg);
                        }

                        //Relation 	 	
                        if (document.all("ddlThirdNomineeRelationshipCode").value.toString() == "" ||
                            document.all("ddlThirdNomineeRelationshipCode").value.toString() == "-1") {

                            sErrMsg = "THIRD NOMINEE : Relation required  ";
                            populateErrorTable(sErrMsg);

                        }
                        //Address
                        if (document.all("txtThirdMinorNomineeGuardianAddr4").value.toString() == "") {
                            sErrMsg = "THIRD MINOR NOMINEE : City field Required ";
                            populateErrorTable(sErrMsg);
                        }
                        if (document.all("txtThirdMinorNomineeGuardianPin").value.toString() == "") {
                            sErrMsg = "THIRD MINOR NOMINEE : PIN field is required ";
                            populateErrorTable(sErrMsg);
                        }
                        //DOB
                        var sDate;
                        sDate = document.all("txtThirdNomineeDob").value.toString();
                        if (sDate == "dd/mm/yyyy") {
                            sErrMsg = "THIRD NOMINEE : DOB Required ";
                            populateErrorTable(sErrMsg);
                        } else if (isDate(sDate) == 0) {
                            sErrMsg = "Nominee :  Date Of Birth format";
                            populateErrorTable(sErrMsg);
                        }
                        //Aadhar

                        Adhar_Valid(document.all("txtThirdMinorNomineeGuardianAadhar").value.toString().trim(), "THIRD", true);

                        //Mobile No
                         
                        MobileNo_Valid(document.all("txtThirdMinorNomineeGuardianMobile").value.toString().trim(), "THIRD", true);
                      
                        //PIN
                        if (document.all("txtThirdMinorNomineeGuardianPin").value != "") {
                            if (document.all("txtThirdMinorNomineeGuardianPin").value.toString().trim().length < 6 && PINFlag) {
                                sErrMsg = "THIRD MINOR NOMINEE : PIN field must be 6 digit.";
                                populateErrorTable(sErrMsg);
                            }
                        }
                        if (isNaN(document.all("txtThirdMinorNomineeGuardianPin").value.toString().trim()) && PINFlag) {
                            sErrMsg = "THIRD MINOR NOMINEE: Guardian Address PIN must be numeric";
                            populateErrorTable(sErrMsg);
                        }
                        else {
                            if (PINFlag) {
                                var i = 0;
                                var strPin = document.all("txtThirdMinorNomineeGuardianPin").value.toString().trim();
                                for (i = 0; i < strPin.length; i++) {
                                    if (isNaN(strPin.charAt(i))) {
                                        sErrMsg = "THIRD MINOR NOMINEE : Guardian Address PIN must be numeric and a non decimal number";
                                        populateErrorTable(sErrMsg);
                                        break;
                                    }
                                }
                            }
                        }

                        if (document.all("txtThirdMinorNomineeGuardianPin").value.toString() != "") {
                            if (document.all("txtThirdMinorNomineeGuardianPin").value.toString().substring(0, 1) == "0" && PINFlag) {
                                sErrMsg = "THIRD MINOR NOMINEE : Guardian PIN should not start with '0'";
                                populateErrorTable(sErrMsg);
                            }
                        }

                        // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                        if (document.all("ddlThrdNomineeGrdCountry").value.toString() == "" || document.all("ddlThrdNomineeGrdCountry").value.toString() == "0") {

                            sErrMsg = "THIRD MINOR NOMINEE: Country Required";
                            populateErrorTable(sErrMsg);

                        }
                        if (document.all("ddlThrdNomineeGrdState").value.trim().toString() == "" || document.all("ddlThrdNomineeGrdState").value.toString() == "-1" || document.all("ddlThrdNomineeGrdState").value.toString() == "0") {
                            if (document.all("ddlThrdNomineeGrdCountry").value == "356") {
                                sErrMsg = "THIRD MINOR NOMINEE: State Required";
                                populateErrorTable(sErrMsg);
                            }
                        }
                     // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
                    }
                    /*Name-: Nauman shaikh|19/05/2025|Circular-0058*/
                    if (document.all("txtThirdNomineePan").value.toString() == "" && document.all("txtThirdNomineeAadhar").value.toString() == "" && document.all("txtThirdNomineeDrivingLicense").value.toString() == "" && document.all("txtThirdNomineePassport").value.toString() == "") {

                        sErrMsg = "THIRD NOMINEE: Enter any one of the PAN, Driving License number, Aadhaar ID, or Passport number.";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("txtThirdNomineeMobileNo").value.toString() == "") {

                        sErrMsg = "THIRD NOMINEE: MobileNo Required";
                        populateErrorTable(sErrMsg);

                    }
                    if (document.all("txtThirdNomineeEmailId").value.toString() == "") {

                        sErrMsg = "THIRD NOMINEE: Email Id Required";
                        populateErrorTable(sErrMsg);

                    }

                    if (document.all("ddlThirdfNomineeCountry").value.toString() == "" || document.all("ddlThirdfNomineeCountry").value.toString() == "0") {
                        sErrMsg = "THIRD NOMINEE: Country Required";
                        populateErrorTable(sErrMsg);
                    }

                    if (document.all("ddlThirdfNomineeState").value.trim().toString() == "" || document.all("ddlThirdfNomineeState").value.toString() == "-1"|| document.all("ddlThirdfNomineeState").value.toString() == "0") {
                        if (document.all("ddlThirdfNomineeCountry").value == "356") {
                            sErrMsg = "THIRD NOMINEE: State Required";
                            populateErrorTable(sErrMsg);
                        }
                    }
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
                    if (document.all("txtThirdNomineeMobileNo").value.length > 10 && document.all("txtThirdfNomineeISDCode").value == 91) {
                        sErrMsg = "SECOND NOMINEE :Invalid Mobile No. Please Enter atleast 10 digit mobile no.";
                        populateErrorTable(sErrMsg);

                    }


                    if (document.all("txtThirdNomineeMobileNo").value.toString().trim().length > 0 && document.all("txtThirdNomineeMobileNo").value.toString().trim().length < 10 && document.all("txtThirdfNomineeISDCode").value == 91) {
                        sErrMsg = "THIRD NOMINEE : Invalid Third Nominee mobile number";
                        populateErrorTable(sErrMsg);
                    }
                    if (document.all("txtThirdNomineeMobileNo").value.toString().trim().length > 0 && document.all("txtThirdNomineeMobileNo").value.toString().trim().length >= 10 && document.all("txtThirdfNomineeISDCode").value == 91) {
                        var sMobSNNo = document.all("txtThirdNomineeMobileNo").value.toString().trim();

                        var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'NSDL');
                        var arr = new Array();
                        var iCnt = 0;

                        if (sMobNumbers != "") {
                            arr = sMobNumbers.split(",");
                            var j = 0;
                            for (j = 0; j < arr.length; j++) {
                                if (arr[j] == sMobSNNo.substring(0, 1)) {

                                    iCnt = 1;
                                }
                            }
                            if (iCnt == 0) {
                                sErrMsg = "THIRD NOMINEE: Invalid Third Nominee mobile number";
                                populateErrorTable(sErrMsg);
                            }
                        }
                    }

                    if (document.all("txtThirdfNomineeISDCode").value.toString() == "") {

                        sErrMsg = "THIRD NOMINEE: Third Nominee ISD Code Required";
                        populateErrorTable(sErrMsg);

                    }
                    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 END

                }
                //14-11-2016

                if (document.all("txtThirdNomineeAddress1").value.toString() != "" || document.all("txtThirdNomineeAddress4").value.toString() != "" || document.all("txtThirdNomineePin").value.toString() != "" || document.all("ddlThirdNomineeRelationshipCode").value.toString() != "-1") {

                    if (document.all("txtThirdNomineeName").value.toString() == "") {
                        sErrMsg = "THIRD NOMINEE : Name required ";
                        populateErrorTable(sErrMsg);
                    }
                }
                //END

		        /*  if (document.all("txtNGName").value.toString() != "" || document.all("txtNGAddress2").value.toString() != "" ||
                       document.all("txtNGAddress3").value.toString() != "" || document.all("txtNGAddress4").value.toString() != "" ||
                       document.all("txtNGZIP").value.toString() != "")
                       {
                      if (document.all("txtNGAddress1").value.toString() == "")
                      {
                           sErrMsg = "FIRST NOMINEE : Address/Bldg field Required ";
                           populateErrorTable(sErrMsg);
                       }
           
                   }*/
            }

            // Added on 02-01-2007
            // reason to fix bug # 0003075
            if (sErrMsg == "") {
                var FirstMapinId = document.all("txtFstMapinId").value;
                if (FirstMapinId.trim() != "") {
                    var len = FirstMapinId.length
                    var FirstChar = FirstMapinId.substring(0, 1);
                    //alert("FirstChar:"+FirstChar);
                    var IsFirstCharDigit = isDigit(FirstChar);
                    //alert("IsFirstCharDigit :"+IsFirstCharDigit );
                    var RemainingChar = FirstMapinId.substring(1, len);
                    //alert("RemainingChar:"+RemainingChar);
                    var IsRemainingCharDigit = isPositiveInteger(RemainingChar);
                    //alert("IsRemainingCharDigit :"+IsRemainingCharDigit );

                    var PopUpConfirm = false;
                    if (IsFirstCharDigit == true) {
                        //alert("First Char is Digit");
                        PopUpConfirm = true;
                    }
                    if (IsRemainingCharDigit == false) {
                        //alert("Remaining Char are not digit");
                        PopUpConfirm = true;
                    }
                    if (FirstChar != "A") {
                        //alert("FirstChar is not A");
                        PopUpConfirm = true;
                    }

                    if (PopUpConfirm == true) {
                        var bConfirm;
                        var sMessage;
                        sMessage = "MAPIN Id looks to be invalid.\n Do you want to Continue?";
                        bConfirm = confirm(sMessage);
                        if (bConfirm == false) {
                            return false;
                        }
                        else {
                            return true;
                        }
                    }
                }
            }

            //txtCMICR

		    /*if (document.all("txtBnkMICR").value == "")
            {				
            sErrMsg =  "Financial : MICR No is required";
            populateErrorTable(sErrMsg);		 
            }
            */
            if ((document.all("txtBnkMICR").value.toString().trim().length != 9) && (document.all("txtBnkMICR").value.toString().trim().length != 0)) {
                sErrMsg = "Financial : Invalid MICR Code, should be of 9 digits";
                populateErrorTable(sErrMsg);
            }

            // Financial details  uncommented by ravi as per requirement 

            if (document.all("txtBnkAccntNo").value.toString() == "") {
                sErrMsg = "Financial : Bank account number required";
                populateErrorTable(sErrMsg);
            }
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
            if (document.all("ddlpanflag").value.toString() == "N") {
                sErrMsg = "Financial : Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("ddlPANFlag2ndholder").value.toString() == "N") {
                sErrMsg = "Second Holder : Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("ddlPANFlag3rdholder").value.toString() == "N") {
                sErrMsg = "Third Holder : Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.";
                populateErrorTable(sErrMsg);
            }
           
            // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end
            if (document.all("txtBnkAddress").value.toString() == "") {

                sErrMsg = "Financial : Bank account branch required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("lstBnkAccntType").value.toString() == "0" || document.all("lstBnkAccntType").value.toString() == "-1") {
                sErrMsg = "Financial : Bank account type required";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtBnkAddress4").value.toString() == "") {
                sErrMsg = "Financial : Bank Address required";
                populateErrorTable(sErrMsg);
            }
            //if(document.all("lblClient").innerText !="")
            //{		 				 			
            if (document.all("txtBnkPIN").value.toString() == "") {
                sErrMsg = "Financial : Bank Address PIN required";
                populateErrorTable(sErrMsg);
            }
            //}

            if (document.getElementById("txt1stHldGSTIN").value != "") {
                if ((document.getElementById("txt1stHldGSTIN").value).length != 15) {
                    sErrMsg = "Financial : GSTIN no should be of 15 digit";
                    populateErrorTable(sErrMsg);
                }
            }
            if ((document.getElementById("txt1stHldGSTIN").value != "") && (document.getElementById("txtITPANo").value != "")) {
                var Str = document.getElementById("txt1stHldGSTIN").value;
                var PAN = document.getElementById("txtITPANo").value;
                var Res = Str.substring(2, 12);
                if (Res == PAN) {
                }
                else {
                    sErrMsg = "Financial : PAN No incorporated in GSTIN No does not match with Holder PAN please enter Vallid GSTIN No";
                    populateErrorTable(sErrMsg);
                }
            }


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
            ///  PIN should not start with '0' check addded	

            if (document.all("txtBnkPIN").value.toString() != "") {
                if (document.all("txtBnkPIN").value.toString().substring(0, 1) == "0" && PINFlag) {
                    sErrMsg = "Financial : PIN should not start with '0'";
                    populateErrorTable(sErrMsg);
                }

                if (document.getElementById("txtBnkPIN").value.length < 6 && PINFlag) {
                    sErrMsg = "Financial :  PIN field must be 6 digit.";
                    populateErrorTable(sErrMsg);
                }
            }


            if (document.all("txtLPIN").value.toString() != "") {
                if (document.all("txtLPIN").value.toString().substring(0, 1) == "0" && PINFlag) {
                    sErrMsg = "Local Address: PIN should not start with '0'";
                    populateErrorTable(sErrMsg);
                }
            }
            if (document.all("txtFZIP").value.toString() != "") {
                if (document.all("txtFZIP").value.toString().substring(0, 1) == "0" && PINFlag) {
                    sErrMsg = "Locals/Foreign Address: PIN should not start with '0'";
                    populateErrorTable(sErrMsg);
                }
            }
			/*
            if (document.all("ddlLCountry").value.toString() == "") {
                sErrMsg = "Locals/Foreign Address: Please select Country";
                populateErrorTable(sErrMsg);
            }

            if (document.all("ddlLCountry").value.toString().trim() == "356") {
                if (document.all("ddlLState").value.toString().trim() == "") {
                    sErrMsg = "Address : Local Address State DPM field Required";
                    populateErrorTable(sErrMsg);
                }
            }*/

            if (document.all("txtSecPin").value.toString() != "") {
                if (document.all("txtSecPin").value.toString().substring(0, 1) == "0" && PINFlag) {
                    sErrMsg = "Second Hldr Dtls: PIN should not start with '0'";
                    populateErrorTable(sErrMsg);
                }
            }

            if (document.all("txtThrdPin").value.toString() != "") {
                if (document.all("txtThrdPin").value.toString().substring(0, 1) == "0" && PINFlag) {
                    sErrMsg = "Third Hldr Dtls: PIN should not start with '0'";
                    populateErrorTable(sErrMsg);
                }
            }


            // Email Details validations
            //Below line COmmented to view Email details to all clients	
            //var sEmailSupport=getKeyValueSetting('EMAIL_SUPPORT','NSDL') ;
            var sEmailSupport = "Y";
            if (sEmailSupport == "Y") {
                var strEmailID1 = document.all('txtEmail').value;
                var strEmailID2 = document.all('txtSecEmailId').value;
                var strEmailID3 = document.all('txtTrdEmailId').value;

                if (document.all("lstGroup").value.toString() != "") {
                    if (document.all("lstGroup").value.toString() != "---Select Group---" || document.all("lstReportFormat").value.toString() != "0") {
                        if (strEmailID1 == "" && strEmailID2 == "" && strEmailID3 == "") {
                            sErrMsg = "Address: First holder email id is mandatory for email service";
                            populateErrorTable(sErrMsg);
                        }
                        if (document.all("lstReportFormat").value.toString() == "0") {
                            sErrMsg = "Other Details: Select report format for email service";
                            populateErrorTable(sErrMsg);
                        }
                    }
                }
                if (document.all("lstReportFormat").value.toString() != "0") {
                    if (document.all("lstGroup").value.toString() == "---Select Group---") {
                        sErrMsg = "Other Details: Select email service group";
                        populateErrorTable(sErrMsg);
                    }
                }
            }


            //  Bill Scheme Details
            var strMANDATORYSCHMEATACCTOPEN = getKeyValueSetting('MANDATORYSCHMEATACCTOPEN', 'NSDL');
            if (strMANDATORYSCHMEATACCTOPEN == 'Y') {
                if (document.all("txtBillScheme").value.trim().toString() == "" || document.all("txtBillSchemeDesc").value.trim().toString() == "") {
                    sErrMsg = "Other Details : Bill Scheme Details required.";
                    populateErrorTable(sErrMsg);
                }
            }
            //----------
      
            // Validations fpr PMLA

            if ((document.all("txtPMLARemarks").value.toString().trim().length > 255) && (document.all("txtPMLARemarks").value.toString().trim().length != 0)) {
                sErrMsg = "Other Details: Only 255 characters are allowed in PMLA Remarks";
                populateErrorTable(sErrMsg);
            }

            //Validation for IndusInd Bank Application Form No is Mandatory
            var IsFormMandate = getKeyValueSetting('MANDATORY_APPNO_ACOPEN', 'NSDL');
            if (IsFormMandate == 'Y' && document.getElementById("txtARN").value == "") {
                sErrMsg = "General: From No/Inward Id required.";
                populateErrorTable(sErrMsg);
            }


            //MICR Code Missing
            if (document.all("txtCBankCode").value.toString().trim() == "" && document.all("txtCMICR").value.toString().trim() != "") {

                var MICR = document.all("txtCMICR").value;
                var bConfirmMsg = confirm("Entered MICR code " + MICR + " is missing in Bank Branch Master, Do you want to continue?(Yes/No)");
                if (!bConfirmMsg) {
                    return (false);
                }

            }

           


            // charges bank 
            if (document.all("txtCBankAcctNumber").value != "" ||
                document.all("txtCBankName").value != "" ||
                document.all("lstCBankAccntType").value != "-1") {
                if (document.all("txtCBankAcctNumber").value == "" ||
                    document.all("txtCBankName").value == "" ||
                    document.all("lstCBankAccntType").value == "-1") {
                    sErrMsg = "Other Details : Charge Bank Details incomplete ";
                    populateErrorTable(sErrMsg);
                }
            }

            if ((document.all("txtCMICR").value.toString().trim().length != 9) && (document.all("txtCMICR").value.toString().trim().length != 0)) {
                sErrMsg = "Other Details: Invalid MICR Code, should be of 9 digits";
                populateErrorTable(sErrMsg);
            }

            // charge bank ends 
            //Validation for Estatement
            if ((document.all("ChkEStatement").checked == true) && (document.all("txtEmail").value == "")) {
                sErrMsg = "Other Details: Please Enter first holder Email to Subscribe for E-Statement. ";
                populateErrorTable(sErrMsg);
            }

        }
        //checkDocuments

        var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");

        var chkBoxesValue = document.getElementById("chklstDocumentRecieved").getElementsByTagName("label");

        var length = chkBoxes.length;

        var bProofofIdn = true;
        var bPhotoNomination = true;
        var bAllRecived = true;
        for (var i = 0; i <= 11; i++) {
            //alert(i);
            //alert(chkBoxesValue[i].innerText);

            if (!chkBoxes[i].checked && chkBoxesValue[i].innerText == "Nominee Proof of identity") {
                //alert(1);
                bProofofIdn = false;
            }

            else if (!chkBoxes[i].checked && chkBoxesValue[i].innerText == "Nominee Photograph and Signature") {
                //alert(2);
                bPhotoNomination = false;
            }



        }
/*
        if (document.all("hdnDPID").value == 'IN300159') {

            if (document.all("optNominee").checked) {

                if (document.all("txtNGName").value != "") {

                    if ((document.all("txtFirstNomineePan").value == "") && (document.all("txtFirstNomineeAadhar").value == "") && (document.all("txtFirstNomineeBankAcctNo").value == "") && (document.all("txtFirstNomineeClientId").value == "") && bProofofIdn == false && bPhotoNomination == false) {

                        sErrMsg = "FIRST NOMINEE : Invalid First Nominee details, Please enter atleast PAN or UID or Bank A/c no or Demat A/c no or Nominee Proof of Identity or Nominee Photograph and Signature";
                        populateErrorTable(sErrMsg);


                    }
                }
            }
        }
        if (document.all("hdnDPID").value == 'IN300159') {

            if (document.all("optNominee").checked) {
                if (document.all("txtSecondNomineeName").value != "") {

                    if ((document.all("txtSecondNomineePan").value == "") && (document.all("txtSecondNomineeAadhar").value == "") && (document.all("txtSecondNomineeBankAcctNo").value == "") && (document.all("txtSecondNomineeClientId").value == "") && (bProofofIdn == false) && (bPhotoNomination == false)) {

                        sErrMsg = "SECOND NOMINEE : Invalid Second Nominee details, Please enter atleast PAN or UID or Bank A/c no or Demat A/c no or Nominee Proof of Identity or Nominee Photograph and Signature";
                        populateErrorTable(sErrMsg);


                    }

                }
            }

        }
        if (document.all("hdnDPID").value == 'IN300159') {

            if (document.all("optNominee").checked) {
                if (document.all("txtThirdNomineeName").value != "") {

                    if ((document.all("txtThirdNomineePan").value == "") && (document.all("txtThirdNomineeAadhar").value == "") && (document.all("txtThirdNomineeBankAcctNo").value == "") && (document.all("txtThirdNomineeClientId").value == "") && bProofofIdn == false && bPhotoNomination == false) {

                        sErrMsg = "THIRD NOMINEE : Invalid Third Nominee details, Please enter atleast PAN or UID or Bank A/c no or Demat A/c no or Nominee Proof of Identity or Nominee Photograph and Signature";
                        populateErrorTable(sErrMsg);

                    }

                }
            }

        }*/
        //if(document.all("lstAcctSubType").value != 3 || document.all("lstAccntType").value != 1)
        {
            if (!bAllRecived) {
                //	 commened to display all the warnings in one pop up
                //	var retVal;
                //	retVal = confirm("Documents not submitted, continue saving ");		        
                //	if (!retVal){
                //		return false;
                //}
                warningMsg = warningMsg + "\n" + "All Documents not submitted. \nDo you want to continue?";
            }
        }

        //else
        //{
        //sErrMsg =  "Other Details: Documents are required";
        //	 	populateErrorTable(sErrMsg);		 
        //}	

        //// code to display warnings

        if (warningMsg != "") {
            if (!window.confirm(warningMsg)) {
                warningMsg = "";
                return (false);
            }
        }

        warningMsg = "";

        alert(sErrMsg);

        // check if error return false 						 			
        if (sErrMsg != "") {
            return (false);
        }
        else {
            var strBankAcctCSV = "";
            var strHolderNameCSV = "";

            //if(document.all("txtCBankAcctNumber").value !=  "")
            //{
            var AcctType = document.all("lstCBankAccntType").value;
            strBankAcctCSV = document.all("hdnSelectedItem").value + "," + document.all("txtCBankAcctNumber").value + "," + AcctType + "," + document.all("txtCBankCode").value;

            var PANNo = document.all("txtITPANo").value + "," + document.all("txtSecPAN").value + ", " + document.all("txtTrdPAN").value;
            strHolderNameCSV = document.all("txtName").value + "," + document.all("txtSecHolderName").value + "," + document.all("txtTrdHolderName").value + ",";

            GET_DECRIPTION_FOR_CODE('', 'VALIDATEBANKACCTNO', strBankAcctCSV + "," + PANNo + "," + strHolderNameCSV, 'hdnBankAcctNoChkMsg');

            var sMsg = document.all("hdnBankAcctNoChkMsg").value;
            if (sMsg != "") {
				/*if(sMsg.match("Bank") == null)
	 			{		
	 				populateErrorTable(sMsg);				
					return(false) ;	
	 			}
	 			else
	 			{	 */
                var bConfirm = confirm(sMsg);
                if (!bConfirm) {
                    document.all("cmdSave").style.display = "inline";
                    return (false);
                }
                //	}				 					

            }


            //}

            if ((document.all("txtFstMobileNo").value.length == 10 || document.all("txtFstMobileNo").value.length == 13) && document.all("chkFstSMSFlag").checked == false) {
                var sSMSMsg = "Holder/nominee Details : SMS Flag is not selected for first holder, Do you want to continue?";
                var bConfirmMsg = confirm(sSMSMsg);
                if (!bConfirmMsg) {
                    document.all("cmdSave").style.display = "inline";
                    return (false);
                }
            }
            if ((document.all("txtSecMobileNo").value.length == 10 || document.all("txtFstMobileNo").value.length == 13) && document.all("chkSecSMSFlag").checked == false) {
                var sSMSMsg = "Holder/nominee Details : SMS Flag is not selected for second holder, Do you want to continue?";
                var bConfirmMsg = confirm(sSMSMsg);
                if (!bConfirmMsg) {
                    document.all("cmdSave").style.display = "inline";
                    return (false);
                }
            }
            if ((document.all("txtTrdMobileNo").value.length == 10 || document.all("txtFstMobileNo").value.length == 13) && document.all("chkTrdSMSFlag").checked == false) {
                var sSMSMsg = "Holder/nominee Details : SMS Flag is not selected for third holder, Do you want to continue?";
                var bConfirmMsg = confirm(sSMSMsg);
                if (!bConfirmMsg) {
                    document.all("cmdSave").style.display = "inline";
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
                if (document.all("txtITPANo").value != "") {
                    //First Holder Email
                    if (document.all("chkFstFamilyFlagEmail").checked)
                        FamiliyFlag = "Y";
                    else
                        FamiliyFlag = "N";

                    if (FamiliyFlag == "N") {
                        InputParameters = "EmailId" + "~" + document.all("txtITPANo").value + "~" + document.all("txtEmail").value + "~" + FamiliyFlag + "~" + document.all("ddlFirstHolderEmailRelation").value + "~" + document.all("txtFirstHolderEmailPAN").value;
                        GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;

                        FamilyRelationShipFlag = document.all("ddlFirstHolderEmailRelation").value;
                        if (document.all("txtFirstHolderEmailName").value != "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First Holder Email Family Flag : Invalid Email Relationship details, Family flag is not selected but relationship detail is entered";
                        }
                    }
                    else {
                        FamilyRelationShipFlag = document.all("ddlFirstHolderEmailRelation").value;
                        if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First Holder Email Family Flag : Relationship Flag is mandatory and should not be SELF";
                        }

                        if (document.all("txtFirstHolderEmailName").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First Holder Email Family Flag : Relation Name is mandatory";
                        }

                        if (document.all("txtEmail").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First Holder Email Family Flag is selected hence Email Id is mandatory";
                        }

                    }

                    //First Holder Mobile
                    if (document.all("chkFstFamilyFlagMobile").checked)
                        FamiliyFlag = "Y";
                    else
                        FamiliyFlag = "N";

                    if (FamiliyFlag == "N") {
                        InputParameters = "Mobile" + "~" + document.all("txtITPANo").value + "~" + document.all("txtFstMobileNo").value + "~" + FamiliyFlag + "~" + document.all("ddlFirstHolderMobileRelation").value + "~" + document.all("txtFirstHolderMobilePAN").value;
                        GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;
                    }
                    else {
                        FamilyRelationShipFlag = document.all("ddlFirstHolderMobileRelation").value;
                        if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First Holder Mobile Family Flag : Relationship Flag is mandatory and should not be SELF";
                        }

                        if (document.all("txtFirstHolderMobileName").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First Holder Mobile Family Flag : Relation Name is mandatory";
                        }

                        if (document.all("txtFstMobileNo").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First Holder Mobile Family Flag is selected hence Mobile is mandatory";
                        }

                    }
                }
                if (document.all("txtSecPAN").value != "") {
                    //Second Holder Email
                    if (document.all("chkSecFamilyFlagEmail").checked)
                        FamiliyFlag = "Y";
                    else
                        FamiliyFlag = "N";

                    if (FamiliyFlag == "N") {
                        InputParameters = "EmailId" + "~" + document.all("txtSecPAN").value + "~" + document.all("txtSecEmailId").value + "~" + FamiliyFlag + "~" + document.all("ddlSecondHolderEmailRelation").value + "~" + document.all("txtSecondHolderEmailPAN").value;
                        GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;
                    }
                    else {
                        FamilyRelationShipFlag = "";
                        FamilyRelationShipFlag = document.all("ddlSecondHolderEmailRelation").value;
                        if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second Holder Email Family Flag : Relationship Flag is mandatory and should not be SELF";
                        }

                        if (document.all("txtSecondHolderEmailName").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second Holder Email Family Flag : Relation Name is mandatory";
                        }

                        if (document.all("txtSecEmailId").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second Holder Email Family Flag is selected hence Email Id is mandatory";
                        }



                    }
                    //Second Holder Mobile
                    if (document.all("chkSecFamilyFlagMobile").checked)
                        FamiliyFlag = "Y";
                    else
                        FamiliyFlag = "N";

                    if (FamiliyFlag == "N") {
                        InputParameters = "Mobile" + "~" + document.all("txtSecPAN").value + "~" + document.all("txtSecMobileNo").value + "~" + FamiliyFlag + "~" + document.all("ddlSecondHolderMobileRelation").value + "~" + document.all("txtSecondHolderMobilePAN").value;
                        GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;
                    }
                    else {
                        FamilyRelationShipFlag = "";
                        FamilyRelationShipFlag = document.all("ddlSecondHolderMobileRelation").value;
                        if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second Holder Mobile Family Flag : Relationship Flag is mandatory and should not be SELF";
                        }

                        if (document.all("txtSecondHolderMobileName").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second Holder Mobile Family Flag : Relation Name is mandatory";
                        }

                        if (document.all("txtSecMobileNo").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second Holder Mobile Family Flag is selected hence Mobile is mandatory";
                        }
                    }
                }

                if (document.all("txtTrdPAN").value != "") {
                    //Third Holder Email
                    if (document.all("chkTrdFamilyFlagEmail").checked)
                        FamiliyFlag = "Y";
                    else
                        FamiliyFlag = "N";

                    if (FamiliyFlag == "N") {
                        InputParameters = "EmailId" + "~" + document.all("txtTrdPAN").value + "~" + document.all("txtTrdEmailId").value + "~" + FamiliyFlag + "~" + document.all("ddlThirdHolderEmailRelation").value + "~" + document.all("txtThirdHolderEmailPAN").value;
                        GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;
                    }
                    else {
                        FamilyRelationShipFlag = "";
                        FamilyRelationShipFlag = document.all("ddlThirdHolderEmailRelation").value;
                        if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Third Holder Email Family Flag : Relationship Flag is mandatory and should not be SELF";
                        }

                        if (document.all("txtThirdHolderEmailName").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Third Holder Email Family Flag : Relation Name is mandatory";
                        }

                        if (document.all("txtTrdEmailId").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Third Holder Email Family Flag is selected hence Email Id is mandatory";
                        }
                    }

                    //Third Holder Mobile
                    if (document.all("chkTrdFamilyFlagMobile").checked)
                        FamiliyFlag = "Y";
                    else
                        FamiliyFlag = "N";

                    if (FamiliyFlag == "N") {
                        InputParameters = "Mobile" + "~" + document.all("txtTrdPAN").value + "~" + document.all("txtTrdMobileNo").value + "~" + FamiliyFlag + "~" + document.all("ddlThirdHolderMobileRelation").value + "~" + document.all("txtThirdHolderMobilePAN").value;
                        GET_DECRIPTION_FOR_CODE('', 'VALIDATEDUPLICATEEMAILMOBILE', InputParameters, 'hdnDuplicateEmailMobileMsg');
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + document.all("hdnDuplicateEmailMobileMsg").value;
                    }
                    else {

                        FamilyRelationShipFlag = document.all("ddlThirdHolderMobileRelation").value;
                        if (FamilyRelationShipFlag == "" || FamilyRelationShipFlag == "-") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Third Holder Mobile Family Flag : Relationship Flag is mandatory and should not be SELF";
                        }

                        if (document.all("txtThirdHolderMobileName").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Third Holder Mobile Family Flag : Relation Name is mandatory";
                        }
                        if (document.all("txtTrdMobileNo").value == "") {
                            DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Third Holder Mobile Family Flag is selected hence Mobile is mandatory";
                        }
                    }
                }
                //if(((DuplicateEmailMobileMessages.replace("\n","")).replace("\n","")) == "")
                {
                    var FamilyFlagMobile1 = "N";
                    var FamilyFlagEmail1 = "N";
                    var FamilyFlagMobile2 = "N";
                    var FamilyFlagEmail2 = "N";
                    var FamilyFlagMobile3 = "N";
                    var FamilyFlagEmail3 = "N";

                    var Mobile1 = "";
                    var Email1 = "";
                    var Mobile2 = "";
                    var Email2 = "";
                    var Mobile3 = "";
                    var Email3 = "";

                    if (document.all("chkFstFamilyFlagEmail").checked)
                        FamilyFlagEmail1 = "Y";
                    if (document.all("chkFstFamilyFlagMobile").checked)
                        FamilyFlagMobile1 = "Y";
                    if (document.all("chkSecFamilyFlagEmail").checked)
                        FamilyFlagEmail2 = "Y";
                    if (document.all("chkSecFamilyFlagMobile").checked)
                        FamilyFlagMobile2 = "Y";
                    if (document.all("chkTrdFamilyFlagEmail").checked)
                        FamilyFlagEmail3 = "Y";
                    if (document.all("chkTrdFamilyFlagMobile").checked)
                        FamilyFlagMobile3 = "Y";

                    Email1 = document.all("txtEmail").value;
                    Mobile1 = document.all("txtFstMobileNo").value;

                    Email2 = document.all("txtSecEmailId").value;
                    Mobile2 = document.all("txtSecMobileNo").value;

                    Email3 = document.all("txtTrdEmailId").value;
                    Mobile3 = document.all("txtTrdMobileNo").value;

                    if ((Mobile1 == Mobile2) && (FamilyFlagMobile1 == FamilyFlagMobile2) && (FamilyFlagMobile1 == "N") && (Mobile1 != "")) {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First and Second Holder Mobile number is same, please correct or select family flag";
                    }
                    if ((Mobile1 == Mobile3) && (FamilyFlagMobile1 == FamilyFlagMobile3) && (FamilyFlagMobile1 == "N") && (Mobile1 != "")) {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First and Third Holder Mobile number is same, please correct or select family flag";
                    }
                    if ((Mobile2 == Mobile3) && (FamilyFlagMobile2 == FamilyFlagMobile3) && (FamilyFlagMobile2 == "N") && (Mobile2 != "")) {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second and Third Holder Mobile number is same, please correct or select family flag";
                    }

                    if ((Email1 == Email2) && (FamilyFlagEmail1 == FamilyFlagEmail2) && (FamilyFlagEmail1 == "N") && (Email1 != "")) {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First and Second Holder Email Id is same, please correct or select family flag";
                    }
                    if ((Email1 == Email3) && (FamilyFlagEmail1 == FamilyFlagEmail3) && (FamilyFlagEmail1 == "N") && (Email1 != "")) {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "First and Third Holder Email Id is same, please correct or select family flag";
                    }
                    if ((Email2 == Email3) && (FamilyFlagEmail2 == FamilyFlagEmail3) && (FamilyFlagEmail2 == "N") && (Email2 != "")) {
                        DuplicateEmailMobileMessages = DuplicateEmailMobileMessages + "\n" + "Second and Third Holder Email Id is same, please correct or select family flag";
                    }
                }

                if ((DuplicateEmailMobileMessages.length) > 10) {

                    var bConfirmMsg = confirm(DuplicateEmailMobileMessages);
                    if (!bConfirmMsg) {
                        populateErrorTable(DuplicateEmailMobileMessages);
                        document.all("cmdSave").style.display = "inline";
                        return (false);
                    }
                    else {
                        return (true);
                    }
                    //populateErrorTable(DuplicateEmailMobileMessages);
                    //document.all("cmdSave").style.display="inline";	
                    //return (false);
                }
            }
            // //ManojK | 28th Nov 2025 | 10 Nominee incapacitation fields validation
            //if (document.all("TxtIncapacitationLmt").value.toString() == "" && document.all("txtIncapacitationPerc").value.toString() == "") {
            //    sErrMsg = "General : Eighter Incapacitation Limit or Incapacitation percentage is required.";
            //    populateErrorTable(sErrMsg);
            //}
            return (true);
        }

       


    }
    catch (ex) {
        alert(ex.message);
        return (false);
    }
}

function getDateDiff(fromdt, todt) {
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "getDateDiff";

    var one_day = 1000 * 60 * 60 * 24;

    // Convert both dates to milliseconds
    var from = convertToDate(fromdt).getTime();
    var to = convertToDate(todt).getTime();

    // Calculate the difference in milliseconds
    var difference_ms = to - from;

    // Convert back to days and return
    return Math.round(difference_ms / one_day);
}

function HolderNameCheck(strName) {
    ErrorHandlerPageName = "NSDL/Scripts/IndividualAccnt.js";
    ErrorHandlerFunctionName = "HolderNameCheck";

    var bValid = true;
    var i;
    for (i = 0; i < strName.length; ++i) {
        strName = strName.replace(" ", "");
        strName = strName.replace("(", "");
        strName = strName.replace(")", "");
        strName = strName.replace(".", "");
    }
    if (strName.match("HUF") == "HUF") {
        bValid = confirm("Holder Name contains the string 'HUF', Please confirm whether Holder Name is correct or not?");
    }

    return bValid;
}

function parseDate(dateString) {
    // Split the date string by slash (assuming format MM/DD/YYYY)
    var parts = dateString.split('/');
    if (parts.length === 3) {
        // Return a Date object using ISO format
        return new Date(parts[0],parts[2],parts[1] - 1); // Month is zero-based (0 = January)
    }
    return new Date(dateString); // Fallback to normal parsing if the format is not MM/DD/YYYY
}
 
function areDatesNotEqual(date1, date2, mode) {
    // Parse the dates
    var d1 = parseDate(date1);
    var d2 = parseDate(date2);
 
    // Validate dates
    if (isNaN(d1.getTime()) || isNaN(d2.getTime())) {
        return false; // Consider invalid dates as not equal
    }
 
    // Compare year, month, and day for inequality
    if (mode === "Equal") {
        // Return true if the dates are not equal
        return (
            d1.getFullYear() !== d2.getFullYear() ||
            d1.getMonth() !== d2.getMonth() ||
            d1.getDate() !== d2.getDate()
        );
    } else {
        // Check if d1 is greater than d2
        if (
            d1.getFullYear() >= d2.getFullYear() ||
            (d1.getFullYear() === d2.getFullYear() && d1.getMonth() >= d2.getMonth()) ||
            (d1.getFullYear() === d2.getFullYear() && d1.getMonth() === d2.getMonth() && d1.getDate() >= d2.getDate())
        ) {
            return false; // d1 is greater than d2, return false
        }
        // Otherwise, return true (d1 is not greater than d2 and is not equal)
        return true;
    }
}

/*function ltrim(str) 
	{ 
		for(var k = 0; k &lt; str.length &amp;&amp; isWhitespace(str.charAt(k)); k++);
		return str.substring(k, str.length);
	}
function rtrim(str) 
	{
		for(var j=str.length-1; j&gt;=0 &amp;&amp; isWhitespace(str.charAt(j)) ; j--) ;
		return str.substring(0,j+1);
	}
function trim(str) {
	return ltrim(rtrim(str));
}
function isWhitespace(charToCheck) {
	var whitespaceChars = " \t\n\r\f";
	return (whitespaceChars.indexOf(charToCheck) != -1);
}*/

