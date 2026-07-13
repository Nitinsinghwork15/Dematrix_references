<%@ Page Language="c#" CodeBehind="CLI_SimpleAcct_MPOA.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CLI_SimpleAcct_MPOA" %>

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
    <script language="javascript" src="Script/Ind_Acct_tabsheet.js"></script>
    <script language="Javascript" src="script/menu.js"></script>
    <script language="Javascript" src="script/util.js"></script>
    <script language="Javascript" src="../Core/scripts/menu.js"></script>
    <script language="Javascript" src="../Core/scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/DefaultValues.js"> </script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="scripts/CLI_SimpleAcct.js"></script>
    <style>
        .image_position {
            WIDTH: 200px;
            HEIGHT: 200px
        }

        .auto-style1 {
            WIDTH: 20%
        }

        .auto-style2 {
            WIDTH: 19%
        }

        .auto-style3 {
            WIDTH: 18%
        }

        .auto-style4 {
            WIDTH: 17%
        }

        .auto-style6 {
            WIDTH: 67px
        }

        .auto-style7 {
            WIDTH: 67px;
            HEIGHT: 22px
        }

        .auto-style8 {
            height: 25px;
        }

        .auto-style9 {
            /*BORDER-RIGHT: #99ccff 1px solid; */
            BORDER-RIGHT: gray 1px solid;
            CURSOR: hand;
            COLOR: #ffffff; /*BORDER-BOTTOM: #99ccff 1px solid; */
            ;
            BORDER-RIGHT: gray 1px solid;
            BACKGROUND-COLOR: #003366;
            height: 34px;
        }

        .auto-style10 {
            height: 13px;
        }

        .auto-style11 {
            WIDTH: 17%;
            height: 13px;
        }

        .auto-style12 {
            height: 22px;
        }

        .auto-style14 {
            height: 21px;
        }

        .auto-style15 {
            WIDTH: 18%;
            height: 23px;
        }
        .auto-style16 {
            height: 16px;
        }
    </style>
    <script> 

        var refNo = 0;
        var refNoSign = 0;
        var refCMIDs = 0;
        var FI = "22";
        var FII = "23";
        var NRI = "24";
        var Foreigner = "27";
        var Mfund = "28";
        var Trust = "29";
        var Bank = "30";
        var OtherDepositoryAccnt = "32";

        var accntType = "";
        var accntSubType = "";
        var product = "";
        var occupationCode = "";
        var TdsCode = "";
        var XMLAccountTypes = "";
        var selectedCategoryTextBox;
        var selectedCategoryHidden;
        var bServerError = false;

        var sAcctType = "";
        var sAcctSubType = "";

        var tempNFrtName = "";
        var tempNMidName = "";
        var tempNLstName = "";
        var tempNAdd1 = "";
        var tempNAdd2 = "";
        var tempNAdd3 = "";
        var tempNCity = "";
        var tempNState = "";
        var tempNPIN = "";
        var tempNCountry = "";
        var tempNPhnInd = "";
        var tempNPhone = "";
        var tempNFax = "";
        //Mayur D. | 23052025 | CDSL Nominee Circular 
        var tempNDrivingLicense = "";
        //Mayur D. | 23052025 | CDSL Nominee Circular |End
        var tempNEmail = "";
        var tempNPAN = "";
        var tempNUID = "";
        var tempNomineeRelation = "";
        var tempNomineeIsMinor = "";
        var tempNomineeDOB = "";
        var bLoadDefaults;
        var priPhone;
        var altPhone;
        var priPhoneValue;
        var altPhoneValue;

        var tempGardianFrtName = "";
        var tempGardianMidName = "";
        var tempGardianLstName = "";
        var tempGardianAdd1 = "";
        var tempGardianAdd2 = "";
        var tempGardianAdd3 = "";
        var tempGardianCity = "";
        var tempGardianState = "";
        var tempGardianPIN = "";
        var tempGardianCountry = "";
        var tempGardianPhnInd = "";
        var tempGardianPhone = "";
        var tempGardianFax = "";

        function getSignatureClientId() {
            if (document.all("lblClient").innerText == "") {
                return "";
            }
            return document.all("lblClient").innerText.substring(8, 24);
        }

        // Added By Chandani to Show Details of Respective Nominee
        function opttblNomineeList_onclick(nNomineeSrNo) {
            document.all("tblnominee1").style.display = "none";
            document.all("tblnominee2").style.display = "none";
            document.all("tblnominee3").style.display = "none";


            if (nNomineeSrNo == 1) {
                document.all("tblnominee1").style.display = "block";

            }
            if (nNomineeSrNo == 2) {
                document.all("tblnominee2").style.display = "block";

            }
            if (nNomineeSrNo == 3) {
                document.all("tblnominee3").style.display = "block";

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
        function NegativeNominationOnClick() {
            if (document.all("chkNegativeNomination").checked)
                if (document.all("lstProduct").value != 48)
                    if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("Negative Nomination") == -1) {
                        alert("Invalid Account SubType for Negative Nomination.");
                    }
        }

        //Added By Chandani on 9-12-2016 for Copy Address Detail
        function cmbAddressesSameAs1_onchange() {
            if (document.all("cmbAddressesSameAs1").selectedIndex == 0) {
                document.getElementById("txtMinorNomGrdAdd1").value = "";
                document.getElementById("txtMinorNomGrdAdd2").value = "";
                document.getElementById("txtMinorNomGrdAdd3").value = "";
                document.getElementById("txtMinorNomGrdAdd4").value = "";
                document.getElementById("txtMinorNomGrdPIN").value = "";
                document.getElementById("txtMinorNomGrdState").value = "";
                document.getElementById("txtMinorNomGrdCountry").value = "";
                document.getElementById("hdnFrstNomGuarCitySeqNo").value = "";
                document.getElementById("hdnFrstNomGuarStateIsoCode").value = "";
                document.getElementById("hdnFirstMinorNomGuarCountryISOCode").value = "";
            }
            else if (document.all("cmbAddressesSameAs1").selectedIndex == 1) {
                document.getElementById("txtMinorNomGrdAdd1").value = document.all("txtNRILAddress1").value;
                document.getElementById("txtMinorNomGrdAdd2").value = document.all("txtNRILAddress2").value;
                document.getElementById("txtMinorNomGrdAdd3").value = document.all("txtNRILAddress3").value;
                document.getElementById("txtMinorNomGrdAdd4").value = document.all("txtNRILCity").value;
                document.getElementById("txtMinorNomGrdPIN").value = document.all("txtNRILPin").value;
                //document.getElementById("txtMinorNomGrdState").value = document.getElementById("ddlNRILState").value;
                document.getElementById("txtMinorNomGrdCountry").value = document.getElementById("txtNRILCountry").value;
                if (document.all("txtNRILCountry").value.toUpperCase() == "INDIA") {
                    document.getElementById("txtMinorNomGrdState").value = document.getElementById("ddlNRILState").value;
                } else {
                    document.getElementById("txtMinorNomGrdState").value = document.getElementById("txtNRILState").value;
                }
                document.getElementById("hdnFrstNomGuarCitySeqNo").value = document.getElementById("hdnNRILCitySeqNo").value;
                document.getElementById("hdnFrstNomGuarStateIsoCode").value = document.getElementById("hdnNRILStateIsoCode").value;
                document.getElementById("hdnFirstMinorNomGuarCountryISOCode").value = document.getElementById("hdnNRILocalCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs1").selectedIndex == 2) {
                document.getElementById("txtMinorNomGrdAdd1").value = document.all("txtHldrAddress1").value;
                document.getElementById("txtMinorNomGrdAdd2").value = document.all("txtHldrAddress2").value;
                document.getElementById("txtMinorNomGrdAdd3").value = document.all("txtHldrAddress3").value;
                document.getElementById("txtMinorNomGrdAdd4").value = document.all("txtHldrCity").value;
                document.getElementById("txtMinorNomGrdPIN").value = document.all("txtHldrPIN").value;
                document.getElementById("txtMinorNomGrdCountry").value = document.getElementById("txtHldrCountry").value;
                if (document.all("lstAccntType").value == 21) {
                    document.getElementById("txtMinorNomGrdState").value = document.getElementById("ddlState").value;
                } else {
                    document.getElementById("txtMinorNomGrdState").value = document.getElementById("txtState").value;
                }
                document.getElementById("hdnFrstNomGuarCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                document.getElementById("hdnFrstNomGuarStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                document.getElementById("hdnFirstMinorNomGuarCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
            }

        }
        function cmbAddressesSameAs2_onchange() {
            if (document.all("cmbAddressesSameAs2").selectedIndex == 0) {
                document.getElementById("txtSecNomineeGuardianAddress1").value = "";
                document.getElementById("txtSecNomineeGuardianAddress2").value = "";
                document.getElementById("txtSecNomineeGuardianAddress3").value = "";
                document.getElementById("txtSecNomineeGuardianCity").value = "";
                document.getElementById("txtSecNomineeGuardianPin").value = "";
                document.getElementById("txtSecNomineeGuardianState").value = "";
                document.getElementById("txtSecNomineeGuardianCountry").value = "";
                document.getElementById("hdnSecNomGuarCitySeqNo").value = "";
                document.getElementById("hdnSecNomGuarStateIsoCode").value = "";
                document.getElementById("hdnSecMinorNomGuarCountryISOCode").value = "";
            }
            else if (document.all("cmbAddressesSameAs2").selectedIndex == 1) {
                document.getElementById("txtSecNomineeGuardianAddress1").value = document.all("txtNRILAddress1").value;
                document.getElementById("txtSecNomineeGuardianAddress2").value = document.all("txtNRILAddress2").value;
                document.getElementById("txtSecNomineeGuardianAddress3").value = document.all("txtNRILAddress3").value;
                document.getElementById("txtSecNomineeGuardianCity").value = document.all("txtNRILCity").value;
                document.getElementById("txtSecNomineeGuardianPin").value = document.all("txtNRILPin").value;
                //document.getElementById("txtSecNomineeGuardianState").value = document.getElementById("ddlNRILState").value;
                document.getElementById("txtSecNomineeGuardianCountry").value = document.getElementById("txtNRILCountry").value;
                if (document.all("txtNRILCountry").value.toUpperCase() == "INDIA") {
                    document.getElementById("txtSecNomineeGuardianState").value = document.getElementById("ddlNRILState").value;
                } else {
                    document.getElementById("txtSecNomineeGuardianState").value = document.getElementById("txtNRILState").value;
                }

                document.getElementById("hdnSecNomGuarCitySeqNo").value = document.getElementById("hdnNRILCitySeqNo").value;
                document.getElementById("hdnSecNomGuarStateIsoCode").value = document.getElementById("hdnNRILStateIsoCode").value;
                document.getElementById("hdnSecMinorNomGuarCountryISOCode").value = document.getElementById("hdnNRILocalCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs2").selectedIndex == 2) {
                document.getElementById("txtSecNomineeGuardianAddress1").value = document.all("txtHldrAddress1").value;
                document.getElementById("txtSecNomineeGuardianAddress2").value = document.all("txtHldrAddress2").value;
                document.getElementById("txtSecNomineeGuardianAddress3").value = document.all("txtHldrAddress3").value;
                document.getElementById("txtSecNomineeGuardianCity").value = document.all("txtHldrCity").value;
                document.getElementById("txtSecNomineeGuardianPin").value = document.all("txtHldrPIN").value;
                // document.getElementById("txtSecNomineeGuardianState").value = document.getElementById("ddlState").value;
                document.getElementById("txtSecNomineeGuardianCountry").value = document.getElementById("txtHldrCountry").value;
                if (document.all("lstAccntType").value == 21) {
                    document.getElementById("txtSecNomineeGuardianState").value = document.getElementById("ddlState").value;
                } else {
                    document.getElementById("txtSecNomineeGuardianState").value = document.getElementById("txtState").value;
                }
                document.getElementById("hdnSecNomGuarCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                document.getElementById("hdnSecNomGuarStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                document.getElementById("hdnSecMinorNomGuarCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs2").selectedIndex == 3) {
                document.getElementById("txtSecNomineeGuardianAddress1").value = document.all("txtMinorNomGrdAdd1").value;
                document.getElementById("txtSecNomineeGuardianAddress2").value = document.all("txtMinorNomGrdAdd2").value;
                document.getElementById("txtSecNomineeGuardianAddress3").value = document.all("txtMinorNomGrdAdd3").value;
                document.getElementById("txtSecNomineeGuardianCity").value = document.all("txtMinorNomGrdAdd4").value;
                document.getElementById("txtSecNomineeGuardianPin").value = document.all("txtMinorNomGrdPIN").value;
                document.getElementById("txtSecNomineeGuardianState").value = document.getElementById("hdnSecNomGuarCitySeqNo").value;
                document.getElementById("txtSecNomineeGuardianCountry").value = document.getElementById("txtMinorNomGrdCountry").value;

                document.getElementById("hdnSecNomGuarCitySeqNo").value = document.getElementById("hdnFrstNomGuarCitySeqNo").value;
                document.getElementById("hdnSecNomGuarStateIsoCode").value = document.getElementById("hdnFrstNomGuarStateIsoCode").value;
                document.getElementById("hdnSecMinorNomGuarCountryISOCode").value = document.getElementById("hdnFirstMinorNomGuarCountryISOCode").value;
            }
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
                document.getElementById("txtThrdNomineeGuardianAddress1").value = document.all("txtNRILAddress1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = document.all("txtNRILAddress2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = document.all("txtNRILAddress3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = document.all("txtNRILCity").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = document.all("txtNRILPin").value;
                //  document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("ddlNRILState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = document.getElementById("txtNRILCountry").value;
                if (document.all("txtNRILCountry").value.toUpperCase() == "INDIA") {
                    document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("ddlNRILState").value;
                } else {
                    document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("txtNRILState").value;
                }

                document.getElementById("hdnThrdNomGuarCitySeqNo").value = document.getElementById("hdnNRILCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = document.getElementById("hdnNRILStateIsoCode").value;
                document.getElementById("hdnThirdMinorNomGuarCountryISOCode").value = document.getElementById("hdnNRILocalCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 2) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = document.all("txtHldrAddress1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = document.all("txtHldrAddress2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = document.all("txtHldrAddress3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = document.all("txtHldrCity").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = document.all("txtHldrPIN").value;
                //document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("ddlState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = document.getElementById("hdnFirstHolderCountryISOCode").value;

                if (document.all("lstAccntType").value == 21) {
                    document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("ddlState").value;
                } else {
                    document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("txtState").value;
                }
                document.getElementById("hdnThrdNomGuarCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                document.getElementById("hdnThirdMinorNomGuarCountryISOCode").value = document.getElementById("hdnNRILocalCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 3) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = document.all("txtMinorNomGrdAdd1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = document.all("txtMinorNomGrdAdd2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = document.all("txtMinorNomGrdAdd3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = document.all("txtMinorNomGrdAdd4").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = document.all("txtMinorNomGrdPIN").value;
                document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("txtMinorNomGrdState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = document.getElementById("txtMinorNomGrdCountry").value;
                document.getElementById("hdnThrdNomGuarCitySeqNo").value = document.getElementById("hdnFrstNomGuarCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = document.getElementById("hdnFrstNomGuarStateIsoCode").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = document.getElementById("hdnFirstMinorNomGuarCountryISOCode").value;
            }
            else if (document.all("cmbAddressesSameAs3").selectedIndex == 4) {
                document.getElementById("txtThrdNomineeGuardianAddress1").value = document.all("txtSecNomineeGuardianAddress1").value;
                document.getElementById("txtThrdNomineeGuardianAddress2").value = document.all("txtSecNomineeGuardianAddress2").value;
                document.getElementById("txtThrdNomineeGuardianAddress3").value = document.all("txtSecNomineeGuardianAddress3").value;
                document.getElementById("txtThrdNomineeGuardianCity").value = document.all("txtSecNomineeGuardianCity").value;
                document.getElementById("txtThrdNomineeGuardianPin").value = document.getElementById("txtSecNomineeGuardianPin").value;
                document.getElementById("txtThrdNomineeGuardianState").value = document.getElementById("txtSecNomineeGuardianState").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = document.getElementById("txtSecNomineeGuardianCountry").value;
                document.getElementById("hdnThrdNomGuarCitySeqNo").value = document.getElementById("hdnSecNomGuarCitySeqNo").value;
                document.getElementById("hdnThrdNomGuarStateIsoCode").value = document.getElementById("hdnSecNomGuarStateIsoCode").value;
                document.getElementById("txtThrdNomineeGuardianCountry").value = document.getElementById("hdnSecMinorNomGuarCountryISOCode").value;
            }


        }
        //End
        function RequireBankAccNo() {
            if (document.all("txtOtherBankCode").value.toString() != "") {
                document.all("spntxtOtherBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spntxtOtherBankAcctNo").style.display = "none";
            }

            if (document.all("txtSecNomineeOtherBankCode").value.toString() != "") {
                document.all("spnSecNomineeOtherBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnSecNomineeOtherBankAcctNo").style.display = "none";
            }

            if (document.all("txtThirdNomineeOtherBankCode").value.toString() != "") {
                document.all("spnThirdNomineeOtherBankAcctNo").style.display = "inline";
            }
            else {
                document.all("spnThirdNomineeOtherBankAcctNo").style.display = "none";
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
        // New function added for Validate all Date Controlls value
        function ValidateDateControls() {
            var isValid = true;
			/*if(document.getElementById("txtHolderDOB").value!="dd/mm/yyyy")
			{
				if(!isDate(document.getElementById("txtHolderDOB").value,2))
				{
					populateErrorTable("Invalid Holder DOB"); 
				}
			}*/
            if (document.getElementById("txtNomineeDOB").value != "dd/mm/yyyy") {
                if (!isDate(document.getElementById("txtNomineeDOB").value, 2)) {
                    populateErrorTable("Invalid Nominee DOB");
                    isValid = false;
                }
            }
			/*if(document.getElementById("txtRBIApprovalDate").value!="dd/mm/yyyy")
			{
				if(!isDate(document.getElementById("txtRBIApprovalDate").value,2))
				{
					populateErrorTable("Invalid RBI Approval Date"); 
				}
			}*/
            if (document.getElementById("txtPOASetUpdate").value != "dd/mm/yyyy") {
                if (!isDate(document.getElementById("txtPOASetUpdate").value, 2)) {
                    populateErrorTable("Invalid POA Setup Date");
                    isValid = false;
                }
            }
            if (document.getElementById("txtPOAFromDate").value != "dd/mm/yyyy") {
                if (!isDate(document.getElementById("txtPOAFromDate").value, 2)) {
                    populateErrorTable("Invalid POA from date");
                    isValid = false;
                }
            }
            if (document.getElementById("txtPOAToDate").value != "dd/mm/yyyy") {
                if (!isDate(document.getElementById("txtPOAToDate").value, 2)) {
                    populateErrorTable("Invalid POA to date");
                    isValid = false;
                }
            }

            if (document.getElementById("txtHldrRBIAppDate").value != "dd/mm/yyyy") {
                if (!isDate(document.getElementById("txtHldrRBIAppDate").value, 2)) {
                    populateErrorTable("Invalid Holder RBI App Date");
                    isValid = false;
                }
            }

            if (document.getElementById("txtHldrDOB").value != "dd/mm/yyyy") {
                if (!isDate(document.getElementById("txtHldrDOB").value, 2)) {
                    populateErrorTable("Invalid Holder DOB");
                    isValid = false;
                }
            }
            return isValid;
			/*if(document.getElementById("txtAcctOpeningDate").value!="dd/mm/yyyy")
			{
				if(!isDate(document.getElementById("txtAcctOpeningDate").value,2))
				{
					populateErrorTable("Invalid Account opening Date"); 
				}
			}*/
        }
        function cmdSave_onClick() {

            var isValid = validate();
            var isOtherBankValid = validate_OtherDetailTab_BankDetails();
            var isFinancialBankValid = validate_FinancialTab_BankDetails();
            var IsErrorTableEmpty = (document.all("Tblerror").rows.length == 0);
            var isDateValid = ValidateDateControls(); // Validation for Partial date entered for All date Controls 

            if (isValid && isOtherBankValid && isFinancialBankValid && IsErrorTableEmpty && isDateValid) {
                var strValidatePAN = getKeyValueSetting('VALIDATE_PAN_ONLINE', 'CDSL');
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
                document.getElementById("lstAccntType").disabled = false;
                document.getElementById("lstAcctSubType").disabled = false;
                document.getElementById("lstProduct").disabled = false;
                document.all("optNominee").disabled = false;
                document.all("optGuardian").disabled = false;
                document.all("optNGNone").disabled = false;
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

        function chkMinor_onclick(isMinorFlag) {

            if (isMinorFlag == true) {
                document.all("pnlMinorNomineeGuardianDetails").style.display = "inline";

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails").style.display = "none";
            }
        }
        //Added By Chandani For Second and Third Minor Nominee Guardian Details
        function chkSecMinor_onclick(isMinorFlag) {

            if (isMinorFlag == true) {
                document.all("pnlMinorNomineeGuardianDetails2").style.display = "inline";

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
            }
        }
        function chkThirdMinor_onclick(isMinorFlag) {

            if (isMinorFlag == true) {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "inline";

            }
            else {
                document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
            }
        }


        function lstProduct_onclick() {
            show_hideAdharDetails();
        }
        function show_hideAdharDetails() {
            var Aadhar_Details = getKeyValueSetting('SUPPORT_AADHAR_DETAILS_FIELDS', 'CDSL');
            if (document.all("lstAcctSubType").value == 4 || document.all("lstAcctSubType").value == 47 || document.all("lstAcctSubType").value == 50
                || document.all("lstAcctSubType").value == 55 || document.all("lstAcctSubType").value == 56 || document.all("lstAcctSubType").value == 62
                || document.all("lstAcctSubType").value == 63 || document.all("lstAcctSubType").value == 80 || document.all("lstAcctSubType").value == 82) {

                //first holder
                document.all("tdAdharFirstHeader").style.display = "none";
                document.all("tdAdharFirstDetails").style.display = "none";
                document.all("txtAadharIdFirstHolder").value = "";
                //second holder
                document.all("tdAdharSecondHeader").style.display = "none";
                document.all("tdAdharSecondDetails").style.display = "none";
                document.all("txtAadharIdSecondHolder").value = "";
                //third holder			
                document.all("tdAdharThirdDetails").style.display = "none";
                document.all("txtAadharIdThirdHolder").value = "";

                document.all("tdAdharFirstHeaderVerify").style.display = "none";
                document.all("tdAdharSecondHeaderVerify").style.display = "none";
                document.all("tdAdharVaultRefNo").style.display = "none";
                document.all("tdAdharSecondHeaderVaultRefNo").style.display = "none";


            }
            else {
                //first holder
                document.all("tdAdharFirstHeader").style.display = "inline";
                document.all("tdAdharFirstDetails").style.display = "inline";
                //second holder
                document.all("tdAdharSecondHeader").style.display = "inline";
                document.all("tdAdharSecondDetails").style.display = "inline";
                //third holder
                document.all("tdAdharThirdDetails").style.display = "inline";

                document.all("tdAdharFirstHeaderVerify").style.display = "inline";
                document.all("tdAdharSecondHeaderVerify").style.display = "inline";
                if (Aadhar_Details == "Y") {
                    document.all("tdAdharVaultRefNo").style.display = "inline";
                    document.all("tdAdharSecondHeaderVaultRefNo").style.display = "inline";
                    document.all("tdSecNomVault").style.display = "inline";
                    document.all("txtSecNomineeAadharRefNo").style.display = "inline";
                    document.all("tdThirdNomVault").style.display = "inline";
                    document.all("txtThirdNomineeAadharRefNo").style.display = "inline";
                    document.all("tdFirstNomVault").style.display = "inline";
                    document.all("txtNAadharRefNo").style.display = "inline";
                }
                else {
                    document.all("tdAdharVaultRefNo").style.display = "none";
                    document.all("tdAdharSecondHeaderVaultRefNo").style.display = "none";
                    document.all("tdSecNomVault").style.display = "none";
                    document.all("txtSecNomineeAadharRefNo").style.display = "none";
                    document.all("tdThirdNomVault").style.display = "none";
                    document.all("txtThirdNomineeAadharRefNo").style.display = "none";
                    document.all("tdFirstNomVault").style.display = "none";
                    document.all("txtNAadharRefNo").style.display = "none";
                }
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

        function chkCopyFinBnkDetails_onclick() {
            /*
            if (document.all("chkCopyFinBnkDetails").checked)
            {
                 var name = document.all("cmdBankSearch");
                 if((name.style.visibility!="hidden") && (name.style.display !="none") && (!name.disabled))						
                    name.focus();
                 
                document.all("txtDivBankName").value = document.all("txtBankName").value;				
                document.all("txtDivBankCode").value = document.all("txtBankCode").value;
                document.all("txtDivBankAccntNo").value = document.all("txtBankAcctNo").value;  
                document.all("lstDivBankAcctType").value = document.all("lstBankAcctType").value;  
                document.all("lstDivBankCurrency").value = document.all("lstBankCurrency").value;  
            	
            }
            */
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
            }
            catch (e) { }


        }

        // Attach signature OnClick.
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
            oArg.Command = ""; // ??
            oArg.ImageSrcNo = document.all("hdnImageSrcNo").value;

            //alert(111);
            //var retVal = window.showModalDialog("SignatureFileUpload.aspx",oArg);
            var retVal = window.showModalDialog("frameSignFileUpload.htm", oArg);
            //window.open("SignatureUploadtoIIS.aspx?AcctId="+oArg.AcctId+"&Command="+oArg.Command+"&SigType="+oArg.SigType); // Test
            //alert();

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
        //POA signatures

        function lstPOANumber_OnClick() {

            document.all("lstImageSrc").value = 1;
            var iImageNo = 1;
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
            else { return false; }

        }
        function cmdAddNew_onClick() {
            var bConfirm;
            var sMessage;
            sMessage = "Do you want to clear the form for new entry.\n Changes will be lost?";
            bConfirm = confirm(sMessage);
            return bConfirm;
        }
        function chkDivBankECS_onClick() {
            /*var bChecked = document.all("chkDivBankECS").checked;
        	
            if(document.all("txtDivBankName").value=="")
            {
                document.all("txtDivBankName").value = ""
                document.all("txtDivBankCode").value = ""
                document.all("txtDivBankAccntNo").value = ""
                document.all("lstDivBankAcctType").value = -1 ;
                document.all("lstDivBankCurrency").value = -1 ;				
            }
            */
            //if (!bChecked)
            //document.all("chkCopyFinBnkDetails").checked = bChecked;

            //document.all("chkCopyFinBnkDetails").disabled = (!bChecked) 
            /*document.all("cmdDivBankSearch").disabled = (!bChecked)
            document.all("txtDivBankName").disabled = (!bChecked)
            document.all("txtDivBankCode").disabled = (!bChecked)
            document.all("txtDivBankAccntNo").disabled = (!bChecked) 
            document.all("lstDivBankAcctType").disabled = (!bChecked) 
            document.all("lstDivBankCurrency").disabled = (!bChecked) */

        }
        function cmdCopyDetails_onclick(mType) {

            var oArg = new Object();
            oArg.operation = "COPY_DETAILS_IND";
            var retVal;
            if (mType == "BO")
                retVal = window.showModalDialog("FrameTempBOClientHelpList.htm", oArg);
            else
                retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            //var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);				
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
                    document.getElementById("txtHldrDOB").value =
                        node.getElementsByTagName("DOB").item(0).text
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

                    if (isDate(node.getElementsByTagName("RBI_APP_DATE").item(0).text, "dd-MM-yyyy")) {
                        document.getElementById("txtHldrRBIAppDate").value =
                            node.getElementsByTagName("RBI_APP_DATE").item(0).text;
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

                    if (node.getElementsByTagName("MINOR").item(0).text == "True")
                        document.getElementById("chkNomineeIsMinor").checked = "true";
                    else
                        document.getElementById("chkNomineeIsMinor").checked = "false";

                    if (node.getElementsByTagName("RELATIONSHIP").item(0).text != "")
                        document.getElementById("lstNomineeRelation").value
                            = node.getElementsByTagName("RELATIONSHIP").item(0).text;
                }


                // NOMINEE  DETAILS  		
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/NOMINEE");
                if (node != null) {
                    document.getElementById("optGuardian").checked = false;
                    document.getElementById("optNominee").checked = true;
                    document.getElementById("optNGNone").checked = false;
                    document.getElementById("rowNegativeNDtls").style.display = "none";
                    document.getElementById("pnlGardianDetails").style.display = "none";
                    document.getElementById("pnlNomineeDetails").style.display = "inline";
                    if (isDate(node.getElementsByTagName("DOB").item(0).text, "dd-MM-yyyy")) {
                        document.getElementById("txtNomineeDOB").value = node.getElementsByTagName("DOB").item(0).text
                    }
                    else {
                        document.getElementById("txtNomineeDOB").value = "dd/mm/yyyy";
                    }
                    //document.getElementById("lstNGPhnInd").value = node.getElementsByTagName("PHONE_IND").item(0).text;
                    document.getElementById("txtNGAdd1").value = node.getElementsByTagName("ADDRESS1").item(0).text;
                    document.getElementById("txtNGAdd2").value = node.getElementsByTagName("ADDRESS2").item(0).text;
                    document.getElementById("txtNGAdd3").value = node.getElementsByTagName("ADDRESS3").item(0).text;
                    document.getElementById("txtNGCity").value = node.getElementsByTagName("CITY").item(0).text;
                    document.getElementById("txtNGCountry").value = node.getElementsByTagName("COUNTRY").item(0).text;
                    document.getElementById("txtNGFax").value = node.getElementsByTagName("FAX").item(0).text;
                    //Mayur D. | 23052025 | CDSL Nominee Circular
                    document.getElementById("txtFirstNomineeDrivingLicense").value = node.getElementsByTagName("FIRST_NOMINEE_DRIVING_LICENSE").item(0).text;
                    document.getElementById("txtFirstNomineePassport").value = node.getElementsByTagName("FIRST_NOMINEE_PASSPORT").item(0).text;
                    document.getElementById("txtSecondNomineeDrivingLicense").value = node.getElementsByTagName("SECOND_NOMINEE_DRIVING_LICENSE").item(0).text;
                    document.getElementById("txtSecondNomineePassport").value = node.getElementsByTagName("SECOND_NOMINEE_PASSPORT").item(0).text;
                    document.getElementById("txtThirdNomineeDrivingLicense").value = node.getElementsByTagName("THIRD_NOMINEE_DRIVING_LICENSE").item(0).text;
                    document.getElementById("txtThirdNomineePassport").value = node.getElementsByTagName("THIRD_NOMINEE_PASSPORT").item(0).text;
                    // Mayur D. | 23052025 | CDSL Nominee Circular end
                    document.getElementById("txtNGFrtName").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
                    //document.getElementById("txtNG_guardian_title").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
                    document.getElementById("txtNGLstName").value = node.getElementsByTagName("LAST_NAME").item(0).text;
                    document.getElementById("txtNGMidName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text;
                    document.getElementById("txtNGPhone").value = node.getElementsByTagName("PHONE").item(0).text;
                    document.getElementById("txtNGPIN").value = node.getElementsByTagName("PIN").item(0).text;
                    document.getElementById("txtNGState").value = node.getElementsByTagName("STATE").item(0).text;
                    if (node.getElementsByTagName("MINOR").item(0).text == "True")
                        document.getElementById("chkNomineeIsMinor").checked = true;
                    else
                        document.getElementById("chkNomineeIsMinor").checked = false;

                    if (node.getElementsByTagName("RELATIONSHIP").item(0).text != "") {
                        document.getElementById("lstNomineeRelation").value
                            = node.getElementsByTagName("RELATIONSHIP").item(0).text;
                    }

                    //----gardian-------------------------------//
                    //document.getElementById("lstGardianPhnInd").value = node.getElementsByTagName("PHONE_IND").item(0).text;
                    document.getElementById("txtGardianAdd1").value = node.getElementsByTagName("ADDRESS1").item(0).text;
                    document.getElementById("txtGardianAdd2").value = node.getElementsByTagName("ADDRESS2").item(0).text;
                    document.getElementById("txtGardianAdd3").value = node.getElementsByTagName("ADDRESS3").item(0).text;
                    document.getElementById("txtGardianCity").value = node.getElementsByTagName("CITY").item(0).text;
                    document.getElementById("txtGardianCountry").value = node.getElementsByTagName("COUNTRY").item(0).text;
                    document.getElementById("txtGardianFax").value = node.getElementsByTagName("FAX").item(0).text;
                    document.getElementById("txtGardianFrtName").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
                    //document.getElementById("txtNG_guardian_title").value = node.getElementsByTagName("FIRST_NAME").item(0).text;
                    document.getElementById("txtGardianLstName").value = node.getElementsByTagName("LAST_NAME").item(0).text;
                    document.getElementById("txtGardianMidName").value = node.getElementsByTagName("MIDDLE_NAME").item(0).text;
                    document.getElementById("txtGardianPhone").value = node.getElementsByTagName("PHONE").item(0).text;
                    document.getElementById("txtGardianPIN").value = node.getElementsByTagName("PIN").item(0).text;
                    document.getElementById("txtGardianState").value = node.getElementsByTagName("STATE").item(0).text;

                    // CODE TO EXECUTE NOMINEE DETAILS
                    document.all("pnlGardianDetails").style.display = "none";
                    document.all("pnlNomineeDetails").style.display = "inline";
                    //document.all("pnlNGDetails").style.display="inline";
                    document.all("optNGNone").checked = false;

                }


                // GUARDIAN DETAILS 
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/GUARDIAN");
                if (node != null) {
                    document.all("optNominee").checked = "true";

                    optNomineeGuardian_onclick();
                    //optNominee_onclick();				

                    document.getElementById("txtNGFrtName").value
                        = node.getElementsByTagName("NAME").item(0).text

                    document.getElementById("txtHldrTitle").value =
                        node.getElementsByTagName("TITLE").item(0).text


                    document.getElementById("txtNGAdd1").value
                        = node.getElementsByTagName("ADDRESS1").item(0).text

                    document.getElementById("txtNGAdd2").value
                        = node.getElementsByTagName("ADDRESS2").item(0).text

                    document.getElementById("txtNGAdd3").value
                        = node.getElementsByTagName("ADDRESS3").item(0).text

                    //document.getElementById("txtNGAdd4").value 
                    //	= node.getElementsByTagName("ADDRESS4").item(0).text

                    document.getElementById("txtNGPIN").value
                        = node.getElementsByTagName("PIN").item(0).text;

                    //document.getElementById("txtNomineeDOB").value 
                    //	= node.getElementsByTagName("DOB").item(0).text;							

                    //try
                    // {
                    //if (node.getElementsByTagName("IS_MINOR").item(0).text== "True")						
                    //	document.getElementById("chkNomineeIsMinor").checked = "true" ;					
                    //	else 		
                    //	document.getElementById("chkNomineeIsMinor").checked = "false" ;			
                    //	}
                    //	catch(e){}

                    //  if (node.getElementsByTagName("RELATION").item(0).text!="")
                    //    document.getElementById("lstNomineeRelation").value 
                    //    = node.getElementsByTagName("RELATION").item(0).text ;		 
                }

                //------------------------GARDIAN--------------------
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/FIRST_HOLDER");
                if (node != null) {
                    document.getElementById("txtGardianFrtName").value
                        = node.getElementsByTagName("NAME").item(0).text

                    document.getElementById("txtHldrTitle").value =
                        node.getElementsByTagName("TITLE").item(0).text

                    document.getElementById("txtGardianAdd1").value
                        = node.getElementsByTagName("ADDRESS1").item(0).text

                    document.getElementById("txtGardianAdd2").value
                        = node.getElementsByTagName("ADDRESS2").item(0).text

                    document.getElementById("txtGardianAdd3").value
                        = node.getElementsByTagName("ADDRESS3").item(0).text

                    //document.getElementById("txtNGAdd4").value 
                    //	= node.getElementsByTagName("ADDRESS4").item(0).text

                    document.getElementById("txtGardianPIN").value
                        = node.getElementsByTagName("PIN").item(0).text;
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
                node = ResponseXMLDOM.selectSingleNode("RESPONSE/CADDRESS");
                if (node != null) {
                    document.getElementById("txtCAddress1").value = node.getElementsByTagName("ADDRESS1").item(0).text
                    document.getElementById("txtCAddress2").value = node.getElementsByTagName("ADDRESS2").item(0).text
                    document.getElementById("txtCAddress3").value = node.getElementsByTagName("ADDRESS3").item(0).text
                    document.getElementById("txtCAddress4").value = node.getElementsByTagName("ADDRESS4").item(0).text
                    document.getElementById("txtCCntPerson").value = node.getElementsByTagName("CONTACT_PERSON").item(0).text
                    document.getElementById("txtCeMail").value = node.getElementsByTagName("EMAIL").item(0).text
                    document.getElementById("txtCFAX").value = node.getElementsByTagName("FAX").item(0).text
                    document.getElementById("txtCPhone").value = node.getElementsByTagName("PHONE").item(0).text
                    document.getElementById("txtCPIN").value = node.getElementsByTagName("PHONE_IND").item(0).text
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
                    document.getElementById("ddlNRILState").value = node.getElementsByTagName("STATE").item(0).text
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

        function cmdNomineeChange_onclick() {
            document.all("chkGardianAddress").disabled = false;
            document.all("chkNGAddress").disabled = false;
            document.all("txtNGFrtName").disabled = false;
            document.all("txtNGMidName").disabled = false;
            document.all("txtNGLstName").disabled = false;
            document.all("txtNGAdd1").disabled = false;
            document.all("txtNGAdd2").disabled = false;
            document.all("txtNGAdd3").disabled = false;
            document.all("txtNGCity").disabled = false;
            document.all("txtNGState").disabled = false;
            document.all("txtNGPIN").disabled = false;
            document.all("txtNGCountry").disabled = false;
            //document.all("lstNGPhnInd").disabled= false ; 	
            document.all("txtNGPhone").disabled = false;
            document.all("txtNGFax").disabled = false;
            //Mayur D. | 23052025 | CDSL Nominee Circular 
            document.all("txtFirstNomineeDrivingLicense").disabled = false;
            document.all("txtFirstNomineePassport").disabled = false;
            document.all("txtSecondNomineeDrivingLicense").disabled = false;
            document.all("txtSecondNomineePassport").disabled = false;
            document.all("txtThirdNomineeDrivingLicense").disabled = false;
            document.all("txtThirdNomineePassport").disabled = false;
            // Mayur D. | 23052025 | CDSL Nominee Circular end 
            document.all("txtNGEmail").disabled = false;
            document.all("txtNPAN").disabled = false;
            document.all("txtNUID").disabled = false;
            document.all("lstNomineeRelation").disabled = false;
            document.all("chkNomineeIsMinor").disabled = false;
            document.all("txtNomineeDOB").disabled = false;
            //document.all("lstGrdAltPhnInd").disabled = false;
            document.all("txtGrdAltPhn").disabled = false;
            document.all("txtGrdITWard").disabled = false;
            document.all("txtGrdPAN").disabled = false;
            document.all("txtGrdUsrTxt1").disabled = false;
            document.all("txtGrdUsrTxt2").disabled = false;
            document.all("txtGrdUsrTxt3").disabled = false;
            document.all("txtNGState").disabled = false;
            document.all("txtNGPhone").disabled = false;
            document.all("txtNGPhone").disabled = false;
            document.all("txtNGFax").disabled = false;
            //Mayur D. | 23052025 | CDSL Nominee Circular
            document.all("txtFirstNomineeDrivingLicense").disabled = false;
            document.all("txtFirstNomineePassport").disabled = false;
            document.all("txtSecondNomineeDrivingLicense").disabled = false;
            document.all("txtSecondNomineePassport").disabled = false;
            document.all("txtThirdNomineeDrivingLicense").disabled = false;
            document.all("txtThirdNomineePassport").disabled = false;
            document.all("lblFlgNMDeState").style.visibility = "visible";
            document.all("lstFlgNMDeState").style.visibility = "visible";
            //Mayur D. | 23052025 | CDSL Nominee Circular end
            //--------gardian----------------------------			
            document.all("txtGardianFrtName").disabled = false;
            document.all("txtGardianMidName").disabled = false;
            document.all("txtGardianLstName").disabled = false;
            document.all("txtGardianAdd1").disabled = false;
            document.all("txtGardianAdd2").disabled = false;
            document.all("txtGardianAdd3").disabled = false;
            document.all("txtGardianCity").disabled = false;
            document.all("txtGardianState").disabled = false;
            document.all("txtGardianPIN").disabled = false;
            document.all("txtGardianCountry").disabled = false;
            //document.all("lstGardianPhnInd").disabled= false ; 	
            document.all("txtGardianPhone").disabled = false;
            document.all("txtGardianFax").disabled = false;

            document.all("cmdNomineeDone").style.display = "inline";
            document.all("cmdNomineeCancel").style.display = "inline";
            document.all("cmdNomineeChange").style.display = "none"

            tempNFrtName = document.all("txtNGFrtName").value;
            tempNMidName = document.all("txtNGMidName").value;
            tempNLstName = document.all("txtNGLstName").value;
            tempNAdd1 = document.all("txtNGAdd1").value;
            tempNAdd2 = document.all("txtNGAdd2").value;
            tempNAdd3 = document.all("txtNGAdd3").value;
            tempNCity = document.all("txtNGCity").value;
            tempNState = document.all("txtNGState").value;
            tempNPIN = document.all("txtNGPIN").value;
            tempNCountry = document.all("txtNGCountry").value;
            //tempNPhnInd=document.all("lstNGPhnInd").value ;
            tempNPhone = document.all("txtNGPhone").value;
            tempNFax = document.all("txtNGFax").value;
            //Mayur D. | 23052025 | CDSL Nominee Circular 
            tempNDrivingLicense = document.all("txtFirstNomineeDrivingLicense").value;
            tempNFirstNomineePassport = document.all("txtFirstNomineePassport").value;
            //Mayur D. | 23052025 | CDSL Nominee Circular | end
            tempNEmail = document.all("txtNGEmail").value;
            tempNPAN = document.all("txtNPAN").value;
            tempNUID = document.all("txtNUID").value;
            tempNomineeRelation = document.all("lstNomineeRelation").value;
            tempNomineeIsMinor = document.all("chkNomineeIsMinor").checked;
            tempNomineeDOB = document.all("txtNomineeDOB").value;
            //----------Gardian---------------------------------
            tempGardianFrtName = document.all("txtGardianFrtName").value;
            tempGardianMidName = document.all("txtGardianMidName").value;
            tempGardianLstName = document.all("txtGardianLstName").value;
            tempGardianAdd1 = document.all("txtGardianAdd1").value;
            tempGardianAdd2 = document.all("txtGardianAdd2").value;
            tempGardianAdd3 = document.all("txtGardianAdd3").value;
            tempGardianCity = document.all("txtGardianCity").value;
            tempGardianState = document.all("txtGardianState").value;
            tempGardianPIN = document.all("txtGardianPIN").value;
            tempGardianCountry = document.all("txtGardianCountry").value;
            //tempGardianPhnInd=document.all("lstGardianPhnInd").value ;
            tempGardianPhone = document.all("txtGardianPhone").value;
            tempGardianFax = document.all("txtGardianFax").value;
        }
        function cmdNomineeDone_onclick() {

            var account = document.all("hdnSelectedItem").value;
            var user = document.all("hdnSessionUser").value;
            var Name = document.all("txtNGFrtName").value;
            var secName = document.all("txtNGMidName").value;
            var lstName = document.all("txtNGLstName").value;
            var Address1 = document.all("txtNGAdd1").value;
            var Address2 = document.all("txtNGAdd2").value;
            var Address3 = document.all("txtNGAdd3").value;
            var PIN = document.all("txtNGPIN").value;
            var city = document.all("txtNGCity").value;
            var state = document.all("txtNGState").value;
            var country = document.all("txtNGCountry").value;
            //var phInd=	document.all("lstNGPhnInd").value ;
            var phone = document.all("txtNGPhone").value;
            var Fax = document.all("txtNGFax").value;
            var Email = document.all("txtNGEmail").value;
            var PAN = document.all("txtNPAN").value;
            var UID = document.all("txtNUID").value;
            var Relation = document.all("lstNomineeRelation").value;
            var isMinor = document.all("chkNomineeIsMinor").checked;
            var date = document.all("txtNomineeDOB").value;
            var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
            var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
            //NsdlInvAcct.aspx?op_id=CHANGE_NOMINEE
            var szRequest = "";

            szRequest = "&ACCT_ID=" + account;
            szRequest += "&USER=" + user;
            szRequest += "&NAME=" + Name;
            szRequest += "&SECNAME=" + secName;
            szRequest += "&LSTNAME=" + lstName;
            szRequest += "&ADDRESS1=" + Address1;
            szRequest += "&ADDRESS2=" + Address2;
            szRequest += "&ADDRESS3=" + Address3;
            szRequest += "&PIN=" + PIN;
            szRequest += "&CITY=" + city;
            szRequest += "&STATE=" + state;
            szRequest += "&COUNTRY=" + country;
            szRequest += "&PHONE_INDICATOR=" + phInd;
            szRequest += "&PHONE=" + phone;
            szRequest += "&FAX=" + Fax;
            szRequest += "&RELATION=" + Relation;
            szRequest += "&DATE=" + date;
            szRequest += "&ISMINOR=" + isMinor;
            var szURL = "CLI_SimpleAcct_MPOA.aspx?OP_ID=CHANGE_NOMINEE" + szRequest
            var szHttpMethod = "POST";
            objHTTP.Open(szHttpMethod, szURL, false);
            objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            objHTTP.Send(2);
            var szReply = objHTTP.ResponseText;
            document.all("cmdNomineeDone").style.display = "none";
            document.all("cmdNomineeCancel").style.display = "none";
            document.all("cmdNomineeChange").style.display = "inline"
            document.all("chkNGAddress").disabled = true;
            document.all("chkGardianAddress").disabled = true;
            document.all("txtNGFrtName").disabled = true;
            document.all("txtNGMidName").disabled = true;
            document.all("txtNGLstName").disabled = true;
            document.all("txtNGAdd1").disabled = true;
            document.all("txtNGAdd2").disabled = true;
            document.all("txtNGAdd3").disabled = true;
            //document.all("txtNGAddress4").disabled= true ; 
            document.all("txtNGPIN").disabled = true;
            document.all("lstNomineeRelation").disabled = true;
            document.all("chkNomineeIsMinor").disabled = true;
            document.all("txtNomineeDOB").disabled = true;
            document.all("txtNGCity").disabled = true;
            document.all("txtNGState").disabled = true;
            document.all("txtNGCountry").disabled = true;
            //document.all("lstNGPhnInd").disabled= true ; 
            document.all("txtNGPhone").disabled = true;
            document.all("txtNGFax").disabled = true;
            document.all("txtNGEmail").disabled = true;
            document.all("txtNPAN").disabled = true;
            document.all("txtNUID").disabled = true;

            //--------------Gardian------------------------			
            document.all("chkGardianAddress").disabled = true;
            document.all("chkNGAddress").disabled = true;
            document.all("txtGardianFrtName").disabled = true;
            document.all("txtGardianMidName").disabled = true;
            document.all("txtGardianLstName").disabled = true;
            document.all("txtGardianAdd1").disabled = true;
            document.all("txtGardianAdd2").disabled = true;
            document.all("txtGardianAdd3").disabled = true;
            //document.all("txtNGAddress4").disabled= true ; 
            document.all("txtGardianPIN").disabled = true;
            document.all("txtGardianCity").disabled = true;
            document.all("txtGardianState").disabled = true;
            document.all("txtGardianCountry").disabled = true;
            //document.all("lstGardianPhnInd").disabled= true ; 
            document.all("txtGardianPhone").disabled = true;
            document.all("txtGardianFax").disabled = true;
        }
        function cmdNomineeCancel_onclick() {
            document.all("cmdNomineeDone").style.display = "none";
            document.all("cmdNomineeCancel").style.display = "none";
            document.all("cmdNomineeChange").style.display = "inline"

            document.all("txtNGFrtName").disabled = true;
            document.all("txtNGMidName").disabled = true;
            document.all("txtNGLstName").disabled = true;
            document.all("txtNGAdd1").disabled = true;
            document.all("txtNGAdd2").disabled = true;
            document.all("txtNGAdd3").disabled = true;
            document.all("txtNGCity").disabled = true;
            document.all("txtNGState").disabled = true;
            document.all("txtNGPIN").disabled = true;
            document.all("txtNGCountry").disabled = true;
            //document.all("lstNGPhnInd").disabled= true ; 	
            document.all("txtNGPhone").disabled = true;
            document.all("txtNGFax").disabled = true;
            //Mayur D. | 23052025 | CDSL Nominee Circular
            //document.all("txtFirstNomineeDrivingLicense").disabled = true;
            //document.all("txtFirstNomineePassport").disabled = true;
            //document.all("txtSecondNomineeDrivingLicense").disabled = true;
            //document.all("txtSecondNomineePassport").disabled = true;
            //document.all("txtThirdNomineeDrivingLicense").disabled = true;
            //document.all("txtThirdNomineePassport").disabled = true;
            // document.all("lblFlgNMDeState").style.visibility = "hidden";
            //document.all("lstFlgNMDeState").style.visibility = "hidden";
            // document.all("lstFlgNMDeState").value = 1;
            //Mayur D. | 23052025 | CDSL Nominee Circular end
            document.all("txtNGEmail").disabled = true;
            document.all("txtNPAN").disabled = true;
            document.all("txtNUID").disabled = true;
            document.all("lstNomineeRelation").disabled = true;
            document.all("chkNomineeIsMinor").disabled = true;
            document.all("txtNomineeDOB").disabled = true;


            document.all("txtNGFrtName").value = tempNFrtName;
            document.all("txtNGMidName").value = tempNMidName;
            document.all("txtNGLstName").value = tempNLstName;
            document.all("txtNGAdd1").value = tempNAdd1;
            document.all("txtNGAdd2").value = tempNAdd2;
            document.all("txtNGAdd3").value = tempNAdd3;
            document.all("txtNGCity").value = tempNCity;
            document.all("txtNGState").value = tempNState;
            document.all("txtNGPIN").value = tempNPIN;
            document.all("txtNGCountry").value = tempNCountry;
            //document.all("lstNGPhnInd").value = tempNPhnInd;
            document.all("txtNGPhone").value = tempNPhone;
            document.all("txtNGFax").value = tempNFax;
            //Mayur D. | 23052025 | CDSL Nominee Circular 
            document.all("txtFirstNomineeDrivingLicense").value = tempNDrivingLicense;
            document.all("txtFirstNomineePassport").value = tempNFirstNomineePassport;
            //Mayur D. | 23052025 | CDSL Nominee Circular | end|
            document.all("txtNGEmail").value = tempNEmail;
            document.all("txtNPAN").value = tempNPAN;
            document.all("txtNUID").value = tempNUID;
            document.all("lstNomineeRelation").value = tempNomineeRelation;
            //document.all("chkNomineeIsMinor
            //alert(tempNomineeIsMinor);
            document.all("chkNomineeIsMinor").checked = tempNomineeIsMinor;
            document.all("txtNomineeDOB").value = tempNomineeDOB;

            //-----------------Gardian-----------------

            document.all("txtGardianFrtName").disabled = true;
            document.all("txtGardianMidName").disabled = true;
            document.all("txtGardianLstName").disabled = true;
            document.all("txtGardianAdd1").disabled = true;
            document.all("txtGardianAdd2").disabled = true;
            document.all("txtGardianAdd3").disabled = true;
            document.all("txtGardianCity").disabled = true;
            document.all("txtGardianState").disabled = true;
            document.all("txtGardianPIN").disabled = true;
            document.all("txtGardianCountry").disabled = true;
            //document.all("lstGardianPhnInd").disabled= true ; 	
            document.all("txtGardianPhone").disabled = true;
            document.all("txtGardianFax").disabled = true;

            document.all("txtGardianFrtName").value = tempGardianFrtName;
            document.all("txtGardianMidName").value = tempGardianMidName;
            document.all("txtGardianLstName").value = tempGardianLstName;
            document.all("txtGardianAdd1").value = tempGardianAdd1;
            document.all("txtGardianAdd2").value = tempGardianAdd2;
            document.all("txtGardianAdd3").value = tempGardianAdd3;
            document.all("txtGardianCity").value = tempGardianCity;
            document.all("txtGardianState").value = tempGardianState;
            document.all("txtGardianPIN").value = tempGardianPIN;
            document.all("txtGardianCountry").value = tempGardianCountry;
            //document.all("lstGardianPhnInd").value = tempGardianPhnInd;
            document.all("txtGardianPhone").value = tempGardianPhone;
            document.all("txtGardianFax").value = tempGardianFax;
        }


        function check_empty_Guardian() {
            if (
                document.all("txtGardianTitle").value != "" ||
                document.all("txtGardianFrtName").value != "" ||
                document.all("txtGardianMidName").value != "" ||
                document.all("txtGardianLstName").value != "" ||
                document.all("txtGardianSuffx").value != "" ||
                document.all("txtGardianAdd1").value != "" ||
                document.all("txtGardianAdd2").value != "" ||
                document.all("txtGardianAdd3").value != "" ||
                document.all("txtGardianCity").value != "" ||
                document.all("txtGardianPIN").value != "" ||
                document.all("txtGardianState").value != "" ||
                //document.all("txtGardianCountry").value != "" ||
                document.all("txtGardianPhone").value != "" ||
                document.all("txtGardianFax").value != "" ||
                //document.all("lstGardianPhnInd").value != "" ||
                document.all("txtGrdPAN").value != "" ||
                document.all("txtGrdITWard").value != "" ||
                document.all("txtGrdAltPhn").value != "" ||
                //document.all("lstGrdAltPhnInd").value != "" ||
                document.all("txtGrdUsrTxt1").value != "" ||
                document.all("txtGrdUsrTxt2").value != ""
            )
                return true;
            else
                return false;
        }

        function check_empty_Nominee() {
            if (
                document.all("txtNG_title").value != "" ||
                document.all("txtNGFrtName").value != "" ||
                document.all("txtNGMidName").value != "" ||
                document.all("txtNGLstName").value != "" ||
                document.all("txtNomineeSuffx").value != "" ||
                document.all("txtNGAdd1").value != "" ||
                document.all("txtNGAdd2").value != "" ||
                document.all("txtNGAdd3").value != "" ||
                document.all("txtNGCity").value != "" ||
                document.all("txtNGPIN").value != "" ||
                document.all("txtNGState").value != "" ||
                document.all("txtNGCountry").value != "" ||
                document.all("txtNGPhone").value != "" ||
                document.all("txtNGFax").value != "" ||
                document.all("txtNGEmail").value != "" ||
                document.all("txtNPAN").value != "" ||
                document.all("txtNUID").value != "" ||
                document.all("txtNomineeDOB").value != "dd/mm/yyyy" ||
                //document.all("lstNGPhnInd").value != "" ||
                document.all("txtNomineeDOB").value != "dd/mm/yyyy"
            )
                return true;
            else
                return false;
        }
        function clear_guardian() {

            document.all("txtGardianTitle").value = "";
            document.all("chkGardianAddress").checked = false
            document.all("txtGardianFrtName").value = "";
            document.all("txtGardianMidName").value = "";
            document.all("txtGardianLstName").value = "";
            document.all("txtGardianSuffx").value = "";
            document.all("txtGardianAdd1").value = "";
            document.all("txtGardianAdd2").value = "";
            document.all("txtGardianAdd3").value = "";
            document.all("txtGardianCity").value = "";
            document.all("txtGardianPIN").value = "";
            document.all("txtGardianState").value = "";
            document.all("txtGardianCountry").value = "";
            document.all("txtGardianPhone").value = "";
            document.all("txtGardianFax").value = "";

            //document.all("lstGardianPhnInd").value = "";
            document.all("txtGrdPAN").value = "";
            document.all("txtGrdITWard").value = "";
            document.all("txtGrdAltPhn").value = "";
            //document.all("lstGrdAltPhnInd").value = "";
            document.all("txtGrdUsrTxt1").value = "";
            document.all("txtGrdUsrTxt2").value = "";
        }

        function onclick_lnkViewNomGuar(flag) {

            if (flag == 'G') {
                document.all("pnlNomineeDetails").style.display = "inline";
                document.all("pnlGardianDetails").style.display = "None";
                document.all("tblNomineeList").style.display = "inline";
            }
            else {

                document.all("pnlGardianDetails").style.display = "inline";
                document.all("pnlNomineeDetails").style.display = "None";
                document.all("tblNomineeList").style.display = "None";
            }
        }

        function clear_Nominee() {

            document.all("txtNG_title").value = "";
            document.all("txtNGFrtName").value = "";
            document.all("txtNGMidName").value = "";
            document.all("txtNGLstName").value = "";
            document.all("txtNomineeSuffx").value = "";
            document.all("txtNGAdd1").value = "";
            document.all("txtNGAdd2").value = "";
            document.all("txtNGAdd3").value = "";
            document.all("txtNGCity").value = "";
            document.all("txtNGPIN").value = "";
            document.all("txtNGState").value = "";
            document.all("txtNGCountry").value = "";
            document.all("txtNGPhone").value = "";
            document.all("txtNGFax").value = "";
            //Mayur D. | 23052025 | CDSL Nominee Circular 
            document.all("txtFirstNomineeDrivingLicense").value = "";
            document.all("txtFirstNomineePassport").value = "";
            document.all("txtSecondNomineeDrivingLicense").value = "";
            document.all("txtSecondNomineePassport").value = "";
            document.all("txtThirdNomineeDrivingLicense").value = "";
            document.all("txtThirdNomineePassport").value = "";
            //Mayur D. | 23052025 | CDSL Nominee Circular end
            document.all("txtNGEmail").value = "";
            document.all("txtNPAN").value = "";
            document.all("txtNUID").value = "";
            document.all("chkNomineeIsMinor").checked = false;
            document.all("txtNomineeDOB").value = "dd/mm/yyyy";
            //document.all("lstNGPhnInd").value = "";
            document.all("lstNomineeRelation").value = "-1";
            document.all("txtNomineeDOB").value = "dd/mm/yyyy";
            document.all("chkNGAddress").checked = false;

            document.all("txtSharePercentage").value = "";
            document.all("chkResidualSecuritiesFlag").checked = false;
            document.all("txtOtherBankAcctNo").value = "";
            document.all("ddlOtherBankAcctType").value = "-1";
            document.all("txtOtherBankCode").value = "";
            document.all("txtOtherBankName").value = "";
            document.all("txtOtherClientId").value = "";

            document.all("txtSecNomineeTitle").value = "";
            document.all("txtSecNomineeFirstName").value = "";
            document.all("txtSecNomineeMiddleName").value = "";
            document.all("txtSecNomineeLastName").value = "";
            document.all("txtSecNomineeSuffix").value = "";
            document.all("txtSecNomineeAddress1").value = "";
            document.all("txtSecNomineeAddress2").value = "";
            document.all("txtSecNomineeAddress3").value = "";
            document.all("txtSecNomineeCity").value = "";
            document.all("txtSecNomineePin").value = "";
            document.all("txtSecNomineeState").value = "";
            document.all("txtSecNomineeCountry").value = "";
            document.all("txtSecNomineePhone").value = "";
            document.all("txtSecNomineeFax").value = "";
            document.all("txtSecNomineeEmailId").value = "";
            document.all("txtSecNomineePan").value = "";
            document.all("txtSecNomineeUid").value = "";
            document.all("chkSecNomineeIsMinor").checked = false;
            document.all("txtSecNomineeDob").value = "dd/mm/yyyy";
            //document.all("ddlSecNomineePhoneIndicator").value = "";
            document.all("lstSecNomineeRelationshipCode").value = "-1";

            document.all("chkSecNGAddress").checked = false;
            document.all("txtSecNomineeSharePercentage").value = "";
            document.all("chkSecNomineeResidualSecuritiesFlag").checked = false;
            document.all("txtSecNomineeOtherBankAcctNo").value = "";
            document.all("ddlSecNomineeOtherBankAcctType").value = "-1";
            document.all("txtSecNomineeOtherBankCode").value = "";
            document.all("txtSecNomineeOtherBankName").value = "";
            document.all("txtSecNomineeOtherClientId").value = "";
            //3rd nominee
            document.all("txtThirdNomineeTitle").value = "";
            document.all("txtThirdNomineeFirstName").value = "";
            document.all("txtThirdNomineeMiddleName").value = "";
            document.all("txtThirdNomineeLastName").value = "";
            document.all("txtThirdNomineeSuffix").value = "";
            document.all("txtThirdNomineeAddress1").value = "";
            document.all("txtThirdNomineeAddress2").value = "";
            document.all("txtThirdNomineeAddress3").value = "";
            document.all("txtThirdNomineeCity").value = "";
            document.all("txtThirdNomineePin").value = "";
            document.all("txtThirdNomineeState").value = "";
            document.all("txtThirdNomineeCountry").value = "";
            document.all("txtThirdNomineePhone").value = "";
            document.all("txtThirdNomineeFax").value = "";
            document.all("txtThirdNomineeEmailId").value = "";
            document.all("txtThirdNomineePan").value = "";
            document.all("txtThirdNomineeUid").value = "";
            document.all("chkThirdNomineeIsMinor").checked = false;
            document.all("txtThirdNomineeDob").value = "dd/mm/yyyy";
            //document.all("ddlThirdNomineePhoneIndicator").value = "";
            document.all("ddlThirdNomineeRelationshipCode").value = "-1";

            document.all("chkThrdNGAddress").checked = false;
            document.all("txtThirdNomineeSharePercentage").value = "";
            document.all("chkThirdNomineeResidualSecuritiesFlag").checked = false;
            document.all("txtThirdNomineeOtherBankAcctNo").value = "";
            document.all("ddlThirdNomineeOtherBankAcctType").value = "-1";
            document.all("txtThirdNomineeOtherBankCode").value = "";
            document.all("txtThirdNomineeOtherBankName").value = "";
            document.all("txtThirdNomineeOtherClientId").value = "";
        }

        function optNomineeGuardian_onclick() {

            if (document.all("optGuardian").checked == false) {
                if (check_empty_Guardian() == true) {
                    if (!window.confirm("Do you want to  unchecked Guardian Details.\n Changes will be lost??")) {
                        document.all("optGuardian").checked = true;
                        return false;
                    }
                    else {
                        clear_guardian();
                    }
                }
            }

            if (event.srcElement.id == 'optGuardian') {
                if (document.all("optGuardian").checked == true) {
                    //opttblNomineeList_onclick('1');
                    opttblNomineeList_onclick(document.all("hdnCurrentNom").value);
                    document.all("tblNomineeList").style.display = "none";
                    document.all("pnlGardianDetails").style.display = "inline";
                    document.all("pnlNomineeDetails").style.display = "none";
                    document.all("pnlNomineeDetails2").style.display = "none";
                    document.all("pnlNomineeDetails3").style.display = "none";
                    document.all("optNGNone").checked = false;
                    document.all("rowNegativeNDtls").style.display = "none";
                    document.all("chkNomineeIsMinor").checked = false;
                    //Mayur D. 05June2025
                    document.all("lblFlgNMDeState").style.display = "none";
                    document.all("lstFlgNMDeState").style.display = "none";
                    //Mayur D. 05June2025 end
                    chkMinor_onclick();
                    //document.all("lstNomineeRelation").value = "-1";  
                    //document.all("txtNomineeDOB").value = "dd/mm/yyyy"; 
                    //document.all("txtMinorNomGrdName").value = "";
                    //document.all("txtMinorNomGrdAdd1").value = "";
                    //document.all("txtMinorNomGrdAdd2").value = "";
                    //document.all("txtMinorNomGrdAdd3").value = "";
                    //document.all("txtMinorNomGrdAdd4").value = "";
                    //document.all("txtMinorNomGrdPIN").value = "";		
                    //document.all("chkNegativeNomination").checked = false;
                    //document.all("txtNegativeNRemark").value ="";
                }

                else if (document.all("optNominee").checked == true) {

                    //opttblNomineeList_onclick('1');
                    opttblNomineeList_onclick(document.all("hdnCurrentNom").value);
                    document.all("tblNomineeList").style.display = "block";

                    var nomchk = document.all("hdnCurrentNom").value;
                    document.all("optNomineeTable" + nomchk).checked = "true";
                    document.all("pnlGardianDetails").style.display = "none";
                    document.all("pnlNomineeDetails").style.display = "inline";
                    document.all("pnlNomineeDetails2").style.display = "inline";
                    document.all("pnlNomineeDetails3").style.display = "inline";
                    document.all("rowNegativeNDtls").style.display = "none";
                    document.all("optNGNone").checked = false;
                    document.all("chkNegativeNomination").checked = false;
                    document.all("txtNegativeNRemark").value = "";
                    //Mayur D.
                    document.all("lblFlgNMDeState").style.display = "inline";
                    document.all("lstFlgNMDeState").style.display = "inline-block";
                    //Mayur D. end
                }
                else
                    onClickNGNone();
            }
            else if (event.srcElement.id == 'optNominee') {
                if (document.all("optNominee").checked == false) {
                    if (check_empty_Nominee() == true) {
                        if (!window.confirm("Do you want to  unchecked Nominee Details.\n Changes will be lost??")) {
                            document.all("optNominee").checked = true;
                            return false;
                        }
                        else {
                            clear_Nominee();
                        }
                    }
                }
                if (document.all("optNominee").checked == true) {

                    //opttblNomineeList_onclick('1');
                    //Mayur D.
                    document.all("lblFlgNMDeState").style.display = "inline";
                    document.all("lstFlgNMDeState").style.display = "inline-block";

                    //Mayur D. end
                    opttblNomineeList_onclick(document.all("hdnCurrentNom").value);

                    var nomchk = document.all("hdnCurrentNom").value;
                    document.all("optNomineeTable" + nomchk).checked = "true";

                    document.all("tblNomineeList").style.display = "block";
                    document.all("tblNomineeList").style.display = "inline";
                    //		    document.all("optNomineeTable1").checked = "true";
                    document.all("pnlGardianDetails").style.display = "none";
                    document.all("pnlNomineeDetails").style.display = "inline";
                    document.all("pnlNomineeDetails2").style.display = "inline";
                    document.all("pnlNomineeDetails3").style.display = "inline";
                    //document.all("pnlNGDetails").style.display="inline";
                    document.all("rowNegativeNDtls").style.display = "none";
                    document.all("optNGNone").checked = false;

                    document.all("chkNegativeNomination").checked = false;
                    document.all("txtNegativeNRemark").value = "";
                }

                else if (document.all("optGuardian").checked == true) {
                    //opttblNomineeList_onclick('1');
                    opttblNomineeList_onclick(document.all("hdnCurrentNom").value);
                    document.all("tblNomineeList").style.display = "none";
                    document.all("pnlGardianDetails").style.display = "inline";
                    document.all("pnlNomineeDetails").style.display = "none";
                    document.all("pnlNomineeDetails2").style.display = "none";
                    document.all("pnlNomineeDetails3").style.display = "none";
                    //document.all("pnlNGDetails").style.display="inline";
                    document.all("optNGNone").checked = false;
                    document.all("rowNegativeNDtls").style.display = "none";
                    document.all("chkNomineeIsMinor").checked = false;
                    chkMinor_onclick();
                    document.all("lstNomineeRelation").value = "-1";
                    document.all("txtNomineeDOB").value = "dd/mm/yyyy";

                    document.all("txtMinorNomGrdName").value = "";
                    document.all("txtMinorNomGrdAdd1").value = "";
                    document.all("txtMinorNomGrdAdd2").value = "";
                    document.all("txtMinorNomGrdAdd3").value = "";
                    document.all("txtMinorNomGrdAdd4").value = "";
                    document.all("txtMinorNomGrdPIN").value = "";

                    document.all("chkNegativeNomination").checked = false;
                    document.all("txtNegativeNRemark").value = "";
                    //Mayur D. 05June2025
                    document.all("lblFlgNMDeState").style.display = "none";
                    document.all("lstFlgNMDeState").style.display = "none";
                    //Mayur D. 05June2025 end
                }
                else
                    onClickNGNone();

            }
            else {
                /* if(document.all("optNGNone").checked==true)
                 {
                    if(!window.confirm("Are you sure you wann't to cheched None??"))
                            {
                                document.all("optNGNone").checked=true;
                                return false ;
                            }
                    else*/
                onClickNGNone();
                //}		
            }

        }

        function onClickNGNone() {

            document.all("tblNomineeList").style.display = "none";
            document.all("optNGNone").checked = true;
            document.all("optNominee").checked = false;
            document.all("optGuardian").checked = false;
            document.all("pnlGardianDetails").style.display = "none";
            document.all("pnlNomineeDetails").style.display = "none";
            document.all("pnlNomineeDetails2").style.display = "none";
            document.all("pnlNomineeDetails3").style.display = "none";
            document.all("chkNomineeIsMinor").checked = false;
            chkMinor_onclick();
            document.all("txtMinorNomGrdName").value = "";
            document.all("txtMinorNomGrdAdd1").value = "";
            document.all("txtMinorNomGrdAdd2").value = "";
            document.all("txtMinorNomGrdAdd3").value = "";
            document.all("txtMinorNomGrdAdd4").value = "";
            document.all("txtMinorNomGrdPIN").value = "";
            document.all("rowNegativeNDtls").style.display = "inline";

            //Added by kajal for Minor Nominee Guardian
            document.all("txtMinorNomGrdTitle").value = "";
            document.all("txtMinorNomGrdMiddleName").value = "";
            document.all("txtMinorNomGrdLastName").value = "";
            document.all("txtMinorNomGrdSuffx").value = "";
            document.all("txtMinorNomGrdState").value = "";
            document.all("txtMinorNomGrdCountry").value = "";
            document.all("ddlNomineeGuardianRelationship").value = "-1";

            //2nd nominee
            document.all("chkNomineeIsMinor").checked = false;
            document.all("lstSecNomineeRelationshipCode").value = "-1";
            document.all("txtSecNomineeDob").value = "dd/mm/yyyy";
            document.all("txtSecNomineeGuardianFirstName").value = "";
            document.all("txtSecNomineeGuardianAddress1").value = "";
            document.all("txtSecNomineeGuardianAddress2").value = "";
            document.all("txtSecNomineeGuardianAddress3").value = "";
            document.all("txtSecNomineeGuardianCity").value = "";
            document.all("txtSecNomineeGuardianPin").value = "";
            document.all("txtSecNomineeGuardianTitle").value = "";
            document.all("txtSecNomineeGuardianMiddleName").value = "";
            document.all("txtSecNomineeGuardianLastName").value = "";
            document.all("txtSecNomineeGuardianSuffix").value = "";
            document.all("txtSecNomineeGuardianState").value = "";
            document.all("txtSecNomineeGuardianCountry").value = "";
            document.all("ddlSecNomineeGuardianRelationship").value = "-1";
            //3rd nominee
            document.all("chkSecNomineeIsMinor").checked = false;
            document.all("ddlThirdNomineeRelationshipCode").value = "-1";
            document.all("txtThirdNomineeDob").value = "dd/mm/yyyy";
            document.all("txtThrdNomineeGuardianFirstName").value = "";
            document.all("txtThrdNomineeGuardianAddress1").value = "";
            document.all("txtThrdNomineeGuardianAddress2").value = "";
            document.all("txtThrdNomineeGuardianAddress3").value = "";
            document.all("txtThrdNomineeGuardianCity").value = "";
            document.all("txtThrdNomineeGuardianPin").value = "";
            document.all("txtThrdNomineeGuardianTitle").value = "";
            document.all("txtThrdNomineeGuardianMiddleName").value = "";
            document.all("txtThrdNomineeGuardianLastName").value = "";
            document.all("txtThrdNomineeGuardianSuffix").value = "";
            document.all("txtThrdNomineeGuardianState").value = "";
            document.all("txtThrdNomineeGuardianCountry").value = "";
            document.all("ddlThirdNomineeGuardianRelationship").value = "-1";
            // Mayur D. | 04062025 | CDSL Nominee Circular  
            // document.all("lblFlgNMDeState").style.visibility = "hidden";
            //document.all("lstFlgNMDeState").style.visibility = "hidden";
            document.all("lblFlgNMDeState").style.display = "none";
            document.all("lstFlgNMDeState").style.display = "none";
            //document.all("lstFlgNMDeState").value = 1;
            // Mayur D. | 04062025 | CDSL Nominee Circular End
            //---------nominee--------
            clear_Nominee();
            //----------gardian-------
            clear_guardian();
        }
        function Tab_onclick(nriLocalAddess, crrAddress, nriFrgnAddress) {

            if (crrAddress) {
                //clsTabSelected
                document.all("ForeignAddress").className = "clsTab"
                document.all("CorrespondanceAddress").className = "clsTabSelected"
                document.all("LocalAddress").className = "clsTab"

                //document.all("pnlCrrAddress").style.display="inline";

                document.all("pnlNRILocalAddess").style.display = "none";
                document.all("pnlNRIFrgnAddress").style.display = "none";
                document.getElementById("ForeignAddress").bgcolor = "DarkGray";
                document.getElementById("LocalAddress").bgcolor = "DarkGray";
                document.getElementById("CorrespondanceAddress").bgcolor = "InfoBackground";
            }
            if (nriLocalAddess) {
                document.all("ForeignAddress").className = "clsTab"
                document.all("CorrespondanceAddress").className = "clsTab"
                document.all("LocalAddress").className = "clsTabSelected"


                document.all("pnlCrrAddress").style.display = "none";
                document.all("pnlNRILocalAddess").style.display = "inline";
                document.all("pnlNRIFrgnAddress").style.display = "none";
                document.getElementById("ForeignAddress").bgcolor = "DarkGray";
                document.getElementById("LocalAddress").bgcolor = "InfoBackground";
                document.getElementById("CorrespondanceAddress").bgcolor = "DarkGray";
            }
            if (nriFrgnAddress) {
                document.all("ForeignAddress").className = "clsTabSelected"
                document.all("CorrespondanceAddress").className = "clsTab"
                document.all("LocalAddress").className = "clsTab"

                document.all("pnlCrrAddress").style.display = "none";
                document.all("pnlNRILocalAddess").style.display = "none";
                document.all("pnlNRIFrgnAddress").style.display = "inline";
                document.getElementById("ForeignAddress").bgcolor = "#ffffff";
                document.getElementById("LocalAddress").bgcolor = "DarkGray";
                document.getElementById("CorrespondanceAddress").bgColor = "DarkGray";
            }

        }



        function populateErrorTable(sErrMsg) {
            if (sErrMsg.trim() == "") return;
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


            document.getElementById('errorDialog').style.visibility = "visible";
            parent.frames("main").Tblerror.style.display = "inline";


        }
        //---------------------
        function clearErrorTable() {
            var oTable;
            oTable = document.all("Tblerror");
            for (curr_row = oTable.rows.length - 1; curr_row >= 0; curr_row--)
                oTable.deleteRow(curr_row);
        }
        function validateDate(cntrl, datetime) {
            if (datetime != "dd/mm/yyyy") {
                if (!isDate(datetime, 2)) {
                    alert("date is not valid.");
                    cntrl.focus();
                }
            }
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
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3'>3rd Holder</option><option value='4' >All Holders</option></select>"

            if (SecHldrFlag == false && TrdHldrFlag == true)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='4' >All Holders</option></select>"

            if (SecHldrFlag == true && TrdHldrFlag == true)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='4' >All Holders</option></select>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='G' >General POA</option><option value='B' >Bank POA</option><option value='S'>Settlement</option><option value='P'>Margin Pledge</option><option value='M'>Mutual Fund</option><option value='T'>Tender Offer</option></select>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + refNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + PoaId + "'>&nbsp;<input  onclick='cmdPOAHelpList_OnClick(" + refNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' >"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveSignatory'>";

        }

        //function for adding ucc

        function cmdAddClientUCC_onClick(exchangeid) {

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
            newCell.innerHTML = "<select name='lstConsentflag' style='WIDTH: 200px; HEIGHT: 20px' readonly id='lstConsentflag'><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId' name = 'txtExchangeId' style='WIDTH: 150px; HEIGHT: 20px'  type='text' MaxLength='2' value = '" + exchangeid + "'>"

            //newCell.innerHTML = "<input  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtExchangeId' name = 'txtExchangeId' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + exchangeid + "'/>"
            //newCell = newRow.insertCell();

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtUniqueClientCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' type='text' MaxLength='11' value='' name='txtUniqueClientCode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtSegmentcode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'   style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' type='text' MaxLength='2' name='txtSegmentcode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtCM_ID'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 115px; HEIGHT: 20px' tabIndex='17' MaxLength='8' type='text' name='txtCM_ID'>"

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
            oTableSig = document.all("tblSignatoriesDtls");
            newRow = oTableSig.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();
            //Removed Masking because in reference Alpha Numeric Value is allowed
            //onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' 
            newCell.innerHTML = "<input  MaxLength='15' class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + refNoSign + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + signame + "'/>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='20'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryMidname' name = 'txtSignatoryMidname' style='WIDTH: 148px; HEIGHT: 20px' type='text'  value = '" + signame + "'/>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='20'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryLastname' name = 'txtSignatoryLastname' style='WIDTH: 148px; HEIGHT: 20px' type='text'  value = '" + signame + "'/>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + category + "' />"
                + "<input  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='" + CategoryVal(category) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='12' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtAadhar' name= 'txtAadhar' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + Aadhar + "'/>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtIsAadharverifyText' style='WIDTH: 150px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtIsAadharverifyText_onclick()' type='text' size='19' name='txtIsAadharverifyText' value = '" + IsAadharverify + "' />"
                + "<input  type = hidden id='txtIsAadharverifyValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtIsAadharverifyValue' value ='" + IsAadharverifyVal(IsAadharverify) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveClientSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveClientSignatory'>";

        }

        //for CMID HelpList Call
        function cmdSearchCMID_OnClick(refCMIDs) {
            var retVal;
            //Return by Modal Popup
            //retVal.ClearingHouseCode = ClearingHouseCode;
            //retVal.ClearingHouseName = ClearingHouseName;
            //retVal.ExchangeId = ExchangeId;
            //retVal.ExchangeName = ExchangeName;
            //retVal.CM_ID = CM_ID;
            //retVal.CM_Name = CM_Name;
            var oArg = new Object();
            oArg.ExchangeId = "";
            retVal = window.showModalDialog("FrameCMMasterHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtCMID" + refCMIDs).value = retVal.CM_ID;
                document.all("txtCMName" + refCMIDs).value = retVal.CM_Name;
                document.all("txtExCodeName" + refCMIDs).value = retVal.ExchangeId + " - " + retVal.ExchangeName;
            }
            return;
        }
        //For remove row from CMID Mapping Table
        function cmdRemoveCMID_onClick(targetRow) {
            oTable = document.all("tblCMIDs");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }
        // For Adding New Row In CMID Mapping Table
        function cmdAddCMIDs_onClick(CMName, ExCodeName) {
            //alert("inside cmdAddSignatory_onClick");
            var oTableSig;
            var newRow;
            var newCell;

            if (document.all("tblCMIDs").rows.length == 1)
                refCMIDs = 0;

            refCMIDs += 1;
            oTableSig = document.all("tblCMIDs");
            newRow = oTableSig.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='10' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtCMID" + refCMIDs + "' name= 'txtCMID' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '' readonly> <input  onclick='cmdSearchCMID_OnClick(" + refCMIDs + ");' class = 'InputButton' id='cmdCMIDHelpList" + refCMIDs + "' name = 'cmdCMIDHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='100'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtCMName" + refCMIDs + "' name = 'txtCMName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + CMName + "' readonly>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtExCodeName" + refCMIDs + "' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly  type='text' size='19' name='txtExCodeName' value = '" + ExCodeName + "' readonly >"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtLinkedDate" + refCMIDs + "' name = 'txtLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' readonly>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' onblur='validateDate(this,this.value)' class = 'inputText' id='txtDLinkedDate" + refCMIDs + "' name = 'txtDLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' readonly>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveCMID" + refCMIDs + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCMID_onClick(" + id + ")' type='button' value='-' name='cmdRemoveCMID'>";
        }
        // for disable and clear table on Trust Support flag change
        function chkTrustSupport_click(sLoadMode) {
            if (!document.all("chkTrustSupport").checked) {
                if (sLoadMode == "OnLoad") {
                    ClearCMIDTable();
                    document.getElementById("cmdCMIDs").disabled = true;
                }
                else {
                    if (window.confirm("TRUST Support will remove all mapped CMIDs. Do you want to continue?")) {
                        ClearCMIDTable();
                        document.getElementById("cmdCMIDs").disabled = true;
                    }
                }
            }
            else {
                if (!document.all("chkSMSFlag").checked) {
                    alert("SMS Alert is Mandatory for TRUST Registration.");
                    document.all("chkTrustSupport").checked = false;
                    return;
                }
                document.getElementById("cmdCMIDs").disabled = false;
            }
        }

        //It will delete all rows from table except Header row
        function ClearCMIDTable() {
            var table = document.getElementById("tblCMIDs");
            for (var i = table.rows.length - 1; i > 0; i--) {
                table.deleteRow(i);
            }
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

        function IsAadharverifyVal(IsAadharverifyVal) {

            if (IsAadharverifyVal == "--Select--")
                return "";
            if (IsAadharverifyVal == "Yes")
                return "Y";
            if (IsAadharverifyVal == "No")
                return "N";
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

        //
        function cmd_DisplayErrDialog_onclick() {
            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "inline";
            else
                errDlg.style.display = "none";
        }
        function optBoth_onclick() {
            document.all("txtCash").disabled = false;
            document.all("txtChequeAmt").disabled = false;
            document.all("txtChequeNo").disabled = false;
            document.all("txtPaymentBankName").disabled = false;
        }

        function optCash_onclick() {
            if (document.all("optCash").checked) {
                document.all("txtCash").disabled = false;
                document.all("txtChequeAmt").disabled = true
                document.all("txtChequeNo").disabled = true
                document.all("txtPaymentBankName").disabled = true

                if (document.all("txtChequeAmt").value != "") {
                    if (confirm("Remove all cheque details ?")) {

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
            }
            else {
                document.all("txtChequeAmt").disabled = true
                document.all("txtChequeNo").disabled = true
                document.all("txtPaymentBankName").disabled = true
                document.all("txtCash").disabled = false;
            }

        }
        function optCheque_onclick() {

            if (document.all("optCheque").checked) {
                document.all("txtCash").disabled = true;
                document.all("txtChequeAmt").disabled = false;
                document.all("txtChequeNo").disabled = false;

                document.all("txtPaymentBankName").disabled = false;

                if (document.all("txtCash").value != "") {
                    if (confirm("Remove all cash details ?")) {
                        document.all("txtCash").value = "";
                    }
                    else {
                        document.all("optBoth").checked = true;
                        optBoth_onclick();
                    }
                }
                else {
                    document.all("txtCash").disabled = true;
                }
            }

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
        function CDSLBankSearch() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm", oArg);
            if (retVal != null) {
                /*			
                if (event.srcElement.name =='cmdBankSearch')			
                { 
                    document.all("txtBankAcctNo").focus();
                    document.all("txtBankName").value = retVal.BankName;				
                    document.all("txtBankCode").value = retVal.BankCode;
                    if (document.all("chkCopyFinBnkDetails").checked)
                    {
                        document.all("txtDivBankName").value = document.all("txtBankName").value;				
                        document.all("txtDivBankCode").value = document.all("txtBankCode").value;
                    }
    
                }
                */
                if (event.srcElement.name == 'cmdDivBankSearch') {
                    if (!document.getElementById("txtDivBankAccntNo").disabled)
                        document.all("txtDivBankAccntNo").focus();

                    document.all("txtDivBankName").value = retVal.BankName;
                    document.all("txtDivBankCode").value = retVal.BankCode;
                    document.all("txtIFSC").value = retVal.IFSC;
                }
            }
        }

        //Added By Chandani for Bank Helplist First Nominee
        function CDSLBankSearchNominee() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm", oArg);
            if (retVal != null) {

                if (event.srcElement.name == 'cmdOtherBankSearch') {
                    document.all("txtOtherBankName").value = retVal.BankName;
                    document.all("txtOtherBankCode").value = retVal.BankCode;

                }
            }
        }
        //Added By Chandani for Bank Helplist Second Nominee
        function CDSLBankSearchSecNominee() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm", oArg);
            if (retVal != null) {

                if (event.srcElement.name == 'cmdSecNomineeOtherBankSearch') {
                    document.all("txtSecNomineeOtherBankName").value = retVal.BankName;
                    document.all("txtSecNomineeOtherBankCode").value = retVal.BankCode;

                }
            }
        }

        //Added By Chandani for Bank Helplist Third Nominee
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

        // For Residual Flag
        function chkResidualSecuritiesFlag_onClick() {
            if (document.all("chkResidualSecuritiesFlag").checked == true) {

                document.all("chkSecNomineeResidualSecuritiesFlag").checked = false;
                document.all("chkThirdNomineeResidualSecuritiesFlag").checked = false;

                document.all("chkSecNomineeResidualSecuritiesFlag").disabled = true;
                document.all("chkThirdNomineeResidualSecuritiesFlag").disabled = true;
            }
            else {
                document.all("chkSecNomineeResidualSecuritiesFlag").disabled = false;
                document.all("chkThirdNomineeResidualSecuritiesFlag").disabled = false;
            }
        }
        function chkSecNomineeResidualSecuritiesFlag_onClick() {
            if (document.all("chkSecNomineeResidualSecuritiesFlag").checked == true) {
                document.all("chkResidualSecuritiesFlag").checked = false;
                document.all("chkThirdNomineeResidualSecuritiesFlag").checked = false;

                document.all("chkResidualSecuritiesFlag").disabled = true;
                document.all("chkThirdNomineeResidualSecuritiesFlag").disabled = true;
            }
            else {
                document.all("chkResidualSecuritiesFlag").disabled = false;
                document.all("chkThirdNomineeResidualSecuritiesFlag").disabled = false;
            }
        }
        function chkThirdNomineeResidualSecuritiesFlag_onClick() {
            if (document.all("chkThirdNomineeResidualSecuritiesFlag").checked == true) {

                document.all("chkResidualSecuritiesFlag").checked = false;
                document.all("chkSecNomineeResidualSecuritiesFlag").checked = false;

                document.all("chkResidualSecuritiesFlag").disabled = true;
                document.all("chkSecNomineeResidualSecuritiesFlag").disabled = true;
            }
            else {
                document.all("chkResidualSecuritiesFlag").disabled = false;
                document.all("chkSecNomineeResidualSecuritiesFlag").disabled = false;
            }
        }
        //End
        function cmdSearchGroup_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameGroupHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtGroup").value = retVal.GroupName;
                document.getElementById("hdnGroup").value = retVal.GroupId;
            }
        }
        //Added by chandni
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
        function btnCountryFirstNomineelist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtNGCountry").value = retVal.CountryName;
                document.getElementById("txtFirstNomineeISDCode").value = retVal.ISDCode;
                document.getElementById("hdnFirstNomineeCountryISOCode").value = retVal.CountryCodeIso;
            }
        }
        function btnCountryFirstMinorNomlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtMinorNomGrdCountry").value = retVal.CountryName;
                document.getElementById("hdnFirstMinorNomGuarCountryISOCode").value = retVal.CountryCodeIso;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
            }
        }
        function btnCountrySecNomineelist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtSecNomineeCountry").value = retVal.CountryName;
                document.getElementById("txtSecNomineeISDCode").value = retVal.ISDCode;
                document.getElementById("hdnSecNomineeCountryISOCode").value = retVal.CountryCodeIso;
            }
        }
        function btnCountrySecNomineeGuarlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtSecNomineeGuardianCountry").value = retVal.CountryName;
                document.getElementById("hdnSecMinorNomGuarCountryISOCode").value = retVal.CountryCodeIso;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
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
        function btnCountryThrdNomineeGuarlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtThrdNomineeGuardianCountry").value = retVal.CountryName;
                document.getElementById("hdnThirdMinorNomGuarCountryISOCode").value = retVal.CountryCodeIso;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
            }
        }
        function btnISDSecHPhonelist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecHoldISDCodePhone").value = retVal.ISDCode;
            }
        }
        function btnISDSecHMobilelist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecHoldISDCodeMobile").value = retVal.ISDCode;
            }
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
        function btnISDFirstNomineePhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtFirstNomineeISDCode").value = retVal.ISDCode;
            }
        }
        function btnISDFirstNomineeGuarPhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtFirstNomineeGuarISDCode").value = retVal.ISDCode;
            }
        }
        function btnISDSecNomineePhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecNomineeISDCode").value = retVal.ISDCode;
            }
        }
        function btnISDSecNomineeGuarPhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtSecNomineeGuarISDCode").value = retVal.ISDCode;
            }
        }
        function btnISDThirdNomineePhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdNomineeISDCode").value = retVal.ISDCode;
            }
        }
        function btnISDThirdNomineeGuarPhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtThirdNomineeGuarISDCode").value = retVal.ISDCode;
            }
        }
        function btnNRILCountryHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtNRILCountry").value = retVal.CountryName;
                document.getElementById("hdnNRILocalCountryISOCode").value = retVal.CountryCodeIso;
            }
            if (document.all("txtNRILCountry").value.toUpperCase() == "INDIA") {
                document.all("txtNRILState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            } else {
                document.all("txtNRILState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
            }
        }
        function btnNRIFCountryHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtNRIFCountry").value = retVal.CountryName;
                document.getElementById("hdnNRIForeignCountryISOCode").value = retVal.CountryCodeIso;
            }
        }
        function btnGardianCountryHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtGardianCountry").value = retVal.CountryName;
                document.getElementById("txtGardianISDCode").value = retVal.ISDCode;
                document.getElementById("hdnFirstHolGuarCountryISOCode").value = retVal.CountryCodeIso;
            }
        }
        function btnISDGardianPhoneHlist_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {

                document.getElementById("txtGardianISDCode").value = retVal.ISDCode;
            }
        }
        //function btnISDGardianAltPhnHlist_onclick() {
        //    var oArg = null;
        //    var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
        //    if (retVal != null) {

        //        document.getElementById("txtGardianAltPhnISDCode").value = retVal.ISDCode;
        //    }
        //}
        //End


        function cmdBranchSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                if (!document.getElementById("txtHldrTitle").disabled)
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

        function cmdPOASearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/FramePOAHelpList.htm", oArg);
            if (retVal != null) {
                // document.all("txtHldrTitle").focus();
                document.getElementById("txtPOAFirstName").value = retVal.SchemeDesc;
                document.getElementById("txtPOAMiddleName").value = retVal.POAMIDDLENAME;
                document.getElementById("txtPOASuffix").value = retVal.POASUFFIX;
                if (retVal.POAEFFECTIVEFROMDATE != "" && retVal.POAEFFECTIVEFROMDATE != null) {
                    document.getElementById("txtPOAFromDate").value = retVal.POAEFFECTIVEFROMDATE;
                }
                if (retVal.POAEFFECTIVETODATE != "" && retVal.POAEFFECTIVETODATE != null) {
                    document.getElementById("txtPOAToDate").value = retVal.POAEFFECTIVETODATE;
                }

                document.getElementById("txtPOASetUpdate").value = retVal.POASETUPDATE;
                document.getElementById("txtPOARemark").value = retVal.POAREMARK;
                document.getElementById("txtPOAUsrTxt1").value = retVal.POAUSERFIELD1;
                document.getElementById("txtPOAUsrTxt2").value = retVal.POAUSERFIELD2;

                document.getElementById("txtPOAAddesss1").value = retVal.ADDRESS1;
                document.getElementById("txtPOAAddesss2").value = retVal.ADDRESS2;
                document.getElementById("txtPOAAddesss3").value = retVal.ADDRESS3;
                document.getElementById("txtPOACity").value = retVal.CITY;
                document.getElementById("txtPOAPIN").value = retVal.PINCODE;
                document.getElementById("txtPOAState").value = retVal.STATE;
                document.getElementById("txtPOAFAX").value = retVal.FAX;
                document.getElementById("txtPOAEmail").value = retVal.EMAIL1;
                //document.getElementById("txtPOAPriPh").value = retVal.PHONE_NO;
            }
        }

        function cmdPOAHolderSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/FramePOAHelpList.htm", oArg);
            if (retVal != null) {


            }
        }


           <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>
           <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>

        function Tab_onclick(pExstHolders, paddnHolders) {

            if (pExstHolders) {
                //clsTabSelected
                document.all("AddnHolders").className = "clsTab"
                document.all("ExtsHolders").className = "clsTabSelected"

                document.all("tblAddnHolders").style.display = "none";
                //2nd Jan 2025
                document.all("tabHoldContent").style.display = "inline";
                //2nd Jan 2025 |end
                document.getElementById("AddnHolders").bgcolor = "DarkGray";
                document.getElementById("ExtsHolders").bgcolor = "InfoBackground";
            }
            if (paddnHolders) {
                document.all("ExtsHolders").className = "clsTab"
                document.all("AddnHolders").className = "clsTabSelected"

                //2nd Jan 2025
                document.all("tabHoldContent").style.display = "none";
                //2nd Jan 2025 |end
                document.all("tblAddnHolders").style.display = "inline";

                document.getElementById("AddnHolders").bgcolor = "InfoBackground";
                document.getElementById("ExtsHolders").bgcolor = "DarkGray";

                var FHName = "";
                var SHName = "";
                var THName = "";
                FHName = document.getElementById("txtHldrName").value.trim();
                SHName = document.getElementById("txtSecHldrName").value.trim();
                THName = document.getElementById("txtTrdHldrName").value.trim();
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
                        //2nd Jan 2025
                        document.all("tabHoldContent").style.display = "inline";
                        document.getElementById("AddnHolders").bgcolor = "DarkGray";
                        document.getElementById("ExtsHolders").bgcolor = "InfoBackground";

                        alert("Please fill First, Second, and Third Holder details before adding Additional Holders.");

                    }


                }
        }

             <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>


            <%--Mayur D | 5th Jan 2025 | 10 Nominee--%>
            function TabNom_onclick(pExstNominees, paddnNominees) {

                if (pExstNominees) {
                    //clsTabSelected
                    document.all("AddnNominees").className = "clsTab"
                    document.all("ExtsNominees").className = "clsTabSelected"

                    document.all("tabAddnNominee").style.display = "none";
                    document.all("tabNomineeContent").style.display = "inline";
                    document.getElementById("AddnNominees").bgcolor = "DarkGray";
                    document.getElementById("ExtsNominees").bgcolor = "InfoBackground";
                    document.all("tblnominee3").style.display = "inline";
                    document.all("tblnominee1").style.display = "inline";
                    document.all("tblnominee2").style.display = "inline";
                    document.all("tblNomineeList").style.display = "inline";
                }
                if (paddnNominees) {
                    document.all("ExtsNominees").className = "clsTab"
                    document.all("AddnNominees").className = "clsTabSelected"

                    document.all("tblNomineeList").style.display = "none";
                    document.all("tabNomineeContent").style.display = "none";
                    document.all("tabAddnNominee").style.display = "inline";
                    document.all("tblnominee3").style.display = "none";
                    document.all("tblnominee1").style.display = "none";
                    document.all("tblnominee2").style.display = "none";
                    document.all("tblnominee3").style.display = "none";

                    document.getElementById("AddnNominees").bgcolor = "InfoBackground";
                    document.getElementById("ExtsNominees").bgcolor = "DarkGray";

                    var FNName = "", SNName = "", TNName = "";
                    FNName = document.getElementById("txtNGFrtName").value.trim();
                    SNName = document.getElementById("txtSecNomineeFirstName").value.trim();
                    TNName = document.getElementById("txtThirdNomineeFirstName").value.trim();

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




           <%--Mayur D | 5th Jan 2025 | 10 Nominee|end--%>
        <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>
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
                    //document.all("lblDemiseDate").style.display = "inline";
                    //document.all("txtDemiseDate").style.display = "inline";
                    //document.all("txtDemiseDate").disabled = true;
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
                   // document.all("chkBSDA").disabled = true;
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
                    //document.all("lstFlgNMDeState").style.display = "none";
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
                    var Err = "XML string incorrect";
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

                    if (document.all("hdnAcctType").value == "")
                        //alert(1);
                        lstAccntType_onchange();
                    else {
                        document.getElementById("lstAccntType").value = document.all("hdnAcctType").value;
                        lstAccntType_onchange();
                        document.getElementById("lstAcctSubType").value = document.all("hdnAcctSubType").value;
                        document.getElementById("lstHldrOccupation").value = document.all("hdnOccupation").value;
                    }
                }
            }

            function lstAccntType_onchange() {
                //alert(document.all("lstHldrOccupation").value);
                var selectedAcctHolder = "";
                selectedAcctHolder = document.getElementById("lstAccntType").value;
                show_hideAdharDetails();
                if (selectedAcctHolder == Foreigner) {
                    document.all("chkNRI").checked = false;
                    document.all("chkForeigner").checked = true;

                    document.all("txtNRIFAddress1").readOnly = false;
                    document.all("txtNRIFAddress2").readOnly = false;
                    document.all("txtNRIFAddress3").readOnly = false;
                    document.all("txtNRIFCity").readOnly = false;
                    document.all("txtNRIFState").readOnly = false;
                    document.all("txtNRIFCountry").readOnly = false;
                    document.all("lstNRIFPhoneInd").disabled = false;
                    document.all("txtNRIFPhone").readOnly = false;
                    document.all("lstNRIFAltPhoneInd").disabled = false;
                    document.all("txtNRIFAltPhone").readOnly = false;
                    document.all("txtNRIFPIN").readOnly = false;
                    document.all("txtNRIFFax").readOnly = false;
                    document.all("txtNRIFUserTxt1").readOnly = false;
                    document.all("txtNRIFUserTxt2").readOnly = false;
                    document.all("txtNRIFUserTxt3").readOnly = false;

                    document.all("txtMinorNomGrdPIN").maxLength = 10;
                    //document.all("txtNRILState").style.display = 'inline';
                    //document.all("divddlNRILState").style.display = 'none';
                    //document.all("txtState").style.display = 'inline';
                    //document.all("dvddlState").style.display = 'none';
                }
                else if (selectedAcctHolder == NRI) {
                    document.all("chkNRI").checked = true;
                    document.all("chkForeigner").checked = false;

                    document.all("txtNRIFAddress1").readOnly = false;
                    document.all("txtNRIFAddress2").readOnly = false;
                    document.all("txtNRIFAddress3").readOnly = false;
                    document.all("txtNRIFCity").readOnly = false;
                    document.all("txtNRIFState").readOnly = false;
                    document.all("txtNRIFCountry").readOnly = false;
                    document.all("lstNRIFPhoneInd").disabled = false;
                    document.all("txtNRIFPhone").readOnly = false;
                    document.all("lstNRIFAltPhoneInd").disabled = false;
                    document.all("txtNRIFAltPhone").readOnly = false;
                    document.all("txtNRIFPIN").readOnly = false;
                    document.all("txtNRIFFax").readOnly = false;
                    document.all("txtNRIFUserTxt1").readOnly = false;
                    document.all("txtNRIFUserTxt2").readOnly = false;
                    document.all("txtNRIFUserTxt3").readOnly = false;

                    document.all("txtMinorNomGrdPIN").maxLength = 10;

                    //document.all("txtNRILState").style.display = 'inline';
                    //document.all("divddlNRILState").style.display = 'none';
                    //document.all("txtState").style.display = 'inline';
                    //      document.all("dvddlState").style.display = 'none';
                }
                else {
                    document.all("txtNRIFAddress1").value = "";
                    document.all("txtNRIFAddress2").value = "";
                    document.all("txtNRIFAddress3").value = "";
                    document.all("txtNRIFCity").value = "";
                    document.all("txtNRIFState").value = "";
                    document.all("txtNRIFCountry").value = "";
                    document.all("lstNRIFPhoneInd").value = "";
                    document.all("txtNRIFPhone").value = "";
                    document.all("lstNRIFAltPhoneInd").value = "";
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
                    document.all("lstNRIFPhoneInd").disabled = true;
                    document.all("txtNRIFPhone").readOnly = true;
                    document.all("lstNRIFAltPhoneInd").disabled = true;
                    document.all("txtNRIFAltPhone").readOnly = true;
                    document.all("txtNRIFPIN").readOnly = true;
                    document.all("txtNRIFFax").readOnly = true;
                    document.all("txtNRIFUserTxt1").readOnly = true;
                    document.all("txtNRIFUserTxt2").readOnly = true;
                    document.all("txtNRIFUserTxt3").readOnly = true;

                    document.all("chkForeigner").checked = false;
                    document.all("chkNRI").checked = false;

                    document.all("txtMinorNomGrdPIN").maxLength = 6;
                    //document.all("txtNRILState").style.display = 'none';
                    //document.all("divddlNRILState").style.display = "inline";
                    //document.all("txtState").style.display = 'none';
                    //      document.all("dvddlState").style.display = 'inline';
                }

                setProdtType();
                setAcctSubType();

                setTaxDeductionStatus();
                setOccupationCode();
                if (document.all("lstAccntType").value == 21) {
                    document.all("txtHldrRBIRefNo").readOnly = true;
                    document.all("txtHldrRBIAppDate").readOnly = true;
                    document.all("txtHldrSEBIRegNo").readOnly = true;
                    document.all("txtHldrRBIRefNo").value = "";
                    document.all("txtHldrSEBIRegNo").value = "";
                    document.all("txtHldrRBIAppDate").value = "dd/mm/yyyy";
                }
                else {
                    document.all("txtHldrRBIRefNo").readOnly = false;
                    document.all("txtHldrRBIAppDate").readOnly = false;
                    document.all("txtHldrSEBIRegNo").readOnly = false;
                }

                //CDSL DP - 119
                if ((document.all("lstAccntType").value == 21 && document.all("lstAcctSubType").value == 82)) {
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
            }

            var sXMLValidTaxDedCombination = "<MAIN><ACCT_TYPE CODE= '21' DESC = 'INDIVIDUAL' >	<tdS>   	 <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS>   	</tdS>     </ACCT_TYPE>   <ACCT_TYPE CODE= '24' DESC= 'HUF'>      <tdS>    	 <TAX_DED_STATUS CODE = '2'>RESIDENT INDIVIDUAL</TAX_DED_STATUS>   	 <TAX_DED_STATUS CODE = '3'>NRI WITH REPATRIATION</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '4'>NRI WITHOUT REPATRIATION</TAX_DED_STATUS>	 <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>      </tdS>     </ACCT_TYPE>    <ACCT_TYPE CODE= '27' DESC = 'NRI'>	<tdS>   	  <TAX_DED_STATUS CODE = '10'>OTHERS</TAX_DED_STATUS>   	</tdS>    	    </ACCT_TYPE> 	</MAIN>";
            // Added on 07-11	
            function setTaxDeductionStatus() {
                var lstElement = document.getElementById("lstAccntType")
                var selectedItem = lstElement.value;
                //alert(selectedItem);

                var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
                var OptionSize = document.getElementById("lstHldrTaxDedStat").options.length - 1;
                // remove all items 		
                //for (var i= OptionSize; i>=0; i--)		  
                //document.getElementById("lstHldrTaxDedStat").remove(i);		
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


            var sXMLOccupationCode = "<MAIN> <ACCT_TYPE CODE= '21' DESC = 'INDIVIDUAL' ><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE> <ACCT_TYPE CODE= '24' DESC = 'NRI'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'F'>Farmer</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE></OCCUPATION></ACCT_TYPE><ACCT_TYPE CODE= '27' DESC= 'FOREIGN NATIONAL'><OCCUPATION> <OCCUPATION_CODE CODE = 'B'>Business</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'H'>Housewife</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'O'>Others</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'P'>Professional</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'R'>Retired</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'S'>Service</OCCUPATION_CODE> <OCCUPATION_CODE CODE = 'ST'>Student</OCCUPATION_CODE><OCCUPATION_CODE CODE='GS'>GOVERMENT SERVICE</OCCUPATION_CODE><OCCUPATION_CODE CODE='PS'>PUBLIC SECTOR</OCCUPATION_CODE><OCCUPATION_CODE CODE='PV'>PRIVATE SECTOR</OCCUPATION_CODE></OCCUPATION> </ACCT_TYPE></MAIN> ";

            function setOccupationCode() {
                var lstElement = document.getElementById("lstAccntType")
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
                //alert(selectedItemProduct)	;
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
                        //alert(nodes.item(i).childNodes.item(1).text);
                        //alert(nodes.item(i).childNodes.item(2).text);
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
            function setProdtType() {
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
                            newoption = document.createElement("OPTION");
                            newoption.text = nodes.item(i).childNodes.item(2).text;
                            newoption.value = nodes.item(i).childNodes.item(0).text;
                            if (product != null && newoption.value == product) {
                                newoption.selected = true;
                            }
                            if (newoption.value != 48) // value 48 is 'Individual POA' this should not be displayed in product list on this perticular form.  -- Abhay 11-Nov-13
                                document.getElementById("lstProduct").add(newoption);
                        }
                    }
                }
                if (lstElement != null) {

                    var selectedElement = lstElement.value;
                }
                if (document.getElementById("hdnProduct").value != null && document.getElementById("hdnProduct").value != "")
                    document.getElementById("lstProduct").value = document.getElementById("hdnProduct").value;
            }
            function chkNomineeAddress_onclick() {
                if (document.all("chkNGAddress").checked) {
                    //document.getElementById("txtNGState").value =document.getElementById("ddlState").value.trim() ;
                    document.getElementById("txtNGCountry").value = document.getElementById("txtHldrCountry").value.trim();
                    document.getElementById("txtNGFax").value = document.getElementById("txtHldrFAX").value.trim();
                    document.getElementById("txtNGPIN").value = document.getElementById("txtHldrPIN").value.trim();
                    document.getElementById("txtNGPhone").value = document.getElementById("txtHldrPriPhone").value.trim();
                    //document.getElementById("lstNGPhnInd").value =document.getElementById("lstHldrPriPhoneInd").value.trim();
                    document.getElementById("txtNGAdd1").value = document.getElementById("txtHldrAddress1").value;
                    document.getElementById("txtNGAdd2").value = document.getElementById("txtHldrAddress2").value;
                    document.getElementById("txtNGAdd3").value = document.getElementById("txtHldrAddress3").value;
                    document.getElementById("txtNGCity").value = document.getElementById("txtHldrCity").value
                    if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                        document.getElementById("txtNGState").value = document.getElementById("ddlState").value;
                    } else {
                        document.getElementById("txtNGState").value = document.getElementById("txtState").value;
                    }
                    document.getElementById("hdnFrstNomCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                    document.getElementById("hdnFrstNomStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                    //document.getElementById("txtNGCity").value =document.getElementById("txtHldrCountry").value 		
                    document.getElementById("hdnFirstNomineeCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
                }
                else {
                    // do notthing 
                }
            }

            function chkSecNomineeAddress_onclick() {
                if (document.all("chkSecNGAddress").checked) {
                    //document.getElementById("txtSecNomineeState").value = document.getElementById("ddlState").value.trim();
                    document.getElementById("txtSecNomineeCountry").value = document.getElementById("txtHldrCountry").value.trim();
                    document.getElementById("txtSecNomineeFax").value = document.getElementById("txtHldrFAX").value.trim();
                    document.getElementById("txtSecNomineePin").value = document.getElementById("txtHldrPIN").value.trim();
                    document.getElementById("txtSecNomineePhone").value = document.getElementById("txtHldrPriPhone").value.trim();
                    //document.getElementById("ddlSecNomineePhoneIndicator").value = document.getElementById("lstHldrPriPhoneInd").value.trim();
                    document.getElementById("txtSecNomineeAddress1").value = document.getElementById("txtHldrAddress1").value;
                    document.getElementById("txtSecNomineeAddress2").value = document.getElementById("txtHldrAddress2").value;
                    document.getElementById("txtSecNomineeAddress3").value = document.getElementById("txtHldrAddress3").value;
                    document.getElementById("txtSecNomineeCity").value = document.getElementById("txtHldrCity").value;

                    if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                        document.getElementById("txtSecNomineeState").value = document.getElementById("ddlState").value;
                    } else {
                        document.getElementById("txtSecNomineeState").value = document.getElementById("txtState").value;
                    }
                    document.getElementById("hdnSecNomCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                    document.getElementById("hdnSecNomStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                    document.getElementById("hdnSecNomineeCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
                }
                else {
                    // do notthing 
                }


            }
            function chkThirdNomineeAddress_onclick() {
                if (document.all("chkThrdNGAddress").checked) {
                    //document.getElementById("txtThirdNomineeState").value = document.getElementById("ddlState").value.trim();
                    document.getElementById("txtThirdNomineeCountry").value = document.getElementById("txtHldrCountry").value.trim();
                    document.getElementById("txtThirdNomineeFax").value = document.getElementById("txtHldrFAX").value.trim();
                    document.getElementById("txtThirdNomineePin").value = document.getElementById("txtHldrPIN").value.trim();
                    document.getElementById("txtThirdNomineePhone").value = document.getElementById("txtHldrPriPhone").value.trim();
                    //document.getElementById("ddlThirdNomineePhoneIndicator").value = document.getElementById("lstHldrPriPhoneInd").value.trim();
                    document.getElementById("txtThirdNomineeAddress1").value = document.getElementById("txtHldrAddress1").value;
                    document.getElementById("txtThirdNomineeAddress2").value = document.getElementById("txtHldrAddress2").value;
                    document.getElementById("txtThirdNomineeAddress3").value = document.getElementById("txtHldrAddress3").value;
                    document.getElementById("txtThirdNomineeCity").value = document.getElementById("txtHldrCity").value;
                    if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                        document.getElementById("txtThirdNomineeState").value = document.getElementById("ddlState").value;
                    } else {
                        document.getElementById("txtThirdNomineeState").value = document.getElementById("txtState").value;
                    }
                    document.getElementById("hdnThrdNomCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                    document.getElementById("hdnThrdNomStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                    document.getElementById("hdnThirdNomineeCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
                }
                else {
                    // do notthing 
                }
            }
            function chkGardianAddress_onclick() {

                if (document.all("chkGardianAddress").checked) {

                    document.getElementById("txtGardianState").value = document.getElementById("ddlState").value.trim();
                    document.getElementById("txtGardianCountry").value = document.getElementById("txtHldrCountry").value.trim();
                    document.getElementById("txtGardianFax").value = document.getElementById("txtHldrFAX").value.trim();
                    document.getElementById("txtGardianPIN").value = document.getElementById("txtHldrPIN").value.trim();
                    document.getElementById("txtGardianPhone").value = document.getElementById("txtHldrPriPhone").value.trim();
                    //document.getElementById("lstGardianPhnInd").value =document.getElementById("lstHldrPriPhoneInd").value.trim();
                    document.getElementById("txtGardianAdd1").value = document.getElementById("txtHldrAddress1").value;
                    document.getElementById("txtGardianAdd2").value = document.getElementById("txtHldrAddress2").value;
                    document.getElementById("txtGardianAdd3").value = document.getElementById("txtHldrAddress3").value;
                    document.getElementById("txtGardianCity").value = document.getElementById("txtHldrCity").value
                    //document.getElementById("txtNGCity").value =document.getElementById("txtHldrCountry").value 		
                    document.getElementById("hdnGuardianCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                    document.getElementById("hdnGuardianStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                    document.getElementById("hdnFirstHolGuarCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
                }
                else {
                    // do notthing 
                }

            }
            function chkCorrAddress_onclick() {
                if (document.all("chkCorrAddress").checked) {
                    document.getElementById("txtCAddress1").value = document.getElementById("txtHldrAddress1").value;
                    document.getElementById("txtCAddress2").value = document.getElementById("txtHldrAddress2").value;
                    document.getElementById("txtCAddress3").value = document.getElementById("txtHldrAddress3").value;
                    if (document.getElementById("txtHldrCountry").value != "")
                        document.getElementById("txtCAddress4").value = document.getElementById("txtHldrCity").value
                            + "," + document.getElementById("txtHldrCountry").value;
                    else
                        document.getElementById("txtCAddress4").value = document.getElementById("txtHldrCity").value;

                    document.getElementById("txtCeMail").value = document.getElementById("txtHldrEmail").value;
                    document.getElementById("txtCFAX").value = document.getElementById("txtHldrFAX").value;
                    document.getElementById("txtCPhone").value = document.getElementById("txtHldrPriPhone").value;
                    document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value;
                }

                else {
                    // do notthing 
                }


            }
            //Added on 18th june
            function chkPermanentAddr_onclick() {
                if (document.all("chkPermanentAddr").checked) {
                    document.getElementById("txtNRILAddress1").value = document.getElementById("txtHldrAddress1").value;
                    document.getElementById("txtNRILAddress2").value = document.getElementById("txtHldrAddress2").value;
                    document.getElementById("txtNRILAddress3").value = document.getElementById("txtHldrAddress3").value;

                    document.all("lstNRILPhnInd").selectedIndex = document.all("lstHldrPriPhoneInd").selectedIndex
                    document.all("lstNRILAltPhnInd").selectedIndex = document.all("lstHldrSecPhoneInd").selectedIndex

                    document.getElementById("txtNRILCity").value = document.getElementById("txtHldrCity").value;
                    document.getElementById("txtNRILPin").value = document.getElementById("txtHldrPIN").value;

                    document.getElementById("ddlNRILState").value = document.getElementById("ddlState").value;
                    document.getElementById("txtNRILCountry").value = document.getElementById("txtHldrCountry").value;
                    document.getElementById("txtNRILPhone").value = document.getElementById("txtHldrPriPhone").value;
                    document.getElementById("txtNRILAltPhone").value = document.getElementById("txtHldrSecPhone").value;
                    document.getElementById("txtNRILFax").value = document.getElementById("txtHldrFAX").value;
                    //document.getElementById("txtNRILEmail").value = document.getElementById("txtHldrEmail").value;
                    document.getElementById("txtNRILState").value = document.getElementById("txtState").value;
                    document.getElementById("hdnNRILCitySeqNo").value = document.getElementById("hdnFirstHoldCitySeqNo").value;
                    document.getElementById("hdnNRILStateIsoCode").value = document.getElementById("hdnFirstHoldStateIsoCode").value;
                    document.getElementById("hdnNRILocalCountryISOCode").value = document.getElementById("hdnFirstHolderCountryISOCode").value;
                    /*
                    if (document.getElementById("txtHldrCountry").value!="")
                        document.getElementById("txtCAddress4").value =document.getElementById("txtHldrCity").value 
                        + "," + document.getElementById("txtHldrCountry").value;						
                    else
                        document.getElementById("txtCAddress4").value =document.getElementById("txtHldrCity").value ;
                     */
                    //document.getElementById("txtCeMail").value =document.getElementById("txtHldrEmail").value  ;

                    //document.getElementById("txtCPhone").value = document.getElementById("txtHldrPriPhone").value ; 
                    //document.getElementById("txtCPIN").value = document.getElementById("txtHldrPIN").value ;
                }

                else {
                    // do notthing 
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
            function CopySecondHldrName() {
                if (document.all("chkSecondHolder").checked)
                    document.all("txtSecondHldrNamePan").value = document.all("txtSecHldrName").value;
                else
                    document.all("txtSecondHldrNamePan").value = "";
            }

            //Third Holder
            function CopyThirdHldrName() {
                if (document.all("chkThirdHolder").checked)
                    document.all("txtThirdHldrNamePan").value = document.all("txtTrdHldrName").value;
                else
                    document.all("txtThirdHldrNamePan").value = "";
            }
            //IBL PAN

            function cmdBillScheme_onclick() {
                var oArg = null;
                var retVal = window.showModalDialog("../cdsl/frameBillSchemeHelpList.htm", oArg, "dialogWidth:480px;dialogHeight:500px");
                if (retVal != null) {
                    document.all("lstStmtFreq").focus();
                    document.getElementById("txtBillScheme").value = retVal.SchemeCode;
                    document.getElementById("txtBillSchemeName").value = retVal.SchemeDesc;
                }
            }
            function setFocusOnControl(name) {
                if (
                    (document.all("lstProduct").value == 8) || ((document.all("lstProduct").value == 39) && (document.all("lstAcctSubType").value == 80))
                )
                    return;
                try {
                    if (name != "undefined") {
                        if ((name.style.visibility != "hidden") && (name.style.display != "none") && (!name.disabled))
                            name.focus();
                    }
                }
                catch (e) {
                }
            }
            function lstAcctSubTypeOnchange() {
                show_hideAdharDetails();
                document.all("optNominee").disabled = false;
                document.all("optGuardian").disabled = false;
                document.all("optNGNone").disabled = false;
                document.all("cmdViewNominee").disabled = false;
                document.all("cmdViewGuardian").disabled = false;
                //document.all("chkBSDA").disabled = false;

                //CDSL DP - 119
                if ((document.all("lstAccntType").value == 21 && document.all("lstAcctSubType").value == 82)) {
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

                if (document.all("lstAcctSubType").selectedIndex > -1) {
                    if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("HUF") != -1) {
                        ClearDetailsForHUF();
                        document.all("optNominee").disabled = true;
                        document.all("optGuardian").disabled = true;
                        document.all("cmdViewNominee").disabled = true;
                        document.all("cmdViewGuardian").disabled = true;
                        //document.all("chkBSDA").checked = false;
                       // document.all("chkBSDA").disabled = true;

                    }
                    // Change in Condition this block is only for Nagative Nominee if Account 
                    //subtype is Nagative Nomination as well as Minor New Block will be Executed
                    else if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("Negative Nomination") != -1 && document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("Minor") == -1) {
                        ClearDetailsForNegativeNom(); //This will clear Gaurdian Data
                        document.all("optNominee").disabled = true;
                        document.all("optGuardian").disabled = true;
                        document.all("cmdViewNominee").disabled = true;
                        document.all("cmdViewGuardian").disabled = true;

                    }
                    // new block added
                    else if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("Negative Nomination") != -1 && document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("Minor") != -1) {
                        document.all("optNominee").disabled = true;
                        document.all("cmdViewNominee").disabled = true;
                    }
                    //make it saperate only for Minor 
                    if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("Minor") != -1) {
                        if (document.all("lstAcctSubType").value == 58) //58 = "Resident Individual - Minor"
                        {
                            if (document.all("txtHldrDOB").value.indexOf("/") != 0) {
                                var x = document.all("txtHldrDOB").value.split("/");
                                var userDate = new Date(x[2], (x[1] - 1), x[0]);
                                var getDate = new Date();
                                var dateDiff = getDate.getFullYear() - userDate.getFullYear();
                                if (dateDiff > 18) {
                                    document.all("lstAcctSubType").selectedIndex = 0;
                                    alert("Applicant is not minor(Age greater then 18), Please select another Acc Sub Type");
                                }
                            }
                        }

                        document.all("optGuardian").disabled = false;
                        document.all("optGuardian").checked = true;
                        document.all("pnlGardianDetails").style.display = "inline";
                        if (document.all("optNominee").checked == true) {
                            document.all("pnlNomineeDetails").style.display = "inline";
                            document.all("pnlNomineeDetails2").style.display = "inline";
                            document.all("pnlNomineeDetails3").style.display = "inline";
                        } else {
                            document.all("pnlNomineeDetails").style.display = "none";
                            document.all("pnlNomineeDetails2").style.display = "none";
                            document.all("pnlNomineeDetails3").style.display = "none";
                        }
                        document.all("optNGNone").checked = false;

                        //document.all("tblNomineeList").style.display = "inline";
                        //chkMinor_onclick();
                        //document.all("pnlNGDetails").style.display="inline";
                        /* document.all("optNGNone").checked = false;
                         document.all("rowNegativeNDtls").style.display = "none";
                         document.all("chkNomineeIsMinor").checked = false;
                         
                         document.all("lstNomineeRelation").value = "-1";
                         document.all("txtNomineeDOB").value = "dd/mm/yyyy";
     
                         document.all("txtMinorNomGrdName").value = "";
                         document.all("txtMinorNomGrdAdd1").value = "";
                         document.all("txtMinorNomGrdAdd2").value = "";
                         document.all("txtMinorNomGrdAdd3").value = "";
                         document.all("txtMinorNomGrdAdd4").value = "";
                         document.all("txtMinorNomGrdPIN").value = "";
     
                         document.all("chkNegativeNomination").checked = false;
                         document.all("txtNegativeNRemark").value = "";*/

                        //document.all("optNominee").disabled = true;
                        //document.all("optGuardian").disabled = true;
                        //document.all("optNGNone").disabled = true;
                        //document.all("cmdViewNominee").disabled = true; // In case of Minor Nominee is not allowed hense make it disabled
                    }
                }
                //For HUF 
                var SelValue = document.getElementById("lstHldrAnnualIncome").value;
                var SelValue1 = document.getElementById("lstSecHldrAnnualIncome").value;
                var SelValue2 = document.getElementById("lstThrdHldrAnnualIncome").value;

                for (var i = 0; i < document.getElementById("lstHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstHldrAnnualIncome").options[i].value == 10 || document.getElementById("lstHldrAnnualIncome").options[i].value == 11 || document.getElementById("lstHldrAnnualIncome").options[i].value == 9) {
                        document.getElementById("lstHldrAnnualIncome").remove(i);
                        i--;
                    }
                }
                //for sec holder
                for (var i = 0; i < document.getElementById("lstSecHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstSecHldrAnnualIncome").options[i].value == 10 || document.getElementById("lstSecHldrAnnualIncome").options[i].value == 11 || document.getElementById("lstSecHldrAnnualIncome").options[i].value == 9) {
                        document.getElementById("lstSecHldrAnnualIncome").remove(i);
                        i--;
                    }
                }

                //for third holder
                for (var i = 0; i < document.getElementById("lstThrdHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstThrdHldrAnnualIncome").options[i].value == 10 || document.getElementById("lstThrdHldrAnnualIncome").options[i].value == 11 || document.getElementById("lstThrdHldrAnnualIncome").options[i].value == 9) {
                        document.getElementById("lstThrdHldrAnnualIncome").remove(i);
                        i--;
                    }
                }

                if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("HUF") != -1) {
                    var option = new Option("25,00,001 TO 100,00,000", 10);
                    document.getElementById("lstHldrAnnualIncome").options.add(option, 0);
                    option = new Option("MORE THAN 100,00,000", 11);
                    document.getElementById("lstHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstHldrAnnualIncome").options[0].selected = true;
                }
                else {
                    var option = new Option("MORE THAN 25,00,000", 9);
                    document.getElementById("lstHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstHldrAnnualIncome").options[0].selected = true;
                }
                //for 2nd holder
                if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("HUF") != -1) {
                    var option = new Option("25,00,001 TO 100,00,000", 10);
                    document.getElementById("lstSecHldrAnnualIncome").options.add(option, 0);
                    option = new Option("MORE THAN 100,00,000", 11);
                    document.getElementById("lstSecHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstSecHldrAnnualIncome").options[0].selected = true;
                }

                else {
                    var option = new Option("MORE THAN 25,00,000", 9);
                    document.getElementById("lstSecHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstSecHldrAnnualIncome").options[0].selected = true;

                }
                //for 3rd holder
                if (document.all("lstAcctSubType").options[document.all("lstAcctSubType").selectedIndex].text.indexOf("HUF") != -1) {
                    var option = new Option("25,00,001 TO 100,00,000", 10);
                    document.getElementById("lstThrdHldrAnnualIncome").options.add(option, 0);
                    option = new Option("MORE THAN 100,00,000", 11);
                    document.getElementById("lstThrdHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstThrdHldrAnnualIncome").options[0].selected = true;
                }

                else {
                    var option = new Option("MORE THAN 25,00,000", 9);
                    document.getElementById("lstThrdHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstThrdHldrAnnualIncome").options[0].selected = true;

                }


                //Added by kajal on 5/01/2018 to handle blank value at 0th position in dropdown of annual income
                for (var i = 0; i < document.getElementById("lstSecHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstSecHldrAnnualIncome").options[i].value == "0") {
                        document.getElementById("lstSecHldrAnnualIncome").options[i].selected = true;
                        break;
                    }
                }
                for (var i = 0; i < document.getElementById("lstThrdHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstThrdHldrAnnualIncome").options[i].value == "0") {
                        document.getElementById("lstThrdHldrAnnualIncome").options[i].selected = true;
                        break;
                    }
                }
                //end

                //Below code is used to set the value of dropdown getting from database
                for (var i = 0; i < document.getElementById("lstHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstHldrAnnualIncome").options[i].value == SelValue) {
                        document.getElementById("lstHldrAnnualIncome").options[i].selected = true;
                        break;
                    }
                }
                for (var i = 0; i < document.getElementById("lstSecHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstSecHldrAnnualIncome").options[i].value == SelValue1) {
                        document.getElementById("lstSecHldrAnnualIncome").options[i].selected = true;
                        break;
                    }
                }
                for (var i = 0; i < document.getElementById("lstThrdHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstThrdHldrAnnualIncome").options[i].value == SelValue2) {
                        document.getElementById("lstThrdHldrAnnualIncome").options[i].selected = true;
                        break;
                    }
                }

                //end HUF
            }
            function chkCorrAddress_focus() {
                document.all("chkCorrAddress").focus();
            }

            /// code for HUF to handle
            function Onclick_products() {
                document.all("hdnProduct").value = document.all("lstProduct").value;
                setAcctSubType();
                var SelValue = document.getElementById("lstHldrAnnualIncome").value;
                for (var i = 0; i < document.getElementById("lstHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstHldrAnnualIncome").options[i].value == 10 || document.getElementById("lstHldrAnnualIncome").options[i].value == 11 || document.getElementById("lstHldrAnnualIncome").options[i].value == 9) {
                        document.getElementById("lstHldrAnnualIncome").remove(i);
                        i--;
                    }
                }
                if (document.all("lstProduct").value == 8) {
                    ClearDetailsForHUF();
                    var option = new Option("25,00,001 TO 100,00,000", 10);
                    document.getElementById("lstHldrAnnualIncome").options.add(option, 0);
                    option = new Option("MORE THAN 100,00,000", 11);
                    document.getElementById("lstHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstHldrAnnualIncome").options[0].selected = true;
                }
                else {
                    var option = new Option("MORE THAN 25,00,000", 9);
                    document.getElementById("lstHldrAnnualIncome").options.add(option, 0);
                    document.getElementById("lstHldrAnnualIncome").options[0].selected = true;
                }
                for (var i = 0; i < document.getElementById("lstHldrAnnualIncome").options.length; i++) {
                    if (document.getElementById("lstHldrAnnualIncome").options[i].value == SelValue) {
                        document.getElementById("lstHldrAnnualIncome").options[i].selected = true;
                        break;
                    }
                }
                return true;
            }
            function ClearDetailsForNegativeNom() {
                document.all("optNominee").disabled = false;
                document.all("optNGNone").click();
                document.all("optNGNone").click();
                return true;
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
    </script>
    <script language="javascript" id="clientEventHandlersJS">
<!--

        //if Minor then only Guardian address is available
        //else only nominee & none will be available
        function txtHldrDOB_onblur() {
            if (document.getElementById("txtHldrDOB").value != "dd/mm/yyyy") {
                document.getElementById("optNominee").checked = false;
                document.getElementById("optGuardian").checked = false;
                document.getElementById("optNGNone").checked = false;
                //check for minor nominee and his dob 
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                var NomineeDOB = document.all("txtHldrDOB").value.toString();
                var blMinor = isMinorDOB(NomineeDOB, BusinessDate);
                if (blMinor == true) {
                    document.getElementById("optNominee").disabled = true;
                    document.getElementById("optNGNone").disabled = true;
                    document.getElementById("optGuardian").disabled = false;
                    document.getElementById("optGuardian").checked = false;
                }
                else {
                    document.getElementById("optNominee").disabled = false;
                    document.getElementById("optNGNone").disabled = false;
                    document.getElementById("optGuardian").disabled = true;
                    document.getElementById("optNominee").checked = false;
                    document.getElementById("optNGNone").checked = false;
                }
            }
        }
        /*** Comment by chandani As discuss No requirement to Enabled or Disable other Field **/
        /*
    function lstNomineeRelation_onchange() 
    {
    var selRelationship;
    selRelationship = document.getElementById("lstNomineeRelation").value; 
    switch (selRelationship)
    {
    //Father, Mother, husband, wife, Mother in Law, Father in Law, 
    //Grand ma, grand pa
    case "1":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true)
        break;
    //Mother	
    case "2":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true)
        break;
    //Husband		
    case "3":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //wife	
    case "4":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Son in law	
    case "14":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Mother in law	
    case "15":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Father in law	
    case "16":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    // Daughter in law	
    case "17":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Sister in law	
    case "18":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Grnd ma	
    case "19":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Grand Pa	
    case "20":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Brother in law	
    case "21":
        document.all("pnlMinorNomineeGuardianDetails").style.display="none";
        document.all("chkNomineeIsMinor").checked = false;
        SetMinor(true);
        break;
    //Others	
    default:
        SetMinor(false)
        break;
    }
    }
    
    function SetMinor(status)
    {		
    if(document.getElementById("txtNGAdd1").disabled==true)
    {
    document.getElementById("chkNomineeIsMinor").disabled = true;
    document.getElementById("txtNomineeDOB").disabled = true;
    }
    else
    {
    document.getElementById("chkNomineeIsMinor").disabled = status;
    document.getElementById("txtNomineeDOB").disabled = status;
    }
    
    }
    //Added By Chandani for Second and Third Nominee RelationShip on 7-12-2016
    function lstSecNomineeRelationshipCode_onchange() {
    var selRelationship;
    selRelationship = document.getElementById("lstSecNomineeRelationshipCode").value;
    switch (selRelationship) {
    //Father, Mother, husband, wife, Mother in Law, Father in Law, 
    //Grand ma, grand pa
    case "1":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true)
        break;
        //Mother	
    case "2":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true)
        break;
        //Husband		
    case "3":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //wife	
    case "4":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Son in law	
    case "14":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Mother in law	
    case "15":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Father in law	
    case "16":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        // Daughter in law	
    case "17":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Sister in law	
    case "18":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Grnd ma	
    case "19":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Grand Pa	
    case "20":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Brother in law	
    case "21":
        document.all("pnlMinorNomineeGuardianDetails2").style.display = "none";
        document.all("chkSecNomineeIsMinor").checked = false;
        SetMinorSec(true);
        break;
        //Others	
    default:
        SetMinorSec(false)
        break;
    }
    }
    
    function SetMinorSec(status) {
    if (document.getElementById("txtSecNomineeAddress1").disabled == true) {
    document.getElementById("chkSecNomineeIsMinor").disabled = true;
    document.getElementById("txtSecNomineeDob").disabled = true;
    }
    else {
    document.getElementById("chkSecNomineeIsMinor").disabled = status;
    document.getElementById("txtSecNomineeDob").disabled = status;
    }
    
    }
    //Third Nominee RelationShip Code
    
    function ddlThirdNomineeRelationshipCode_onchange() {
    var selRelationship;
    selRelationship = document.getElementById("ddlThirdNomineeRelationshipCode").value;
    switch (selRelationship) {
    //Father, Mother, husband, wife, Mother in Law, Father in Law, 
    //Grand ma, grand pa
    case "1":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true)
        break;
        //Mother	
    case "2":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true)
        break;
        //Husband		
    case "3":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //wife	
    case "4":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Son in law	
    case "14":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Mother in law	
    case "15":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Father in law	
    case "16":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        // Daughter in law	
    case "17":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Sister in law	
    case "18":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Grnd ma	
    case "19":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Grand Pa	
    case "20":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Brother in law	
    case "21":
        document.all("pnlMinorNomineeGuardianDetails3").style.display = "none";
        document.all("chkThirdNomineeIsMinor").checked = false;
        SetMinorThird(true);
        break;
        //Others	
    default:
        SetMinorThird(false)
        break;
    }
    }
    
    function SetMinorThird(status) {
    if (document.getElementById("txtThirdNomineeAddress1").disabled == true) {
    document.getElementById("chkThirdNomineeIsMinor").disabled = true;
    document.getElementById("txtThirdNomineeDob").disabled = true;
    }
    else {
    document.getElementById("chkThirdNomineeIsMinor").disabled = status;
    document.getElementById("txtThirdNomineeDob").disabled = status;
    }
    
    }
    */
        //End

        function hdnBranch_onChange() {
            document.all("txtBranch").value = "";
        }

        //Added by Raghuanth :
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
            else if ((priPhone == "M" || altPhone == "M") && (document.getElementById("txtHldrCountry").value.trim().toUpperCase() == "INDIA")) {
                if (priPhone == "M") {
                    if (priPhoneValue.length != 10) {
                        alert("To Select SMS Flag, Mobile No must be 10 digits");

                        document.all("chkSMSFlag").checked = false;
                    }
                }/*
                else if (altPhone == "M" && (document.getElementById("txtHldrCountry").value.trim().toUpperCase() == "INDIA")) {
                    if (altPhoneValue.length != 10) {
                        alert("To Select SMS Flag, Mobile No must be 10 digits");
                        document.all("chkSMSFlag").checked = false;
                    }
                }*/
            }

            /*if(!(document.all("lstAccntType").value == 21 && (document.all("lstAcctSubType").value == 44
                        || document.all("lstAcctSubType").value == 79 || document.all("lstAcctSubType").value == 80)
                        )
                    )	
                	
            {
                if(document.getElementById("txtTotalNoOfImages").value == 0 || document.getElementById("txtTotalNoOfImages").value=="")
                {
                    alert("SMS Flag is not allowed if signatures are not attached.Please attach signatures to select SMS Flag.");
                    document.all("chkSMSFlag").checked = false;
                }
            }*/

        }
        function priPhoneOnChange() {
            priPhone = document.getElementById("lstHldrPriPhoneInd").value.trim();
            altPhone = document.getElementById("lstHldrSecPhoneInd").value.trim();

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
                }//End.	
            }
            else {
                //document.all("chkSMSFlag").checked = true;
            }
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
            OArg.ThirdHolderName = document.all("txtTrdHldrFHName").value;

            window.showModalDialog("FrameKYCComplianceDetails.htm", OArg, "dialogHeight:550px;dialogWidth:600px");

        }

        function getAccountId() {
            var AcctId = document.all("hdnSelectedItem").value;
            if (AcctId == '' || AcctId == '0')
                return '';
            else
                return AcctId + '~CVLKRA';

        }

        function GetKRAStatus(sourcectrlname, targetctrlname) {
            if (document.all(sourcectrlname).value != "") {
                var KeyValue = getKeyValueSetting('KRA_SUPPORT', 'SYS');

                if (KeyValue.toString().toUpperCase() == "TRUE") {
                    GET_DECRIPTION_FOR_CODE('', 'GETKYCSTATUS', document.all(sourcectrlname).value, targetctrlname + ',null,null');
                }

            }
        }
        //Mayur D | 29st Dec 2025 | 10 Nominee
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
        //Mayur D | 29st Dec 2025 | 10 Nominee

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
        function LoadCitySeqNo(srcCtl, destCtlId) {
            //destCtlId.value = srcCtl;
            //document.all(destCtlId).value = mVal;
            document.getElementById(destCtlId).value = srcCtl.value;
            //document.getElementById(destCtlId).value = srcCtl;
            alert(document.getElementById(destCtlId).value);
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
        function HolderCountry_Onchange() {
            if (document.all("txtHldrCountry").value.toUpperCase() == "INDIA") {
                document.all("txtState").style.display = 'none';
                document.all("dvddlState").style.display = 'inline';
            } else {
                document.all("txtState").style.display = 'inline';
                document.all("dvddlState").style.display = 'none';
            }
        }

        function txtNRILCountry_change() {
            if (document.all("txtNRILCountry").value.toUpperCase() == "INDIA") {
                document.all("txtNRILState").style.display = 'none';
                document.all("divddlNRILState").style.display = 'inline';
            } else {
                document.all("txtNRILState").style.display = 'inline';
                document.all("divddlNRILState").style.display = 'none';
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
//-->
    </script>
</head>
<body class="Body" leftmargin="0" topmargin="0" onload="body_onload();chkDivBankECS_onClick();lstAcctSubTypeOnchange()">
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
    <tr>
        <input id="hdnHelpFileName" style="width: 105px; height: 19px" type="hidden" size="12"
            value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
        <div style="z-index: 1; position: absolute; width: 95%; visibility: visible; top: 15px; left: 30px">
            <form id="Form1" name="CLI_SimpleAcct" method="post" runat="server">
                <table>
                    <tr class="pageTitle">
                        <td width="300"></td>
                        <td align="center"><span id="lblTitle">Individual Account </span>
                        </td>
                    </tr>
                </table>
                <table class="clsTab" id="idTabs" style="display: inline; color: #ffffff" cellspacing="0"
                    cellpadding="0" width="95%" border="0">
                    <tr valign="middle">
                        <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>

                        <input style="width: 52px; height: 19px" id="hdnAdNomTokenId" size="3" type="hidden" name="hdnAdNomTokenId" runat="server">

                        <%--Mayur D | 1st Jan 2025 | 10 Nominee| end--%>
                        <!-- Changes made for set FocusOnControl pass parameter was hdnDPMBranch Which was not available so Changed it to hdnBranch -->
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('0');setFocusOnControl(hdnBranch);">General&nbsp;
								<input style="width: 0px; height: 0px" accesskey="1" onclick="this.blur(); fnTabClick('0'); setFocusOnControl(hdnBranch)"
                                    type="button"></td>
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('1');setFocusOnControl(txtSecHldrTitle)">&nbsp;Holder 
								Details <font face="Verdana"></font>
                            <input style="width: 0px; height: 0px" accesskey="2" onclick="this.blur(); fnTabClick('1'); setFocusOnControl(txtSecHldrTitle)"
                                type="button"></td>
                        <!-- Added By Chandani for Nominee Tab-->
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('2');setFocusOnControl(optNGNone)">&nbsp;Nominee 
								Details <font face="Verdana"></font>
                            <input style="width: 0px; height: 0px" accesskey="3" onclick="this.blur(); fnTabClick('2'); setFocusOnControl(optNGNone)"
                                type="button"></td>
                        <!--  End -->
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('3');">&nbsp;Addresses<a class="clsTabLink" onclick="this.blur(); return fnTabClick('2');" href="javscript:void();"><font face="Verdana">&nbsp;</font></a>
                            <font face="Verdana"></font>
                            <input style="width: 0px; height: 0px" accesskey="4" onclick="this.blur(); fnTabClick('3')"
                                type="button"></td>
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('4');setFocusOnControl(chkDivBankECS)">Financial&nbsp;
								<font face="Verdana"></font>
                            <input style="width: 0px; height: 0px" accesskey="5" onclick="this.blur(); fnTabClick('4'); setFocusOnControl(cmdDivBankSearch)"
                                type="button"></td>
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('5');">&nbsp;&nbsp;<font face="Verdana"><nobr>&nbsp;Signatories</nobr></font>
                            <input style="width: 0px; height: 0px" accesskey="6" onclick="this.blur(); fnTabClick('5');"
                                type="button"></td>
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('6');">&nbsp;Signature<a class="clsTabLink" onclick="this.blur(); return fnTabClick('6');" href="javscript:void();"><font face="Verdana">&nbsp;</font></a>
                            <font face="Verdana"></font>
                            <input style="width: 0px; height: 0px" accesskey="7" onclick="this.blur(); fnTabClick('6')"
                                type="button"></td>
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('7');setFocusOnControl(cmdBillScheme)"
                            width="25%"><font face="Verdana">Other&nbsp;Details</font>&nbsp;
                            <input style="width: 0px; height: 0px" accesskey="8" onclick="this.blur(); fnTabClick('7'); setFocusOnControl(cmdBillScheme)"
                                type="button"></td>
                        <td class="auto-style9" id="tabs" onclick="fnTabClick('8');setFocusOnControl(chkTrustSupport)"
                            width="25%">
                            <font face="Verdana">CDSL&nbsp;Services</font>&nbsp;
                            <input style="width: 0px; height: 0px" accesskey="9" onclick="this.blur(); fnTabClick('8'); setFocusOnControl(chkTrustSupport)"
                                type="button"></td>
                        <td class="auto-style9" width="0%"></td>
                    </tr>
                    <tr>
                        <td class="clsTab" width="15%"></td>
                        <td class="clsTab" width="25%">
                            <input id="hdnCommand" style="width: 56px; height: 16px" type="hidden" size="4" name="hdnCommand"
                                runat="server">&nbsp;<input id="hdbBoStatus" style="width: 56px; height: 16px" type="hidden" size="4" name="hdbBoStatus"
                                    runat="server"></td>
                        <td class="clsTab" width="15%">
                            <input id="hdnSelectedItem" style="width: 40px; height: 19px" type="hidden" size="1" name="hdnSelectedItem"
                                runat="server"></td>
                        <td class="clsTab" width="15%">
                            <input id="hdnPreviousTimeStamp" style="width: 36px; height: 19px" type="hidden" size="1"
                                name="hdnPreviousTimeStamp" runat="server"></td>
                        <td class="clsTab" width="15%">
                            <input id="hdnSessionUser" style="width: 52px; height: 19px" type="hidden" size="3" name="hdnSessionUser"
                                runat="server"></td>
                        <td class="clsTab" width="20%">
                            <input id="hdnClientId" style="width: 52px; height: 19px" type="hidden" size="3" name="hdnClientId"
                                runat="server"></td>
                        <td class="clsTab">
                            <input id="ExportType" style="width: 15px; height: 19px" type="hidden" maxlength="2" size="1"
                                value="PDF" name="ExportType" runat="server"><input id="RptXml" style="width: 32px; height: 19px" type="hidden" size="1" name="RptXml"
                                    runat="server"></td>
                    </tr>
                </table>
                <table id="tabContent" width="100%" border="0">
                    <tr>
                        <td width="15%"></td>
                        <td style="width: 283px" width="283" colspan="2">
                            <input id="chkGetChargeBankDetails" tabindex="1" type="checkbox" name="chkGetChargeBankDetails"
                                runat="server">&nbsp;Get Charge Bank details</td>
                        <td width="15%">
                            <input id="hdnAcctType" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnAcctType"
                                runat="server"><input id="hdnOccupation" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnOccupation"
                                    runat="server"><input id="hdnAcctSubType" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnAcctSubType"
                                        runat="server">&nbsp;<input id="hdnRefPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                            name="hdnRefPOAId" runat="server"><input id="hdnStatusCode" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                                name="hdnStatusCode" runat="server"><input id="hdnMappedPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                                    name="hdnMappedPOAId" runat="server"><input class="InputButton" id="cmdViewreport" style="width: 110px; height: 20px" onclick="return cmdView_Onclick();"
                                                        tabindex="12" type="submit" value="Modified Details" name="cmdViewreport" runat="server">&nbsp;</td>
                        <td width="20%">
                            <input class="inputButton" id="cmdCopyDetails" style="width: 120px; height: 20px" onclick="cmdCopyDetails_onclick()"
                                tabindex="12" type="button" value="Copy Details(CDAS)" name="cmdCopyDetails" runat="server"></td>
                        <td width="20%">
                            <input class="inputButton" id="Button1" style="width: 120px; height: 20px" accesskey="G"
                                onclick="cmdCopyDetails_onclick('BO')" tabindex="12" type="button" value="Copy Details(BO)"
                                name="cmdCopyDetails" runat="server"></td>
                    </tr>
                    <tr>
                        <td width="15%">Branch</td>
                        <td style="width: 225px" align="left" width="225" colspan="3">
                            <input class="inputtext" id="hdnBranch" style="width: 48px; height: 20px" tabindex="-1"
                                readonly maxlength="6" size="2" value="000000" name="hdnDPMBranch" runat="server">&nbsp;<input class="inputtext" id="txtBranch" style="width: 120px; height: 20px" tabindex="-1"
                                    readonly size="14" name="txtBranch" value="HEAD OFFICE" runat="server">
                            <input class="InputButton" id="cmdBranchSearch" style="width: 20px; height: 20px" onclick="cmdBranchSearch_onclick()"
                                tabindex="1" type="button" value="..." name="cmdBranchSearch" runat="server" designtimedragdrop="3612">&nbsp;<font color="red">*
                                </font>
                            <input id="chkForeigner" style="display: none" type="checkbox" name="chkForeigner" runat="server">
                            <input id="chkNRI" style="display: none" type="checkbox" name="chkNRI" runat="server"></td>
                        <td width="20%">Appl No.</td>
                        <td width="20%">
                            <input class="InputText" id="txtApplicationNumber" style="width: 99px; height: 20px" tabindex="12"
                                maxlength="20" size="11" name="txtApplicationNumber" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Title &amp; Name</td>
                        <td colspan="3">
                            <input class="InputText" id="txtHldrTitle" style="width: 41px; height: 20px" tabindex="2"
                                maxlength="10" size="1" name="txtHldrTitle" runat="server">&nbsp;
                            <input class="InputText" id="txtHldrName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="2" maxlength="99" size="38" name="txtHldrName" runat="server">&nbsp;<font color="red">*</font>&nbsp;</td>
                        <td>Acct Type</td>
                        <td>
                            <select class="Listbox" id="lstAccntType" style="width: 144px" tabindex="12" onchange="lstAccntType_onchange()"
                                name="lstAccntType" runat="server">
                            </select></td>
                    </tr>
                    <tr>
                        <td>Middle Name</td>
                        <td colspan="3">
                            <input class="InputText" id="txtHldrMiddleName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="2" maxlength="20" size="38" name="txtMiddleName" runat="server"></td>
                        <td>Product</td>
                        <td>
                            <select id="lstProduct" style="width: 200px" tabindex="12" onchange="return Onclick_products();"
                                name="Select3" runat="server" onclick="lstProduct_onclick()">
                            </select>
                            <input type="hidden" runat="server" id="hdnProduct">
                        </td>
                    </tr>
                    <tr>
                        <td>Last Name &amp; Suffix</td>
                        <td colspan="3">
                            <input class="InputText" id="txtHldrLastName" onblur="NameTxtOnChange(this);" style="width: 234px; height: 20px"
                                tabindex="2" maxlength="20" size="33" name="txtLastName" runat="server">&nbsp;<font color="red">*</font>
                            <input class="InputText" id="txtHldrSuffx" style="width: 69px; height: 20px" tabindex="2"
                                maxlength="10" size="6" name="txtHldrSuffx" runat="server">&nbsp;&nbsp;</td>
                        <td>Acct Sub Type</td>
                        <td>
                            <select id="lstAcctSubType" style="width: 300px" tabindex="12" onchange="lstAcctSubTypeOnchange()"
                                name="lstAcctSubType" runat="server">
                            </select></td>
                    </tr>
                    <tr>
                        <td>Father/Hus Name</td>
                        <td colspan="3">
                            <input class="InputText" id="txtHldrFthrHsbName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="3" maxlength="50" size="38" name="txtFthrHsbName" runat="server"></td>
                        <td>Occupation</td>
                        <td>
                            <select id="lstHldrOccupation" style="width: 144px" tabindex="12" name="lstHldrOccupation" runat="server">
                                <%--<option value="" selected></option>--%>
                            </select></td>
                    </tr>
                    <tr>
                        <td>Receipt Date</td>
                        <td>
                            <input class="InputText" id="txtReceiptDate" style="width: 99px; height: 19px" tabindex="3"
                                maxlength="10" size="8" name="txtReceiptDate" runat="server" value="dd/mm/yyyy">
                            &nbsp;<font color="red">*</font>&nbsp;</td>
                        <td>Custodian/PMS Email Id</td>
                        <td colspan="2">
                            <input class="InputText" id="txtCustodianEmailId" style="width: 160px; height: 19px" tabindex="3"
                                maxlength="50" size="25" name="txtCustodianEmailId" runat="server"></td>
                        <!-- Mayur D. | 23052025 | CDSL Nominee Circular  -->
                        <%-- <td ><asp:Label ID="lblFlgNMDeState" runat="server">Flag for Nominee Details in Statement</asp:Label></td>
        <td><SELECT id="lstFlgNMDeState" style="WIDTH: 156px;height: 20px" name="lstFlgNMDeState" runat="server">						                  
							                    <OPTION value="1">Print Registration Status</OPTION>
							                    <OPTION value="2">Print Nominee Name</OPTION>                                                
						                    </SELECT></td>--%>
                        <!-- Mayur D. | 23052025 | CDSL Nominee Circular  -->
                    </tr>
                    <tr>
                        <td></td>
                        <td colspan="3"><strong>Correspondence&nbsp; Address</strong></td>
                        <td>Nature Of Business</td>
                        <td>
                            <input class="InputText" id="txtNatureOfBusiness" style="width: 208px; height: 20px" tabindex="12"
                                maxlength="100" size="29" name="txtNatureOfBusiness" runat="server">&nbsp;<font color="red">*</font>
                            <button class="InputButton" id="cmdBusinessNatureHelp" style="width: 20px; height: 20px"
                                    onclick="cmdBusinessNatureHelp_Onclick();" tabindex="12" name="cmd" runat="server" value="...">
                                    ...</button></td>
                    </tr>
                    <tr>
                        <td>Building</td>
                        <td colspan="3">
                            <input class="InputText" id="txtHldrAddress1" style="width: 262px; height: 20px" tabindex="4"
                                maxlength="55" size="38" name="txtAddress1" runat="server">&nbsp;<font color="red">*</font>&nbsp;</td>
                        <td>Ann Income</td>
                        <td>
                            <select id="lstHldrAnnualIncome" style="width: 144px" tabindex="12" name="lstAnnualIncome"
                                runat="server">
                            </select><font color="red">*</font></td>
                    </tr>
                    <tr>
                        <td>Street</td>
                        <td colspan="3">
                            <input class="InputText" id="txtHldrAddress2" style="width: 262px; height: 20px" tabindex="4"
                                maxlength="55" size="38" name="txtAddress2" runat="server"></td>
                        <td>Nationality</td>
                        <td>
                            <select id="lstHldrNationality" style="width: 144px" tabindex="12" name="lstNationality"
                                runat="server">
                            </select></td>
                    </tr>
                    <tr>
                        <td class="auto-style8">Area/Locality</td>
                        <td colspan="3" class="auto-style8">
                            <input class="InputText" id="txtHldrAddress3" style="width: 262px; height: 20px" tabindex="4"
                                maxlength="55" size="38" name="txtAddress3" runat="server"></td>
                        <td class="auto-style8">Geograph</td>
                        <td class="auto-style8">
                            <select id="lstGeograph" style="width: 144px" tabindex="12" name="lstGeograph" runat="server">
                            </select></td>
                    </tr>
                    <tr>
                        <td style="width: 129px">Country</td>
                        <td>
                            <input class="InputText" id="txtHldrCountry" style="width: 141px; height: 20px" tabindex="5"
                                value="India" maxlength="25" size="18" name="txtCountry" runat="server">&nbsp;<font color="red">*</font>&nbsp; 
								<!--Added by chandni for Country HelpList -->
                            <input class="InputButton" id="btnCountryHlist" style="width: 20px; height: 20px" onclick="btnCountryHlist_onclick()"
                                tabindex="5" type="button" value="..." name="btnCountryHlist" runat="server">
                            <!--End -->
                        </td>
                        <td style="width: 129px">PIN&nbsp;&nbsp;</td>
                        <td>
                            <input class="InputText" id="txtHldrPIN" onblur="PIN_onBlur('FH');" style="width: 83px; height: 20px"
                                tabindex="5" maxlength="6" size="8" name="txtPIN" runat="server">&nbsp;<font color="red">*</font>&nbsp;</td>
                        <td>Education</td>
                        <td>
                            <select id="lstHldrEducation" style="width: 144px" tabindex="12" name="lstEducation" runat="server">
                            </select></td>
                    </tr>
                    <tr>
                        <td>State</td>
                        <td style="width: 175px">
                            <div id="dvddlState" style="display: none">
                                <asp:DropDownList ID="ddlState" runat="server" TabIndex="6"></asp:DropDownList>
                            </div>
                            <input class="InputText" id="txtState" tabindex="6" runat="server" style="display: none">
                            <font color="red">*</font> &nbsp;</td>
                        <td>City</td>
                        <td style="width: 175px">
                            <input class="InputText" id="txtHldrCity" style="width: 122px; height: 20px" tabindex="8"
                                maxlength="25" size="15" name="txtCity" runat="server">&nbsp;<input class="InputButton" id="btnCityHlist" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtHldrPIN,txtHldrCity,hdnFirstHoldCitySeqNo,hdnFirstHoldStateIsoCode')"
                                    tabindex="5" type="button" value="..." name="btnCityHlist" runat="server"><font color="red">*</font>
                        </td>
                        <td>Sex</td>
                        <td>
                            <select id="lstHldrSex" style="width: 144px" tabindex="12" name="lstSex" runat="server">
                            </select></td>
                    </tr>
                    <tr>
                        <td>ISD Code
                        </td>
                        <td>
                            <input class="InputText" id="txtISDCode" style="width: 40px; height: 20px" tabindex="9"
                                value="91" name="txtISDCode" runat="server">&nbsp;
                            <input class="InputButton" id="btnISDHlist" style="width: 20px; height: 20px" onclick="btnISDHlist_onclick()"
                                tabindex="9" type="button" value="..." name="btnISDHlist" runat="server">
                            Pri 
								Ph No
                            <input class="InputText" id="txtHldrPriPhone" style="width: 120px; height: 20px" tabindex="9"
                                maxlength="17" size="14" name="txtPriPhone" runat="server"><font color="red">*</font>
                        </td>
                        <td id="tdPriPhInd" style="display: none">Pri Ph Ind</td>
                        <td id="tdPriPhIndcntrl" style="width: 175px; display: none">
                            <select id="lstHldrPriPhoneInd" style="width: 120px" tabindex="7" onchange="priPhoneOnChange();"
                                name="lstHldrPriPhoneInd" runat="server">
                            </select>
                        </td>
                        <td>DOB</td>
                        <td>
                            <input language="javascript" class="InputText" id="txtHldrDOB" onblur="txtHldrDOB_onblur();"
                                style="width: 85px; height: 20px" tabindex="12" maxlength="10" size="8" value="dd/mm/yyyy"
                                name="txtDOB" runat="server">&nbsp;<font color="red">* </font>
                        </td>
                    </tr>
                    <tr>
                        <td>ISD Code
                        </td>
                        <td>
                            <input class="InputText" id="txtSecPhISDCode" style="width: 40px; height: 20px" tabindex="10"
                                value="91" name="txtSecPhISDCode" runat="server">&nbsp;
                            <input class="InputButton" id="btnSecPhISDHlist" style="width: 20px; height: 20px" onclick="btnSecPhISDHlist_onclick()"
                                tabindex="10" type="button" value="..." name="btnSecPhISDHlist" runat="server">
                            Sec Ph No
                            <input class="InputText" id="txtHldrSecPhone" style="width: 120px; height: 20px" tabindex="10"
                                maxlength="17" size="14" name="txtSecPhone" runat="server">
                        </td>
                        <td id="tdAltPhInd" style="display: none; height: 19px">Alt Ph Ind</td>
                        <td id="tdAltPhIndCtrl" style="width: 175px; display: none; height: 19px">
                            <select id="lstHldrSecPhoneInd" style="width: 120px" tabindex="7" onchange="priPhoneOnChange();"
                                name="lstHldrSecPhoneInd" runat="server">
                            </select>
                        </td>
                        <td style="height: 19px">Group</td>
                        <td style="height: 19px">
                            <input class="inputtext" id="hdnGroup" style="width: 35px; height: 20px" tabindex="-1"
                                readonly maxlength="4" size="1" name="hdnGroup" runat="server">&nbsp;<input class="InputText" id="txtGroup" style="width: 64px; height: 20px" tabindex="-1"
                                    readonly maxlength="8" size="5" name="txtGroup" runat="server">&nbsp;
                            <input class="InputButton" id="cmdSearchGroup" style="width: 20px; height: 20px" onclick="cmdSearchGroup_onclick()"
                                tabindex="13" type="button" value="..." name="cmdSearchGroup" runat="server"></td>
                    </tr>
                    <tr>
                        <%--<td style="HEIGHT: 19px">Add Phone No</td>
							<td style="WIDTH: 175px; HEIGHT: 19px">
								<input class="InputText" id="txtHldrAddPhone" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="7"
									maxLength="17" size="14" name="txtAddPhone" runat="server"></td>--%>
                        <td style="width: 129px">Fax</td>
                        <td>
                            <input class="InputText" id="txtHldrFAX" style="width: 144px; height: 20px" tabindex="11"
                                maxlength="17" size="18" name="txtFAX" runat="server">
                        </td>
                        <td>Risk Category</td>
                        <td colspan="3">
                            <input type="radio" runat="server" id="optHighRisk" tabindex="12" value="1" name="optRisk">
                            <label for="optHighRisk">High</label>
                            <input type="radio" runat="server" id="optMediumRisk" tabindex="13" value="2" name="optRisk">
                            <label for="optMediumRisk">Medium</label>
                            <input type="radio" runat="server" id="optLowRisk" tabindex="13" value="3" name="optRisk">
                            <label for="optMediumRisk">Low</label>
                        </td>
                        <!--Mayur D.  -->
                        <asp:Panel ID="lblDemiseDate" runat="server" Visible="false">
                            <td colspan="1" class="auto-style8">Demise Date</td>
                            <td class="auto-style8">
                                <input language="javascript" class="InputText" id="txtDemiseDate"
                                    style="width: 85px; height: 20px; display: none" tabindex="12" maxlength="10" size="8" value="dd/mm/yyyy"
                                    name="txtDemise" runat="server">
                            </td>
                        </asp:Panel>


                        <!--Mayur D. End -->
                    </tr>
                    <tr>
                        <td>
                            <label for="ChkEStatement">E-Statement Flag</label>
                        </td>
                        <td>
                            <input type="checkbox" runat="server" id="ChkEStatement" tabindex="14" name="ChkEStatement">
                        </td>
                        <td style="width: 129px; height: 19px">Email</td>
                        <td style="height: 19px">
                            <input class="InputText" id="txtHldrEmail" style="width: 149px; height: 20px" tabindex="15"
                                maxlength="50" size="19" name="txtHldrEmail" runat="server"><font color="red">*</font>
                        </td>
                        <td>Mental Disability
                        </td>
                        <td>
                            <input id="chkMentalDisFlag" tabindex="13" type="checkbox" name="chkMentalDisFlag" runat="server">
                        </td>
                    </tr>
                    <tr>
                        <%--<td>Smart Registration Indicator</td>
                        <td>
                            <input id="chkSmartCityFlag" tabindex="14" type="checkbox" name="chkSmartCityFlag"
                                runat="server"></td>--%>
                        <td>Secondary Email</td>
                        <td colspan="3">
                            <input class="InputText" id="txtHldrSecondaryEmail" style="width: 149px; height: 20px"
                                tabindex="15" maxlength="50" size="37" name="txtHldrSecondaryEmail" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Smart Registration Indicator</td>
                        <td style="width: 175px">
                            <input id="chkSMSFlag" onclick="chkSmsFlag();" tabindex="16" type="checkbox" name="chkSMSFlag"
                                runat="server"><input id="hdnPriPhone" style="width: 16px; height: 19px" type="hidden" size="1"><input id="hdnAltPhone" style="width: 16px; height: 19px" type="hidden" size="1" name="Hidden1"></td>
                        <td>Language Code</td>
                        <td>
                            <select id="lstLanguageCode" style="width: 144px" tabindex="17" name="lstLanguageCode" runat="server">
                                <option value="0" selected>-- Select --</option>
                                <option value="1">Assamese</option>
                                <option value="2">Bengali</option>
                                <option value="3">Engilsh</option>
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
                        <td>Special Account</td>
                        <td>
                            <asp:CheckBoxList ID="ChkSpecialAcct" TabIndex="14" runat="server" Width="240px" Height="24px" RepeatDirection="Horizontal"
                                RepeatColumns="4">
                                <asp:ListItem Value="1">Blind</asp:ListItem>
                                <asp:ListItem Value="2">Handicapped</asp:ListItem>
                                <asp:ListItem Value="4">Illiterate</asp:ListItem>
                                <asp:ListItem Value="64">Senior Citizen</asp:ListItem>
                            </asp:CheckBoxList><input id="hdnSeniorCitizenAge" style="width: 24px; height: 19px" type="hidden" name="hdnSeniorCitizenAge"
                                runat="server">
                        </td>
                    </tr>
                    <tr>
                        <td>CAS Flag</td>
                        <td>
                            <select id="ddlCASFlag" tabindex="18" name="ddlCASFlag" runat="server">
                                <option value="DN" selected>DN</option>
                                <option value="DC">DC</option>
                            </select>
                        </td>
                        <td>CAS Mode</td>
                        <td>
                            <select runat="server" id="ddlCASMode" tabindex="18">
                                <option value="PH" selected>PHYSICAL REQUIRED</option>
                                <option value="NO">NOT REQUIRED</option>
                            </select>
                        </td>
                        <td id="tdAdharFirstHeader">Aadhar Id</td>
                        <td id="tdAdharFirstDetails">
                            <input id="txtAadharIdFirstHolder" class="InputText" style="width: 170px; height: 20px"
                                tabindex="15" maxlength="12" name="txtAadharIdFirstHolder" runat="server">
                            &nbsp;<input style="width: 80px; height: 20px" id="btnGetTokenFirstHolder" class="inputButton"
                                runat="server" tabindex="13" value="Get Token" type="button" name="btnGetTokenFirstHolder">
                        </td>
                    </tr>
                    <%-- Mayur D. 11June2025 | CDSL Nominee Circular --%>
                    <tr>
                        <!-- Frozen For -->
                        <td>
                            <asp:Label ID="lblFrozenFor" runat="server" Style="display: none;">Frozen For</asp:Label>
                        </td>
                        <td>
                            <select id="selFrozenFor" name="FrozenFor" runat="server" style="width: 150px; height: 20px; display: none;">
                                <option value="" selected>Select</option>
                                <option value="1">Frozen for Debit</option>
                                <option value="2">Frozen for Credit</option>
                                <option value="3">Frozen for Both</option>
                                <option value="4">Default</option>
                            </select>
                        </td>

                        <!-- Frozen Status -->
                        <td>
                            <asp:Label ID="lblFrozenStatus" runat="server" Style="display: none;">Frozen Status</asp:Label>
                        </td>
                        <td>
                            <select id="selFrozenStatus" name="FrozenStatus" runat="server" style="width: 100px; height: 20px; display: none;">
                                <option value="" selected>Select</option>
                                <option value="1">Frozen</option>
                                <option value="2">Not Frozen</option>
                            </select>
                        </td>
                        <tr id="tdAdharFirstHeaderVerify">
                            <td></td>
                            <td colspan="2"></td>
                            <td></td>
                            <td>Is Aadhar Verified</td>
                            <td>
                                <input type="checkbox" id="chkFirstHoldAadharVerify" name="chkFirstHoldAadharVerify" runat="server"></td>
                        </tr>
                    <tr id="tdAdharVaultRefNo" style="display: none">
                        <td></td>
                        <td colspan="2"></td>
                        <td></td>
                        <td>Aadhar Vault Reference Number</td>
                        <td>
                            <input class="InputText" maxlength="75" style="width: 170px; height: 20px" id="txtAadharVaultRefFirstHolder"
                                name="txtAadharVaultRefFirstHolder" runat="server">
                            &nbsp;<input style="width: 80px; height: 20px" id="btnGetAadharFirstHolder" class="inputButton"
                                runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharFirstHolder">
                        </td>
                    </tr>
                    <%--end--%>

                    <tr id="pnlCDASInfo" style="display: inline" runat="server">
                        <td>Status&nbsp;</td>
                        <td colspan="2">
                            <input class="InputText" id="txtStatus" style="height: 20px" readonly name="txtStatus"
                                runat="server">&nbsp;A/c Open Date</td>
                        <td>
                            <input class="InputText" id="txtAcOpenDate" style="width: 85px; height: 20px" tabindex="13"
                                maxlength="10" size="8" value="dd/mm/yyyy" name="txtAcOpenDate" runat="server"></td>
                        <td>A/C Close Date</td>
                        <td>
                            <input class="InputText" id="txtAcCloseDate" style="width: 85px; height: 20px" tabindex="13"
                                maxlength="10" size="8" value="dd/mm/yyyy" name="txtAcCloseDate" runat="server"></td>
                    </tr>
                    <tr>
                       <td colspan="2">
                                Basic Service Demat Account
                                  <select id="ddlBSDAFlag" tabindex="9" style="WIDTH: 100px" name="ddlBSDAFlag" runat="server">
                                              <option value="" selected>Select</option>
                                              <option value="Y">BSDA</option>
                                              <option value="N">Non BSDA</option>
                                              <option value="O">Opted Out</option>
                                    </select>
                                     
                            </td>
                        <!--Mayur D. | 23052025 | CDSL Nominee Circular | -->
                        <td>
                            <asp:Label ID="lblBSDAConsentDate" runat="server" Style="display: none">BSDA Consent Date</asp:Label></td>
                        <td>
                            <input style="width: 88px; height: 20px; display: none" id="txtBSDAConsentDate" class="InputText" tabindex="24"
                                value="dd/mm/yyyy" maxlength="10" size="12" name="txtBSDAConsentDate" runat="server"></td>
                        <!--Mayur D. | 23052025 | CDSL Nominee Circular | end-->
                        <td colspan="2">
                            <input id="chkRGESS" tabindex="9" type="checkbox" value="" name="chkRGESS" runat="server">Rajiv 
								Gandhi Equity Savings Scheme</td>
                        <td>Annual Report Flag</td>
                        <td>
                            <select id="lstAnnualReportFlag" style="width: 144px" tabindex="16" name="lstAnnualReportFlag"
                                runat="server">
                                <option value=" " selected>-- Select --</option>
                                <option value="1">Physical Annual Report</option>
                                <option value="2">Electronic Annual Report</option>
                                <option value="3">Both</option>
                            </select></td>
                    </tr>
                    <tr>
                        <td colspan="2" id="VoluntaryNonBSDA">
                            <input id="chkNonVoluntaryBSDA" tabindex="9" type="checkbox" value="" name="chkNonVoluntaryBSDA"
                                runat="server">voluntary NON BSDA letter submitted</td>
                        <td colspan="2"></td>
                        <%--Added By Sanju For CDSL DDPI Circular On Date 28/06/2022--%>
                        <td>Legal Entity Identifire (LEI)</td>
                        <td>
                            <input class="InputText" maxlength="20" style="width: 170px; height: 20px" id="txtLEINo"
                                name="txtLEINo" runat="server"></td>
                    </tr>
                    <%--End--%>
                    <tr>
                        <td colspan="2">
                            <input id="chkStandingPledge" tabindex="9" type="checkbox" value="" name="chkStandingPledge"
                                runat="server">Standing Instruction For Pledge</td>
                        <td colspan="2">
                            <input id="chkEmailRTA" tabindex="10" type="checkbox" value="" name="chkEmailRTA" runat="server">Email 
								Id Download To RTA</td>
                        <td>BO Settlement Flag</td>
                        <td>
                            <input id="chkBoSettFlag" tabindex="16" type="checkbox" name="chkBoSettFlag" runat="server"></td>
                    </tr>
                    <tr>
                        <td style="height: 18px" colspan="2"><strong>Additional Mobile Details</strong>
                        </td>
                        <td style="height: 18px" colspan="2"><strong>Additional Email Details</strong>
                        </td>
                        <td class="auto-style8">Bonafide Flag</td>
                        <td class="auto-style8">
                            <select id="lstBonafideFlag" style="width: 144px" tabindex="16" name="lstBonafideFlag" runat="server">
                                <option value="N" selected>Not Submitted</option>
                                <option value="P">Physical Bonafide</option>
                                <option value="E">Electronic Bonafide</option>
                                <option value="A">Online throught DP Bonafide</option>
                            </select></td>
                    </tr>
                    <tr>
                        <td style="height: 18px">Family Flag for Mobile</td>
                        <td style="height: 18px">
                            <input id="chkFstFamilyFlagMobile" tabindex="9" type="checkbox" name="chkFstFamilyFlagMobile"
                                runat="server"></td>
                        <td style="height: 18px">Family Flag for Email</td>
                        <td style="height: 18px">
                            <input id="chkFstFamilyFlagEmail" tabindex="9" type="checkbox" name="chkFstFamilyFlagEmail"
                                runat="server"></td>
                        <td style="width: 130px">BO Account Opening Source</td>
                        <td style="width: 341px">
                            <input type="radio" runat="server" id="optOnlineAccountOpening" value="1" name="optBoAC">
                            <label for="optOnlineAccountOpening">Online Account opening by the BO</label><br />
                            <input type="radio" runat="server" id="optAcctPhysicaldoc" value="2" name="optBoAC">
                            <label for="optAcctPhysicaldoc">Account Opening based on submission of Physical documents</label>
                        </td>
                    </tr>
                    <tr>
                        <td style="height: 18px">Relationship</td>
                        <td style="height: 18px">
                            <asp:DropDownList Style="heigth: 20px" ID="ddlFirstHolderMobileRelation" TabIndex="7" Width="150"
                                runat="server">
                            </asp:DropDownList></td>
                        <td style="height: 18px">Relationship</td>
                        <td style="height: 18px">
                            <asp:DropDownList Style="heigth: 20px" ID="ddlFirstHolderEmailRelation" TabIndex="7" Width="150" runat="server"></asp:DropDownList></td>
                        <!-- Mayur D. | 23052025 | CDSL Nominee Circular -->
                        <asp:Panel ID="pnlAcctClosureSource" runat="server" Visible="false">
                            <td class="auto-style8" colspan="1">Account Closure Source</td>
                            <td class="auto-style8">
                                <select id="lstAcctClosureReasonCode" runat="server" class="form-control" style="width: 180px;">
                                </select>
                            </td>
                        </asp:Panel>
                        <!-- Mayur D. | 23052025 | CDSL Nominee Circular End -->
                        <td style="height: 18px"></td>
                        <td style="height: 18px"></td>
                    </tr>
                    <tr>
                        <td style="height: 18px">Relation Name</td>
                        <td style="height: 18px">
                            <asp:TextBox ID="txtFirstHolderMobileName" TabIndex="13" runat="server" CssClass="InputText"
                                Width="256px" Height="20px" MaxLength="135" Enabled="true"></asp:TextBox></td>
                        <td style="height: 18px">Relation Name</td>
                        <td style="height: 18px">
                            <asp:TextBox ID="txtFirstHolderEmailName" TabIndex="13" runat="server" CssClass="InputText" Width="256px"
                                Height="20px" MaxLength="135" Enabled="true"></asp:TextBox></td>
                        <%--CDSL New Circular 2023--%>
                        <td style="height: 18px">Communication Preference</td>
                        <td style="height: 18px">
                            <select id="lstCommunPreference" style="width: 144px" tabindex="16" name="lstCommunPreference" runat="server">
                                <option value="0" selected>--Select--</option>
                                <option value="1">First Holder</option>
                                <option value="2">All Holders</option>
                            </select></td>
                    </tr>
                    <tr>
                        <td style="height: 18px">PAN</td>
                        <td style="height: 18px">
                            <asp:TextBox ID="txtFirstHolderMobilePAN" TabIndex="13" runat="server" CssClass="InputText" Width="80px"
                                Height="20px" MaxLength="10" Enabled="true"></asp:TextBox></td>
                        <td style="height: 18px">PAN</td>
                        <td style="height: 18px">
                            <asp:TextBox ID="txtFirstHolderEmailPAN" TabIndex="13" runat="server" CssClass="InputText" Width="80px"
                                Height="20px" MaxLength="10" Enabled="true"></asp:TextBox></td>
                        <!-- Mayur D. | 23052025 | CDSL Nominee Circular -->
                        <asp:Panel ID="pnlBsdaReason" runat="server" Visible="false">
                            <td>BSDA Reason</td>
                            <td>
                                <asp:DropDownList ID="txtBsdaReason" runat="server" CssClass="form-control" Width="144px" TabIndex="16">
                                    <asp:ListItem Text="-- Select --" Value=" " Selected="True" />
                                    <asp:ListItem Text="Value of holding crossing BSDA prescribed limits" Value="1" />
                                    <asp:ListItem Text="BO holding multiple accounts across the depositories" Value="2" />
                                </asp:DropDownList>
                            </td>
                        </asp:Panel>


                        <!-- Mayur D. | 23052025 | CDSL Nominee Circular End -->
                        <td style="height: 18px"></td>
                        <td style="height: 18px"></td>
                    </tr>
                    <%--CDSL New Circular DP - 119--%>
                    <tr id="trPMS1" style="display: none">
                        <td style="height: 18px" colspan="2"><strong>PMS Manager Details</strong></td>
                        <td></td>
                        <td></td>
                        <td></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr id="trPMS2" style="display: none">
                        <td style="height: 18px">PMS First Name</td>
                        <td style="height: 18px">
                            <input class="InputText" id="txtPMSFirstName" style="width: 262px; height: 20px" tabindex="2" maxlength="99" size="38" name="txtPMSFirstName" runat="server"><font color="red">*</font></td>
                        <td style="height: 18px">PMS Middle Name</td>
                        <td style="height: 18px">
                            <input class="InputText" id="txtPMSMiddleName" style="width: 262px; height: 20px" tabindex="2" maxlength="20" size="38" name="txtPMSMiddleName" runat="server"><font color="red">*</font></td>
                        <td style="height: 18px">PMS Last Name</td>
                        <td style="height: 18px">
                            <input id="txtPMSLastName" runat="server" class="InputText" maxlength="20" name="txtPMSLastName" size="33" style="width: 234px; height: 20px" tabindex="2" /><font color="red">*</font></td>
                    </tr>
                    <tr id="trPMS3" style="display: none">
                        <td style="height: 18px">Sebi Regestration Number Of PMS Manager</td>
                        <td style="height: 18px">
                            <input class="InputText" maxlength="12" style="width: 170px; height: 20px" id="txtPMSSebiRegNo" name="txtPMSSebiRegNo" runat="server"><font color="red">*</font></td>
                        <td style="height: 18px">Email</td>
                        <td style="height: 18px">
                            <input class="InputText" id="txtPMSEmail" style="width: 149px; height: 20px" tabindex="15" maxlength="50" size="19" name="txtPMSEmail" runat="server"><font color="red">*</font></td>
                        <td style="height: 18px">ISD Code</td>
                        <td style="height: 18px">
                            <input class="InputText" id="txtPMSISDCode" style="width: 40px; height: 20px" tabindex="9"
                                value="91" name="txtPMSISDCode" runat="server">&nbsp;
                            <input class="InputButton" id="btnPMSISDHlist" style="width: 20px; height: 20px" onclick="btnPMSISDHlist_onclick()"
                                tabindex="9" type="button" value="..." name="btnPMSISDHlist" runat="server">
                            Mob. No. 
								<input class="InputText" id="txtPMSMobNo" style="width: 120px; height: 20px" tabindex="9"
                                    maxlength="10" size="14" name="txtPMSMobNo" runat="server"><font color="red">*</font></td>
                    </tr>
                    <%--Mayur D | 10 Nominee | New Incapacitation controls--%>
                    <tr>
                        <td colspan="8" style="width: 100%; padding: 0; margin: 0;">
                        <tr id="tr1" runat="server" style="display: none;">
                            <td>
                                <asp:Label ID="lblIncapacitationIndicator" runat="server">Incapacitation Indicator</asp:Label>
                            </td>
                            <td colspan="2" style="padding: 0; margin: 0;">
                                <input id="chkIncapacitationIndicator" tabindex="21" type="checkbox"
                                    name="chkIncapacitationIndicator" runat="server" class="auto-style3" />
                            </td>
                            <td></td>

                        </tr>

                    <tr id="tr2" runat="server" style="display: none;">
                        <td class="auto-style3">
                            <asp:Label ID="lblIncapacitationFrom" runat="server">Incapacitation From</asp:Label>
                        </td>

                        <td colspan="2" class="auto-style3">
                            <input style="width: 78px; height: 20px" id="Text1" class="inputText"
                                tabindex="6" value="dd/mm/yyyy" maxlength="10" name="txtIncapacitationFrom" runat="server" />
                        </td>

                        <td class="auto-style3">
                            <asp:Label ID="Label3" runat="server">Incapacitation To</asp:Label>
                        </td>

                        <td colspan="4" class="auto-style3">
                            <input style="width: 78px; height: 20px" id="Text2" class="inputText"
                                tabindex="6" value="dd/mm/yyyy" maxlength="10" name="txtIncapacitationTo" runat="server" />
                        </td>
                    </tr>

                    <tr id="tr3" runat="server" style="display: none;">
                        <td>
                            <asp:Label ID="Label4" runat="server">Absolute Limit for Incapacitation Utilized</asp:Label>
                        </td>

                        <td colspan="2">
                            <input style="width: 78px; height: 20px" id="Text3" class="inputText"
                                tabindex="6" maxlength="18" name="txtUtlIncapacitationLmt" runat="server" />
                        </td>

                        <td>
                            <asp:Label ID="Label5" runat="server">Balance Absolute Limit for Incapacitation</asp:Label>
                        </td>

                        <td colspan="4">
                            <input style="width: 78px; height: 20px" id="Text4" class="inputText"
                                tabindex="6" maxlength="18" name="txtIncapacitationBalance" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lblIncapacitationLmt" runat="server">Absolute Limit for Incapacitation</asp:Label>
                        </td>

                        <td colspan="2">
                            <input style="width: 78px; height: 20px" id="TxtIncapacitationLmt" class="inputText"
                                tabindex="6" maxlength="18" name="TxtIncapacitationLmt" runat="server" />
                        </td>

                        <td>
                            <asp:Label ID="lblIncapacitationPerc" runat="server">Percentage Limit For Incapacitation</asp:Label>
                        </td>

                        <td colspan="4">
                            <input style="width: 78px; height: 20px" id="txtIncapacitationPerc" class="inputText"
                                tabindex="6" maxlength="6" name="txtIncapacitationPerc" runat="server" onkeyup="validateDecimalInput(this);" />
                        </td>
                    </tr>
                    <%--Mayur D | 10 Nominee | New Incapacitation controls--%>
                    <%--CDSL New Circular DP - 119--%>
                    <!-- Added By Chandani on 11-1-2017 -->
                    <tr>
                        <td colspan="6">
                            <div style="width: 100%">
                                <table style="display: none" id="tblfatcainfo">
                                    <tr>
                                        <td colspan="6"><strong>FATCA Details</strong></td>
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
                        <tr>
                            <td colspan="6">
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

                        </tr>

                </table>
                <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>
                <%--<table id="tabContent1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
			cellspacing="0" cellpadding="0" width="95%" border="0" runat="server">--%>
                <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                    cellspacing="0" cellpadding="0" width="95%" border="0">

                    <tr>

                        <td id="ExtsHolders" onclick="Tab_onclick(true,false);this.blur();" class="auto-style33"
                            align="center" cellspacing="0" cellpadding="0" width="50%">2nd and 3rd Holders
                        </td>
                        <td class="auto-style33" id="AddnHolders" onclick="Tab_onclick(false,true);this.blur();"
                            align="center" width="50%">Additional Holders
                        </td>

                    </tr>
                    <tr>
                        <td>
                            <%-- Mayur D | 1st Jan 2025 | 10 Nominee--%>

                            <!-- Holder Details tab -->
                            <table id="tabHoldContent" cellspacing="0" cellpadding="0" width="50%" border="0">

                                <tr>

                                    <td width="10%" class="auto-style10"></td>
                                    <td width="20%" class="auto-style10"></td>
                                    <td width="10%" class="auto-style10"></td>
                                    <td width="10%" class="auto-style10"></td>
                                    <td width="15%" class="auto-style10"></td>
                                    <td class="auto-style11"></td>
                                    <td width="30%" class="auto-style10"></td>
                                </tr>

                                <tr>
                                    <td><strong></strong></td>
                                    <td colspan="2"><strong>Second Holder</strong>&nbsp;</td>
                                    <td></td>
                                    <td><strong>Third&nbsp;Holder</strong>&nbsp;</td>
                                    <td class="auto-style4"></td>

                                </tr>
                                <tr>
                                    <td class="auto-style12">Title &amp; Name</td>
                                    <td colspan="3" class="auto-style12">
                                        <input class="InputText" id="txtSecHldrTitle" style="width: 41px; height: 20px" tabindex="1"
                                            maxlength="10" size="1" name="txtSecHldrTitle" runat="server">&nbsp;
                                        <input class="InputText" id="txtSecHldrName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="2" maxlength="100" size="38" name="txtSecHldrName" runat="server">&nbsp;</td>
                                    <td colspan="2" class="auto-style12">
                                        <input class="InputText" id="txtTrdHldrTitle" style="width: 41px; height: 20px" tabindex="19"
                                            maxlength="10" size="1" name="txtTrdHldrTitle" runat="server">&nbsp;
                                        <input class="InputText" id="txtTrdHldrName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="20" maxlength="100" size="38" name="Text36" runat="server">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td>Middle Name</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecHldrMidName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="3" maxlength="20" size="38" name="txtSecHldrMidName" runat="server">&nbsp;</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtTrdHldrMidName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="21" maxlength="20" size="38" name="Text37" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Last Name &amp; Suffix</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecHldrLstName" onblur="NameTxtOnChange(this);" style="width: 234px; height: 20px"
                                            tabindex="4" maxlength="20" size="33" name="txtSecHldrLstName" runat="server">
                                        <input class="InputText" id="txtSecHldrSuffx" style="width: 69px; height: 20px" tabindex="5"
                                            maxlength="10" size="6" name="txtSecHldrSuffx" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtTrdHldrLstName" onblur="NameTxtOnChange(this);" style="width: 234px; height: 20px"
                                            tabindex="22" maxlength="20" size="33" name="Text38" runat="server">&nbsp;
                                        <input class="InputText" id="txtTrdHldrSuffx" style="width: 69px; height: 20px" tabindex="23"
                                            maxlength="10" size="6" name="txtTrdHldrSuffx" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Father/Hus Name</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecHldrFHName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="6" maxlength="50" size="38" name="Text29" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtTrdHldrFHName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="24" maxlength="50" size="38" name="Text39" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Address/Building</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecAddrBldg" style="width: 262px; height: 20px" tabindex="7"
                                            maxlength="55" size="38" name="txtSecAddrBldg" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtThrdAddrBldg" style="width: 262px; height: 20px" tabindex="25"
                                            maxlength="55" size="38" name="txtThrdAddrBldg" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Street/Area</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecAddrStreet" style="width: 262px; height: 20px" tabindex="8"
                                            maxlength="55" size="38" name="txtSecAddrStreet" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtThrdAddrStreet" style="width: 262px; height: 20px" tabindex="26"
                                            maxlength="55" size="38" name="txtThrdAddrStreet" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Locality</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecAddrLocality" style="width: 262px; height: 20px" tabindex="9"
                                            maxlength="55" size="38" name="txtSecAddrLocality" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtThrdAddrLocality" style="width: 262px; height: 20px" tabindex="27"
                                            maxlength="55" size="38" name="txtThrdAddrLocality" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>City</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecAddrCity" style="width: 128px; height: 20px" tabindex="10"
                                            maxlength="25" size="16" name="txtSecAddrCity" runat="server">&nbsp;
                                        <input class="InputButton" id="btnSecAddrCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtSecAddrPin,txtSecAddrCity,hdnSecHoldCitySeqNo')"
                                            tabindex="5" type="button" value="..." name="btnSecAddrCity" runat="server">PIN
								<input class="InputText" id="txtSecAddrPin" onblur="PIN_onBlur('SH');" style="width: 94px; height: 20px"
                                    tabindex="11" maxlength="6" size="10" name="txtSecAddrPin" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtThrdAddrCity" style="width: 128px; height: 20px" tabindex="28"
                                            maxlength="25" size="16" name="txtThrdAddrCity" runat="server">
                                        <input class="InputButton" id="btnThrdAddrCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtThrdAddrPin,txtThrdAddrCity,hdnThrdHoldCitySeqNo')"
                                            tabindex="5" type="button" value="..." name="btnThrdAddrCity" runat="server">&nbsp;PIN
								<input class="InputText" id="txtThrdAddrPin" onblur="PIN_onBlur('TH');" style="width: 94px; height: 20px"
                                    tabindex="29" maxlength="6" size="10" name="txtThrdAddrPin" runat="server">
                                    </td>
                                </tr>
                                <tr>
                                    <td>ISD Code</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecHoldISDCodePhone" style="width: 40px; height: 20px"
                                            tabindex="7" name="txtSecHoldISDCodePhone" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDSecHPhonelist" style="width: 20px; height: 20px" onclick="btnISDSecHPhonelist_onclick()"
                                                tabindex="13" type="button" value="..." name="btnISDSecHPhonelist" runat="server">
                                        Phone
                                        <input class="InputText" id="txtSecAddrPhone" style="width: 141px; height: 20px" tabindex="12"
                                            maxlength="17" size="18" name="txtSecAddrPhone" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtThirdHoldISDCodePhone" style="width: 40px; height: 20px"
                                            tabindex="7" name="txtThirdHoldISDCodePhone" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDThirdHPhonelist" style="width: 20px; height: 20px"
                                                onclick="btnISDThirdHPhonelist_onclick()" tabindex="13" type="button" value="..." name="btnISDThirdHPhonelist" runat="server">
                                        Phone
                                        <input class="InputText" id="txtThrdAddrPhone" style="width: 141px; height: 20px" tabindex="30"
                                            maxlength="17" size="18" name="txtThrdAddrPhone" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>ISD Code</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecHoldISDCodeMobile" style="width: 40px; height: 20px"
                                            tabindex="7" name="txtSecHoldISDCodeMobile" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDSecHMobilelist" style="width: 20px; height: 20px"
                                                onclick="btnISDSecHMobilelist_onclick()" tabindex="13" type="button" value="..." name="btnISDSecHMobilelist" runat="server">
                                        Mobile No
                                        <input class="InputText" id="txtSecMobileNo" style="width: 141px; height: 20px" tabindex="13"
                                            maxlength="10" size="18" name="txtSecMobileNo" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtThirdHoldISDCodeMobile" style="width: 40px; height: 20px"
                                            tabindex="7" name="txtThirdHoldISDCodeMobile" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDThirdHMobilelist" style="width: 20px; height: 20px"
                                                onclick="btnISDThirdHMobilelist_onclick()" tabindex="13" type="button" value="..." name="btnISDThirdHMobilelist" runat="server">
                                        Mobile No
                                        <input class="InputText" id="txtThirdMobileNo" style="width: 141px; height: 20px" tabindex="31"
                                            maxlength="10" size="18" name="txtThirdMobileNo" runat="server"></td>
                                </tr>
                                <tr>
                                    <td style="height: 15px">EMail Id</td>
                                    <td style="height: 15px" colspan="3">
                                        <input class="InputText" id="txtSecAddrEmail" style="width: 262px; height: 20px" tabindex="14"
                                            maxlength="50" size="38" name="txtSecAddrEmail" runat="server"></td>
                                    <td style="height: 15px" colspan="2">
                                        <input class="InputText" id="txtThrdAddrEmail" style="width: 262px; height: 20px" tabindex="32"
                                            maxlength="50" size="38" name="txtThrdAddrEmail" runat="server"></td>
                                </tr>
                                <%-- IBL Pan--%>
                                <tr id="trchkHolder">
                                    <td></td>
                                    <td colspan="3">
                                        <input id="chkSecondHolder" tabindex="33" onclick="CopySecondHldrName()"
                                            type="checkbox" name="chkSecondHolder" runat="server"><font size="1">Same as Holder Name</font>
                                    </td>
                                    <td>
                                        <input id="chkThirdHolder" tabindex="33" onclick="CopyThirdHldrName()"
                                            type="checkbox" name="chkThirdHolder" runat="server"><font size="1">Same as Holder Name</font>
                                    </td>
                                </tr>
                                <tr id="trtxtHolder">
                                    <td>Name on Pan Card</td>
                                    <td colspan="3">
                                        <asp:TextBox ID="txtSecondHldrNamePan" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                            MaxLength="100" Height="20px"></asp:TextBox></td>
                                    <td>
                                        <asp:TextBox ID="txtThirdHldrNamePan" TabIndex="1" runat="server" Width="250px" CssClass="InputText"
                                            MaxLength="100" Height="20px"></asp:TextBox>&nbsp
                                    </td>
                                </tr>
                                <tr id="trHolderDOB">
                                    <td>DOB</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecondHolderDOB" style="width: 85px; height: 20px" tabindex="13"
                                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtSecondHolderDOB" runat="server">
                                    </td>
                                    <td>
                                        <input class="InputText" id="txtThirdHolderDOB" style="width: 85px; height: 20px" tabindex="13"
                                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtThirdHolderDOB" runat="server">&nbsp
                                    </td>
                                </tr>
                                <%-- IBL Pan--%>
                                <tr>
                                    <td>PAN/GIR<br>
                                        <span id="spnSecHldrPanKraStatus" style="color: red"></span>
                                    </td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecHldrPAN" onblur="GetKRAStatus('txtSecHldrPAN','spnSecHldrPanKraStatus');"
                                            style="width: 99px; height: 20px" tabindex="15" maxlength="10" onchange="txtPAN_onChange(this)"
                                            size="11" name="txtSecHldrPAN" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANSec" style="width: 40px; height: 20px" disabled
                                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="15" type="button" value="Verify" name="cmdVerifyPANSec">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
								PAN Exemption
                                        <input id="ChkSecHldrPanExemption" onclick="chkPANExemption_onChange('SEC')" tabindex="15"
                                            type="checkbox" name="ChkSecHldrPanExemption" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtTrdHldrPAN" onblur="GetKRAStatus('txtTrdHldrPAN','spnThirdHldrPanKraStatus');"
                                            style="width: 99px; height: 20px" tabindex="33" maxlength="10" onchange="txtPAN_onChange(this)"
                                            size="11" name="txtTrdHldrPAN" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANTrd" style="width: 40px; height: 20px" disabled
                                                accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="33" type="button" value="Verify" name="cmdVerifyPANTrd">&nbsp; 
								PAN Exemption
                                        <input id="ChkThirdHldrPanExemption" onclick="chkPANExemption_onChange('THIRD')" tabindex="33"
                                            type="checkbox" name="ChkThirdHldrPanExemption" runat="server"><br>
                                        <span id="spnThirdHldrPanKraStatus" style="color: red"></span>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Pan Flag</td>
                                    <td colspan="3">
                                        <asp:DropDownList Style="heigth: 20px" ID="lst2ndPanFlag" TabIndex="7" Width="300" runat="server">
                                        </asp:DropDownList>
                                    </td>
                                    <td colspan="2">
                                        <asp:DropDownList Style="heigth: 20px" ID="lst3rdPanFlag" TabIndex="7" Width="300" runat="server">
                                        </asp:DropDownList></td>
                                </tr>
                                <tr>
                                    <td>Circle/Ward</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtSecHldrCW" style="width: 99px; height: 20px" tabindex="16"
                                            maxlength="15" size="11" name="txtSecHldrCW" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtTrdHldrCW" style="width: 99px; height: 20px" tabindex="34"
                                            maxlength="15" size="11" name="Text40" runat="server"></td>
                                </tr>
                                <tr>
                                    <td id="tdAdharSecondHeader">Aadhar Id</td>
                                    <td id="tdAdharSecondDetails" colspan="3">
                                        <input class="InputText" id="txtAadharIdSecondHolder" tabindex="17" maxlength="12" name="txtAadharIdSecondHolder"
                                            runat="server">
                                        &nbsp;<input style="width: 80px; height: 20px" id="btnGetTokenSecondHolder" class="inputButton"
                                            runat="server" tabindex="16" value="Get Token" type="button" name="btnGetTokenSecondHolder">
                                    </td>
                                    <td id="tdAdharThirdDetails" colspan="2">
                                        <input class="InputText" id="txtAadharIdThirdHolder" tabindex="35" maxlength="12" name="txtAadharIdThirdHolder"
                                            runat="server">
                                        &nbsp;<input style="width: 80px; height: 20px" id="btnGetTokenThirdHolder" class="inputButton"
                                            runat="server" tabindex="36" value="Get Token" type="button" name="btnGetTokenThirdHolder">
                                    </td>
                                </tr>
                                <%--Added by kajal--%>
                                <tr id="tdAdharSecondHeaderVerify">
                                    <td>Is Aadhar Verified</td>
                                    <td colspan="3">
                                        <input type="checkbox" id="chkSecHoldAadharVerify" name="chkSecHoldAadharVerify" runat="server"></td>
                                    <td colspan="2">
                                        <input type="checkbox" id="chkThrdHoldAadharVerify" name="chkThrdHoldAadharVerify" runat="server"></td>
                                </tr>
                                <tr id="tdAdharSecondHeaderVaultRefNo">
                                    <td width="12%">Aadhar Vault Ref. No.</td>
                                    <td colspan="3">
                                        <input class="InputText" maxlength="75" id="txtAadharVaultRefSecHolder" name="txtAadharVaultRefSecHolder"
                                            runat="server">
                                        &nbsp;<input style="width: 80px; height: 20px" id="btnGetAadharSecondHolder" class="inputButton"
                                            runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharSecondHolder">
                                    </td>
                                    <td colspan="2">
                                        <input class="InputText" maxlength="75" id="txtAadharVaultRefThirdHolder" name="txtAadharVaultRefThirdHolder"
                                            runat="server">
                                        &nbsp;<input style="width: 80px; height: 20px" id="btnGetAadharThirdHolder" class="inputButton"
                                            runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharThirdHolder">
                                    </td>
                                </tr>
                                <%--end--%>
                                <tr>
                                    <td id="tdAnnIncomeSecHeader" class="auto-style14">Ann Income</td>
                                    <td id="lstSecHldrAnnualIncomeDetails" colspan="3" class="auto-style14">
                                        <select id="lstSecHldrAnnualIncome" style="width: 144px" tabindex="18" name="lstSecHldrAnnualIncome"
                                            runat="server">
                                        </select></td>
                                    <td id="lstThirdHldrAnnualIncomeDetails" colspan="2" class="auto-style14">
                                        <select id="lstThrdHldrAnnualIncome" style="width: 144px" tabindex="36" name="lstThrdHldrAnnualIncome"
                                            runat="server">
                                        </select></td>
                                </tr>
                                <!--  Added By Sanju for CDSL DDPI Circular On Date 28/06/2022 -->
                                <tr>
                                    <td>Mode of Operation</td>
                                    <td>
                                        <select id="lstModeOfOpr" style="width: 156px; heigth: 20px" name="lstModeOfOpr" runat="server">
                                            <option value="0" selected>Sole Holder</option>
                                            <option value="1">Jointly</option>
                                            <option value="2">Anyone or Survivor</option>
                                            <option value="3">First holder</option>
                                        </select></td>
                                </tr>
                                <!-- End -->
                                <!--  Added By Chandani for Second Holder Fetca Details 11-1-2017 -->
                                <tr>
                                    <td colspan="4">
                                        <table style="display: none" id="tblSecHldrfatcainfo">
                                            <tr>
                                                <td><strong>Second Holder FATCA Details</strong></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <input id="chkSecHldrFATCAIncome" tabindex="21" type="checkbox" name="chkSecHldrFATCAIncome"
                                                        runat="server" onclick="SecHldrFatcaDetailsShowHide(this.checked)">
                                                    <label for="lblSecHldrFATCAIncome">
                                                        Tax Resident of any country other than India?</label>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                    <td colspan="4">
                                        <table style="display: none" id="tblThirdHldrfatcainfo">

                                            <tr>
                                                <td><strong>Third Holder FATCA Details</strong></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <input id="chkTrdHldrFATCAIncome" tabindex="21" type="checkbox" name="chkTrdHldrFATCAIncome"
                                                        runat="server" onclick="ThirdHldrFatcaDetailsShowHide(this.checked)">
                                                    <label for="lblTrdHldrFATCAIncome">
                                                        Tax Resident of any country other than India?</label>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>

                                <tr>
                                    <td colspan="4">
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
                                    </td>
                                    <td colspan="4">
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
                                    </td>
                                </tr>


                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <table id="tblAddnHolders" style="display: none; border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid Red; border-right: 1px solid"
                                cellspacing="0" cellpadding="0" width="95%" border="0" runat="server">
                                <tr>
                                    <td>
                                        <iframe width="100%" height="1300px" id="frmAddnHolderDetls"></iframe>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
                <%-- Mayur D | 5h Jan 2025 | 10 Nominee--%>

                <%--   </table>--%>
                <%--   Mayur D | 5th Jan 2025 | 10 Nominee  --%>

                
                    <%--  <tr>
                  <td colspan="2">--%>
                        <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                            id="tabNomineeContent" border="0" cellspacing="0" cellpadding="0" width="100%">
                     <%--   Mayur D | 5th Jan 2025 | 10 Nominee  --%>
                         <table id="tabContent" cellspacing="0" cellpadding="0" width="100%" border="0">

                    <%--   Mayur D | 5th Jan 2025 | 10 Nominee  --%>
                    <tr>
                        <td id="ExtsNominees" onclick="TabNom_onclick(true,false);this.blur();" class="clsTab"
                            align="center" cellspacing="0" cellpadding="0" width="50%">1st,2nd and 3rd Nominee
                        </td>

                        <td class="clsTab" id="AddnNominees" onclick="TabNom_onclick(false,true);this.blur();"
                            align="center" width="50%">Additional Nominees
                        </td>
                   </tr>
                    <%--   Mayur D | 5th Jan 2025 | 10 Nominee  --%>
                    <tr>

                        <td><strong>Nominee/Guardian&nbsp;Details</strong></td>
                    </tr>
          
                    <tr>
                        <td>
                            <input id="optNominee" onclick="optNomineeGuardian_onclick()" type="checkbox" value="optNominee"
                                name="optNominee" runat="server">
                            Nominee
                            <input id="optGuardian" onclick="optNomineeGuardian_onclick()" type="checkbox" value="optGuardian"
                                name="optGuardian" runat="server">
                            Guardian
                            <input id="optNGNone" onclick="optNomineeGuardian_onclick()" type="checkbox" checked value="optNGNone"
                                name="optNGNone" runat="server">&nbsp; Nomination Opt Out
                            <input class="inputButton" id="cmdNomineeChange" style="width: 90px; display: none; height: 20px"
                                onclick="cmdNomineeChange_onclick()" type="button" value="Change" name="cmdNomineeChange" runat="server">
                            <input class="inputButton" id="cmdNomineeDone" style="width: 90px; display: none; height: 20px"
                                onclick="cmdNomineeDone_onclick()" type="button" value="Done" name="cmdNomineeDone"
                                runat="server">
                            <input class="inputButton" id="cmdNomineeCancel" style="width: 90px; display: none; height: 20px"
                                onclick="cmdNomineeCancel_onclick()" type="button" value="Cancel" name="cmdNomineeCancel" runat="server">
                            &nbsp;&nbsp;</td>
                    </tr>
                    <!-- Added By Chandani -->
                    <tr>
                        <td style="height: 18px" align="left"><strong>
                            <table style="width: 300px; display: none; height: 20px" id="tblNomineeList" border="0"
                                cellspacing="0" cellpadding="0">
                                <tr>
                                    <td>
                                        <input id="optNomineeTable1" onclick="opttblNomineeList_onclick('1')" value="optNominee1"
                                            checked type="radio" width="250" name="optNomineeTableList" runat="server">Nominee 
												1</td>
                                    <td>
                                        <input id="optNomineeTable2" onclick="opttblNomineeList_onclick('2')" value="optNominee2"
                                            width="250" tabindex="43" type="radio" name="optNomineeTableList" runat="server">Nominee 
												2</td>
                                    <td>
                                        <input id="optNomineeTable3" onclick="opttblNomineeList_onclick('3')" value="optNominee3"
                                            width="250" tabindex="45" type="radio" name="optNomineeTableList" runat="server">Nominee 
												3</td>
                                </tr>
                            </table>
                        </strong>
                            <%--<!-- Mayur D. 03062025-->
                               <input style="width: 8px; height: 22px" id="hdnCurrentNominee" size="1" type="hidden" name="hdnCurrentNominee"
                                    runat="server">
                                <asp:Label ID="lblFlgNMDeState" runat="server">Flag for Nominee Details in Statement</asp:Label><SELECT id="lstFlgNMDeState" style="WIDTH: 156px;heigth: 20px;visibility= " name="lstFlgNMDeState" runat="server">						                  
							                    <OPTION value="1">Print Registration Status</OPTION>
							                    <OPTION value="2">Print Nominee Name</OPTION>                                                
						                    </SELECT>
                                 <!-- Mayur D. 03062025  -->--%>
                        </td>
                        <td style="height: 18px" align="left"><strong></strong></td>
                    </tr>
                    <!-- End -->
                    <tr id="rowNegativeNDtls" runat="server">
                        <td valign="top" colspan="6">
                            <table id="pnlNegativeNDtls" cellspacing="1" cellpadding="1" width="100%" border="0" runat="server"
                                style="display: none">
                                <tr>
                                    <td><b>Negative Nomination</b></td>
                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <input id="chkNegativeNomination" onclick="NegativeNominationOnClick();" tabindex="31"
                                            type="checkbox" name="chkNegativeNomination" runat="server">Client do not 
											wish to nominate anyone to this Demat account</td>
                                    <td>&nbsp;&nbsp;Remarks&nbsp;&nbsp;&nbsp;&nbsp;<input class="inputText" id="txtNegativeNRemark" style="width: 300px; height: 19px" tabindex="31"
                                        maxlength="100" size="100" name="txtNegativeNRemark" runat="server"></td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td>

                            <!-- Mayur D. 03072025-->

                            <input style="width: 8px; height: 22px;" id="hdnCurrentNominee" type="hidden" name="hdnCurrentNominee" runat="server" />

                            <!-- Label for dropdown -->
                            <asp:Label ID="lblFlgNMDeState" runat="server" Text="Flag for Nominee Details in Statement"></asp:Label>

                            <!-- Dropdown (using HTML SELECT with corrected syntax) -->
                            <select id="lstFlgNMDeState" style="width: 170px; height: 20px;" name="lstFlgNMDeState" runat="server">
                                <option value="1">Print Registration Status</option>
                                <option value="2">Print Nominee Name</option>
                            </select>

                            <!-- Mayur D. 03072025  -->
                            <table id="tblnominee1">
                                <tr id="pnlNomineeDetails" runat="server">
                                    <td valign="top" colspan="4">
                                        <table cellspacing="1" cellpadding="1" width="100%" border="0">
                                            <tbody>
                                                <tr>
                                                    <td colspan="2"><strong>Nominee 1&nbsp;Details :</strong></td>
                                                    <td width="154" style="width: 154px">
                                                        <input class="inputbutton" name="cmdViewGuardian" value="View Guardian Details" type="button"
                                                            onclick="onclick_lnkViewNomGuar('N');" id="cmdViewGuardian">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <input id="txtAcctType" style="width: 16px; height: 19px" size="1" name="txtAcctType" runat="server"></td>
                                                    <td colspan="2">
                                                        <input id="chkNGAddress" onclick="chkNomineeAddress_onclick()" type="checkbox" name="chkNGAddress"
                                                            runat="server">&nbsp;&nbsp;Same as address</td>
                                                </tr>
                                                <tr>
                                                    <td>Title &amp; First Name</td>
                                                    <td colspan="2">
                                                        <input class="InputText" id="txtNG_title" style="width: 41px; height: 20px" tabindex="1"
                                                            maxlength="10" size="1" name="txtHldrTitle" runat="server">&nbsp;
                                                        <input class="InputText" id="txtNGFrtName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                                            tabindex="2" maxlength="100" size="38" name="txtNGFrtName" runat="server">&nbsp;<font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>Mid Name</td>
                                                    <td colspan="2">
                                                        <input class="InputText" id="txtNGMidName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                                            tabindex="3" maxlength="20" size="38" name="txtNGMidName" runat="server"></td>
                                                </tr>
                                                <tr>
                                                    <td>Last Name &amp; Suffix
                                                    </td>
                                                    <td colspan="2">
                                                        <input class="InputText" id="txtNGLstName" onblur="NameTxtOnChange(this);" style="width: 228px; height: 20px"
                                                            tabindex="4" maxlength="20" size="32" name="txtNGLstName" runat="server">
                                                        &nbsp;<input class="InputText" id="txtNomineeSuffx" style="width: 69px; height: 20px" tabindex="5"
                                                            maxlength="10" size="6" name="txtNomineeSuffx" runat="server">
                                                        &nbsp;<font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>Building</td>
                                                    <td colspan="2">
                                                        <input class="InputText" id="txtNGAdd1" style="width: 262px; height: 20px" tabindex="5"
                                                            maxlength="55" size="38" name="txtNGAdd1" runat="server">&nbsp;<font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td>Street</td>
                                                    <td colspan="2">
                                                        <input class="InputText" id="txtNGAdd2" style="width: 262px; height: 20px" tabindex="6"
                                                            maxlength="55" size="38" name="txtNGAdd2" runat="server">&nbsp;</td>
                                                </tr>
                                                <tr>
                                                    <td>Area/Locality</td>
                                                    <td colspan="2">
                                                        <input class="InputText" id="txtNGAdd3" style="width: 262px; height: 20px" tabindex="7"
                                                            maxlength="55" size="38" name="txtNGAdd3" runat="server">&nbsp;</td>
                                                </tr>
                                                <tr>
                                                    <td width="20%">Country</td>
                                                    <td width="30%">
                                                        <input class="InputText" id="txtNGCountry" style="width: 90px; height: 20px" tabindex="11"
                                                            value="India" maxlength="25" size="16" name="txtNGCountry" runat="server">&nbsp;<font color="red">*</font>
                                                        <!--Added by chandni for Country HelpList -->
                                                        <input class="InputButton" id="btnCountryFirstNomineelist" style="width: 20px; height: 20px"
                                                            onclick="btnCountryFirstNomineelist_onclick()" tabindex="13" type="button" value="..."
                                                            name="btnCountryFirstNomineelist" runat="server">
                                                        <!--End -->
                                                        <td width="50%">PIN
                                                            <input class="InputText" id="txtNGPIN" onblur="PIN_onBlur('FHN');" style="width: 94px; height: 20px"
                                                                tabindex="9" maxlength="6" size="10" name="txtNGPIN" runat="server">&nbsp;<font color="red">*</font></td>
                                                </tr>
                                                <tr>
                                                    <td width="20%">State</td>
                                                    <td width="30%">
                                                        <input class="InputText" id="txtNGState" style="width: 128px; height: 20px" tabindex="10"
                                                            maxlength="25" size="16" name="Text45" runat="server">&nbsp;<font color="red">*</font></td>
                                                    <td width="50%">City
                                                        <input class="InputText" id="txtNGCity" style="width: 128px; height: 20px" tabindex="8"
                                                            maxlength="25" size="16" name="txtNGCity" runat="server">
                                                        <input class="InputButton" id="btnNGCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtNGPIN,txtNGCity,hdnFrstNomCitySeqNo,hdnFrstNomStateIsoCode')"
                                                            tabindex="5" type="button" value="..." name="btnNGCity" runat="server">&nbsp;<font color="red">*</font></td>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Email</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtNGEmail" style="width: 262px; height: 20px" tabindex="12"
                                            maxlength="50" size="37" name="txtNGEmail" runat="server">&nbsp;<font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td>ISD Code</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtFirstNomineeISDCode" style="width: 40px; height: 20px"
                                            tabindex="7" name="txtFirstNomineeISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDFirstNomineePhoneHlist" style="width: 20px; height: 20px"
                                                onclick="btnISDFirstNomineePhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDFirstNomineePhoneHlist" runat="server">
                                        Phone<!--<select id="lstNGPhnInd" style="WIDTH: 97px" tabIndex="13" name="lstNGPhnInd" runat="server"></select>-->
                                        <input class="InputText" id="txtNGPhone" style="width: 141px; height: 20px" tabindex="14"
                                            maxlength="17" size="18" name="txtNGPhone" runat="server">&nbsp;<font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td>Fax</td>
                                    <td class="auto-style6">
                                        <input class="InputText" id="txtNGFax" style="width: 99px; height: 20px" tabindex="15"
                                            maxlength="17" size="11" name="txtNGFax" runat="server"></td>
                                    <td style="width: 70px"></td>
                                </tr>
                                <tr>
                                    <td>Pan</td>
                                    <td class="auto-style6">
                                        <input class="InputText" id="txtNPAN" style="width: 99px; height: 20px" tabindex="16" maxlength="25"
                                            size="11" name="txtNPAN" runat="server"></td>
                                </tr>
                                <!-- Mayur D. | 23052025 | CDSL Nominee Circular  -->
                                <tr>
                                    <td>Driving License Number</td>
                                    <td>
                                        <asp:TextBox ID="txtFirstNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td>

                                </tr>

                                <tr>
                                    <td>Passport Number</td>
                                    <td>
                                        <asp:TextBox ID="txtFirstNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                            MaxLength="20" Height="20px"></asp:TextBox></td>
                                </tr>

                                <!-- Mayur D. | 23052025 | CDSL Nominee Circular end  -->
                                <tr>
                                    <td style="width: 100px">Aadhar Id</td>
                                    <td class="auto-style6">
                                        <input class="InputText" id="txtNUID" style="width: 150px; height: 20px" tabindex="17"
                                            maxlength="12" size="12" name="txtNUID" runat="server"></td>
                                    <td>
                                        <input style="width: 80px; height: 20px" id="btnGetTokenFirstNominee" class="inputButton"
                                            runat="server" tabindex="12" value="Get Token" type="button" name="btnGetTokenFirstNominee">
                                    </td>
                                </tr>
                                <tr>
                                    <td id="tdFirstNomVault" style="width: 100px">Aadhar Vault Ref. Number</td>
                                    <td class="auto-style6">
                                        <input class="InputText" id="txtNAadharRefNo" style="width: 150px; height: 20px" tabindex="17"
                                            maxlength="75" size="12" name="txtNAadharRefNo" runat="server">
                                    </td>
                                    <td>
                                        <input style="width: 80px; height: 20px" id="btnGetAadharFirstNominee" class="inputButton"
                                            runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharFirstNominee">
                                    </td>
                                </tr>
                                <!-- Chandani Start -->
                                <tr>
                                    <td style="width: 123px; height: 22px" width="123" align="left">
                                        <label id="lblFirstNomineeBankAcctNo">Bank Acct No</label></td>
                                    <td align="left" class="auto-style7">
                                        <asp:TextBox ID="txtOtherBankAcctNo" TabIndex="18" runat="server" Width="106" CssClass="InputText"
                                            MaxLength="17" Height="20px"></asp:TextBox><span id="spntxtOtherBankAcctNo" style="display: none"><font color="red">
													* </font></span>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Bank Name</td>
                                    <td colspan="2">
                                        <input class="inputtext" id="txtOtherBankName" onblur="return validate_FinancialTab_BankDetails();"
                                            style="width: 262px; height: 20px" tabindex="19" readonly size="38" name="Text75" runat="server">
                                        <input class="InputButton" id="cmdOtherBankSearch" style="width: 20px; height: 20px" onclick="CDSLBankSearchNominee()"
                                            tabindex="20" type="button" value="..." name="cmdOtherBankSearch" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>
                                        <label class="BankCode" id="lblFirstNomineeBankCode">Bank Code</label>
                                    </td>
                                    <td class="auto-style6">
                                        <asp:TextBox ID="txtOtherBankCode" TabIndex="21" runat="server" Width="125px" CssClass="InputText"
                                            onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
                                </tr>
                                <tr class="pmlaSupport">
                                    <td style="width: 166px; height: 22px" width="166">
                                        <label id="lblFirstNomineeBankAcctType">Account Type</label></td>
                                    <td class="auto-style7">
                                        <select style="width: 121px" id="ddlOtherBankAcctType" tabindex="22" name="ddlOtherBankAcctType"
                                            runat="server">
                                        </select></td>
                                </tr>
                                <tr>
                                    <td>
                                        <label class="ClientId" id="lblFirstNomineeClientId">Client Id</label>
                                    </td>
                                    <td class="auto-style6">
                                        <asp:TextBox ID="txtOtherClientId" TabIndex="23" runat="server" Width="125px" CssClass="InputText"
                                            MaxLength="16" Height="20px" Columns="35"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td>
                                        <label class="NomineeSharePercentage" id="lblFirstNomineeSharePercentage">
                                            Nominee 
												Share Percentage
                                        </label>
                                    </td>
                                    <td class="auto-style6">
                                        <asp:TextBox ID="txtSharePercentage" TabIndex="24" runat="server" Width="72px" CssClass="InputText"
                                            MaxLength="5" Height="20px" Columns="35"></asp:TextBox></td>
                                </tr>
                                <tr>
                                    <td colspan="2" class="auto-style3">
                                        <input id="chkResidualSecuritiesFlag" tabindex="25" type="checkbox" name="chkResidualSecuritiesFlag"
                                            checked runat="server" onclick="return chkResidualSecuritiesFlag_onClick();">Residual 
											Securities Flag</td>
                                </tr>
                                <!-- Chandani End -->
                                <!--Mayur D. 10June 2025  -->

                                <tr>
                                    <asp:Panel ID="lblnmfrtDemiseDate" runat="server" Visible="false">

                                        <td colspan="1" class="auto-style8">Demise Date</td>
                                        <td class="auto-style8">
                                            <input language="javascript" class="InputText" id="txtFirstNomineeDemiseDate"
                                                style="width: 85px; height: 20px;" tabindex="12" maxlength="10" size="8" value="dd/mm/yyyy"
                                                name="txtFirstNomineeDemiseDate" runat="server">
                                        </td>
                                    </asp:Panel>
                                </tr>
                                <!--Mayur D. 10June 2025  End -->
                            </table>
                        </td>
                        <td valign="top" colspan="3" rowspan="12">
                            <table id="pnlNominee" cellspacing="1" cellpadding="1" border="0" runat="server">
                                <tr>
                                    <td>Relationship with Account Holder
                                    </td>
                                    <td>
                                        <select language="javascript" id="lstNomineeRelation" style="width: 125px" tabindex="26"
                                            name="lstNomineeRelation" runat="server">
                                        </select>&nbsp;<font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td>Is Nominee 1 Minor</td>
                                    <td>
                                        <input id="chkNomineeIsMinor" onclick="chkMinor_onclick(this.checked)" tabindex="27" type="checkbox"
                                            name="chkIsMinor" runat="server">&nbsp;&nbsp; DOB&nbsp;
                                        <input class="InputText" id="txtNomineeDOB" style="width: 85px; height: 20px" tabindex="28"
                                            maxlength="10" size="8" value="dd/mm/yyyy" name="txtNomineeDOB" runat="server"></td>
                                </tr>
                                <tr id="pnlMinorNomineeGuardianDetails" style="display: none">
                                    <td valign="top" align="left" colspan="2">
                                        <table width="360">
                                            <tr>
                                                <td align="left" colspan="2"><strong>Minor Nominee's Guardian Details</strong></td>
                                            </tr>
                                            <tr>
                                                <td align="left" height="20">Address Same as
                                                </td>
                                                <td>
                                                    <select language="javascript" id="cmbAddressesSameAs1" style="width: 224px" tabindex="29"
                                                        onchange="return cmbAddressesSameAs1_onchange()" name="cmbAddressesSameAs1" runat="server">
                                                        <option value="0" selected>Select Address</option>
                                                        <option value="1">Same As Permanent Address</option>
                                                        <option value="2">Same As Correspondance Address</option>
                                                    </select>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="height: 20px" align="left">Title &amp; First&nbsp;Name</td>
                                                <td style="height: 20px" align="left">
                                                    <input class="InputText" id="txtMinorNomGrdTitle" style="width: 41px; height: 20px" tabindex="30"
                                                        maxlength="10" size="1" name="txtHldrTitle" runat="server">&nbsp;
														<asp:TextBox ID="txtMinorNomGrdName" TabIndex="31" runat="server" Width="250px" Height="20px"
                                                            MaxLength="100" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox><font color="red">*</font></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 20px" align="left">Mid Name</td>
                                                <td style="height: 20px" align="left">
                                                    <asp:TextBox ID="txtMinorNomGrdMiddleName" TabIndex="32" runat="server" Width="250px" Height="20px"
                                                        MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 20px" align="left">Last Name &amp; Suffix
                                                </td>
                                                <td style="height: 20px" align="left">
                                                    <asp:TextBox ID="txtMinorNomGrdLastName" TabIndex="33" runat="server" Width="216px" Height="20px"
                                                        MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox>
                                                    &nbsp;<input class="InputText" id="txtMinorNomGrdSuffx" style="width: 68px; height: 20px" tabindex="34"
                                                        maxlength="10" size="5" name="txtMinorNomGrdSuffx" runat="server">
                                                    <font color="red">*</font></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 18px" align="left">Address/Building</td>
                                                <td style="height: 18px" align="left">
                                                    <asp:TextBox ID="txtMinorNomGrdAdd1" TabIndex="35" runat="server" Width="250px" Height="20px"
                                                        MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 16px" align="left">Street/Area</td>
                                                <td style="height: 16px" align="left">
                                                    <asp:TextBox ID="txtMinorNomGrdAdd2" TabIndex="36" runat="server" Width="250px" Height="20px"
                                                        MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 23px" align="left">Locality</td>
                                                <td style="height: 23px" align="left">
                                                    <asp:TextBox ID="txtMinorNomGrdAdd3" TabIndex="37" runat="server" Width="250px" Height="20px"
                                                        MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
                                            </tr>
                                            <tr>
                                                <td align="left">Country</td>
                                                <td align="left">
                                                    <input class="InputText" id="txtMinorNomGrdCountry" style="width: 100px; height: 20px"
                                                        tabindex="41" maxlength="25" size="16" name="txtNGCountry" value="India" runat="server"><font color="red">*</font>
                                                    <input class="InputButton" id="btnCountryFirstMinorNomlist" style="width: 20px; height: 20px"
                                                        onclick="btnCountryFirstMinorNomlist_onclick()" tabindex="13" type="button" value="..."
                                                        name="btnCountryFirstMinorNomlist" runat="server">
                                                    PIN&nbsp;
														<asp:TextBox ID="txtMinorNomGrdPIN" onblur="PIN_onBlur('FHNG');" TabIndex="39" runat="server"
                                                            Width="72px" Height="20px" MaxLength="6" CssClass="InputText" Columns="6"></asp:TextBox><font color="#ff0000">*</font></td>
                                            </tr>
                                            <tr>
                                                <td align="left">State</td>
                                                <td align="left"><font color="red">
                                                    <input class="InputText" id="txtMinorNomGrdState" style="width: 128px; height: 20px" tabindex="40"
                                                        maxlength="25" size="16" name="Text45" runat="server"><font color="red">*</font></font></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 14px" align="left">City</td>
                                                <td style="height: 14px" align="left">
                                                    <asp:TextBox ID="txtMinorNomGrdAdd4" TabIndex="38" runat="server" Width="128px" Height="20px"
                                                        MaxLength="25" CssClass="inputText" Columns="35"></asp:TextBox>
                                                    &nbsp;<input class="InputButton" id="btnMinorNomGrdAdd4" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtMinorNomGrdPIN,txtMinorNomGrdAdd4,hdnFrstNomGuarCitySeqNo,hdnFrstNomGuarStateIsoCode')"
                                                        tabindex="5" type="button" value="..." name="btnNGCity" runat="server"><font color="#ff0000">*
                                                        </font>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>ISD Code</td>
                                                <td colspan="3">
                                                    <input class="InputText" id="txtFirstNomineeGuarISDCode" style="width: 40px; height: 20px"
                                                        tabindex="7" name="txtFirstNomineeGuarISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDFirstNomineeGuarPhoneHlist" style="width: 20px; height: 20px"
                                                            onclick="btnISDFirstNomineeGuarPhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDFirstNomineeGuarPhoneHlist" runat="server">
                                                    Phone
                                                    <input class="InputText" id="txtFirstNomineeGuarPhone" style="width: 141px; height: 20px"
                                                        tabindex="14" maxlength="17" size="18" name="txtFirstNomineeGuarPhone" runat="server"></td>
                                            </tr>
                                            <!-- Added By Chandani -->
                                            <tr>
                                                <td>Relationship with Nominee
                                                </td>
                                                <td>
                                                    <select language="javascript" id="ddlNomineeGuardianRelationship" style="width: 125px" tabindex="42"
                                                        name="ddlNomineeGuardianRelationship" runat="server">
                                                    </select>&nbsp;<font color="red">*</font></td>
                                            </tr>
                                            <!-- End -->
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
                    <tr id="pnlGardianDetails" runat="server">
                        <td valign="top" colspan="4">
                            <table cellspacing="1" cellpadding="1" width="100%" border="0">
                                <tr>
                                    <td><strong>Guardian&nbsp;Details :</strong></td>
                                    <td>
                                        <input class="inputbutton" name="cmdViewNominee" value="View Nominee Details" type="button"
                                            onclick="onclick_lnkViewNomGuar('G');" id="cmdViewNominee">
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="txtGardianAccType" style="width: 16px; height: 19px" size="1" name="txtAcctType"
                                            runat="server"></td>
                                    <td colspan="2">
                                        <input id="chkGardianAddress" onclick="chkGardianAddress_onclick()" tabindex="32" type="checkbox"
                                            name="chkGardianAddress" runat="server">&nbsp;&nbsp;Same as address</td>
                                </tr>
                                <tr>
                                    <td>Title &amp; First Name</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtGardianTitle" style="width: 41px; height: 20px" tabindex="2"
                                            maxlength="10" size="1" name="txtGardianTitle" runat="server">&nbsp;
                                        <input class="InputText" id="txtGardianFrtName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="32" maxlength="100" size="38" name="txtGardianFrtName" runat="server">&nbsp;<font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td>Mid Name</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtGardianMidName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                            tabindex="32" maxlength="20" size="38" name="txtGardianMidName" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Last Name &amp; Suffix
                                    </td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtGardianLstName" onblur="NameTxtOnChange(this);" style="width: 242px; height: 20px"
                                            tabindex="32" maxlength="20" size="38" name="txtGardianLstName" runat="server">
                                        &nbsp;<input class="InputText" id="txtGardianSuffx" style="width: 69px; height: 20px" tabindex="5"
                                            maxlength="10" size="6" name="txtGardianSuffx" runat="server">
                                        &nbsp;<font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td>Building</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtGardianAdd1" style="width: 262px; height: 20px" tabindex="32"
                                            maxlength="55" size="38" name="txtGardianAdd1" runat="server">&nbsp;<font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td>Street</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtGardianAdd2" style="width: 262px; height: 20px" tabindex="32"
                                            maxlength="55" size="38" name="txtGardianAdd2" runat="server">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td>Area/Locality</td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtGardianAdd3" style="width: 262px; height: 20px" tabindex="32"
                                            maxlength="55" size="38" name="txtGardianAdd3" runat="server">&nbsp;</td>
                                </tr>
                                <tr>
                                    <td>Country</td>
                                    <td>
                                        <input class="InputText" id="txtGardianCountry" style="width: 128px; height: 20px" tabindex="32"
                                            maxlength="25" size="16" name="txtGardianCountry" value="India" runat="server">&nbsp;<font color="red">*</font>
                                        <input class="InputButton" id="btnGardianCountryHlist" style="width: 20px; height: 20px"
                                            onclick="btnGardianCountryHlist_onclick()" tabindex="13" type="button" value="..."
                                            name="btnGardianCountryHlist" runat="server">
                                    </td>
                                    <td>PIN&nbsp;&nbsp;&nbsp;&nbsp;
                                        <input class="InputText" id="txtGardianPIN" onblur="PIN_onBlur('FHG');" style="width: 94px; height: 20px"
                                            tabindex="32" maxlength="6" size="10" name="txtGardianPIN" runat="server">&nbsp;<font color="red">*</font></td>
                                </tr>
                                <tr>
                                    <td>State</td>
                                    <td>
                                        <input class="InputText" id="txtGardianState" style="width: 128px; height: 20px" tabindex="32"
                                            maxlength="25" size="16" name="txtGardianState" runat="server">&nbsp;<font color="red">*</font></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td>City</td>
                                    <td>
                                        <input class="InputText" id="txtGardianCity" style="width: 128px; height: 20px" tabindex="32"
                                            maxlength="25" size="16" name="txtGardianCity" runat="server">
                                        <input class="InputButton" id="btnGardianCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtGardianPIN,txtGardianCity,hdnGuardianCitySeqNo,hdnGuardianStateIsoCode')"
                                            tabindex="5" type="button" value="..." name="btnGardianCity" runat="server">&nbsp;<font color="red">*</font></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td>ISD Code</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtGardianISDCode" style="width: 40px; height: 20px" tabindex="7"
                                            name="txtGardianISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDGardianPhoneHlist" style="width: 20px; height: 20px"
                                                onclick="btnISDGardianPhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDGardianPhoneHlist" runat="server">
                                        Phone
											<%--<select id="lstGardianPhnInd" style="WIDTH: 97px" tabIndex="32" name="lstGardianPhnInd"
												runat="server"></select>--%>
                                        <input class="InputText" id="txtGardianPhone" style="width: 141px; height: 20px" tabindex="32"
                                            maxlength="17" size="18" name="txtGardianPhone" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Fax</td>
                                    <td>
                                        <input class="InputText" id="txtGardianFax" style="width: 99px; height: 20px" tabindex="32"
                                            maxlength="17" size="11" name="txtGardianFax" runat="server"></td>
                                    <td></td>
                                </tr>
                            </table>
                        </td>
                        <td valign="top" align="left" colspan="2">
                        
                         <table style="width: 500px" cellspacing="1" cellpadding="1" width="500" border="0" runat="server">
                                <tr>
                                  
                                    <td>Alt Phone
                                    </td>
                                    <td>
                                     
                                        <input class="InputText" id="txtGrdAltPhn" style="width: 124px; height: 20px" tabindex="33"
                                            maxlength="17" size="15" name="Text48" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>IT Circle/Ward</td>
                                    <td>
                                        <input class="InputText" id="txtGrdITWard" style="width: 99px; height: 20px" tabindex="33"
                                            maxlength="15" size="11" name="Text66" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>PAN/GIR</td>
                                    <td>
                                        <input class="InputText" id="txtGrdPAN" style="width: 99px; height: 20px" tabindex="33"
                                            maxlength="25" size="11" name="Text66" runat="server"></td>
                                </tr>
                                <tr>
                                    <td class="auto-style16">User Text 1</td>
                                    <td class="auto-style16">
                                        <input class="InputText" id="txtGrdUsrTxt1" style="width: 198px; height: 20px" tabindex="33"
                                            maxlength="50" size="27" name="Text67" runat="server"></td>
                                </tr>
                                <tr>
                                    <td style="height: 16px">User Text 2</td>
                                    <td style="height: 16px">
                                        <input class="InputText" id="txtGrdUsrTxt2" style="width: 198px; height: 20px" tabindex="33"
                                            maxlength="50" size="27" name="Text67" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>User Text 3</td>
                                    <td>
                                        <input class="InputText" id="txtGrdUsrTxt3" style="width: 198px; height: 20px" tabindex="33"
                                            maxlength="4" size="27" name="Text67" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Relationship with Account Holder
                                    </td>
                                    <td>
                                        <select language="javascript" id="lstGrdRelationshipCode" style="width: 125px" tabindex="34"
                                            name="lstGrdRelationshipCode" runat="server">
                                        </select>&nbsp;<font color="red">*</font></td>
                                </tr>
                            </table>
                          
                        </td>
                    </tr>
                </table>
                <%--</td>--%>

    </tr>


    <%--Mayur D | 2nd Jan 2025 | 10 Nominee--%>
    <%-- Mayur D | 2nd Jan 2025 | 10 Nominee|end--%>
    <tr>
        <td>
            <table id="tblnominee2">
                <tr id="pnlNomineeDetails2" runat="server">
                    <td valign="top" colspan="4">
                        <table cellspacing="1" cellpadding="1" width="100%" border="0">
                            <tr>
                                <td width="20%" colspan="2"><strong>Nominee 2&nbsp;Details :</strong></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <input id="chkSecNGAddress" onclick="chkSecNomineeAddress_onclick()" tabindex="1" type="checkbox"
                                        name="chkSecNGAddress" runat="server">&nbsp;&nbsp;Same as address</td>
                            </tr>
                            <tr>
                                <td>Title &amp; First Name</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtSecNomineeTitle" style="width: 41px; height: 20px" tabindex="2"
                                        maxlength="10" size="1" name="txtSecNomineeTitle" runat="server">&nbsp;
                                    <input class="InputText" id="txtSecNomineeFirstName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="3" maxlength="100" size="38" name="txtSecNomineeFirstName" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Mid Name</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtSecNomineeMiddleName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                        tabindex="4" maxlength="20" size="38" name="txtSecNomineeMiddleName" runat="server"></td>
                            </tr>
                            <tr>
                                <td>Last Name &amp; Suffix
                                </td>
                                <td colspan="2">
                                    <input class="InputText" id="txtSecNomineeLastName" onblur="NameTxtOnChange(this);" style="width: 228px; height: 20px"
                                        tabindex="5" maxlength="20" size="32" name="txtSecNomineeLastName" runat="server">
                                    &nbsp;<input class="InputText" id="txtSecNomineeSuffix" style="width: 69px; height: 20px" tabindex="6"
                                        maxlength="10" size="6" name="txtSecNomineeSuffix" runat="server">
                                    &nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td class="auto-style3">Building</td>
                                <td colspan="2" class="auto-style3">
                                    <input class="InputText" id="txtSecNomineeAddress1" style="width: 262px; height: 20px"
                                        tabindex="7" maxlength="55" size="38" name="txtSecNomineeAddress1" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtSecNomineeAddress2" style="width: 262px; height: 20px"
                                        tabindex="8" maxlength="55" size="38" name="txtSecNomineeAddress2" runat="server">&nbsp;</td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtSecNomineeAddress3" style="width: 262px; height: 20px"
                                        tabindex="9" maxlength="55" size="38" name="txtSecNomineeAddress3" runat="server">&nbsp;</td>
                            </tr>
                            <tr>
                                <td width="20%">Country</td>
                                <td width="30%">
                                    <input class="InputText" id="txtSecNomineeCountry" style="width: 128px; height: 20px" tabindex="13"
                                        value="India" maxlength="25" size="16" name="txtSecNomineeCountry" runat="server">&nbsp;<font color="red">*</font>
                                    <input class="InputButton" id="btnCountrySecNomineelist" style="width: 20px; height: 20px"
                                        onclick="btnCountrySecNomineelist_onclick()" tabindex="13" type="button" value="..."
                                        name="btnCountrySecNomineelist" runat="server">
                                </td>
                                <td width="50%">PIN
                                    <input class="InputText" id="txtSecNomineePin" onblur="PIN_onBlur('SHN');" style="width: 94px; height: 20px"
                                        tabindex="11" maxlength="6" size="10" name="txtSecNomineePin" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td width="20%">State</td>
                                <td width="30%">
                                    <input class="InputText" id="txtSecNomineeState" style="width: 128px; height: 20px" tabindex="12"
                                        maxlength="25" size="16" name="txtSecNomineeState" runat="server">&nbsp;<font color="red">*</font></td>
                                <td width="50%">City
                                    <input class="InputText" id="txtSecNomineeCity" style="width: 128px; height: 20px" tabindex="10"
                                        maxlength="25" size="16" name="txtSecNomineeCity" runat="server">
                                    <input class="InputButton" id="btnSecNomineeCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtSecNomineePin,txtSecNomineeCity,hdnSecNomCitySeqNo,hdnSecNomStateIsoCode')"
                                        tabindex="5" type="button" value="..." name="btnSecNomineeCity" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Email</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtSecNomineeEmailId" style="width: 262px; height: 20px" tabindex="14"
                                        maxlength="50" size="37" name="txtSecNomineeEmailId" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>ISD Code</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtSecNomineeISDCode" style="width: 40px; height: 20px" tabindex="7"
                                        name="txtSecNomineeISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDSecNomineePhoneHlist" style="width: 20px; height: 20px"
                                            onclick="btnISDSecNomineePhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDSecNomineePhoneHlist" runat="server">
                                    Phone
										<%--<select id="ddlSecNomineePhoneIndicator" style="WIDTH: 97px" tabIndex="15" name="ddlSecNomineePhoneIndicator" runat="server"></select>--%>
                                    <input class="InputText" id="txtSecNomineePhone" style="width: 141px; height: 20px" tabindex="16"
                                        maxlength="17" size="18" name="txtSecNomineePhone" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Fax</td>
                                <td style="width: 154px">
                                    <input class="InputText" id="txtSecNomineeFax" style="width: 99px; height: 20px" tabindex="17"
                                        maxlength="17" size="11" name="txtSecNomineeFax" runat="server"></td>
                                <td class="auto-style2"></td>
                            </tr>
                            <tr>
                                <td>Pan</td>
                                <td style="width: 154px">
                                    <input class="InputText" id="txtSecNomineePan" style="width: 99px; height: 20px" tabindex="18"
                                        maxlength="25" size="11" name="txtSecNomineePan" runat="server"></td>
                            </tr>
                            <!-- Mayur D. | 23052025 | CDSL Nominee Circular  -->
                            <tr>
                                <td>Driving License Number</td>
                                <td>
                                    <asp:TextBox ID="txtSecondNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                        MaxLength="20" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>Passport Number</td>
                                <td>
                                    <asp:TextBox ID="txtSecondNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                        MaxLength="20" Height="20px"></asp:TextBox></td>
                            </tr>

                            <!-- Mayur D. | 23052025 | CDSL Nominee Circular end -->
                            <tr>
                                <td class="auto-style2">Aadhar Id</td>
                                <td>
                                    <input class="InputText" id="txtSecNomineeUid" style="width: 150px; height: 20px" tabindex="19"
                                        maxlength="12" size="12" name="txtSecNomineeUid" runat="server"></td>
                                <td>
                                    <input style="width: 80px; height: 20px" id="btnGetTokenSecondNominee" class="inputButton"
                                        runat="server" tabindex="12" value="Get Token" type="button" name="btnGetTokenSecondNominee">
                                </td>
                            </tr>
                            <tr>
                                <td id="tdSecNomVault" style="width: 100px">Aadhar Vault Ref. Number</td>
                                <td>
                                    <input class="InputText" id="txtSecNomineeAadharRefNo" style="width: 150px; height: 20px"
                                        tabindex="17" maxlength="75" size="12" name="txtSecNomineeAadharRefNo" runat="server"></td>
                                <td>
                                    <input style="width: 80px; height: 20px" id="btnGetAadharSecondNominee" class="inputButton"
                                        runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharSecondNominee"></td>
                            </tr>
                            <!-- Chandani Start -->
                            <tr>
                                <td style="width: 123px; height: 22px" width="123" align="left">
                                    <label id="lblSecNomineeOtherBankAcctNo">Bank Acct No</label></td>
                                <td style="height: 22px" align="left">
                                    <asp:TextBox ID="txtSecNomineeOtherBankAcctNo" TabIndex="20" runat="server" Width="106" CssClass="InputText"
                                        MaxLength="17" Height="20px"></asp:TextBox><span id="spnSecNomineeOtherBankAcctNo" style="display: none"><font color="red">
												* </font></span>
                                </td>
                            </tr>
                            <tr>
                                <td>Bank Name</td>
                                <td colspan="2">
                                    <input class="inputtext" id="txtSecNomineeOtherBankName" onblur="return validate_FinancialTab_BankDetails();"
                                        style="width: 262px; height: 20px" tabindex="21" readonly size="38" name="txtSecNomineeOtherBankName"
                                        runat="server">
                                    <input class="InputButton" id="cmdSecNomineeOtherBankSearch" style="width: 20px; height: 20px"
                                        onclick="CDSLBankSearchSecNominee()" tabindex="22" type="button" value="..." name="cmdSecNomineeOtherBankSearch"
                                        runat="server"></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="BankCode" id="lblSecNomineeOtherBankCode">Bank Code</label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSecNomineeOtherBankCode" TabIndex="23" runat="server" Width="125px" CssClass="InputText"
                                        onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
                            </tr>
                            <tr class="pmlaSupport">
                                <td style="width: 166px; height: 22px" width="166">
                                    <label id="lblSecNomineeBankAcctType">Account Type</label></td>
                                <td style="height: 22px">
                                    <select style="width: 121px" id="ddlSecNomineeOtherBankAcctType" tabindex="24" name="ddlSecNomineeOtherBankAcctType"
                                        runat="server">
                                    </select></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="ClientId" id="lblSecNomineeOtherClientId">Client Id</label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSecNomineeOtherClientId" TabIndex="25" runat="server" Width="125px" CssClass="InputText"
                                        MaxLength="16" Height="20px" Columns="35"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="NomineeSharePercentage" id="lblSecNomineeSharePercentage">
                                        Nominee 
											Share Percentage
                                    </label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtSecNomineeSharePercentage" TabIndex="26" runat="server" Width="72px" CssClass="InputText"
                                        MaxLength="5" Height="20px" Columns="35"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td width="50%" colspan="2" class="auto-style3">
                                    <input id="chkSecNomineeResidualSecuritiesFlag" tabindex="27" type="checkbox" name="chkSecNomineeResidualSecuritiesFlag"
                                        runat="server" onclick="return chkSecNomineeResidualSecuritiesFlag_onClick();">Residual 
										Securities Flag</td>
                            </tr>
                            <!-- Chandani End -->
                            <!--Mayur D. 10June 2025  -->

                            <tr>
                                <asp:Panel ID="lblnmsecDemiseDate" runat="server" Visible="false">

                                    <td colspan="1" class="auto-style8">Demise Date</td>
                                    <td class="auto-style8">
                                        <input language="javascript" class="InputText" id="txtSecondNomineeDemiseDate"
                                            style="width: 85px; height: 20px;" tabindex="12" maxlength="10" size="8" value="dd/mm/yyyy"
                                            name="txtSecondNomineeDemiseDate" runat="server">
                                    </td>
                                </asp:Panel>
                            </tr>

                            <!--Mayur D. 10June 2025  End -->
                        </table>
                    </td>
                    <td valign="top" colspan="3" rowspan="12">
                        <table id="Table2" cellspacing="1" cellpadding="1" width="360" border="0" runat="server">
                            <tr>
                                <td>Relationship with Account Holder
                                </td>
                                <td>
                                    <select language="javascript" id="lstSecNomineeRelationshipCode" style="width: 125px" tabindex="28"
                                        name="lstSecNomineeRelationshipCode" runat="server">
                                    </select>&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Is Nominee 2 Minor</td>
                                <td>
                                    <input id="chkSecNomineeIsMinor" onclick="chkSecMinor_onclick(this.checked)" tabindex="29"
                                        type="checkbox" name="chkSecNomineeIsMinor" runat="server">&nbsp;&nbsp; 
										DOB&nbsp;
                                    <input class="InputText" id="txtSecNomineeDob" style="width: 85px; height: 20px" tabindex="30"
                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtSecNomineeDob" runat="server"></td>
                            </tr>
                            <tr id="pnlMinorNomineeGuardianDetails2" style="display: none">
                                <td valign="top" align="left" colspan="2">
                                    <table width="360">
                                        <tr>
                                            <td align="left" colspan="2"><strong>Minor Nominee's Guardian Details</strong></td>
                                        </tr>
                                        <tr>
                                            <td align="left" height="20">Address Same as
                                            </td>
                                            <td>
                                                <select language="javascript" id="cmbAddressesSameAs2" style="width: 224px" tabindex="31"
                                                    onchange="return cmbAddressesSameAs2_onchange()" name="cmbAddressesSameAs2" runat="server">
                                                    <option value="0" selected>Select Address</option>
                                                    <option value="1">Same As Permanent Address</option>
                                                    <option value="2">Same As Correspondance Address</option>
                                                    <option value="3">Same As Nominee1 Address</option>
                                                </select>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="height: 20px" align="left">Title &amp; First&nbsp;Name</td>
                                            <td style="height: 20px" align="left">
                                                <input class="InputText" id="txtSecNomineeGuardianTitle" style="width: 41px; height: 20px"
                                                    tabindex="32" maxlength="10" size="1" name="txtSecNomineeGuardianTitle" runat="server">&nbsp;
													<asp:TextBox ID="txtSecNomineeGuardianFirstName" TabIndex="33" runat="server" Width="250px" Height="20px"
                                                        MaxLength="100" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox><font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 20px" align="left">Mid Name</td>
                                            <td style="height: 20px" align="left">
                                                <asp:TextBox ID="txtSecNomineeGuardianMiddleName" TabIndex="34" runat="server" Width="250px"
                                                    Height="20px" MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 20px" align="left">Last Name &amp; Suffix
                                            </td>
                                            <td style="height: 20px" align="left">
                                                <asp:TextBox ID="txtSecNomineeGuardianLastName" TabIndex="35" runat="server" Width="216px" Height="20px"
                                                    MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox>
                                                &nbsp;<input class="InputText" id="txtSecNomineeGuardianSuffix" style="width: 68px; height: 20px"
                                                    tabindex="36" maxlength="10" size="5" name="txtSecNomineeGuardianSuffix" runat="server">
                                                <font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 18px" align="left">Address/Building</td>
                                            <td style="height: 18px" align="left">
                                                <asp:TextBox ID="txtSecNomineeGuardianAddress1" TabIndex="37" runat="server" Width="250px" Height="20px"
                                                    MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 16px" align="left">Street/Area</td>
                                            <td style="height: 16px" align="left">
                                                <asp:TextBox ID="txtSecNomineeGuardianAddress2" TabIndex="38" runat="server" Width="250px" Height="20px"
                                                    MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 23px" align="left">Locality</td>
                                            <td style="height: 23px" align="left">
                                                <asp:TextBox ID="txtSecNomineeGuardianAddress3" TabIndex="39" runat="server" Width="250px" Height="20px"
                                                    MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
                                        </tr>
                                        <tr>
                                            <td align="left">Country</td>
                                            <td align="left">
                                                <input class="InputText" id="txtSecNomineeGuardianCountry" style="width: 100px; height: 20px"
                                                    tabindex="43" maxlength="25" size="16" name="txtSecNomineeGuardianCountry" value="India"
                                                    runat="server"><font color="red">*</font>
                                                <input class="InputButton" id="btnCountrySecNomineeGuarlist" style="width: 20px; height: 20px"
                                                    onclick="btnCountrySecNomineeGuarlist_onclick()" tabindex="13" type="button" value="..." name="btnCountrySecNomineeGuarlist" runat="server">
                                                &nbsp;PIN &nbsp;<asp:TextBox ID="txtSecNomineeGuardianPin" onblur="PIN_onBlur('SHNG');" TabIndex="41" runat="server"
                                                    Width="72px" Height="20px" MaxLength="6" CssClass="InputText" Columns="6"></asp:TextBox><font color="#ff0000">*</font></td>
                                        </tr>
                                        <tr>
                                            <td align="left">State</td>
                                            <td align="left"><font color="red">
                                                <input class="InputText" id="txtSecNomineeGuardianState" style="width: 128px; height: 20px"
                                                    tabindex="42" maxlength="25" size="16" name="txtSecNomineeGuardianState" runat="server"><font color="red">*</font></font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 14px" align="left">City</td>
                                            <td style="height: 14px" align="left">
                                                <asp:TextBox ID="txtSecNomineeGuardianCity" TabIndex="40" runat="server" Width="128px" Height="20px"
                                                    MaxLength="25" CssClass="inputText" Columns="35"></asp:TextBox>
                                                &nbsp;<input class="InputButton" id="btnSecNomineeGuardianCity" style="width: 20px; height: 20px"
                                                    onclick="btnCityHlist_onclick1('txtSecNomineeGuardianPin,txtSecNomineeGuardianCity,hdnSecNomGuarCitySeqNo,hdnSecNomGuarStateIsoCode')"
                                                    tabindex="5" type="button" value="..." name="btnSecNomineeGuardianCity" runat="server"><font color="#ff0000">*
                                                    </font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>ISD Code</td>
                                            <td colspan="3">
                                                <input class="InputText" id="txtSecNomineeGuarISDCode" style="width: 40px; height: 20px"
                                                    tabindex="7" name="txtSecNomineeGuarISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDSecNomineeGuarPhoneHlist" style="width: 20px; height: 20px"
                                                        onclick="btnISDSecNomineeGuarPhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDSecNomineeGuarPhoneHlist" runat="server">
                                                Phone
                                                <input class="InputText" id="txtSecNomineeGuarPhone" style="width: 141px; height: 20px"
                                                    tabindex="16" maxlength="17" size="18" name="txtSecNomineeGuarPhone" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Relationship with Nominee
                                            </td>
                                            <td>
                                                <select language="javascript" id="ddlSecNomineeGuardianRelationship" style="width: 125px"
                                                    tabindex="44" name="ddlSecNomineeGuardianRelationship" runat="server">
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
        </td>
    </tr>
    <tr>
        <td>
            <table id="tblnominee3">
                <tr id="pnlNomineeDetails3" runat="server">
                    <td valign="top" colspan="4">
                        <table cellspacing="1" cellpadding="1" width="100%" border="0">
                            <tr>
                                <td width="20%" colspan="2"><strong>Nominee 3&nbsp;Details :</strong></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <input id="chkThrdNGAddress" onclick="chkThirdNomineeAddress_onclick()" tabindex="1" type="checkbox"
                                        name="chkThrdNGAddress" runat="server">&nbsp;&nbsp;Same as address</td>
                            </tr>
                            <tr>
                                <td>Title &amp; First Name</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeTitle" style="width: 41px; height: 20px" tabindex="2"
                                        maxlength="10" size="1" name="txtThirdNomineeTitle" runat="server">&nbsp;
                                    <input class="InputText" id="txtThirdNomineeFirstName" onblur="NameTxtOnChange(this);"
                                        style="width: 262px; height: 20px" tabindex="3" maxlength="100" size="38" name="txtThirdNomineeFirstName" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Mid Name</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeMiddleName" onblur="NameTxtOnChange(this);"
                                        style="width: 262px; height: 20px" tabindex="4" maxlength="20" size="38" name="txtThirdNomineeMiddleName"
                                        runat="server"></td>
                            </tr>
                            <tr>
                                <td>Last Name &amp; Suffix
                                </td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeLastName" onblur="NameTxtOnChange(this);" style="width: 228px; height: 20px"
                                        tabindex="5" maxlength="20" size="32" name="txtThirdNomineeLastName" runat="server">
                                    &nbsp;<input class="InputText" id="txtThirdNomineeSuffix" style="width: 69px; height: 20px" tabindex="6"
                                        maxlength="10" size="6" name="txtThirdNomineeSuffix" runat="server">
                                    &nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Building</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeAddress1" style="width: 262px; height: 20px"
                                        tabindex="7" maxlength="55" size="38" name="txtThirdNomineeAddress1" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Street</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeAddress2" style="width: 262px; height: 20px"
                                        tabindex="8" maxlength="55" size="38" name="txtThirdNomineeAddress2" runat="server">&nbsp;</td>
                            </tr>
                            <tr>
                                <td>Area/Locality</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeAddress3" style="width: 262px; height: 20px"
                                        tabindex="9" maxlength="55" size="38" name="txtThirdNomineeAddress3" runat="server">&nbsp;</td>
                            </tr>
                            <tr>
                                <td width="20%">Country</td>
                                <td width="30%">
                                    <input class="InputText" id="txtThirdNomineeCountry" style="width: 128px; height: 20px"
                                        tabindex="13" maxlength="25" size="16" name="txtThirdNomineeCountry" value="India"
                                        runat="server">&nbsp;<font color="red">*</font>
                                    <input class="InputButton" id="btnCountryThirdNomineelist" style="width: 20px; height: 20px"
                                        onclick="btnCountryThirdNomineelist_onclick()" tabindex="13" type="button" value="..." name="btnCountryThirdNomineelist" runat="server">
                                </td>
                                <td width="50%">PIN
                                    <input class="InputText" id="txtThirdNomineePin" onblur="PIN_onBlur('THN');" style="width: 94px; height: 20px"
                                        tabindex="11" maxlength="6" size="10" name="txtThirdNomineePin" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td width="20%">State</td>
                                <td width="30%">
                                    <input class="InputText" id="txtThirdNomineeState" style="width: 128px; height: 20px" tabindex="12"
                                        maxlength="25" size="16" name="txtThirdNomineeState" runat="server">&nbsp;<font color="red">*</font></td>
                                <td width="50%">City
                                    <input class="InputText" id="txtThirdNomineeCity" style="width: 128px; height: 20px" tabindex="10"
                                        maxlength="25" size="16" name="txtThirdNomineeCity" runat="server">
                                    <input class="InputButton" id="btnThirdNomineeCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtThirdNomineePin,txtThirdNomineeCity,hdnThrdNomCitySeqNo,hdnThrdNomStateIsoCode')"
                                        tabindex="5" type="button" value="..." name="btnThirdNomineeCity" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Email</td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeEmailId" style="width: 262px; height: 20px"
                                        tabindex="14" maxlength="50" size="37" name="txtThirdNomineeEmailId" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>ISD Code
                                </td>
                                <td colspan="2">
                                    <input class="InputText" id="txtThirdNomineeISDCode" style="width: 40px; height: 20px"
                                        tabindex="7" name="txtThirdNomineeISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDThirdNomineePhoneHlist" style="width: 20px; height: 20px"
                                            onclick="btnISDThirdNomineePhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDThirdNomineePhoneHlist" runat="server">
                                    Phone
										<%--<select id="ddlThirdNomineePhoneIndicator" style="WIDTH: 97px" tabIndex="15" name="ddlThirdNomineePhoneIndicator" runat="server"></select>--%>
                                    <input class="InputText" id="txtThirdNomineePhone" style="width: 141px; height: 20px" tabindex="16"
                                        maxlength="17" size="18" name="txtThirdNomineePhone" runat="server">&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Fax</td>
                                <td style="width: 154px">
                                    <input class="InputText" id="txtThirdNomineeFax" style="width: 99px; height: 20px" tabindex="17"
                                        maxlength="17" size="11" name="txtThirdNomineeFax" runat="server"></td>
                                <td class="auto-style1"></td>
                            </tr>
                            <tr>
                                <td>Pan</td>
                                <td style="width: 154px">
                                    <input class="InputText" id="txtThirdNomineePan" style="width: 99px; height: 20px" tabindex="18"
                                        maxlength="25" size="11" name="txtThirdNomineePan" runat="server"></td>
                            </tr>
                            <!-- Mayur D. | 23052025 | CDSL Nominee Circular  -->
                            <tr>
                                <td>Driving License Number</td>
                                <td>
                                    <asp:TextBox ID="txtThirdNomineeDrivingLicense" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                        MaxLength="20" Height="20px"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>Passport Number</td>
                                <td>
                                    <asp:TextBox ID="txtThirdNomineePassport" TabIndex="1" runat="server" Width="100px" CssClass="inputText"
                                        MaxLength="20" Height="20px"></asp:TextBox></td>
                            </tr>

                            <!-- Mayur D. | 23052025 | CDSL Nominee Circular end  -->
                            <tr>
                                <td class="auto-style1">AadharId</td>
                                <td>
                                    <input class="InputText" id="txtThirdNomineeUid" style="width: 150px; height: 20px" tabindex="19"
                                        maxlength="12" size="12" name="txtThirdNomineeUid" runat="server">
                                </td>
                                <td>
                                    <input style="width: 80px; height: 20px" id="btnGetTokenThirdNominee" class="inputButton"
                                        runat="server" tabindex="34" value="Get Token" type="button" name="btnGetTokenThirdNominee">
                                </td>
                            </tr>
                            <tr>
                                <td id="tdThirdNomVault" style="width: 100px">Aadhar Vault Ref. Number</td>
                                <td>
                                    <input class="InputText" id="txtThirdNomineeAadharRefNo" style="width: 150px; height: 20px"
                                        tabindex="17" maxlength="75" size="12" name="txtThirdNomineeAadharRefNo" runat="server"></td>
                                <td>
                                    <input style="width: 80px; height: 20px" id="btnGetAadharThirdNominee" class="inputButton"
                                        runat="server" tabindex="13" value="Get Aadhar" type="button" name="btnGetAadharThirdNominee"></td>
                            </tr>
                            <!-- Chandani Start -->
                            <tr>
                                <td style="width: 123px; height: 22px" width="123" align="left">
                                    <label id="lblThrdNomineeOtherBankAcctNo">Bank Acct No</label></td>
                                <td style="height: 22px" align="left">
                                    <asp:TextBox ID="txtThirdNomineeOtherBankAcctNo" TabIndex="20" runat="server" Width="106" CssClass="InputText"
                                        MaxLength="17" Height="20px"></asp:TextBox><span id="spnThirdNomineeOtherBankAcctNo" style="display: none"><font color="red">
												* </font></span>
                                </td>
                            </tr>
                            <tr>
                                <td>Bank Name</td>
                                <td colspan="2">
                                    <input class="inputtext" id="txtThirdNomineeOtherBankName" onblur="return validate_FinancialTab_BankDetails();"
                                        style="width: 262px; height: 20px" tabindex="21" readonly size="38" name="txtThirdNomineeOtherBankName"
                                        runat="server">
                                    <input class="InputButton" id="cmdThirdNomineeOtherBankSearch" style="width: 20px; height: 20px"
                                        onclick="CDSLBankSearchThirdNominee()" tabindex="22" type="button" value="..." name="cmdThirdNomineeOtherBankSearch"
                                        runat="server"></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="BankCode" id="lblThrdNomineeOtherBankCode">Bank Code</label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtThirdNomineeOtherBankCode" TabIndex="23" runat="server" Width="125px" CssClass="InputText"
                                        onChange="return RequireBankAccNo();" MaxLength="12" Height="20px" Columns="35"></asp:TextBox></td>
                            </tr>
                            <tr class="pmlaSupport">
                                <td style="width: 166px; height: 22px" width="166">
                                    <label id="lblThrdNomineeBankAcctType">Account Type</label></td>
                                <td style="height: 22px">
                                    <select style="width: 121px" id="ddlThirdNomineeOtherBankAcctType" tabindex="24" name="ddlThirdNomineeOtherBankAcctType"
                                        runat="server">
                                    </select></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="ClientId" id="lblThrdNomineeOtherClientId">Client Id</label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtThirdNomineeOtherClientId" TabIndex="25" runat="server" Width="125px" CssClass="InputText"
                                        MaxLength="16" Height="20px" Columns="35"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td>
                                    <label class="NomineeSharePercentage" id="lblThrdNomineeSharePercentage">
                                        Nominee 
											Share Percentage
                                    </label>
                                </td>
                                <td>
                                    <asp:TextBox ID="txtThirdNomineeSharePercentage" TabIndex="26" runat="server" Width="72px" CssClass="InputText"
                                        MaxLength="5" Height="20px" Columns="35"></asp:TextBox></td>
                            </tr>
                            <tr>
                                <td width="50%" colspan="2" class="auto-style15">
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
                                            style="width: 85px; height: 20px;" tabindex="12" maxlength="10" size="8" value="dd/mm/yyyy"
                                            name="txtThirdNomineeDemiseDate" runat="server">
                                    </td>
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
                                    <select language="javascript" id="ddlThirdNomineeRelationshipCode" style="width: 125px"
                                        tabindex="28" name="ddlThirdNomineeRelationshipCode" runat="server">
                                    </select>&nbsp;<font color="red">*</font></td>
                            </tr>
                            <tr>
                                <td>Is Nominee 3 Minor</td>
                                <td>
                                    <input id="chkThirdNomineeIsMinor" onclick="chkThirdMinor_onclick(this.checked)" tabindex="29"
                                        type="checkbox" name="chkThirdNomineeIsMinor" runat="server">&nbsp;&nbsp; 
										DOB&nbsp;
                                    <input class="InputText" id="txtThirdNomineeDob" style="width: 85px; height: 20px" tabindex="30"
                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtThirdNomineeDob" runat="server"></td>
                            </tr>
                            <tr id="pnlMinorNomineeGuardianDetails3" style="display: none">
                                <td valign="top" align="left" colspan="2">
                                    <table width="360">
                                        <tr>
                                            <td align="left" colspan="2"><strong>Minor Nominee's Guardian Details</strong></td>
                                        </tr>
                                        <tr>
                                            <td align="left" height="20">Address Same as
                                            </td>
                                            <td>
                                                <select language="javascript" id="cmbAddressesSameAs3" style="width: 224px" tabindex="31"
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
                                            <td style="height: 20px" align="left">Title &amp; First&nbsp;Name</td>
                                            <td style="height: 20px" align="left">
                                                <input class="InputText" id="txtThrdNomineeGuardianTitle" style="width: 41px; height: 20px"
                                                    tabindex="32" maxlength="10" size="1" name="txtThrdNomineeGuardianTitle" runat="server">&nbsp;
													<asp:TextBox ID="txtThrdNomineeGuardianFirstName" TabIndex="33" runat="server" Width="250px"
                                                        Height="20px" MaxLength="100" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox><font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 20px" align="left">Mid Name</td>
                                            <td style="height: 20px" align="left">
                                                <asp:TextBox ID="txtThrdNomineeGuardianMiddleName" TabIndex="34" runat="server" Width="250px"
                                                    Height="20px" MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 20px" align="left">Last Name &amp; Suffix
                                            </td>
                                            <td style="height: 20px" align="left">
                                                <asp:TextBox ID="txtThrdNomineeGuardianLastName" TabIndex="35" runat="server" Width="216px" Height="20px"
                                                    MaxLength="20" CssClass="InputText" Columns="45" onblur="NameTxtOnChange(this);"></asp:TextBox>
                                                &nbsp;<input class="InputText" id="txtThrdNomineeGuardianSuffix" style="width: 68px; height: 20px"
                                                    tabindex="36" maxlength="10" size="5" name="txtThrdNomineeGuardianSuffix" runat="server">
                                                <font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 18px" align="left">Address/Building</td>
                                            <td style="height: 18px" align="left">
                                                <asp:TextBox ID="txtThrdNomineeGuardianAddress1" TabIndex="37" runat="server" Width="250px" Height="20px"
                                                    MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox><font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 16px" align="left">Street/Area</td>
                                            <td style="height: 16px" align="left">
                                                <asp:TextBox ID="txtThrdNomineeGuardianAddress2" TabIndex="38" runat="server" Width="250px" Height="20px"
                                                    MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 23px" align="left">Locality</td>
                                            <td style="height: 23px" align="left">
                                                <asp:TextBox ID="txtThrdNomineeGuardianAddress3" TabIndex="39" runat="server" Width="250px" Height="20px"
                                                    MaxLength="55" CssClass="InputText" Columns="35"></asp:TextBox></td>
                                        </tr>
                                        <tr>
                                            <td align="left">Country</td>
                                            <td align="left">
                                                <input class="InputText" id="txtThrdNomineeGuardianCountry" style="width: 100px; height: 20px"
                                                    value="India" tabindex="43" maxlength="25" size="16" name="txtThrdNomineeGuardianCountry"
                                                    runat="server"><font color="red">*</font>
                                                <input class="InputButton" id="btnCountryThrdNomineeGuarlist" style="width: 20px; height: 20px"
                                                    onclick="btnCountryThrdNomineeGuarlist_onclick()" tabindex="13" type="button" value="..." name="btnCountryThrdNomineeGuarlist" runat="server">
                                                PIN&nbsp;
													<asp:TextBox ID="txtThrdNomineeGuardianPin" onblur="PIN_onBlur('THNG');" TabIndex="41" runat="server"
                                                        Width="72px" Height="20px" MaxLength="6" CssClass="InputText" Columns="6"></asp:TextBox><font color="#ff0000">*</font></td>
                                        </tr>
                                        <tr>
                                            <td align="left">State</td>
                                            <td align="left"><font color="red">
                                                <input class="InputText" id="txtThrdNomineeGuardianState" style="width: 128px; height: 20px"
                                                    tabindex="42" maxlength="25" size="16" name="txtThrdNomineeGuardianState" runat="server"><font color="red">*</font></font></td>
                                        </tr>
                                        <tr>
                                            <td style="height: 14px" align="left">City</td>
                                            <td style="height: 14px" align="left">
                                                <asp:TextBox ID="txtThrdNomineeGuardianCity" TabIndex="40" runat="server" Width="128px" Height="20px"
                                                    MaxLength="25" CssClass="inputText" Columns="35"></asp:TextBox>
                                                &nbsp;<input class="InputButton" id="btnThrdNomineeGuardianCity" style="width: 20px; height: 20px"
                                                    onclick="btnCityHlist_onclick1('txtThrdNomineeGuardianPin,txtThrdNomineeGuardianCity,hdnThrdNomGuarCitySeqNo,hdnThrdNomGuarStateIsoCode')"
                                                    tabindex="5" type="button" value="..." name="btnThrdNomineeGuardianCity" runat="server"><font color="#ff0000">*</font></td>
                                        </tr>
                                        <tr>
                                            <td>ISD Code
                                            </td>
                                            <td colspan="3">
                                                <input class="InputText" id="txtThirdNomineeGuarISDCode" style="width: 40px; height: 20px"
                                                    tabindex="7" name="txtThirdNomineeGuarISDCode" value="91" runat="server">&nbsp;<input class="InputButton" id="btnISDThirdNomineeGuarPhoneHlist" style="width: 20px; height: 20px"
                                                        onclick="btnISDThirdNomineeGuarPhoneHlist_onclick()" tabindex="13" type="button" value="..." name="btnISDThirdNomineeGuarPhoneHlist" runat="server">
                                                Phone
                                                <input class="InputText" id="txtThirdNomineeGuarPhone" style="width: 141px; height: 20px"
                                                    tabindex="16" maxlength="17" size="18" name="txtThirdNomineeGuarPhone" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Relationship with Nominee
                                            </td>
                                            <td>
                                                <select language="javascript" id="ddlThirdNomineeGuardianRelationship" style="width: 125px"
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
        </td>
                <tr>
                    <td colspan="2">
                        <table id="tabAddnNominee" style="display: none; border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                            cellspacing="0" cellpadding="0" width="95%" border="0" runat="server">
                            <tr>
                                <td>
                                    <iframe id="frmAddnNomineeDetls" width="100%" height="1300px"></iframe>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
    </tr>
    </table>
    <!-- Addresses -->
    <%--   Mayur D | 5th Jan 2025 | 10 Nominee  --%>

    <%--   Mayur D | 5th Jan 2025 | 10 Nominee  --%>


    <table id="tabContent" style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
        cellspacing="0" cellpadding="0" width="95%" border="0" runat="server">
        <tr>
            <td class="clsTab" id="LocalAddress" style="cursor: hand" onclick="Tab_onclick(true,false,false);this.blur();setFocusOnControl(txtNRILAddress1)"
                align="center" width="15%" colspan="2">Permanent&nbsp;Address<strong> </strong>
            </td>
            <td class="clsTab" id="CorrespondanceAddress" style="display: none; cursor: hand" onclick="Tab_onclick(false,true,false);this.blur();chkCorrAddress_focus();"
                align="center" width="15%" colspan="2">Correspondance Address
            </td>
            <td class="clsTab" id="ForeignAddress" style="cursor: hand" onclick="Tab_onclick(false,false,true);this.blur();setFocusOnControl(txtNRIFAddress1)"
                align="center" width="20%" colspan="2">&nbsp;Foreign Address</td>
        </tr>
        <tr>
            <td align="center" width="15%" colspan="6"></td>
        </tr>
        <tr>
            <td align="center" width="15%" colspan="6">
                <table id="pnlNRILocalAddess" cellspacing="1" cellpadding="1" width="100%" border="0" runat="server">
                    <tr>
                        <td></td>
                        <td style="width: 285px"><strong>Permanent Address&nbsp;<input id="chkPermanentAddr" onclick="chkPermanentAddr_onclick();" tabindex="1" type="checkbox"
                            name="chkPermanentAddr" runat="server">&nbsp;</strong>Same as Address</td>
                        <td>&nbsp;</td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>Building</td>
                        <td style="width: 285px">
                            <input class="InputText" id="txtNRILAddress1" style="width: 262px; height: 20px" tabindex="1"
                                maxlength="55" size="38" name="Text60" runat="server"><font color="red">* </font>
                        </td>
                        <td style="display: none">Pri Phone
                        </td>
                        <td style="display: none">
                            <select id="lstNRILPhnInd" style="width: 91px" tabindex="2" name="lstNRILPhnInd" runat="server">
                            </select>
                            <input class="InputText" id="txtNRILPhone" style="width: 121px; height: 20px" tabindex="2"
                                maxlength="17" size="14" name="Text51" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Street</td>
                        <td style="width: 285px">
                            <input class="InputText" id="txtNRILAddress2" style="width: 262px; height: 20px" tabindex="1"
                                maxlength="55" size="38" name="Text61" runat="server"></td>
                        <td style="display: none">Alt Phone</td>
                        <td style="display: none">
                            <select id="lstNRILAltPhnInd" style="width: 91px" tabindex="2" name="lstNRILAltPhnInd" runat="server">
                            </select>
                            <input class="InputText" id="txtNRILAltPhone" style="width: 120px; height: 20px" tabindex="2"
                                maxlength="17" size="14" name="Text52" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Area/Locality</td>
                        <td style="width: 285px">
                            <input class="InputText" id="txtNRILAddress3" style="width: 262px; height: 20px" tabindex="1"
                                maxlength="55" size="38" name="Text62" runat="server"></td>
                        <td>Fax</td>
                        <td>
                            <input class="InputText" id="txtNRILFax" style="width: 99px; height: 20px" tabindex="2"
                                maxlength="17" size="11" name="Text63" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Country</td>
                        <td style="width: 285px">
                            <input class="InputText" id="txtNRILCountry" style="width: 99px; height: 20px" tabindex="1"
                                value="India" maxlength="25" size="11" name="Text72" runat="server"><font color="red">*</font>
                            <input class="InputButton" id="btnNRILCountryHlist" style="width: 20px; height: 20px" onclick="btnNRILCountryHlist_onclick()"
                                tabindex="13" type="button" value="..." name="btnNRILCountryHlist" runat="server">&nbsp;PIN&nbsp;
								<input class="InputText" id="txtNRILPin" onblur="PIN_onBlur('FHLADD');" style="width: 99px; height: 20px"
                                    tabindex="1" maxlength="6" size="11" name="Text71" runat="server"><font color="red">*</font></td>
                        <td>User Txt 1</td>
                        <td>
                            <input class="InputText" id="txtNRILUsrTxt1" style="width: 198px; height: 20px" tabindex="2"
                                maxlength="50" size="27" name="Text67" runat="server"></td>
                    </tr>
                    <tr>
                        <td>State</td>
                        <td style="width: 285px">
                            <div id="divddlNRILState" style="display: none">
                                <asp:DropDownList ID="ddlNRILState" runat="server"></asp:DropDownList>
                            </div>
                            <input class="InputText" id="txtNRILState" style="width: 180px; display: none; height: 20px"
                                tabindex="2" maxlength="50" size="27" name="txtNRILState" runat="server"><font color="red">*</font></td>
                        <td>User Txt 2</td>
                        <td>
                            <input class="InputText" id="txtNRILUsrTxt2" style="width: 198px; height: 20px" tabindex="2"
                                maxlength="50" size="27" name="Text73" runat="server"></td>
                    </tr>
                    <tr>
                        <td>City</td>
                        <td style="width: 285px">
                            <input class="InputText" id="txtNRILCity" style="width: 131px; height: 20px" tabindex="1"
                                maxlength="25" size="16" name="Text69" runat="server">
                            <input class="InputButton" id="btnNRILCity" style="width: 20px; height: 20px" onclick="btnCityHlist_onclick1('txtNRILPin,txtNRILCity,hdnNRILCitySeqNo,hdnNRILStateIsoCode')"
                                tabindex="5" type="button" value="..." name="btnNRILCity" runat="server"><font color="red">*</font>
                        </td>
                        <td>User Txt 3</td>
                        <td>
                            <input class="InputText" id="txtNRILUsrTxt3" style="width: 198px; height: 20px" tabindex="2"
                                maxlength="4" size="27" name="Text73" runat="server"></td>
                    </tr>
                    <%--<tr>
							<td>Email
							</td>
							<td>
								<input class="InputText" id="txtNRILEmail" style="WIDTH: 198px; HEIGHT: 20px" tabindex="2"
									maxlength="50" size="38" name="text74" runat="server">
							</td>
						</tr>--%>
                </table>
            </td>
        </tr>
        <tr>
            <td align="center" width="15%" colspan="6">
                <table id="pnlNRIFrgnAddress" cellspacing="1" cellpadding="1" width="100%" border="0" runat="server">
                    <tr>
                        <td></td>
                        <td><strong>Foreign Address </strong>
                        </td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>Building&nbsp;</td>
                        <td>
                            <input class="InputText" id="txtNRIFAddress1" style="width: 262px; height: 20px" tabindex="3"
                                maxlength="55" size="38" name="Text60" runat="server"><font color="red">*</font></td>
                        <td style="display: none">Pri Phone
                        </td>
                        <td style="display: none">
                            <select id="lstNRIFPhoneInd" style="width: 88px" tabindex="4" name="lstNRIFPhoneInd" runat="server">
                            </select>
                            <input class="InputText" id="txtNRIFPhone" style="width: 123px; height: 20px" tabindex="4"
                                maxlength="17" size="15" name="Text51" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Street</td>
                        <td>
                            <input class="InputText" id="txtNRIFAddress2" style="width: 262px; height: 20px" tabindex="3"
                                maxlength="55" size="38" name="Text61" runat="server"></td>
                        <td style="display: none">Alt Phone</td>
                        <td style="display: none">
                            <select id="lstNRIFAltPhoneInd" style="width: 88px" tabindex="4" name="lstNRIFAltPhoneInd"
                                runat="server">
                            </select>
                            <input class="InputText" id="txtNRIFAltPhone" style="width: 125px; height: 20px" tabindex="4"
                                maxlength="17" size="15" name="Text52" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Area/Locality</td>
                        <td>
                            <input class="InputText" id="txtNRIFAddress3" style="width: 262px; height: 20px" tabindex="3"
                                maxlength="55" size="38" name="Text62" runat="server"></td>
                        <td>Fax</td>
                        <td>
                            <input class="InputText" id="txtNRIFFax" style="width: 99px; height: 20px" tabindex="4"
                                maxlength="17" size="11" name="Text63" runat="server"></td>
                    </tr>
                    <tr>
                        <td>City</td>
                        <td>
                            <input class="InputText" id="txtNRIFCity" style="width: 133px; height: 20px" tabindex="3"
                                maxlength="25" size="16" name="Text69" runat="server"><font color="red">*</font>PIN
								<input class="InputText" id="txtNRIFPIN" style="width: 99px; height: 20px" tabindex="3"
                                    maxlength="10" size="11" name="Text71" runat="server"><font color="red">*</font></td>
                        <td>User Txt 1</td>
                        <td>
                            <input class="InputText" id="txtNRIFUserTxt1" style="width: 198px; height: 20px" tabindex="4"
                                maxlength="50" size="27" name="Text67" runat="server"></td>
                    </tr>
                    <tr>
                        <td>State</td>
                        <td>
                            <input class="InputText" id="txtNRIFState" style="width: 132px; height: 20px" tabindex="3"
                                maxlength="25" size="16" name="Text70" runat="server"></td>
                        <td>User Txt 2</td>
                        <td>
                            <input class="InputText" id="txtNRIFUserTxt2" style="width: 198px; height: 20px" tabindex="4"
                                maxlength="50" size="27" name="Text73" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Country</td>
                        <td>
                            <input class="InputText" id="txtNRIFCountry" style="width: 132px; height: 20px" tabindex="3"
                                maxlength="25" size="16" name="Text72" runat="server"><font color="red">*</font>
                            <input class="InputButton" id="btnNRIFCountryHlist" style="width: 20px; height: 20px" onclick="btnNRIFCountryHlist_onclick()"
                                tabindex="13" type="button" value="..." name="btnNRIFCountryHlist" runat="server">
                        </td>
                        <td>User Txt 3</td>
                        <td>
                            <input class="InputText" id="txtNRIFUserTxt3" style="width: 198px; height: 20px" tabindex="1"
                                maxlength="4" size="27" name="Text67" runat="server"></td>
                    </tr>
                </table>
                <table id="pnlCrrAddress" style="display: none" cellspacing="1" cellpadding="1" width="100%"
                    border="0">
                    <tr>
                        <td></td>
                        <td><strong>Correspondance Address</strong></td>
                        <td>
                            <input id="chkCorrAddress" onclick="chkCorrAddress_onclick()" tabindex="5" type="checkbox"
                                name="chkCorrAddress" runat="server"></td>
                        <td>Same as Address</td>
                    </tr>
                    <tr>
                        <td>Contact Person</td>
                        <td>
                            <input class="InputText" id="txtCCntPerson" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="5" maxlength="135" size="38" name="txtCCntPerson" runat="server"></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>Building</td>
                        <td>
                            <input class="InputText" id="txtCAddress1" style="width: 262px; height: 20px" tabindex="5"
                                maxlength="30" size="38" name="Text60" runat="server"></td>
                        <td>Phone&nbsp;
                        </td>
                        <td>
                            <input class="InputText" id="txtCPhone" style="width: 142px; height: 20px" tabindex="6"
                                maxlength="17" size="18" name="Text51" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Street</td>
                        <td>
                            <input class="InputText" id="txtCAddress2" style="width: 262px; height: 20px" tabindex="5"
                                maxlength="35" size="38" name="Text61" runat="server"></td>
                        <td>FAX</td>
                        <td>
                            <input class="InputText" id="txtCFAX" style="width: 143px; height: 20px" tabindex="6" maxlength="17"
                                size="18" name="Text63" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Area/Locality</td>
                        <td>
                            <input class="InputText" id="txtCAddress3" style="width: 262px; height: 20px" tabindex="5"
                                maxlength="30" size="38" name="Text62" runat="server"></td>
                        <td>E mail</td>
                        <td>
                            <input class="InputText" id="txtCeMail" style="width: 192px; height: 20px" tabindex="6"
                                maxlength="24" size="26" name="Text74" runat="server"></td>
                    </tr>
                    <tr>
                        <td>City</td>
                        <td>
                            <input class="InputText" id="txtCAddress4" style="width: 262px; height: 20px" tabindex="5"
                                maxlength="35" size="38" name="Text62" runat="server"></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>Pin</td>
                        <td>
                            <input class="InputText" id="txtCPIN" onblur="PIN_onBlur('FHCADD');" style="width: 99px; height: 20px"
                                tabindex="5" maxlength="6" size="11" name="Text71" runat="server"></td>
                        <td></td>
                        <td></td>
                    </tr>
                </table>
            </td>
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
        <tr id="trBeneBankDtls" style="display: none">
            <td colspan="4">
                <table>
                    <tr>
                        <td colspan="2"><strong>Financial Details</strong></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td colspan="2"><strong>Bank </strong>
                        </td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>Bank
                        </td>
                        <td colspan="2">
                            <input class="inputtext" id="txtBankName" style="width: 262px; height: 20px" tabindex="1"
                                readonly size="38" name="txtBankName" runat="server">&nbsp;
                            <input class="InputButton" id="cmdBankSearch" style="width: 20px; height: 20px" onclick="CDSLBankSearch()"
                                tabindex="1" type="button" value="..." name="cmdBankSearch" runat="server">&nbsp;&nbsp;<font color="red">*</font></td>
                        <td>
                            <input class="InputText" id="txtBankCode" style="width: 96px; height: 20px" tabindex="2"
                                maxlength="9" size="10" name="txtBankCode" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Acct No.</td>
                        <td>
                            <input class="InputText" id="txtBankAcctNo" style="width: 145px; height: 20px" tabindex="1"
                                maxlength="20" size="18" name="txtBankAcctNo" runat="server">&nbsp;<font color="red">*</font></td>
                        <td>Acct Type</td>
                        <td>
                            <select id="lstBankAcctType" style="width: 125px" tabindex="2" name="lstBankAcctType" runat="server">
                            </select></td>
                    </tr>
                    <tr>
                        <td></td>
                        <td></td>
                        <td>Currency</td>
                        <td>
                            <select id="lstBankCurrency" style="width: 125px" tabindex="2" name="lstBankCurrency" runat="server">
                            </select></td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td colspan="3"><strong>Dividend Bank</strong> &nbsp;&nbsp;&nbsp;&nbsp; ECS ?<input id="chkDivBankECS" onclick="chkDivBankECS_onClick()" tabindex="3" type="checkbox"
                checked name="Checkbox2" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
					<!--<input id="chkCopyFinBnkDetails" style="DISPLAY: none" onclick="chkCopyFinBnkDetails_onclick()" type="checkbox"
									name="chkCopyFinBnkDetails" runat="server"> Same&nbsp;as Financial details Bank&nbsp;-->
            </td>
            <td></td>
        </tr>
        <tr>
            <td>IFSC</td>
            <td colspan="2">
                <input class="InputText" id="txtIFSC" style="width: 145px; height: 20px" tabindex="4" maxlength="11"
                    size="18" name="txtIFSC" runat="server"></td>
            <td></td>
        </tr>
        <tr>
            <td>Div Bank</td>
            <td colspan="2">
                <input class="inputtext" id="txtDivBankName" onblur="return validate_FinancialTab_BankDetails();"
                    style="width: 262px; height: 20px" tabindex="5" readonly size="38" name="Text75" runat="server">&nbsp;
					<input class="InputButton" id="cmdDivBankSearch" style="width: 20px; height: 20px" onclick="CDSLBankSearch()"
                        tabindex="6" type="button" value="..." name="cmdDivBankSearch" runat="server">&nbsp;<font color="red">*</font></td>
            <td>
                <input class="InputText" id="txtDivBankCode" style="width: 96px; height: 20px" tabindex="7"
                    maxlength="9" size="11" name="txtDivBankCode" runat="server">&nbsp;<font color="red">*</font></td>
        </tr>
        <tr>
            <td>Acct No.</td>
            <td>
                <input class="InputText" id="txtDivBankAccntNo" style="width: 145px; height: 20px" tabindex="8"
                    maxlength="20" size="19" name="Text76" runat="server">&nbsp;<font color="red">*</font></td>
            <td>Acct type</td>
            <td>
                <select id="lstDivBankAcctType" style="width: 125px" tabindex="9" onchange="return validate_FinancialTab_BankDetails();"
                    name="Select13" runat="server">
                </select>&nbsp;<font color="red">*</font></td>
        </tr>
        <tr>
            <td style="height: 21px">1st Holder GSTIN No</td>
            <td style="height: 21px">
                <input class="InputText" id="txt1stHldGSTIN" runat="server"></td>
            <td style="height: 21px">Currency</td>
            <td style="height: 21px">
                <select id="lstDivBankCurrency" style="width: 125px" tabindex="10" name="lstDivBankCurrency"
                    runat="server">
                </select>&nbsp;<font color="red">*</font>&nbsp;</td>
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
                <input class="InputText" id="txtHldrPAN" onblur="GetKRAStatus('txtHldrPAN','spnFirstHldrPanKraStatus');"
                    style="width: 99px; height: 20px" tabindex="11" maxlength="25" onchange="txtPAN_onChange(this)"
                    size="11" name="Text77" runat="server">&nbsp;<input class="inputButton" id="cmdVerifyPANFst" style="width: 40px; height: 20px" disabled
                        accesskey="G" onclick="cmdVerifyPAN_onclick(this)" tabindex="12" type="button" value="Verify" name="cmdVerifyPANFst">&nbsp;<font color="red">*</font></td>
            <td>Tax deduct status</td>
            <td>
                <select id="lstHldrTaxDedStat" style="width: 125px" tabindex="13" name="Select11" runat="server">
                </select></td>
        </tr>
        <tr>
            <td>PAN Exemption</td>
            <td>
                <input id="ChkFirstHldrPanExemption" onclick="chkPANExemption_onChange('FIRST')" tabindex="14"
                    type="checkbox" name="ChkFirstHldrPanExemption" runat="server"></td>
            <td></td>
            <td></td>
        </tr>
        <tr>
            <td>Pan Flag</td>
            <td>
                <asp:DropDownList Style="heigth: 20px" ID="lstPanFlag" TabIndex="7" Width="300" runat="server">
                </asp:DropDownList><font color="red">*</font></td>
            <td></td>
            <td></td>
        </tr>
        <tr>
            <td>IT Circle/Ward</td>
            <td>
                <input class="InputText" id="txtHldrITCrclPAN" style="width: 99px; height: 20px" tabindex="14"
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
                <input class="InputText" id="txtHldrRBIRefNo" style="width: 99px; height: 20px" tabindex="15"
                    maxlength="30" size="11" name="Text79" runat="server"></td>
            <td>RBI Approval Date</td>
            <td>
                <input class="InputText" id="txtHldrRBIAppDate" style="width: 85px; height: 20px" tabindex="16"
                    maxlength="10" size="8" value="dd/mm/yyyy" name="Text80" runat="server"></td>
        </tr>
        <tr>
            <td><strong>For Foreigner</strong></td>
            <td></td>
            <td></td>
            <td></td>
        </tr>
        <tr>
            <td>SEBI Reg No.</td>
            <td>
                <input class="InputText" id="txtHldrSEBIRegNo" style="width: 85px; height: 20px" tabindex="17"
                    maxlength="24" size="8" name="txtSEBIRegDate" runat="server"></td>
            <td></td>
            <td></td>
        </tr>
    </table>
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
                            <input id="optPOAGPA" tabindex="1" type="radio" checked value="Radio2" name="optGPABPA"
                                runat="server"></strong>Genral POA
                            <input id="optPOABPA" tabindex="1" type="radio" value="Radio1" name="optGPABPA" runat="server">Bank 
									POA<input id="optPOASPA" tabindex="1" type="radio" value="Radio3" name="optPOASPA" runat="server">Settlement
                                    <input id="optPOAPPA" tabindex="1" type="radio" value="Radio4" name="optPOAPPA" runat="server">Margin Pledge
                                    <%--<input id="optPOAAPA" tabindex="1" type="radio" value="Radio5" name="optPOAAPA" runat="server">Both Settlement & Margin Pledge--%>
                            <input id="optPOAMPA" tabindex="1" type="radio" value="Radio6" name="optPOAMPA" runat="server">Mutual Fund
                                    <input id="optPOATPA" tabindex="1" type="radio" value="Radio7" name="optPOATPA" runat="server">Tender Offers</td>
                        <td colspan="2">&nbsp;
                            <input id="chkPOAOperateAcct" tabindex="1" type="checkbox" name="Checkbox1" runat="server">&nbsp;POA 
									to operate Account&nbsp;&nbsp;&nbsp;&nbsp;</td>
                    </tr>
                    <tr>
                        <td>Effective From</td>
                        <td>
                            <input class="InputText" id="txtPOAFromDate" style="width: 85px; height: 20px" tabindex="1"
                                maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server">&nbsp;to
									<input class="InputText" id="txtPOAToDate" style="width: 85px; height: 20px" tabindex="1"
                                        maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAToDate" runat="server">
                        </td>
                        <td>Setup&nbsp; Date</td>
                        <td>
                            <input class="InputText" id="txtPOASetUpdate" style="width: 85px; height: 20px" tabindex="2"
                                maxlength="10" size="8" value="dd/mm/yyyy" name="txtPOAFromDate" runat="server"></td>
                    </tr>
                    <tr>
                        <td>
                            <p>Title &amp; Name</p>
                        </td>
                        <td>
                            <input class="InputText" id="txtPOATitle" style="width: 41px; height: 20px" tabindex="1"
                                maxlength="10" size="1" name="Text56" runat="server">&nbsp;
                            <input class="InputText" id="txtPOAFirstName" onblur="NameTxtOnChange(this);" style="width: 248px; height: 20px"
                                tabindex="1" maxlength="100" size="36" name="Text55" runat="server"><input class="InputButton" id="cmdPOASearch" style="width: 20px; height: 20px" onclick="cmdPOASearch_onclick()"
                                    type="button" value="..." name="cmdPOASearch" runat="server"></td>
                        <td>Primary Phone</td>
                        &nbsp;
								<td>
                                    <select id="lstPOAPriPhInd" style="width: 72px" tabindex="2" name="lstPOAPriPhInd" runat="server">
                                    </select>
                                    <input class="InputText" id="txtPOAPriPh" style="width: 119px; height: 20px" tabindex="2"
                                        maxlength="17" size="14" name="Text51" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Middle Name</td>
                        <td>
                            <input class="InputText" id="txtPOAMiddleName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="1" maxlength="20" size="38" name="Text54" runat="server"></td>
                        <td>Alt Phone</td>
                        <td>
                            <select id="lstPOAAltPhInd" style="width: 72px" tabindex="2" name="lstPOAAltPhInd" runat="server">
                            </select>
                            <input class="InputText" id="txtPOAAltPh" style="width: 119px; height: 20px" tabindex="2"
                                maxlength="17" size="14" name="Text51" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Last Name &amp; Suffix</td>
                        <td>
                            <input class="InputText" id="txtPOALastName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="1" maxlength="20" size="38" name="Text57" runat="server">&nbsp;
                            <input class="InputText" id="txtPOASuffix" style="width: 52px; height: 20px" tabindex="1"
                                maxlength="10" size="3" name="Text58" runat="server"></td>
                        <td>Fax</td>
                        <td>
                            <input class="InputText" id="txtPOAFAX" style="width: 151px; height: 20px" tabindex="2"
                                maxlength="17" size="19" name="txtPOAFAX" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Father Husband Name</td>
                        <td>
                            <input class="InputText" id="txtPOAFHName" onblur="NameTxtOnChange(this);" style="width: 262px; height: 20px"
                                tabindex="1" maxlength="50" size="38" name="Text57" runat="server"></td>
                        <td>E mail</td>
                        <td>
                            <input class="InputText" id="txtPOAEmail" style="width: 152px; height: 20px" tabindex="2"
                                maxlength="50" name="Text64" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Building</td>
                        <td>
                            <input class="InputText" id="txtPOAAddesss1" style="width: 262px; height: 20px" tabindex="1"
                                maxlength="30" size="38" name="Text60" runat="server"></td>
                        <td>PAN/GIR</td>
                        <td>
                            <input class="InputText" id="txtPOAPANGIR" style="width: 153px; height: 20px" tabindex="2"
                                maxlength="25" name="Text66" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Street</td>
                        <td>
                            <input class="InputText" id="txtPOAAddesss2" style="width: 262px; height: 20px" tabindex="1"
                                maxlength="30" size="38" name="Text60" runat="server"></td>
                        <td>
                            <p>IT Circle/Ward</p>
                        </td>
                        <td>
                            <input class="InputText" id="txtPOAITCrWard" style="width: 154px; height: 20px" tabindex="2"
                                maxlength="15" name="Text66" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Area/Locality</td>
                        <td>
                            <input class="InputText" id="txtPOAAddesss3" style="width: 262px; height: 20px" tabindex="1"
                                maxlength="30" size="38" name="Text60" runat="server"></td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>City</td>
                        <td>
                            <input class="InputText" id="txtPOACity" style="width: 99px; height: 20px" tabindex="1"
                                maxlength="25" size="11" name="Text69" runat="server">&nbsp;PIN
                            <input class="InputText" id="txtPOAPIN" style="width: 99px; height: 20px" tabindex="1"
                                maxlength="6" size="11" name="Text69" runat="server"></td>
                        <td>
                            <p>User Text 1</p>
                        </td>
                        <td>
                            <input class="InputText" id="txtPOAUsrTxt1" style="width: 198px; height: 20px" tabindex="2"
                                maxlength="50" size="27" name="Text67" runat="server"></td>
                    </tr>
                    <tr>
                        <td>State</td>
                        <td>
                            <input class="InputText" id="txtPOAState" style="width: 99px; height: 20px" tabindex="1"
                                maxlength="25" size="11" name="Text69" runat="server"></td>
                        <td>User Text 2</td>
                        <td>
                            <input class="InputText" id="txtPOAUsrTxt2" style="width: 198px; height: 20px" tabindex="2"
                                maxlength="50" size="27" name="Text67" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Country</td>
                        <td>
                            <input class="InputText" id="txtPOACountry" style="width: 99px; height: 20px" tabindex="1"
                                maxlength="25" size="11" name="Text69" runat="server"></td>
                        <td>User Text 3</td>
                        <td>
                            <input class="InputText" id="txtPOAUsrTxt3" style="width: 198px; height: 20px" tabindex="2"
                                maxlength="4" size="27" name="Text67" runat="server"></td>
                    </tr>
                    <tr>
                        <td>Remark</td>
                        <td colspan="3">
                            <input class="InputText" id="txtPOARemark" style="width: 490px; height: 20px" tabindex="2"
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

                            <th>Signatory midname
                            </th>
                            <th>Signatory LastName 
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
            </tr>
            <tr>
                <td width="40%"><strong>Client Signature</strong></td>
                <td width="50%"><strong>POA&nbsp;Signature</strong></td>
                <td></td>
            </tr>
            <tr>
                <td>Total Number Of Signature Images :&nbsp;
                    <input class="InputText" id="txtTotalNoOfImages" style="width: 40px; height: 20px" tabindex="1"
                        readonly maxlength="25" size="1" name="Text69" runat="server">
                </td>
                <td>Available POA's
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
						<select id="lstImageSrc" style="width: 159px" tabindex="1" onchange="lstImageSrc_OnClick();"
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
                        </select>
                    <input id="hdnImageSrcNo" style="width: 19px; height: 19px" type="hidden" size="1" value="1"
                        name="hdnImageSrcNo" runat="server">
                </td>
                <td></td>
            </tr>
            <tr>
                <td>
                    <div style="border-bottom: 1px solid; border-left: 1px solid; background-color: white; width: 200px; height: 200px; border-top: 1px solid; border-right: 1px solid">
                        <img id="imgClientSign" alt="Scan Signature " runat="server">
                    </div>
                </td>
                <td>
                    <div style="border-bottom: 1px solid; border-left: 1px solid; background-color: white; width: 200px; height: 200px; border-top: 1px solid; border-right: 1px solid">
                        <img id="imgPoaSign" alt="Scan Signature " runat="server">
                    </div>
                </td>
                <td></td>
            </tr>
            <tr>
                <td style="width: 252px" width="252">
                    <input class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
                        type="button" value="Scan " name="btnScanClientImage">
                    <input class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
                        type="button" value="Attach" name="btnAttachClientImage">
                    <input class="inputbutton" id="cmdDelete" onclick="cmdDelete_OnClick();" type="button"
                        value="Delete " name="cmdDelete">
                    <asp:Label ID="lblSigFilePath" runat="server" Width="416px" Font-Size="XX-Small" ForeColor="Black"
                        Font-Bold="True"></asp:Label></td>
                <td style="display: none" valign="top">
                    <input class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
                        value="Scan " name="btnScanPOAImage">
                    <input class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
                        type="button" value="Attach " name="btnAttachPOAImage">
                </td>
            </tr>
        </table>
    </p>
    <table id="tabContent" tabindex="2" cellspacing="0" cellpadding="0" width="894" border="0">
        <tr valign="top">
            <td>Bill Scheme</td>
            <td>
                <input class="inputtext" id="txtBillScheme" style="width: 40px; height: 20px" tabindex="1"
                    maxlength="2" size="1" name="txtBillScheme" runat="server">&nbsp;
                <input class="inputtext" id="txtBillSchemeName" style="width: 160px; height: 20px" readonly
                    maxlength="2" size="21" name="Text81" runat="server">
                <input class="InputButton" id="cmdBillScheme" style="width: 20px; height: 20px" onclick="cmdBillScheme_onclick();"
                    tabindex="1" type="button" value="..." name="cmdBillScheme" runat="server"></td>
            <td>Statement&nbsp;Frequency
            </td>
            <td>
                <select id="lstStmtFreq" style="width: 125px" tabindex="1" name="lstStnmtFrq" runat="server">
                </select></td>
        </tr>
        <tr>
            <td>Franchise Code</td>
            <td>
                <input class="InputText" id="txtFranchiseCode" style="width: 99px; height: 20px" tabindex="1"
                    maxlength="15" size="11" name="txtFranchiseCode" runat="server">&nbsp;<input class="InputButton" id="cmdFranchise" style="width: 20px; height: 20px" onclick="cmdSearchFranchise_onclick();"
                        tabindex="1" type="button" value="..." name="cmdFranchise" runat="server"></td>
            <td>Trading Id</td>
            <td>
                <input class="InputText" id="txtTradingId" style="width: 123px; height: 20px" tabindex="1"
                    maxlength="15" size="14" name="txtTradingId" runat="server"></td>
        </tr>
        <tr>
            <td colspan="2"><strong>Charges Bank Details</strong></td>
            <td>
                <input id="hdnRelation" style="display: none" type="hidden" size="1" name="hdnRelation"
                    runat="server"></td>
            <td>
                <input class="inputtext" id="txtRelationId" style="display: none; height: 20px" tabindex="1"
                    readonly size="11" name="Text82" runat="server">&nbsp;
                <input class="InputButton" id="cmdRelSearch" style="display: none" type="button" value="..."
                    name="cmdRelSearch" runat="server"></td>
        </tr>
        <tr>
            <td>Bank Acct No</td>
            <td>
                <input class="InputText" id="txtChrBankAccntNo" style="width: 99px; height: 20px" tabindex="1"
                    maxlength="20" size="11" name="Text83" runat="server"></td>
            <td>Account Type</td>
            <td>
                <select id="lstChrBankAccntType" style="width: 123px" tabindex="1" onchange="return validate_OtherDetailTab_BankDetails();"
                    name="Select15" runat="server">
                </select></td>
        </tr>
        <tr>
            <td>Bank Name
                <input id="hdnChrBank" style="width: 19px; height: 19px" type="hidden" size="1" name="Hidden1"
                    runat="server"></td>
            <td>
                <input class="inputtext" id="txtChrBankName" onblur="return validate_OtherDetailTab_BankDetails();"
                    style="width: 200px; height: 20px" tabindex="1" readonly size="38" name="Text84" runat="server">&nbsp;
					<input class="InputButton" id="cmdChrgsBnkSearch" style="width: 20px; height: 20px" onclick="cmdChrgsBnkSearch_onclick()"
                        tabindex="1" type="button" value="..." name="cmdChrgsBnkSearch" runat="server">&nbsp;</td>
            <td>Branch Name</td>
            <td>
                <input class="inputText" id="txtCBnkBranchName" style="width: 123px; height: 20px" tabindex="1"
                    readonly name="txtCBnkBranchName" runat="server"></td>
        </tr>
        <tr>
            <td>Bank Code</td>
            <td>
                <input class="inputtext" id="txtChrBankCode" style="width: 99px; height: 20px" tabindex="1"
                    readonly maxlength="12" size="11" name="Text85" runat="server"></td>
            <td>MICR No.</td>
            <td>
                <input class="inputtext" id="txtChrBankMICR" style="height: 20px" tabindex="1" maxlength="9"
                    size="9" name="Text86" runat="server"></td>
        </tr>
        <tr id="trCBSDetails" runat="server">
            <td colspan="2"><b>CBS Customer Id</b><br>
                1st Holder Customer Id &nbsp;<input id="txtCustIdFirstHolder" tabindex="1" maxlength="15" name="txtCustIdFirstHolder"
                    runat="server"><br>
                2nd Holder Customer Id
                <input id="txtCustIdSecondHolder" tabindex="1" maxlength="15" name="txtCustIdSecondHolder"
                    runat="server"><br>
                3rd Holder Customer Id &nbsp;<input id="txtCustIdThirdHolder" tabindex="1" maxlength="15" name="txtCustIdThirdHolder"
                    runat="server"><br>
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
        <tr style="display: none">
            <td><strong>
                <input class="InputButton" id="cmdPaymentDetails" style="width: 20px; height: 20px" onclick="cmdShowPayment_Click(this.value)"
                    tabindex="1" type="button" value="+">&nbsp;Payment&nbsp;Details</strong></td>
            <td></td>
            <td></td>
            <td></td>
        </tr>
        <tr style="display: none" name="paydet">
            <td>Membership fees (Rs)</td>
            <td>
                <input class="InputText" id="txtFees" style="width: 99px; height: 20px" tabindex="1" maxlength="9"
                    size="11" name="Text87" runat="server"></td>
            <td>Deposit Amount (Rs)</td>
            <td>
                <input class="InputText" id="txtDepositAmt" style="width: 99px; height: 20px" tabindex="1"
                    maxlength="9" size="11" name="Text92" runat="server"></td>
        </tr>
        <tr style="display: none" name="paydet">
            <td>Receipt No.</td>
            <td>
                <input class="InputText" id="txtRcptNo" style="width: 99px; height: 20px" tabindex="1"
                    maxlength="10" size="11" name="Text88" runat="server"></td>
            <td>Deposit Receipt No.</td>
            <td>
                <input class="InputText" id="txtDepositRcpt" style="width: 99px; height: 20px" tabindex="1"
                    maxlength="15" size="11" name="Text93" runat="server"></td>
        </tr>
        <tr style="display: none" name="paydet">
            <td>Payment Mode</td>
            <td>
                <input id="optBoth" onclick="optBoth_onclick()" tabindex="1" type="radio" value="Radio2"
                    name="optPaymentMode" runat="server">&nbsp;Both
                <input id="optCash" onclick="optCash_onclick()" tabindex="1" type="radio" checked value="Radio1"
                    name="optPaymentMode" runat="server">&nbsp;Cash
                <input id="optCheque" onclick="optCheque_onclick()" tabindex="1" type="radio" value="Radio3"
                    name="optPaymentMode" runat="server">&nbsp;Cheque</td>
            <td>Cash Amount</td>
            <td>
                <input class="InputText" id="txtCash" style="width: 99px; height: 20px" tabindex="1" maxlength="9"
                    size="11" name="Text90" runat="server"></td>
        </tr>
        <tr style="display: none" name="paydet">
            <td>Cheque Amount</td>
            <td>
                <input class="InputText" id="txtChequeAmt" style="width: 99px; height: 20px" tabindex="1"
                    maxlength="9" size="11" name="txtChequeAmt" runat="server"></td>
            <td>Cheque No.</td>
            <td>
                <input class="InputText" id="txtChequeNo" style="width: 99px; height: 20px" tabindex="1"
                    maxlength="15" size="11" name="Text89" runat="server"></td>
        </tr>
        <tr style="display: none" name="paydet">
            <td>Bank Name
                <input id="hdnPaymentBank" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnPaymentBank"
                    runat="server"></td>
            <td colspan="2">
                <input class="InputText" id="txtPaymentBankName" style="width: 262px; height: 20px" tabindex="1"
                    maxlength="50" size="38" name="Text91" runat="server">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">
                <input id="chkWaiver" tabindex="1" type="checkbox" checked name="chkWaiver" runat="server">&nbsp;Standing 
					Instruction for credit</td>
            <td>
                <input id="chkFaxIndemnity" tabindex="1" type="checkbox" name="chkFaxIndemnity" runat="server">&nbsp;Fax 
					Indemnity</td>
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
                <asp:CheckBoxList ID="ChklstDocumentRecieved" TabIndex="1" runat="server" DESIGNTIMEDRAGDROP="1083" Width="653px" Height="37px" RepeatDirection="Horizontal" RepeatColumns="4" DataTextField="DOC_DESCRIPTION" DataValueField="DOC_CODE" DataSource="<%# oDVRequiredDocuments %>" BorderWidth="1px" BorderStyle="Solid" BorderColor="#000000">
                </asp:CheckBoxList></td>
        </tr>
        <tr>
            <td style="height: 13px" colspan="4"><strong>In-Person Verification Details</strong></td>
        </tr>
        <tr>
            <td>
                <input id="chkIPVPerformed" onclick="return EnableIPVDetails();" tabindex="1" type="checkbox"
                    name="chkIPVPerformed" runat="server">&nbsp; IPV Performed</td>
            <td>IPV Type&nbsp;&nbsp;&nbsp;&nbsp;
                <input id="optActualIPV" title="Entry" style="width: 16px; height: 16px" onclick="" tabindex="1"
                    type="radio" checked value="optActualIPV" name="optIPV" runat="server">&nbsp;Actual&nbsp;&nbsp;<input id="optWebCamIPV" style="width: 20px; height: 16px" onclick="" tabindex="1" type="radio"
                        value="optWebCamIPV" name="optIPV" runat="server">Web-cam</td>
            <td>
                <input class="inputbutton" id="cmdViewIPV" style="width: 104px; height: 20px" onclick="return ViewIPVDetails();"
                    tabindex="1" type="button" value="View IPV" name="cmdViewIPV" runat="server"></td>
            <td></td>
        </tr>
        <tr>
            <td colspan="4">
                <div>
                    <table id="tblPMLA" runat="server" style="width: 49%; float: left">
                        <tr>
                            <td colspan="4"><strong>PMLA Account Category Details<strong></strong></strong></td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input id="chkStaffAcct" tabindex="1" type="checkbox" name="chkStaffAcct" runat="server">&nbsp;Staff 
									Accounts</td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input id="chkHouseAcct" tabindex="1" type="checkbox" name="chkHouseAcct" runat="server">&nbsp;House 
									Accounts</td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input id="chkSuspBackground" tabindex="1" type="checkbox" name="chkSuspBackground" runat="server">&nbsp;Accounts 
									with Suspicious background</td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input id="chkCircTrading" tabindex="1" type="checkbox" name="chkCircTrading" runat="server">&nbsp;Accounts 
									used for Circular Trading</td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td colspan="3">
                                <input id="chkAcctClosetoEstablishEntities" tabindex="1" type="checkbox" name="chkAcctClosetoEstablishEntities"
                                    runat="server">&nbsp;Accounts with names very close to established business 
									entities</td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <input id="chkOthers" tabindex="1" type="checkbox" name="chkOthers" runat="server">&nbsp;Others</td>
                            <td></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td valign="top" colspan="3">Remarks
                                <textarea id="txtPMLARemarks" style="width: 376px" tabindex="1" name="txtPMLARemarks" cols="44"
                                    runat="server"></textarea></td>
                            <td></td>
                        </tr>
                    </table>
                    <table id="tblDISFATCA" style="width: 50%; display: none; float: right">
                        <tr>
                            <td colspan="3">
                                <strong>DIS issuance</strong>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <input id="chkDisBookLater" name="chkDisBook" type="radio" tabindex="1" value="N" runat="server">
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
                                <input id="chkDisBookNow" name="chkDisBook" type="radio" tabindex="1" value="Y" runat="server">
                            </td>
                            <td colspan="2">
                                <label for="chkDisBookNow">I/we wish to receive DIS booklet with account opening</label>
                            </td>
                        </tr>
                        <%--<tr>
											<td colspan="3">
												<br>
												<strong>FATCA Details</strong>
											</td>
										</tr>
										<tr>
											<td>
												<input id="chkFATCACitizenShip" name="chkFATCADetails" type="checkbox" tabIndex="1" value="1"
													runat="server">
											</td>
											<td>
												<label for="chkFATCACitizenShip">Do you hold U.S citizenship?</label>
											</td>
										</tr>
										<tr>
											<td>
												<input id="chkFATCAGreenCard" name="chkFATCADetails" type="checkbox" tabIndex="1" value="2"
													runat="server">
											</td>
											<td>
												<label for="chkFATCAGreenCard">Do you have a U.S Green Card?</label>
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
                <table id="tblRemark">
                    <tr>
                        <td style="width: 189px; height: 30px">Customer Remark
                        </td>
                        <td>
                            <input class="InputText" id="txtCustomerRemark" style="width: 300px; height: 22px" tabindex="1"
                                name="txtCustomerRemark" maxlength="256" runat="server">
                        </td>
                        <td></td>
                        <td></td>
                    </tr>
                </table>
                <table id="tbEmailDetails" style="width: 728px; height: 81px" runat="server">
                    <tr>
                        <td style="width: 189px" valign="top"><strong>Email Details </strong>
                        </td>
                        <td></td>
                        <td></td>
                    </tr>
                    <tr>
                        <td style="width: 189px; height: 20px" valign="top">Group Name</td>
                        <td style="height: 20px">
                            <select id="lstGroup" style="width: 176px" tabindex="1" onchange="" name="lstGroup" runat="server">
                                <option selected></option>
                            </select>
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td style="width: 189px" valign="top">Compression</td>
                        <td>
                            <select id="lstCompression" style="width: 95px" tabindex="1" name="lstCompression" runat="server">
                                <option value="N" selected>No</option>
                                <option value="Y">Yes</option>
                            </select></td>
                        <td>
                            <input id="chkSignPDFDigitally" tabindex="1" type="checkbox" name="chkCopyDivBank" runat="server">&nbsp;Digitally 
								Sign PDF
                        </td>
                    </tr>
                    <tr>
                        <td style="width: 189px" valign="top">Report Format</td>
                        <td>
                            <select id="lstReportFormat" style="width: 95px" tabindex="1" onchange="lstReportFormatOnClick();"
                                name="lstReportFormat" runat="server">
                                <option value="0" selected>-- Select --</option>
                                <option value="P">PDF</option>
                                <option value="H">HTML</option>
                                <option value="T">TEXT</option>
                            </select></td>
                        <td>
                            <input id="chkEncPDFWithPWD" tabindex="1" type="checkbox" name="chkEncPDFWithPWD" runat="server">&nbsp;Encrypt 
								PDF with Password</td>
                    </tr>
                    <tr>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    <table id="tabContent" tabindex="2" cellspacing="0" cellpadding="0" width="894" border="0">
        <tr>
            <td colspan="6">
                <input id="chkTrustSupport" type="checkbox" name="chkTrusrSupport" onclick="chkTrustSupport_click('')"
                    runat="server">
                Support Transactions Using Secure Texting(TRUST)
            </td>
        </tr>
        <tr>
            <td valign="top" colspan="6">
                <table id="tblCMIDs" cellspacing="1" cellpadding="1" width="90%" bgcolor="whitesmoke" border="0"
                    runat="server">
                    <thead>
                        <tr>
                            <th>CM ID
                            </th>
                            <th>CM Name
                            </th>
                            <th>Exchange Code &amp; Name
                            </th>
                            <th>Linked Date
                            </th>
                            <th>Delinked Date
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
            </td>
        </tr>
        <tr>
            <td valign="top">&nbsp;
                <input class="inputButton" id="cmdCMIDs" onclick="cmdAddCMIDs_onClick('', '')" type="button"
                    value="+" name="cmdAddCMIDs" runat="server">&nbsp;<input id="hdnRefCMIDs" type="hidden" name="hdnRefCMIDs" runat="server">
            </td>
            <td>&nbsp;</td>
            <td></td>
            <td></td>
            <td></td>
            <td></td>
        </tr>
    </table>
    <p>
        <table class="clsTab" id="Table1" cellspacing="1" cellpadding="1" width="100%" border="0">
            <tr>
                <td style="height: 45px" align="left">
                    <asp:Button ID="cmdUserAccount" AccessKey="B" TabIndex="200" runat="server" Width="80px" Height="20px"
                        CssClass="inputButton" Text=" Back"></asp:Button><asp:Label ID="lblStatus" runat="server" Width="120px" Font-Size="XX-Small" ForeColor="WhiteSmoke"
                            EnableViewState="False"></asp:Label><asp:Label ID="lblMsg" runat="server" Width="120px" ForeColor="White"></asp:Label><asp:Label ID="lblClient" runat="server" Width="120px" Font-Size="XX-Small" ForeColor="White"
                                Font-Bold="True" EnableViewState="False"></asp:Label><input id="chkRegisterOnly" type="checkbox" name="chkRegisterOnly" runat="server">&nbsp;Register 
						Only
                </td>
                <td style="height: 45px" align="right">
                    <input id="hdnDuplicateEmailMobileMsg" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnDuplicateEmailMobileMsg" runat="server">
                    <input id="hdnEmailSupport" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnEmailSupport"
                        runat="server">
                    <input id="hdnClientMode" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnClientMode"
                        runat="server"><input id="hdnBankAcctNoChkMsg" style="width: 18px; height: 22px" type="hidden" size="1"
                            name="hdnDefaultValues" runat="server"><input id="hdnDefaultValuesXml" style="width: 18px; height: 22px" type="hidden" size="1"
                                name="hdnDefaultValues" runat="server"><input id="hdnCurrenttab" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnCurrenttab"
                                    runat="server"><input id="hdnCurrentNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnCurrentNom"
                                        runat="server">
                    <!-- Added By chandni -->
                    <input id="hdnFirstHolderCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnFirstHolderCountryISOCode" runat="server">
                    <input id="hdnFirstNomineeCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnFirstNomineeCountryISOCode" runat="server">
                    <input id="hdnSecNomineeCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnSecNomineeCountryISOCode" runat="server">
                    <input id="hdnThirdNomineeCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnThirdNomineeCountryISOCode" runat="server">
                    <input id="hdnFirstMinorNomGuarCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnFirstMinorNomGuarCountryISOCode" runat="server">
                    <input id="hdnSecMinorNomGuarCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnSecMinorNomGuarCountryISOCode" runat="server">
                    <input id="hdnThirdMinorNomGuarCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnThirdMinorNomGuarCountryISOCode" runat="server">
                    <input id="hdnFirstHolGuarCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnFirstHolGuarCountryISOCode" runat="server">
                    <input id="hdnNRILocalCountryISOCode" style="width: 8px; height: 22px" type="hidden" value="IN"
                        name="hdnNRILocalCountryISOCode" runat="server">
                    <input id="hdnNRIForeignCountryISOCode" style="width: 8px; height: 22px" type="hidden"
                        value="IN" name="hdnNRIForeignCountryISOCode" runat="server">
                    <!-- End -->
                    <input class="inputbutton" id="cmdClr" style="width: 80px; display: none; height: 20px"
                        accesskey="c" onclick="clearDefaultValues(document.all);" type="button" value="Clear"
                        name="cmdClr" runat="server">&nbsp;
                    <input id="hdnFirstHoldCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnFirstHoldCitySeqNo" runat="server">
                    <input id="hdnHldrCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCity"
                        runat="server">
                    <input id="hdnSecAddrCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnSecAddrCity"
                        runat="server">
                    <input id="hdnThrdAddrCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnThrdAddrCity"
                        runat="server">
                    <input id="hdnGardianCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnGardianCity"
                        runat="server">
                    <input id="hdnNRILCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnNRILCity"
                        runat="server">
                    <input id="hdnNGCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnNGCity"
                        runat="server">
                    <input id="hdnSecNomineeCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnSecNomineeCity"
                        runat="server">
                    <input id="hdnThirdNomineeCity" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnThirdNomineeCity" runat="server">
                    <input id="hdnMinorNomGrdAdd4" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnMinorNomGrdAdd4" runat="server">
                    <input id="hdnSecNomineeGuardianCity" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnSecNomineeGuardianCity" runat="server">
                    <input id="hdnThrdNomineeGuardianCity" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnThrdNomineeGuardianCity" runat="server">
                    <input id="hdnSecHoldCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnSecHoldCitySeqNo" runat="server">
                    <input id="hdnThrdHoldCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnThrdHoldCitySeqNo" runat="server">
                    <input id="hdnFrstNomCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnFrstNomCitySeqNo" runat="server">
                    <input id="hdnSecNomCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnSecNomCitySeqNo" runat="server">
                    <input id="hdnThrdNomCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnThrdNomCitySeqNo" runat="server">
                    <input id="hdnFrstNomGuarCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnFrstNomGuarCitySeqNo" runat="server">
                    <input id="hdnSecNomGuarCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnSecNomGuarCitySeqNo" runat="server">
                    <input id="hdnThrdNomGuarCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnThrdNomGuarCitySeqNo" runat="server">
                    <input id="hdnGuardianCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnGuardianCitySeqNo" runat="server">
                    <input id="hdnNRILCitySeqNo" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnNRILCitySeqNo"
                        runat="server">
                    <input id="hdnFirstHoldStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnFirstHoldStateIsoCode" runat="server">
                    <input id="hdnFrstNomStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnFrstNomStateIsoCode" runat="server">
                    <input id="hdnSecNomStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnSecNomStateIsoCode" runat="server">
                    <input id="hdnThrdNomStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnThrdNomStateIsoCode" runat="server">
                    <input id="hdnFrstNomGuarStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnFrstNomGuarStateIsoCode" runat="server">
                    <input id="hdnSecNomGuarStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnSecNomGuarStateIsoCode" runat="server">
                    <input id="hdnThrdNomGuarStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnThrdNomGuarStateIsoCode" runat="server">
                    <input id="hdnGuardianStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnGuardianStateIsoCode" runat="server">
                    <input id="hdnNRILStateIsoCode" style="width: 8px; height: 22px" type="hidden" size="1"
                        name="hdnNRILStateIsoCode" runat="server">
                    <input style="width: 8px; height: 22px" id="hdnVoluntaryNonBSDA" size="1" type="hidden" name="hdnVoluntaryNonBSDA"
                        runat="server"><input class="inputbutton" id="cmdSaveDefaultValues" style="width: 80px; height: 20px"
                            accesskey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues" runat="server"><input class="inputButton" id="cmdSaveCopy" style="width: 80px; height: 20px" accesskey="s"
                                onclick="return cmdSave_onClick();" tabindex="200" type="submit" value="Save " name="cmdSaveCopy" runat="server">
                    <asp:Button ID="cmdAddNew" AccessKey="N" TabIndex="200" runat="server" Width="90px" Height="20px"
                        CssClass="inputButton" Text="New "></asp:Button></td>
            </tr>
            <tr>
                <td>
                    <input id="chkWarnings" type="checkbox" name="chkWarnings" runat="server"><asp:Label ID="lblWarnigs" runat="server" Width="136px" Font-Size="XX-Small" ForeColor="White"
                        Font-Bold="True" EnableViewState="False">Suppress Warnings</asp:Label></td>

                <%--<input id="hdnUdiff10NomSupport" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnUdiff10NomSupport" runat="server">--%>
            </tr>
        </table>
    </p>
    </FORM> </DIV>
		<div id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="z-index: 100; position: absolute; background-color: gainsboro; visibility: hidden; top: 10px; left: 200px">
            <table id="tblCategory">
                <tr>
                    <th>
                        <font color="#00000">Select Category </font>
                    </th>
                </tr>
            </table>
        </div>
    &nbsp;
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
        <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>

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
                      "frm_CDSL_AdditionalNominee.aspx?TokenId=" + encodeURIComponent(hVal) +
                      "&AcctId=" + encodeURIComponent(sAcctId) +
                      "&Mode=" + encodeURIComponent(mode);

              }

              if (iframeHolder) {
                  iframeHolder.src =
                      "frm_CDSL_HolderNewDetails.aspx?TokenId=" + encodeURIComponent(hVal) +
                      "&AcctId=" + encodeURIComponent(sAcctId) +
                      "&Mode=" + encodeURIComponent(mode);

              }
              };
    </script>
    <%--Mayur D | 1st Jan 2025 | 10 Nominee--%>
</body>
</html>
