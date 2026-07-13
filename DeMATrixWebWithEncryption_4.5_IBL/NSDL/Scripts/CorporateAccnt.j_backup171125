var BENE_TYPE_FII = 3;
var BENE_TYPE_NRI = 4;
var BENE_TYPE_FN = 7;

// Function adds a bunch of event handlers to every element in a form.
// It doesn't bother checking to see if the element supports the event handler,
// it just adds them all.  Note that the event handlers 
///Handler classifies each document 
///element in  STRING , NUMERIC  & DATE FIELD
function eventHandler(type, maskChars) {
    ErrorHandlerPageName = "NSDL/Scripts/CorporateAccnt.js";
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
                if (maskChars.length > 0)
                    mask(maskChars);
            }
            else {// invalid character
                event.keyCode = 0;
            }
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
        case "EMAIL":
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
        //Added by Kajal on 27/06/2017 for GSTIN Number Masking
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
    ErrorHandlerPageName = "NSDL/Scripts/CorporateAccnt.js";
    ErrorHandlerFunctionName = "mask";

    var i;
    for (i = 0; i < maskArray.length; ++i) {
        if (maskArray.charCodeAt(i) == event.keyCode) {
            event.keyCode = 0;
        }
    }

}

function ValidateName(sName) {
    ErrorHandlerPageName = "NSDL/Scripts/CorporateAccnt.js";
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

function addhandlers(f) {
    ErrorHandlerPageName = "NSDL/Scripts/CorporateAccnt.js";
    ErrorHandlerFunctionName = "addhandlers";

    for (var i = 0; i < f.length; i++) {
        var e = f[i];
        // check for text field 
        if (e.tagName.toUpperCase() != "INPUT" && e.tagName.toUpperCase() != "TEXTAREA") {
            continue;
        }
        // Dates        
        if (e.name == "txtAcctOpeningDate" ||
            e.name == "txtRBIApprovalDate" ||
            e.name == "txtSIExecDate" || e.name == "txtNetWorthDt" || e.name == "txtDtInception") {
            //e.onkeypress = new Function ("eventHandler('DATE','')") ;									
            e.onkeydown = new Function("date_onkeydown();");
            continue;
        }
        // numbers         
        else if (e.name == "txtPDFees" ||
            e.name == "txtPDDepositAmt" ||
            e.name == "txtPDCash" ||
            e.name == "txtPDChequeAmount" ||
            e.name == "txtAadharIdFirstHolder"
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
            e.name == "txtGroup" ||
            e.name == "hdnGroupId" ||
            e.name == "txtIntroducerRefID" ||
            e.name == "txtBranchCode" ||
            e.name == "txtPoaId"
        ) {
            e.onkeypress = new Function("eventHandler('NUMBER','.')");
            continue;
        }
        // PAN Number	
        else if (e.name == "txtITPANo" ||
            e.name == "txtITPANo1" ||
            e.name == "txtSecPAN" ||
            e.name == "txtTrdPAN" ||
            e.name == "txtFirstHolderMobilePAN" ||
            e.name == "txtFirstHolderEmailPAN" ||
            e.name == "txtAOPPan") {
            e.onkeypress = new Function("eventHandler('PAN','')");
            continue;

        }
        else if (e.name == "txtGSTIN") {
            e.onkeypress = new Function("eventHandler('GSTIN','')");
            continue;
        }
        else if (e.name == "txtShortName") {
            var genericMask = "!@#$%^&*_\\'{}\\\\[]<>?+=|\"";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }

        else if (e.name == "txtPMLARemarks") {
            var genericMask = "!@#$%^&*_\\'{}\\\<>[]?+=|\"";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");

            continue;
        }

        else if (e.name == "txtFPhone" ||
            e.name == "txtCPhone" ||
            e.name == "txtFFax" ||
            e.name == "txtLFax" ||
            e.name == "txtLPhone") {
            var genericMask = "\\\\!#$%^&*\\';:{}[]<>?+=|\"";
            e.onkeypress = new Function("eventHandler('PHONE','" + genericMask + "');");
            continue;
        }

        else if (e.name == "txtBnkAddress" ||
            e.name == "txtBnkAddress2" ||
            e.name == "txtBnkAddress3" ||
            e.name == "txtBnkAddress4" ||
            e.name == "txtNGAddress1" ||
            e.name == "txtNGAddress2" ||
            e.name == "txtNGAddress3" ||
            e.name == "txtNGAddress4" ||
            e.name == "txtCAddress1" ||
            e.name == "txtCAddress2" ||
            e.name == "txtCAddress3" ||
            e.name == "txtCAddress4" ||
            e.name == "txtLAddress1" ||
            e.name == "txtLAddress2" ||
            e.name == "txtLAddress3" ||
            e.name == "txtLAddress4") {
            var genericMask = "!#$%&;:~*\{}\\>=";
            e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
            continue;
        }

        else if (e.name == "txtEmail" || e.name == "txtAlternateEmail") {
            var genericMask = " !#$%^&*\\'{}<>[]-?+=|/\"";
            e.onkeypress = new Function("eventHandler('EMAIL','" + genericMask + "');");

            if (e.name == "txtEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtEmail'),document.all('txtEmail').value)");
            if (e.name == "txtSecEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtSecEmailId'),document.all('txtSecEmailId').value)");
            if (e.name == "txtTrdEmailId")
                e.onblur = new Function("ValidateEmailId(document.all('txtTrdEmailId'),document.all('txtTrdEmailId').value)");
            if (e.name == "txtAlternateEmail")
                e.onblur = new Function("ValidateEmailId(document.all('txtAlternateEmail'),document.all('txtAlternateEmail').value)");

            continue;
        }
        else if ((e.name == "txtCBankAcctNumber")) {
            var genericMask = "`!#$%&;:~*^()/+_-[]\{}\\<>,.=?@";
            e.onkeypress = new Function("eventHandler('STRING','" + (genericMask + '"') + "');");
            continue;
        }
        else if ((e.name == "txtNatureOfBusiness")) {
            var genericMask = "`\\'!#$%&~*^()+_-[]/\{}\\<>|=?@";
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


function ValidateEmailId(Ctrl, sEmailId) {
    ErrorHandlerPageName = "NSDL/Scripts/CorporateAccnt.js";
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

// Activate our form by adding all possible event handlers!
function validateEntryForm() {
    ErrorHandlerPageName = "NSDL/Scripts/CorporateAccnt.js";
    ErrorHandlerFunctionName = "validateEntryForm";

    var sErrMsg = "";
    clearErrorTable();

    //1 MINIMUM REQUIRED FIELDS 
    //---------------------------------------
    // Client's name 
    if (document.all("txtName").value.toString() == "") {
        sErrMsg = "General : Name required";
        populateErrorTable(sErrMsg);
    }
    //174 police circular
    if (document.all("chkPMSClientAccFlage").checked == true && document.all("txtPMSSEBIRegNo").value.trim() == "") {
        sErrMsg = "General : PMS SEBI Registration No required";
        populateErrorTable(sErrMsg);
    }
    // Short Name 	 			
    if (document.all("txtShortName").value.toString() == "") {
        sErrMsg = "General : Short name required ";
        populateErrorTable(sErrMsg);
    }
    if (((document.all("txtITPANo").value == "") || (document.all("txtITPANo").value.length != 10))) {
        sErrMsg = "Financial : Invalid PAN No for First Holder";
        populateErrorTable(sErrMsg);
    }
    if (document.all("lstFinancialStatus").value.toString() == "--Select--") {
        sErrMsg = "General : Financial status required ";
        populateErrorTable(sErrMsg);
    }


    else if (document.all("txtITPANo").value != "") {
        var strPANDtls = document.all("txtITPANo").value.substring(3, 4);
        var sAcctType = document.all("lstAccntType").value;
		/*
			C— Company
			P— Person //For Individual 
			H— HUF(Hindu Undivided Family) //for Indivisual
			F— Firm
			A— Association of Persons (AOP)
			T— AOP (Trust)
			B— Body of Individuals (BOI)
			L— Local Authority
			J— Artificial Judicial Person
			G— Government
		*/
        if (sAcctType == "9") {
            if (strPANDtls != "T") {
                sErrMsg = "Financial Details :  Invalid PAN No, For Corporate Account (Trust) fourth character in PAN No. should be 'T'";
                populateErrorTable(sErrMsg);
            }
        }
        else {
            if (strPANDtls != "C" && strPANDtls != "A" && strPANDtls != "F" && strPANDtls != "B" && strPANDtls != "L" && strPANDtls != "J" && strPANDtls != "G" && strPANDtls != "T") {
                sErrMsg = "Financial Details :  Invalid PAN No, For Corporate Account fourth character in PAN No. should be 'C','A','F','B','L','J','T' or 'G'";
                populateErrorTable(sErrMsg);
            }
        }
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
    if (!document.all("chkRegisterOnly").checked) {
        if (document.all("hdnInwardMandetory").value.toString() == "Y") {
            if (document.all("txtARN").value == "") {
                sErrMsg = "General : Document Inward Id required.";
                populateErrorTable(sErrMsg);
            }
        }
        //General : Account type , Account sub-type 
        if (document.all("lstAccntType").value.toString() == ""
            || document.all("lstAcctSubType").value.toString() == "") {
            sErrMsg = "General : Account type required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtBranchCode").value.toString() == "") {
            sErrMsg = "General : Branch required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("ddlGIncomeRange").value.toString() == 0) {
            sErrMsg = "General : Gross Annual Income Range Required";
            populateErrorTable(sErrMsg);
        }

        //SiddheshG|17072025 | NSDL AOP circular
        if (document.getElementById("lstAccntType") != null) {
            var acctTypeValue = document.getElementById("lstAccntType").options[document.getElementById("lstAccntType").selectedIndex].value;

            // 22 = AOP Account Type
            if (acctTypeValue === "22") {
                var aopName = document.all("txtAOPName").value.trim();
                var aopPan = document.all("txtAOPPan").value.trim();

                if (aopName === "") {
                    sErrMsg = "General : Please enter Name of Principal Officer";
                    populateErrorTable(sErrMsg);

                }

                if (aopPan === "" || aopPan.length !== 10) {
                    sErrMsg = "General : Invalid PAN No for Principal Officer";
                    populateErrorTable(sErrMsg);

                }
            }
        }

    //SiddheshG|17072025 | NSDL AOP circular - END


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

        var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS', 'NSDL');

        if ((document.all("txtNatureOfBusiness").value.trim().toString() == "") && (sMANDATORY_FIU_FIELDS == 'Y')) {
            if (document.all("lblClient").innerText == "") {
                sErrMsg = "General : Nature Of Business required";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("lstFinancialStatus").value.toString() == "") {
            sErrMsg = "General : Financial Status required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("lstAccntType").value == 8) {
            if (document.all("lstAcctSubType").value == 0) {
                sErrMsg = "General : Invalid Account Sub Type";
                populateErrorTable(sErrMsg);
                //alert("Invalid Account SubType");
                //document.all("lstAccntType").value  = 8;
                //document.all("lstAcctSubType").value  = 0;
                //return false;
            }
        }
        if (!document.all("chkFirstEmailRTA").checked && document.all("txtEmail").value.trim() == "") {
            var sErrMsg = "Address : Email is mandatory if No Email Download To RTA is not selected."
            populateErrorTable(sErrMsg);
        }

        if (document.all("chkBSDA").checked && document.all("txtFstMobileNo").value == "") {
            var sErrMsg = "General : Mobile number is mandatory for BSDA clients."
            populateErrorTable(sErrMsg);
        }

        if (document.all("chkBSDA").checked && !document.all("chkFstSMSFlag").checked) {
            var sErrMsg = "General : SMS flag is mandatory for BSDA clients."
            populateErrorTable(sErrMsg);
        }



        //alert(document.all("lstAccntType").value);
        //alert(document.all("lstAcctSubType").value);
        /*	if(document.all("lstAccntType").value==10 && document.all("lstAcctSubType").value==1 )
            {
                if(document.all("txtRBIApprovalDate").value=="" || document.all("txtRBIApprovalDate").value=="dd/mm/yyyy")
                {
                    sErrMsg =  "Financial : RBI Approval date required";
                        populateErrorTable(sErrMsg);
                }
            	
                if(document.all("txtRBIRefNo").value=="")
                {
                    sErrMsg =  "Financial :  RBI reference number required";
                        populateErrorTable(sErrMsg);
                }
        	
            }
            */
        var skillsSelect = document.getElementById("lstAcctSubType");
        var PINFlag = true;
        if (skillsSelect.options.length > 0) {
            var selectedText = skillsSelect.options[skillsSelect.selectedIndex].text;
            if (selectedText.indexOf('FI') >= 0 || selectedText.indexOf('Foreign') >= 0) {
                PINFlag = false;
            }
        }
        if (document.all("lstAccntType").value == 5 && document.all("lstAcctSubType").value == 2) {
            if (document.all("txtRBIApprovalDate").value == "" || document.all("txtRBIApprovalDate").value == "dd/mm/yyyy") {
                sErrMsg = "Financial : RBI/IRDA Approval date required";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtRBIRefNo").value == "") {
                sErrMsg = "Financial : RBI/IRDA reference number required";
                populateErrorTable(sErrMsg);
            }
        }

        //added by kajal on 19/ 02 / 2018
        var AcctType = document.all("lstAccntType").value;
        var SubAcctType = document.all("lstAcctSubType").value;

        if ((AcctType === "5" && (SubAcctType === "31" || SubAcctType === "32" || SubAcctType === "35" || SubAcctType === "36")) || (AcctType === "18" && (SubAcctType === "3" || SubAcctType === "4"))) {
            if (document.all("txtContactPerson").value.toString() === "") {
                sErrMsg = "Correspondence Address : Contact person name required ";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtCAddress1").value.toString() === "") {
                sErrMsg = "Correspondence Address : Address/Bldg Missing.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtCAddress4").value.toString() === "") {
                sErrMsg = "Correspondence Address : City Missing.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("ddlCState").value.toString() === "") {
                sErrMsg = "Correspondence Address : State Missing.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtCPIN").value.toString() === "") {
                sErrMsg = "Correspondence Address : Pin required ";
                populateErrorTable(sErrMsg);
            }
        }

        if ((AcctType === "5" && (SubAcctType == "31" || SubAcctType == "32" || SubAcctType === "11" || SubAcctType === "15" || SubAcctType === "35" || SubAcctType === "36" || SubAcctType === "2" || SubAcctType === "13" || SubAcctType === "14"))
            || (AcctType === "18" && (SubAcctType === "3" || SubAcctType === "4" || SubAcctType === "6"))) {
            if (document.all("txtRBIRefNo").value.toString() === "") {
                sErrMsg = "Financial : RBI/IRDA reference number required ";
                populateErrorTable(sErrMsg);
            }
            // RBI approval date  			
            var sdate = document.all("txtRBIApprovalDate").value.toString();
            if (sdate === "dd/mm/yyyy") {
                sErrMsg = "Financial :  RBI/IRDA Approval date required ";
                populateErrorTable(sErrMsg);
            }
        }
        //end


        /*if(document.all("lstAccntType").value == 5 && document.all("lstAcctSubType").value == 11)
        {
            if(document.all("txtRBIRefNo").value == "")
            {
                sErrMsg =  "Financial : RBI Reference No Missing";
                    populateErrorTable(sErrMsg);
            }
            if(document.all("txtRBIApprovalDate").value == "dd/mm/yyyy" || document.all("txtRBIApprovalDate").value == "")
            {
                sErrMsg =  "Financial : RBI Approval Date Missing";
                    populateErrorTable(sErrMsg);
            }
        }*/

        if (((document.all("txtSecHolderName").value.trim() != "") && ((document.all("txtSecPAN").value == "") || (document.all("txtSecPAN").value.length != 10)))) {
            sErrMsg = "Financial :  Invalid PAN No for Second Holder";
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


        if (((trim(document.all("txtTrdHolderName").value) != "") && ((document.all("txtTrdPAN").value == "") || (document.all("txtTrdPAN").value.length != 10)))) {
            sErrMsg = "Financial :  Invalid PAN No for Third Holder";
            populateErrorTable(sErrMsg);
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

        if ((document.all("lstAccntType").value == 3 || document.all("lstAccntType").value == 14 || document.all("lstAccntType").value == 15)) {            

            if (document.all("txtSebiRegNo").value.trim() == "") {
                sErrMsg = "Financial :  SEBI Registration No.is required.";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtSebiRegNo").value.trim() != "") {
                if (document.all("txtSebiRegNo").value.length != 14) {
                    sErrMsg = "Financial : Please Enter only 14 digit SEBI Registration No.";
                    populateErrorTable(sErrMsg);
                }
            }
        }

        //2 CHECK FIELD FORMATS & RULES
        //--------------------------------------		
        // check if payment details are blank 


        //1. Payment details 	  			 		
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
        //2. If type is NRI or Foreign National check for credentials 
        if (document.all("lstAccntType").value == BENE_TYPE_FII) {
            // RBI reference number  
            if (document.all("txtRBIRefNo").value.toString() == "") {
                sErrMsg = "Financial : RBI/IRDA reference number required ";
                populateErrorTable(sErrMsg);
            }
            // RBI approval date  			
            var sdate = document.all("txtRBIApprovalDate").value.toString();
            if (sdate == "dd/mm/yyyy") {
                sErrMsg = "Financial :  RBI/IRDA Approval date required ";
                populateErrorTable(sErrMsg);
            }
            // foreign address no idea 
        }

        // RBI Approval date format 
        var sdate = document.all("txtRBIApprovalDate").value.toString();
        if (sdate != "dd/mm/yyyy") {
            if (isDate(sdate) == 0) {
                sErrMsg = "Financial :  RBI/IRDA Approval date invalid Format ";
                populateErrorTable(sErrMsg);
            }
            else {
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var ExecutionDate = document.all("txtRBIApprovalDate").value;

                if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(ExecutionDate, BusinessDate);
                    if (!retValCompare) {
                        sErrMsg = "Financial : RBI/IRDA Approval Date must be less or equal to Business Date.";
                        populateErrorTable(sErrMsg);
                    }
                }
            }
        }
        // signatory table 		
        var strSignatoriesValidation = "";
        strSignatoriesValidation = getKeyValueSetting('IsSignatoryMandetoryForAcctOpen', 'NSDL');
        var cnt = document.getElementsByName("txtReference").length;
        //alert("cnt: "+cnt);
        if (cnt < 1) {
            if (document.all("hdnClientId").value == "" && document.all("hdnClientMode").value != "37_EXST") {
                if (strSignatoriesValidation == "N") {
                }
                else if (strSignatoriesValidation == "Y") {
                    var sAcctType = document.all("lstAccntType").value;
                    if (sAcctType != "9") {
                        sErrMsg = "Signatory : There Should be atleast 1 References specified.";
                        populateErrorTable(sErrMsg);
                    }
                }
            }
        }
        if (cnt > 10) {
            sErrMsg = "Signatory : Cannot enter more than 10 References.";
            populateErrorTable(sErrMsg);
        }
        if (document.all("hdnDPMVersion").value == "12.0") {
            if (document.getElementsByName("txtReference").length != 0) {
                var Reference;
                Reference = document.getElementsByName("txtReference");
                var SigReference;
                SigReference = document.getElementsByName("txtSigReference");

                var count = document.getElementsByName("txtReference").length
                for (var i = 0; i < count; i++) {
                    if (Reference.item(i).value == "" && SigReference.item(i).value == "") {
                        sErrMsg = "Signatory : Signatory Id or Reference missing";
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
                    sErrMsg = "Signatory :  Name required ";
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
                    sErrMsg = "Signatory : Category required ";
                    populateErrorTable(sErrMsg);
                    break;
                }
                else {
                    if (CategoryText.item(i).value == "1st Holder Authorised signaroty")
                        iFirstHldrAuthSignCnt++;
                    else if (CategoryText.item(i).value == "2nd Holder Authorised signaroty")
                        iSecondHldrAuthSignCnt++;
                    else if (CategoryText.item(i).value == "3rd Holder Authorised signaroty")
                        iThirdHldrAuthSignCnt++;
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
            var iSecondHldrAuthSignCnt = 0;
            var iThirdHldrAuthSignCnt = 0;

            for (var i = 0; i < count; i++) {
                if (CategoryText.item(i).value != "") {
                    if (CategoryText.item(i).value == "1st Holder Authorised signaroty")
                        iFirstHldrAuthSignCnt++;
                    else if (CategoryText.item(i).value == "2nd Holder Authorised signaroty" || CategoryText.item(i).value.trim() == "2nd  Holder Authorised signaroty")
                        iSecondHldrAuthSignCnt++;
                    else if (CategoryText.item(i).value == "3rd Holder Authorised signaroty")
                        iThirdHldrAuthSignCnt++;
                }

            }

            if (iFirstHldrAuthSignCnt > 0 && document.all("chkFirstHolderAuthFlag").checked == false) {
                sErrMsg = "Signatory : If first holder auth siganotory details are provided then auth flag for first holder must be selected ";
                populateErrorTable(sErrMsg);
            }
            if (iSecondHldrAuthSignCnt > 0 && document.all("chkSecondHolderAuthFlag").checked == false) {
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




        //Addresses 					 				 		
        if (document.all("txtLAddress1").value.toString() == "") {
            sErrMsg = "Address : Local Address Required Address/Street field";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtLAddress4").value.toString() == "") {
            sErrMsg = "Address : Local Address Required City/State field";
            populateErrorTable(sErrMsg);
        }
        //Validation For state Code DPM 7.5 Cicular
        //if (document.all("ddlDState").value.toString() == "25") {
        //    sErrMsg = "Address : Local Address Invalid state code, Please select valid state code";
        //    populateErrorTable(sErrMsg);
        //}

        /*
        if (document.all("ddlLCountry").value.toString().trim() == "") {
            sErrMsg = "Address : Please select Local Address Country";
            populateErrorTable(sErrMsg);
        }
        if (document.all("ddlLCountry").value.toString().trim() == "356") {
            if (document.all("ddlDState").value.toString().trim() == "") {
                sErrMsg = "Address : Local Address State DPM field Required";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("ddlCCountry").value.toString().trim() == "") {
            sErrMsg = "Correspondence Address : Please select Country";
            populateErrorTable(sErrMsg);
        }
        if (document.all("ddlCCountry").value.toString().trim() == "356") {
            if (document.all("ddlDState1").value.toString().trim() == "") {
                sErrMsg = "Correspondence Address : Correspondence Address State DPM field Required";
                populateErrorTable(sErrMsg);
            }
        }*/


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

                    var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    var retValComparePOA = compareDates(POABusinessDate, CreationDate);
                    /*if(!retValComparePOA)
                    {
                        sErrMsg =  "POA Details : Effective From date should be equal to or greater than business date for Row No : " + (i + 1);
                            populateErrorTable(sErrMsg);
                    }*/
                }

                if (DeactivationDate != "dd/mm/yyyy") {

                    if (isDate(DeactivationDate) == 0) {

                        sErrMsg = "POA Details : Invalid Effective To Date for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);

                    }
                }
                if (CreationDate == "dd/mm/yyyy") {
                    sErrMsg = "POA Details : Creation Date not mentioned for Row No : " + (i + 1);
                    populateErrorTable(sErrMsg);
                }

                if (CreationDate == "dd/mm/yyyy" && (DeactivationDate != "dd/mm/yyyy" && isDate(DeactivationDate) != 0)) {
                    sErrMsg = "POA Details : Effective From date not mentioned for Row No : " + (i + 1);
                    populateErrorTable(sErrMsg);
                }
                if (CreationDate != "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy" && isDate(DeactivationDate) != 0 && isDate(CreationDate) != 0) {
                    var retValCompare = getDateDiff(CreationDate, DeactivationDate);
                    if (retValCompare < 0) {
                        sErrMsg = "POA Details : Effective From date cannot be greater than Effective To date for Row No : " + (i + 1);
                        populateErrorTable(sErrMsg);
                    }
                }

                if (DeactivationDate != "dd/mm/yyyy") {

                    var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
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


        //3 FORM IS NOT REGISTER ONLY ,REQUIRED FIELDS 
        if (document.all("txtLPIN").value.toString().trim().length < 6 && PINFlag) {
            sErrMsg = "Address : Local Address Required atleast 6 Digit PIN field";
            populateErrorTable(sErrMsg);
        }
        if (isNaN(document.all("txtLPIN").value.toString().trim()) && PINFlag) {
            sErrMsg = "Address : Local Address PIN must be numeric";
            populateErrorTable(sErrMsg);
        }
        else {
            var i = 0;
            if (PINFlag) {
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
        if (document.all("txtFstMobileNo").value.toString().trim().length > 0 && document.all("txtFstMobileNo").value.toString().trim().length < 10) {
            sErrMsg = "Address : Invalid First holder mobile number";
            populateErrorTable(sErrMsg);
        }

        if (document.all("txtFstMobileNo").value.trim() == "") {
            sErrMsg = "Address : First Holder Mobile Number required";
            populateErrorTable(sErrMsg);

        }

        if (document.all("txtISDCodecorp").value.trim() == "") {
            sErrMsg = "Address : ISD Code For First Holder Mobile Number required";
            populateErrorTable(sErrMsg);

        }

        if (document.all("txtISDCodecorp").value.trim().length > 6) {
            sErrMsg = "Address : ISD Code Length Should Be 6";
            populateErrorTable(sErrMsg);

        }

        if (isNaN(document.all("txtisdcodecorp").value.toString().trim())) {
            sErrMsg = "Address : ISD Code must be numeric";
            populateErrorTable(sErrMsg);
        }

        if (document.all("txtEmail").value.trim() == "") {
            sErrMsg = "Address : Email id required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("txtFstMobileNo").value.toString().trim().length > 0 && document.all("txtFstMobileNo").value.toString().trim().length == 10) {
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


        if (document.all("txtFstMapinId").value.toString().trim().length > 0 && document.all("txtFstMapinId").value.toString().trim().length < 9) {
            sErrMsg = "General : Invalid First holder MAPIN Id";
            populateErrorTable(sErrMsg);
        }
        //Fatca Details Validation
        if (document.all("chkFATCAIncome").checked == true) {
            if (
                (document.all("txtTINCountry").value == "") ||
                (document.all("txtTINNo").value == "") || (document.all("txtTINType").value == "")) {
                sErrMsg = "General : Enter Fatca Details";
                populateErrorTable(sErrMsg);
            }
        }

        // Financial details 	

        if (document.all("txtBnkName").value.toString() == "") {
            sErrMsg = "Financial : Bank Name required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("txtBnkAccntNo").value.toString() == "") {
            sErrMsg = "Financial : Bank account number required";
            populateErrorTable(sErrMsg);
        }
        if (document.all("txtBnkAddress").value.toString() == "") {
            sErrMsg = "Financial : Bank account branch required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("ddlpanflag1").value.toString() == "") {
            sErrMsg = "Financial : Pan Flag required";
            populateErrorTable(sErrMsg);
        }

        /*if (document.all("lstBnkAccntType").value.toString() == "-1")
         {				
              sErrMsg =  "Financial : Bank account type required";
              populateErrorTable(sErrMsg);	
         }*/
        if (document.all("txtBnkAddress4").value.toString() == "") {
            sErrMsg = "Financial : Bank Address required";
            populateErrorTable(sErrMsg);
        }

        if ((document.getElementById("txtGSTIN").value != "")) {
            if ((document.getElementById("txtGSTIN").value).length != 15) {
                sErrMsg = "Financial : GSTIN no should be of 15 digit";
                populateErrorTable(sErrMsg);
            }
        }

        if ((document.getElementById("txtGSTIN").value != "") && (document.getElementById("txtITPANo").value != "")) {
            var Str = document.getElementById("txtGSTIN").value;
            var PAN = document.getElementById("txtITPANo").value;
            var Res = Str.substring(2, 12);
            if (Res == PAN) {
            }
            else {
                sErrMsg = "Financial : PAN No incorporated in GSTIN No does not match with Holder PAN please enter Vallid GSTIN No";
                populateErrorTable(sErrMsg);
            }
        }
        // Validation to check PIN Code values 
        if (document.all("txtBnkPIN").value.toString() != "") {
            if (document.all("txtBnkPIN").value.toString().substring(0, 1) == "0") {
                sErrMsg = "Financial : PIN should not start with '0'";
                populateErrorTable(sErrMsg);
            }

            if (document.getElementById("txtBnkPIN").value.length < 6 && document.getElementById("ddlBnkAddress4").style["display"] == "none") {
                sErrMsg = "Financial :  PIN field must be 6 digit.";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("txtLPIN").value.toString() != "") {
            if (document.all("txtLPIN").value.toString().substring(0, 1) == "0" && PINFlag) {
                sErrMsg = "Local Address : PIN should not start with '0'";
                populateErrorTable(sErrMsg);
            }
        }

        if (document.all("txtCPIN").value.toString() != "") {
            var sAcctType = document.all("lstAccntType").value;
            var sAcctSubType = document.all("lstAcctSubType").value;


            if (document.all("txtCPIN").value.toString().substring(0, 1) == "0" && PINFlag) {
                sErrMsg = "Correspondence Address: PIN should not start with '0'";
                populateErrorTable(sErrMsg);
            }
            // Correspondance address 6 digit Pin code validation is skipped for Foreign Corp accounts

            if (document.getElementById("txtCPIN").value.length < 6 && PINFlag) {
                sErrMsg = "Correspondence Address:  PIN field must be 6 digit.";
                populateErrorTable(sErrMsg);
            }

        }
        if (isNaN(document.all("txtCPIN").value.toString().trim()) && PINFlag) {
            sErrMsg = "Address : Correspondence Address PIN must be numeric";
            populateErrorTable(sErrMsg);
        }
        else {
            var i = 0;
            if (PINFlag) {
                var strPin = document.all("txtCPIN").value.toString().trim();
                for (i = 0; i < strPin.length; i++) {
                    if (isNaN(strPin.charAt(i))) {
                        sErrMsg = "Address : Correspondence Address PIN must be numeric and a non decimal number";
                        populateErrorTable(sErrMsg);
                        break;
                    }
                }
            }
        }

        if (document.all("lstAddressPref").value.toString() == "N") {
            if (document.all("txtContactPerson").value.toString() == "") {
                sErrMsg = "Correspondence Address : Contact person name required ";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtCAddress1").value.toString() == "") {
                sErrMsg = "Correspondence Address : Address/Bldg Missing.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtCAddress4").value.toString() == "") {
                sErrMsg = "Correspondence Address : City Missing.";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtCPIN").value.toString() == "") {
                sErrMsg = "Correspondence Address : Pin required ";
                populateErrorTable(sErrMsg);
            }
        }
        if (document.all("ddlCState").value.toString() == "") {
            sErrMsg = "Correspondence Address : State Missing.";
            populateErrorTable(sErrMsg);
        }
		/*//Validation For state Code DPM 7.5 Cicular
        if (document.all("ddlCState").value.toString() == "DAMAN AND DIU") {
            sErrMsg = "Correspondence Address : Invalid GST state code, Please select valid state code";
            populateErrorTable(sErrMsg);
        }*/
        if (document.all("txtCAddress1").value.toString() != "" || document.all("txtCAddress2").value.toString() != "" ||
            document.all("txtCAddress3").value.toString() != "" || document.all("txtCPhone").value.toString() != "" ||
            document.all("txtCAddress4").value.toString() != "") {
            if (document.all("txtContactPerson").value.toString() == "") {
                sErrMsg = "Correspondence Address : Contact person name required ";
                populateErrorTable(sErrMsg);
            }
            if (document.all("txtCAddress1").value.toString() == "") {
                sErrMsg = "Correspondence Address : Correspondence address required ";
                populateErrorTable(sErrMsg);
            }

            if (document.all("txtCPIN").value.toString() == "") {
                sErrMsg = "Correspondence Address : Pin required ";
                populateErrorTable(sErrMsg);
            }
        }
        ///					 			
        if (document.all("lstBnkAccntType").value.toString() == "") {
            sErrMsg = "Financial : Bank account type  required";
            populateErrorTable(sErrMsg);
        }

        if (document.all("txtBnkMICR").value != "") {
            if (document.all("txtBnkMICR").value.toString().trim().length != 9) {
                sErrMsg = "Financial Details: Invalid MICR Code, should be of 9 digits";
                populateErrorTable(sErrMsg);
            }
        }

        // Email Details validations

        var sEmailSupport = getKeyValueSetting('EMAIL_SUPPORT', 'NSDL');
        if (sEmailSupport == "Y") {
            if (document.all("lstGroup").value.toString() != "") {
                if (document.all("lstGroup").value.toString() != "---Select Group---" || document.all("lstReportFormat").value.toString() != "0") {
                    if (document.all('txtEmail').value == "") {
                        sErrMsg = "Address: Email id is mandatory for email service";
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

        //
        //MICR Code Missing
        //	if(document.all("txtCBankCode").value.toString().trim() == "" && document.all("txtCMICR").value.toString().trim() != "" )
        //	{			
        //	
        //				var MICR=document.all("txtCMICR").value;
        //			var bConfirmMsg = confirm("Entered MICR code "+ MICR +" is missing in Bank Branch Master, Do you want to continue?(Yes/No)");
        //			if(!bConfirmMsg)
        //			{					
        ///				return (false);
        //			}			
        //			
        //	}
        // charges bank 
        if
	(document.all("txtCBankAcctNumber").value != "" ||
            document.all("txtCBankName").value != "" ||
            document.all("lstCBankAccntType").value != "-1") {
            if (document.all("txtCBankAcctNumber").value == "" ||
                document.all("txtCBankName").value == "" ||
                document.all("lstCBankAccntType").value == "-1") {
                sErrMsg = "Other Details : Charge Bank Details incomplete ";
                populateErrorTable(sErrMsg);
            }

            if ((document.all("txtCMICR").value.toString().trim().length != 9) && (document.all("txtCMICR").value.toString().trim().length != 0)) {
                sErrMsg = "Other Details: Invalid MICR Code, should be of 9 digits";
                populateErrorTable(sErrMsg);
            }

        }
        // charge bank ends 
        // Validation for Estatement
        if ((document.all("ChkEStatement").checked == true) && (document.all("txtEmail").value == "")) {
            sErrMsg = "Other Details: Please Enter first holder Email to Subscribe for E-Statement. ";
            populateErrorTable(sErrMsg);
        }

    }

    // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94
    if (document.all("ddlpanflag1").value.toString() == "N") {
        sErrMsg = "Financial : Account opening is not permitted for the selected PAN flag as per DPM version 7.94 guidelines. Please verify the PAN status and try again.";
        populateErrorTable(sErrMsg);
    }
       // Name -: Nauman shaikh| 22/08/2025|CIRCULAR-7.94 end

    //checkDocuments
    var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");
    var length = chkBoxes.length;
    var bAllRecived = true;
    for (var i = 0; i < length; i++) {
        if (!chkBoxes[i].checked) {
            bAllRecived = false;
            break;
        }
    }

    if (!bAllRecived) {
        var retVal;
        retVal = confirm("Documents not submitted, continue saving ");
        if (!retVal)
            return false;
    }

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
                var bConfirmMsg = confirm(sMsg);				
            if(!bConfirmMsg)
            {
                document.all("cmdSave").style.display="inline";	
                return (false);
            }	
            }
            else
            {	 		*/
            var bConfirm = confirm(sMsg);
            if (!bConfirm) {
                document.all("cmdSave").style.display = "inline";
                return (false);
            }
            //}		
        }
        //}		
        if (document.all("txtFstMobileNo").value.length == 10 && document.all("chkFstSMSFlag").checked == false) {
            var sSMSMsg = "Address : SMS Flag is not selected, Do you want to continue?";
            var bConfirmMsg = confirm(sSMSMsg);
            if (!bConfirmMsg) {
                document.all("cmdSave").style.display = "inline";
                return (false);
            }
        }
        return (true);
    }
}

//NSDL POA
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

/*
function ltrim(str) 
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
}
*/