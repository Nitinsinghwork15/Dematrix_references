<%@ Page Language="C#" CodeBehind="frmKYCAccountOpening.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmKYCAccountOpening" ValidateRequest="false" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>KYC Account Opening</title>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <script language="Javascript" src="./scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/tabsheet.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="javascript" type="text/javascript">
        var xmlKRA = "";
        var xmlKRAData = "";
        var xmlDOMKRAMasters = "";
        var xmlIdMasters = "";
        var xmlDOMKRADATA = "";
        var xmlKYCData = "";
        function fnKRATabClick(nTab) {
            ErrorHandlerPageName = "frmKYCAccountOpening.aspx";
            ErrorHandlerFunctionName = "fnKRATabClick";
            if (event != null) {
                event.cancelBubble = true;
                el = event.srcElement;

                document.all("tabs1").className = "clsTab";
                document.all("tabs2").className = "clsTab";
                document.all("tabs3").className = "clsTab";
                document.all("tabs4").className = "clsTab";
                document.all("tabs5").className = "clsTab";
                document.all("tabs6").className = "clsTab";
                document.all("tabs7").className = "clsTab";
                document.all("tabs8").className = "clsTab";
                document.all("tabs" + nTab).className = "clsTabSelected";
                event.returnValue = false;
            }
        }
        function DetailsDiv() {
            if (document.getElementById("DetailsDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "block";
                document.getElementById("applDetailsDiv").style.display = "none";
                document.getElementById("contactDetailsDiv").style.display = "none";
                document.getElementById("signatoryDiv").style.display = "none";
                document.getElementById("otherDetailsDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "none";
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                fnKRATabClick('1');
            }
            else {
                document.getElementById("DetailsDiv").style.display = "block";
            }
        }

        function applDetailsDiv() {
            if (document.getElementById("applDetailsDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "none";
                document.getElementById("applDetailsDiv").style.display = "block";
                document.getElementById("contactDetailsDiv").style.display = "none";
                document.getElementById("signatoryDiv").style.display = "none";
                document.getElementById("otherDetailsDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "none";
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                fnKRATabClick('2');
            }
            else {
                document.getElementById("applDetailsDiv").style.display = "block";
            }
        }

        function contactDetailsDiv() {
            if (document.getElementById("contactDetailsDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "none";
                document.getElementById("applDetailsDiv").style.display = "none";
                document.getElementById("contactDetailsDiv").style.display = "block";
                document.getElementById("signatoryDiv").style.display = "none";
                document.getElementById("otherDetailsDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "none";
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                fnKRATabClick('3');
            }
            else {
                document.getElementById("contactDetailsDiv").style.display = "block";
            }
        }

        function signatoryDiv() {
            var EntityType = document.all("ENTITY_TYPE").value;
            var KRACode = document.all("KRA_CODE").value;
            var ConstitutionType = document.all("CONSTITUTION_TYPE").value;
            if (KRACode != 3) {

                if (EntityType == "I") {
                    document.getElementById("signatoryDiv").style.display = "none";
                    alert("Signatory Details are not allowed for Individual Entity");
                    return;
                }
            }
            if (KRACode == 3) {
                if (ConstitutionType == 01) {
                    document.getElementById("signatoryDiv").style.display = "none";
                    alert("Signatory Details are not allowed for Individual Constitution");
                    return;
                }
            }

            if (document.getElementById("signatoryDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "none";
                document.getElementById("applDetailsDiv").style.display = "none";
                document.getElementById("contactDetailsDiv").style.display = "none";
                document.getElementById("signatoryDiv").style.display = "block";
                document.getElementById("otherDetailsDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "none";
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                fnKRATabClick('8');
            }
            else {
                document.getElementById("signatoryDiv").style.display = "block";
            }
        }

        function otherDetailsDiv() {
            if (document.getElementById("otherDetailsDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "none";
                document.getElementById("applDetailsDiv").style.display = "none";
                document.getElementById("contactDetailsDiv").style.display = "none";
                document.getElementById("signatoryDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "none";
                document.getElementById("otherDetailsDiv").style.display = "block";
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                fnKRATabClick('5');
            }
            else {
                document.getElementById("otherDetailsDiv").style.display = "block";
            }
        }
        function documentDetailsDiv() {

            //if (document.all('hdnMode').value == 'NEW' || document.all('hdnBoKYCRefNo').value == '')
            //{
            //    alert("Document Upload is allowed only after registration of Account.\nPlease Register your account. ");
            //    return;
            //}
            if (document.getElementById("documentDetailsDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "none";
                document.getElementById("applDetailsDiv").style.display = "none";
                document.getElementById("contactDetailsDiv").style.display = "none";
                document.getElementById("signatoryDiv").style.display = "none";
                document.getElementById("otherDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "block";
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                fnKRATabClick('6');
            }
            else {
                document.getElementById("documentDetailsDiv").style.display = "block";
            }
            if (document.all("KRA_CODE").value != 3) {
                document.getElementById("documentDetailsDiv").style.display = "none";
                alert("Document Details are allowed only for CKYC Agency");
                return;
            }
        }

        //Related Person Div
        function RelatedPersonDiv() {
            if (document.getElementById("RelatedPersonDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "none";
                document.getElementById("applDetailsDiv").style.display = "none";
                document.getElementById("contactDetailsDiv").style.display = "none";
                document.getElementById("signatoryDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "none";
                document.getElementById("otherDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "block";
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                fnKRATabClick('7');
            }
            else {
                document.getElementById("RelatedPersonDiv").style.display = "block";
            }
            if (document.all("KRA_CODE").value != 3) {
                document.getElementById("RelatedPersonDiv").style.display = "none";
                alert("Related Person Details are allowed only for CKYC Agency");
                return;
            }

        }
        //End
        //Proof of Identification
        function ProofofIdentityDiv() {
            if (document.getElementById("ProofofIdentityDiv").style.display == "none") {
                document.getElementById("DetailsDiv").style.display = "none";
                document.getElementById("applDetailsDiv").style.display = "none";
                document.getElementById("contactDetailsDiv").style.display = "none";
                document.getElementById("signatoryDiv").style.display = "none";
                document.getElementById("documentDetailsDiv").style.display = "none";
                document.getElementById("otherDetailsDiv").style.display = "none";
                document.getElementById("RelatedPersonDiv").style.display = "none";
                document.getElementById("ProofofIdentityDiv").style.display = "block";
                fnKRATabClick('4');
            }
            else {
                document.getElementById("ProofofIdentityDiv").style.display = "block";
            }
            if (document.all("KRA_CODE").value != 3) {
                document.getElementById("ProofofIdentityDiv").style.display = "none";
                alert("Proof of Identity Details are allowed only for CKYC Agency");
                return;
            }

        }
        //End
        function ToggleFieldsForEntityType(mCurrentEntityType) {
            addhandlers(document.all);
            var oEleList = document.getElementsByTagName("TR");
            oEleList = document.getElementsByTagName("TR");
            for (var i = 0; i < oEleList.length; i++) {
                if (oEleList[i].fieldCatg == 'Ind' || oEleList[i].fieldCatg == 'nonInd') {
                }
                if (mCurrentEntityType == 'Ind' && oEleList[i].fieldCatg == 'Ind')
                    oEleList[i].style.display = "inline";
                if (mCurrentEntityType == 'nonInd' && oEleList[i].fieldCatg == 'Ind')
                    oEleList[i].style.display = "none";
                if (mCurrentEntityType == 'Ind' && oEleList[i].fieldCatg == 'nonInd')
                    oEleList[i].style.display = "none";
                if (mCurrentEntityType == 'nonInd' && oEleList[i].fieldCatg == 'nonInd')
                    oEleList[i].style.display = "inline";
            }

            showHideRegistrationNo();

            DetailsDiv();
            fnSetControlPropertiesForKRAType();

        }

        function showHideRegistrationNo() {
            var EntityType = document.all("ENTITY_TYPE").value;
            if (EntityType == 'I') {
                document.all("lblID_PROOF_OTHERS").innerText = "PASSPORT / PIO Card / OCI Card no.";
                document.all("lblID_PROOF_OTHERS_REMARKS").innerText = "";
            }
            else {
                document.all("lblID_PROOF_OTHERS").innerText = "Entity Registration Number";
                //byp
                //document.all("lblID_PROOF_OTHERS_REMARKS").innerHTML = '<span style="color:red;font-weight:bold">*</span> Mandatory for Non-Individual Accounts, enter PAN For HUF accounts';
            }
        }
        function populateExmpt(_EXEMPTION_FLAG, _EXEMPTION_CATEGORY) {
            var mExmpt = document.getElementById(_EXEMPTION_FLAG);
            var xml = mainWindow.parent.frames("Footer").document.all('xmlExptDtls');
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");


            if (!objTypesXMLDOM.loadXML(xml.innerText)) {
                var Err = "XML string incorrect";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOm.document.getElementsByTagName("_EXEMPTION_FLAG/_EXEMPTION_CATEGORY");
                for (var i = 0; i < nodes.length; i++) {
                    newoption = document.createElement("OPTION");
                    newoption.value = nodes.item(i).attributes.item(0).text;
                    newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value + ")";
                    mIdProof.add(newoption);
                }
            }
        }


        function body_onload() {
            //var windowName = window.name;
            //if(windowName != "KYCAccountOpeningWindow") 
            addhandlers(document.all);

            xmlKRA = document.all('hdnKRAMasterData').value; //xml data is defined 
            xmlKRAData = document.all('hdnKRAXML').value; //xml data is defined 
            xmlKYCData = document.all('hdnIdMaster').value; //KYC Details
            document.all('hdnKRAXML').value = "";
            document.all('hdnKRAMasterData').value = "";
            document.all('hdnIdMaster').value = "";

            xmlDOMKRAMasters = new ActiveXObject("Microsoft.XMLDOM");

            if (!xmlDOMKRAMasters.loadXML('<X>' + xmlKRA + '</X>'))//why <X> is mentioned
            {
                var Err = "XML string incorrect";
                alert(Err);
            }

            xmlIdMasters = new ActiveXObject("Microsoft.XMLDOM");

            if (!xmlIdMasters.loadXML('<X>' + xmlKYCData + '</X>'))//why <X> is mentioned
            {
                var Err = "XML string incorrect";
                alert(Err);
            }
            if (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN301098') {
                document.getElementById("IPV_ORGANIZATION").value = "THE COSMOS CO OP BANK LTD"
            }

            if (document.all("hdnMenu").value == "NDML") {
                var sAADHAR_FIELD_VALIDATE_NSDL = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'NSDL');
                if (sAADHAR_FIELD_VALIDATE_NSDL.toString().toUpperCase().trim() == 'Y') {
                    document.all("btnGetTokenFirstHolder").style.display = "inline";
                    document.all("AADHAR_VAULT_REF_NO").parentElement.parentElement.style["display"] = "inline";
                    document.all("btnGetAadhar").style.display = "inline";
                } else {
                    document.all("btnGetTokenFirstHolder").style.display = "none";
                    document.all("AADHAR_VAULT_REF_NO").parentElement.parentElement.style["display"] = "none";
                    document.all("btnGetAadhar").style.display = "none";
                }
            } else {
                var sAADHAR_FIELD_VALIDATE_NSDL = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'CDSL');
                if (sAADHAR_FIELD_VALIDATE_NSDL.toString().toUpperCase().trim() == 'Y') {
                    document.all("btnGetTokenFirstHolder").style.display = "inline";
                    document.all("AADHAR_VAULT_REF_NO").parentElement.parentElement.style["display"] = "inline";
                    document.all("btnGetAadhar").style.display = "inline";
                } else {
                    document.all("btnGetTokenFirstHolder").style.display = "none";
                    document.all("AADHAR_VAULT_REF_NO").parentElement.parentElement.style["display"] = "none";
                    document.all("btnGetAadhar").style.display = "none";
                }
            }


            populateKRAMASTERS();

            if (xmlKRAData != "") {

                xmlDOMKRADATA = new ActiveXObject("Microsoft.XMLDOM");
                if (!xmlDOMKRADATA.loadXML('<X>' + xmlKRAData + '</X>'))//why <X> is mentioned
                {
                    var Err = "XML string incorrect";
                    alert(Err);
                }

                PopulateFormControlData();
            }
            try {
                disablePanExemtionDetails();
                disableOtherFields();
                showHideRegistrationNo();
                //  HideShowconstitutionType();
                enableDisableIPVDetail();
                enableDisableOldClientDetail();
                enableDisableExpiryDetails();
                enableDisableRelatedDetails();
                DisableFullName();
                MakeReadOnlyWriteOnly();
                fnSetControlPropertiesForKRAType();
                if (document.all("hdnCurrenttab").value.length == 0 || document.all("hdnCurrenttab").value == "") {
                    document.all("hdnCurrenttab").value = 0;
                    DetailsDiv();
                    fnKRATabClick('1');
                }
                else if (document.all("hdnCurrenttab").value == 2) {
                    documentDetailsDiv();
                    fnKRATabClick('6');
                    document.all("hdnCurrenttab").value = 1;
                }
                else if (document.all("hdnCurrenttab").value == 1) {
                    applDetailsDiv();
                    fnKRATabClick('2');
                } else {
                    DetailsDiv();
                    fnKRATabClick('1');
                }

                fnClearCheckBoxes(document.all);
            }
            catch (ex) {
                alert(ex.message);
            }
            if (document.all("hdnMenu").value == "NDML") {
                loadjscssfile("../NSDL/css/eDPBOSS.css", "css");
                loadjscssfile("../NSDL/css/tabsheet.css", "css");
                loadjscssfile("../NSDL/css/menu.css", "css");
            }
            else {
                loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
                loadjscssfile("../CDSL/css/tabsheet.css", "css");
                loadjscssfile("../CDSL/css/menu.css", "css");
            }
            //Added by Chandni
            //if (document.getElementById("hdnPngPath").value != "")
            // {
            var frame = document.getElementById("iImage");
            var FileName = document.getElementById("hdnPngPath").value;
            var BoReferenceNo = document.getElementById("hdnBoKYCRefNo").value;
            var ProcessTokenNo = document.getElementById("HdnProcessTokenNo").value;
            var FileType = document.getElementById("hdnFileType").value;
            var Menu = document.all("hdnMenu").value;
            var IType = document.getElementById("IMAGE_TYPE1").selectedIndex;

            //if (document.getElementById("hdnModevalue").value == "Upload")
            //    document.getElementById("btnSave").disabled = false;
            //if (document.getElementById("hdnModevalue").value == "")
            //    document.getElementById("btnSave").disabled = true;

            frame.src = '../nsdl/ViewKYCDocImage.aspx?BoReferenceNo=' + BoReferenceNo + '&Menu=' + Menu + '&ProcessTokenNo=' + ProcessTokenNo + '&IType=' + IType + '&FileType=' + FileType + '&Mode=UPLOAD&FileName=' + FileName;
            //  }
            //End
            /*
            if (document.all("hdnCurrenttab").value.length == 0 || document.all("hdnCurrenttab").value == "") {
                document.all("hdnCurrenttab").value = 0;
            }
            else if (document.all("hdnCurrenttab").value = 2) {
                documentDetailsDiv();                
                fnKRATabClick('6');
            }
            else {
                applDetailsDiv();
            } */
            hideshowother();
        }

        function PopulateFormControlData() {
            if (xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA")) {
                var KRANode = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA");

                if (KRANode.childNodes.length == 0)
                    return "";
                for (var i = 0; i < KRANode.childNodes.length; i++) {


                    try {
                        var ctrlType = "";
                        try {
                            ctrlType = document.all(KRANode.childNodes.item(i).tagName).ctrlType;

                        }
                        catch (e) { ctrlType = ""; }

                        if (ctrlType == "date") {
                            if (KRANode.childNodes.item(i).text.length > 9) {
                                var dtValue = KRANode.childNodes.item(i).text.substring(8, 10) + "/" + KRANode.childNodes.item(i).text.substring(5, 7) + "/" + KRANode.childNodes.item(i).text.substring(0, 4);

                                if (dtValue == "01/01/1900")
                                    dtValue = "dd/mm/yyyy";

                                document.all(KRANode.childNodes.item(i).tagName).value = dtValue;
                            }
                        }
                        else {
                            if (document.all(KRANode.childNodes.item(i).tagName).type == "checkbox") {

                                var bChecked = false;
                                if (KRANode.childNodes.item(i).text == "Y" || KRANode.childNodes.item(i).text == "on")
                                    bChecked = true;
                                document.all(KRANode.childNodes.item(i).tagName).checked = bChecked;
                            }
                            else if (document.all(KRANode.childNodes.item(i).tagName).type == "radio") {

                                var bRadio = false;
                                if (KRANode.childNodes.item(i).text == "Y" || KRANode.childNodes.item(i).text == "on")
                                    bRadio = true;
                                document.all(KRANode.childNodes.item(i).tagName).checked = bRadio;
                            }
                            else {

                                document.all(KRANode.childNodes.item(i).tagName).value = KRANode.childNodes.item(i).text;
                            }
                        }
                    }
                    catch (e) {
                        //alert(KRANode.childNodes.item(i).tagName + ":" + KRANode.childNodes.item(i).text + ":" + e.description);
                    }
                }//for
                document.all('hdnKRAType').innerText = document.all("KRA_CODE").options[document.all("KRA_CODE").selectedIndex].text;
                document.all('hdnIsIndividualOrNonIndividual').value = document.all('ENTITY_TYPE').value;

                if (document.all('ENTITY_TYPE').value == '')
                    document.all('ENTITY_TYPE').value = 'I';


            }//if         

            //Added By Chandni 
            var nodes = xmlIdMasters.getElementsByTagName("KYC_TMP_IDENTIFICATION_TYPE_DETAILS");

            for (var i = 0; i < nodes.length; i++) {
                var BO_KYC_REFERENCE_NO = nodes.item(i).attributes.item("0").text;
                var ID_TYPE = nodes.item(i).attributes.item("1").text;
                var ID_NUMBER = nodes.item(i).attributes.item("2").text;
                var ID_EXPIRY_DATE = nodes.item(i).attributes.item("3").text;
                var ID_PROOF_SUBMITTED = nodes.item(i).attributes.item("4").text;
                var ID_VERIFICATION = nodes.item(i).attributes.item("5").text;


                //    document.all("BO_KYC_REFERENCE_NO" + (i + 1)).value = BO_KYC_REFERENCE_NO;
                document.all("ID_TYPE" + (i + 1)).value = ID_TYPE;
                document.all("ID_NUMBER" + (i + 1)).value = ID_NUMBER;
                if (ID_EXPIRY_DATE == "01/01/1900")
                    ID_EXPIRY_DATE = "dd/mm/yyyy";
                document.all("ID_EXPIRY_DATE" + (i + 1)).value = ID_EXPIRY_DATE;
                var chkIDPROOFSUBMITTED = document.all("ID_PROOF_SUBMITTED" + (i + 1))
                if (ID_PROOF_SUBMITTED == "Y" || ID_PROOF_SUBMITTED == "on")
                    chkIDPROOFSUBMITTED.checked = true;
                else
                    chkIDPROOFSUBMITTED.checked = false;

                var chkIDVerification = document.all("ID_VERIFICATION" + (i + 1))
                if (ID_VERIFICATION == "Y" || ID_VERIFICATION == "on")
                    chkIDVerification.checked = true;
                else
                    chkIDVerification.checked = false;

            }

        }

        function populateKRAMASTERS()//KRACode,EntityType
        {
           
            var InvalidCtrlName = "";//why this variable is defined
            //here the control names are added to var name nodes
            var nodes = xmlDOMKRAMasters.getElementsByTagName("FIELDMASTERMAP");


            for (var i = 0; i < nodes.length; i++)//loop is created to find all the control names present
            {
                //alert(nodes.item(i).attributes.item(0).text);
                var fldName = nodes.item(i).attributes.item(0).text;
                var masterName = nodes.item(i).attributes.item(1).text;

                var mlstCtrlName = document.getElementById(fldName);

                //here checking if any controls if not present then alert msg appears
                if (mlstCtrlName == null) {
                    alert("mlstCtrlName is null : " + fldName + " : " + masterName);
                    InvalidCtrlName = InvalidCtrlName + " ,  " + fldName;
                }
                //otherwise it goea ahead with othe controls & removes the already present options
                else {
                    var OptionSize = mlstCtrlName.options.length - 1;
                    for (var a = OptionSize; a >= 0; a--)
                        mlstCtrlName.remove(a);

                    // a new var is defined for all the masternames containing the options
                    var nodesData = xmlDOMKRAMasters.getElementsByTagName(masterName);

                    // alert(nodesData.value);
                    var EntityType = document.all("ENTITY_TYPE").value;
                    var KRACode = document.all("KRA_CODE").value;
                    var ConstiType = document.all("CONSTITUTION_TYPE").value;
                    if (KRACode == 3) {
                        if (ConstiType == 01)
                            EntityType = "I";
                        else
                            EntityType = "N";
                    }


                    if (EntityType == "I")
                        EntityType = 1;
                    if (EntityType == "N")
                        EntityType = 2;

                    // alert("EntityType : " + EntityType + " & KRACode : " + KRACode);

                    //code add to insert 'select' option in masters
                    newoption = document.createElement("OPTION");
                    newoption.value = 0;
                    newoption.text = "--Select--";
                    mlstCtrlName.add(newoption);

                    for (var j = 0; j < nodesData.length; j++) {
                        var MasterKRACode = nodesData.item(j).attributes.item(0).text;
                        var MasterEntityType = nodesData.item(j).attributes.item(1).text;

                        if (MasterEntityType == "I")
                            MasterEntityType = 1;
                        if (MasterEntityType == "N")
                            MasterEntityType = 2;

                        if (KRACode == MasterKRACode || EntityType == "") {
                            if (EntityType == MasterEntityType || MasterEntityType == "0" || EntityType == "") {
                                newoption = document.createElement("OPTION");//defining new option with a loop & adding it to the list
                                newoption.value = nodesData.item(j).attributes.item(2).text;
                                newoption.text = nodesData.item(j).attributes.item(3).text + " (" + newoption.value + ")";
                                // alert("value:  " + newoption.text);
                                mlstCtrlName.add(newoption);
                            }
                        }
                    }
                    mlstCtrlName.value = 0;//to select defalul value as '--Select--'
                }
            }

            if (InvalidCtrlName != "") {
                alert(InvalidCtrlName);//dint understand the last alert
            }

            if (document.all("saveBtn").style.display == "inline" && document.all("saveBtn").disabled == false)
                document.all("saveBtn").focus();

            if (document.all('hdnMode').value == 'NEW' || document.all('hdnMode').value == 'COPPY') {
                setIndiaAsDefaultCountry();
            }
            // Added by Chandni
            if (document.all("KRA_CODE").value == 1 || document.all("KRA_CODE").value == 2) {

                document.getElementById("tabs4").style.display = "none";
                document.getElementById("tabs6").style.display = "none";
                document.getElementById("tabs7").style.display = "none";
            }

            if (document.all("KRA_CODE").value == 3) {

                document.getElementById("tabs4").style.display = "inline";
                document.getElementById("tabs6").style.display = "inline";
                document.getElementById("tabs7").style.display = "inline";
            }
            //End

        }
        function fnSetControlPropertiesForKRAType() {
           
           
            var xmlControlLength = "";
            var xmlDOMControl = new ActiveXObject("Microsoft.XMLDOM");

            if (!xmlDOMControl.loadXML(document.all("xmlKYCContrls").innerHTML)) {
                var Err = "XML string incorrect ";
                alert(Err);
                return;
            }

            var EntityType = document.all("ENTITY_TYPE").value;
            var ConstitutionType = document.all("CONSTITUTION_TYPE").value;


            var KRACode = document.all("KRA_CODE").value;
            if (EntityType == "I")
                EntityType = 1;
            if (EntityType == "N")
                EntityType = 2;


            var nodes = xmlDOMControl.getElementsByTagName("CONTROL");
            for (var i = 0; i < nodes.length; i++) {
                var fldName = nodes.item(i).attributes.item(0).text;
                var KRACatg = nodes.item(i).attributes.item(1).text;
                var NDMLMaxLength = nodes.item(i).attributes.item(2).text;
                var CVLMaxLength = nodes.item(i).attributes.item(3).text;
                var CKYCMaxLength = nodes.item(i).attributes.item(4).text;
                var mlstCtrlName = document.getElementById(fldName);
                if (mlstCtrlName == null) {
                    alert("mlstCtrlName is null : " + fldName + " : " + masterName);
                    InvalidCtrlName = InvalidCtrlName + " ,  " + fldName;
                }
                else {
                    if (EntityType == 2 && fldName == 'ID_PROOF_OTHERS') {
                        NDMLMaxLength = 50;
                        CVLMaxLength = 50;
                    }

                    if (KRACode == 1) {
                        if (EntityType == 2 && fldName == 'HOLDER_NAME') {
                            NDMLMaxLength = 250;   //for Non-Individual NDML Holder   
                        }
                        mlstCtrlName.maxLength = NDMLMaxLength;
                    }
                    else if (KRACode == 2) {
                        mlstCtrlName.maxLength = CVLMaxLength;
                    }
                    else {
                        mlstCtrlName.maxLength = CKYCMaxLength;
                    }


                    if ((EntityType == 1 && KRACatg == 2) || (EntityType == 2 && KRACatg == 1)) {
                        mlstCtrlName.parentElement.parentElement.style["display"] = "none";
                    }
                    else {
                        mlstCtrlName.parentElement.parentElement.style["display"] = "inline";
                    }

                }
            }
            //if (KRACode == 3) {
            //    document.all("Applcnt1").style["display"] = "none";
            //    document.all("Applcnt2").style["display"] = "none";
            //}
            //else {
            //    document.all("Applcnt1").style["display"] = "inline";
            //    document.all("Applcnt2").style["display"] = "inline";
            //}

            //To hide political connection in case of cvl non-individual
            if (EntityType == 2 && KRACode == 2) {
                document.all("POLITICAL_CONNECTION").parentElement.parentElement.style["display"] = "none";
            }
            else {
                document.all("POLITICAL_CONNECTION").parentElement.parentElement.style["display"] = "inline";
            }
            //To hide signatory political connection in case of ndml non-individual
            if (EntityType == 2 && KRACode == 1) {
                document.all("SIGNATORY_POLITICAL_CONNECTION").parentElement.parentElement.style["display"] = "none";
            }
            else {
                document.all("SIGNATORY_POLITICAL_CONNECTION").parentElement.parentElement.style["display"] = "inline";
            }

            if (KRACode == 3) {
                document.all("POLITICAL_CONNECTIONspn").style["display"] = "none";
            }
            else {
                document.all("POLITICAL_CONNECTIONspn").style["display"] = "inline";
            }
            //Added By Chandani on 29-12-2016
            if (KRACode == 3) {

                document.all("CONSTITUTION_TYPE").parentElement.parentElement.style["display"] = "inline";

            }
            if (KRACode == 1 || KRACode == 2) {
                document.all("CONSTITUTION_TYPE").parentElement.parentElement.style["display"] = "none";

            }

            if (KRACode == 3) {
                document.all("ENTITY_STATUS").parentElement.parentElement.style["display"] = "none";
            }
            else {
                document.all("ENTITY_STATUS").parentElement.parentElement.style["display"] = "inline";
            }

            //if (EntityType == 2 && KRACode == 3) {
            //    document.all("RELATION_WITH_APPLICANT").parentElement.parentElement.style["display"] = "none";
            //}
            //else {
            //    document.all("RELATION_WITH_APPLICANT").parentElement.parentElement.style["display"] = "inline";
            //}
            // 30-01-2017

            var KRACode = document.all("KRA_CODE").value;
            if (KRACode == "3") {

                if (document.all("CONSTITUTION_TYPE").value == 01 || document.all("CONSTITUTION_TYPE").value == 0) {

                    document.all("APPLICANT_FIRST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_LAST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("RISK_CATEGORY").parentElement.parentElement.style["display"] = "inline";
                    document.all("HideShowAdd").style["display"] = "none";
                    document.all("HideShowCorrAdd").style["display"] = "none";
                    document.all("FATHER_SPOUSE_PREFIX").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_LAST_NAME").parentElement.parentElement.style["display"] = "inline";

                    document.all("Applicant_Mother_Name_Prefix").parentElement.parentElement.style["display"] = "inline";
                    document.all("MOTHER_FIRST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MOTHER_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MOTHER_LAST_NAME").parentElement.parentElement.style["display"] = "inline";

                    document.all("MOTHER_FULL_NAME").parentElement.parentElement.style["display"] = "inline";

                    document.all("MAIDEN_NAME_PREFIX").parentElement.parentElement.style["display"] = "inline";
                    document.all("MAIDEN_FIRST_NAME").parentElement.parentElement.style["display"] = "inline";

                    document.all("MAIDEN_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MAIDEN_FULL_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MAIDEN_LAST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("IMAGE_TYPE1").parentElement.parentElement.style["display"] = "inline";


                    document.all("COUNTRY_OF_BIRTH").parentElement.parentElement.style["display"] = "inline";
                    document.all("PLACE_OF_BIRTH").parentElement.parentElement.style["display"] = "inline";
                    document.all("ACCOUNT_TYPE").parentElement.parentElement.style["display"] = "inline";
                    document.all("ACCOUNT_HOLDER_TYPE_FLAG").parentElement.parentElement.style["display"] = "none";
                    document.all("ACCT_HOLDER_TYPE").parentElement.parentElement.style["display"] = "none";
                    document.all("CONSTITUTION_TYPE").parentElement.parentElement.style["display"] = "inline";

                    document.all("COUNTRY_OF_RESIDENCE").parentElement.parentElement.style["display"] = "none";
                    document.all("UNIQUE_IDENTIFICATION_TYPE").parentElement.parentElement.style["display"] = "none";
                    document.all("TIN").parentElement.parentElement.style["display"] = "none";
                    document.all("TIN_COUNTRY").parentElement.parentElement.style["display"] = "none";

                    document.all("RESIDENTIAL_STATUS").parentElement.parentElement.style["display"] = "inline";
                    document.all("FatherSpouseFlag").style["display"] = "inline";
                    document.all("Juri_Add").style["display"] = "inline";

                    document.all("PLACE_OF_DECLARATION").parentElement.parentElement.style["display"] = "inline";
                    document.all("ORGANISATION_CODE").parentElement.parentElement.style["display"] = "inline";
                    document.all("PERM_FORN_ADD_DISTIRCT").parentElement.parentElement.style["display"] = "inline";
                    document.all("CORR_ADD_DISTIRCT").parentElement.parentElement.style["display"] = "inline";
                    document.all("IPV_OFFICER_CODE").parentElement.parentElement.style["display"] = "inline";
                    document.all("DOCUMENT_RECIECVED").parentElement.parentElement.style["display"] = "inline";

                    document.all("APPLICANT_TIN").parentElement.parentElement.style["display"] = "none";
                    document.all("APPLICANT_GST").parentElement.parentElement.style["display"] = "none";

                    

                }

                else {

                    document.all("APPLICANT_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("APPLICANT_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("APPLICANT_LAST_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("HideShowAdd").style["display"] = "none";
                    document.all("HideShowCorrAdd").style["display"] = "none";
                    //  document.all("FATHER_SPOUSE_FLAG").parentElement.parentElement.style["display"] = "none";
                    document.all("FATHER_SPOUSE_PREFIX").parentElement.parentElement.style["display"] = "none";
                    document.all("FATHER_SPOUSE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("FATHER_SPOUSE_LAST_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("Applicant_Mother_Name_Prefix").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_LAST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_FULL_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("MAIDEN_NAME_PREFIX").parentElement.parentElement.style["display"] = "none";
                    document.all("MAIDEN_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MAIDEN_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MAIDEN_FULL_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MAIDEN_LAST_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("COUNTRY_OF_BIRTH").parentElement.parentElement.style["display"] = "none";
                    document.all("PLACE_OF_BIRTH").parentElement.parentElement.style["display"] = "none";
                    document.all("ACCOUNT_TYPE").parentElement.parentElement.style["display"] = "none";
                    document.all("ACCOUNT_HOLDER_TYPE_FLAG").parentElement.parentElement.style["display"] = "inline";
                    document.all("ACCT_HOLDER_TYPE").parentElement.parentElement.style["display"] = "inline";
                    document.all("CONSTITUTION_TYPE").parentElement.parentElement.style["display"] = "inline";
                    document.all("IMAGE_TYPE1").parentElement.parentElement.style["display"] = "inline";
                    document.all("COUNTRY_OF_RESIDENCE").parentElement.parentElement.style["display"] = "inline";
                    document.all("UNIQUE_IDENTIFICATION_TYPE").parentElement.parentElement.style["display"] = "inline";
                    document.all("TIN").parentElement.parentElement.style["display"] = "inline";
                    document.all("TIN_COUNTRY").parentElement.parentElement.style["display"] = "inline";
                    document.all("RESIDENTIAL_STATUS").parentElement.parentElement.style["display"] = "none";
                    document.all("RISK_CATEGORY").parentElement.parentElement.style["display"] = "none";
                    // document.all("FatherSpouseFlag").parentElement.parentElement.style["display"] = "none";
                    document.all("FatherSpouseFlag").style["display"] = "none";
                    document.all("Juri_Add").style["display"] = "inline";

                    document.all("PLACE_OF_DECLARATION").parentElement.parentElement.style["display"] = "inline";
                    document.all("ORGANISATION_CODE").parentElement.parentElement.style["display"] = "inline";
                    // document.all("RECEIVED_NOTARY").parentElement.parentElement.style["display"] = "inline";
                    document.all("PERM_FORN_ADD_DISTIRCT").parentElement.parentElement.style["display"] = "inline";
                    document.all("CORR_ADD_DISTIRCT").parentElement.parentElement.style["display"] = "inline";
                    document.all("IPV_OFFICER_CODE").parentElement.parentElement.style["display"] = "inline";
                    document.all("DOCUMENT_RECIECVED").parentElement.parentElement.style["display"] = "inline";

                    document.all("APPLICANT_TIN").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_GST").parentElement.parentElement.style["display"] = "inline";

                }
            }

            if (document.all("KRA_CODE").value == 1 || document.all("KRA_CODE").value == 2) {
                document.all("APPLICANT_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("APPLICANT_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("APPLICANT_LAST_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("HideShowAdd").style["display"] = "none";
                document.all("HideShowCorrAdd").style["display"] = "none";
                //document.all("FATHER_SPOUSE_FLAG").parentElement.parentElement.style["display"] = "inline";
                document.all("FATHER_SPOUSE_PREFIX").parentElement.parentElement.style["display"] = "none";
                document.all("FATHER_SPOUSE_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("FATHER_SPOUSE_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("FATHER_SPOUSE_LAST_NAME").parentElement.parentElement.style["display"] = "none";
                ////////////////
                //  document.all("FatherSpouseFlag").parentElement.parentElement.style["display"] = "none";
                document.all("PLACE_OF_DECLARATION").parentElement.parentElement.style["display"] = "none";
                document.all("RISK_CATEGORY").parentElement.parentElement.style["display"] = "none";
                document.all("ORGANISATION_CODE").parentElement.parentElement.style["display"] = "none";

                document.all("FatherSpouseFlag").style["display"] = "none";
                document.all("Applicant_Mother_Name_Prefix").parentElement.parentElement.style["display"] = "none";
                document.all("MOTHER_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("MOTHER_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("MOTHER_LAST_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("MOTHER_FULL_NAME").parentElement.parentElement.style["display"] = "none";

                document.all("MAIDEN_NAME_PREFIX").parentElement.parentElement.style["display"] = "none";
                document.all("MAIDEN_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("MAIDEN_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("MAIDEN_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("MAIDEN_FULL_NAME").parentElement.parentElement.style["display"] = "none";
                document.all("MAIDEN_LAST_NAME").parentElement.parentElement.style["display"] = "none";

                document.all("COUNTRY_OF_BIRTH").parentElement.parentElement.style["display"] = "none";
                document.all("PLACE_OF_BIRTH").parentElement.parentElement.style["display"] = "none";
                document.all("ACCOUNT_HOLDER_TYPE_FLAG").parentElement.parentElement.style["display"] = "none";
                document.all("ACCT_HOLDER_TYPE").parentElement.parentElement.style["display"] = "none";
                document.all("ACCOUNT_TYPE").parentElement.parentElement.style["display"] = "none";

                document.all("COUNTRY_OF_RESIDENCE").parentElement.parentElement.style["display"] = "none";
                document.all("UNIQUE_IDENTIFICATION_TYPE").parentElement.parentElement.style["display"] = "none";
                document.all("TIN").parentElement.parentElement.style["display"] = "none";
                document.all("TIN_COUNTRY").parentElement.parentElement.style["display"] = "none";
                document.all("RESIDENTIAL_STATUS").parentElement.parentElement.style["display"] = "none";
                // document.all("RECEIVED_NOTARY").parentElement.parentElement.style["display"] = "none";
                document.all("Juri_Add").style["display"] = "none";
                document.all("PERM_FORN_ADD_DISTIRCT").parentElement.parentElement.style["display"] = "none";
                document.all("CORR_ADD_DISTIRCT").parentElement.parentElement.style["display"] = "none";
                document.all("IPV_OFFICER_CODE").parentElement.parentElement.style["display"] = "none";
                document.all("FORM60").parentElement.parentElement.style["display"] = "none";
                document.all("DOCUMENT_RECIECVED").parentElement.parentElement.style["display"] = "none";

                document.all("APPLICANT_TIN").parentElement.parentElement.style["display"] = "none";
                document.all("APPLICANT_GST").parentElement.parentElement.style["display"] = "none";


            }
            if (document.all("KRA_CODE").value == 1 || document.all("KRA_CODE").value == 2) {
                if (document.all("ENTITY_TYPE").value == "N") {
                    document.all("ID_PROOF").parentElement.parentElement.style["display"] = "none";
                    document.all("UID_DID").parentElement.parentElement.style["display"] = "none";
                    document.all("RESIDENTIAL_STATUS_PROOF").parentElement.parentElement.style["display"] = "none";
                    document.all("COUNTRY_OF_INCORPORATION").parentElement.parentElement.style["display"] = "none";
                    document.all("COUNTRY_OF_RESIDENCE").parentElement.parentElement.style["display"] = "none";
                    document.all("UNIQUE_IDENTIFICATION_TYPE").parentElement.parentElement.style["display"] = "none";
                    document.all("TIN").parentElement.parentElement.style["display"] = "none";
                    document.all("TIN_COUNTRY").parentElement.parentElement.style["display"] = "none";
                    document.all("Juri_Add").style["display"] = "none";

                    document.all("APPLICANT_TIN").parentElement.parentElement.style["display"] = "none";
                    document.all("APPLICANT_GST").parentElement.parentElement.style["display"] = "none";
                }
            }

            // End 30-01-2017
            //End
            //kajal
            //if (document.all("KRA_CODE").value == 3) {
            //    if (xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA")) {
            //        var KRANode = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA");

            //        debugger;
            //        for (var i = 0; i < KRANode.childNodes.length; i++) {
            //            if (KRANode.childNodes[i].tagName == "CORR_STATE") {
            //                if (KRANode.childNodes[i].text != "" || KRANode.childNodes[i].text != null) {
            //                    document.getElementById("CORR_STATE").value = KRANode.childNodes[i].text;
            //                } else {
            //                    document.all("CORR_STATE").value = "MH";
            //                }
            //            }
            //            if (KRANode.childNodes[i].tagName == "CORR_COUNTRY") {
            //                if (KRANode.childNodes[i].text != "" || KRANode.childNodes[i].text != null) {
            //                    document.getElementById("CORR_COUNTRY").value = KRANode.childNodes[i].text;
            //                } else {
            //                    document.all('CORR_COUNTRY').value = 'IN';
            //                }
            //            }
            //            if (KRANode.childNodes[i].tagName == "PERM_FORN_COUNTRY") {
            //                if (KRANode.childNodes[i].text != "" || KRANode.childNodes[i].text != null) {
            //                    document.getElementById("PERM_FORN_COUNTRY").value = KRANode.childNodes[i].text;
            //                } else {
            //                    document.all('PERM_FORN_COUNTRY').value = 'IN';
            //                }
            //            }
            //        }
            //    }
            //}
            //end

            //To hide Marital Status in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("MARITAL_STATUS").parentElement.parentElement.style["display"] = "none";
            }
            //To hide NATIONALITY in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("NATIONALITY_FLAG").parentElement.parentElement.style["display"] = "none";
            }
            //To hide Residential Status in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("RESIDENTIAL_STATUS").parentElement.parentElement.style["display"] = "none";
            }
            //To hide Residential Status proof in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("RESIDENTIAL_STATUS_PROOF").parentElement.parentElement.style["display"] = "none";
            }
            //To hide Occupation details in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("OCCUPATION").parentElement.parentElement.style["display"] = "none";
            }
            //To hide JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG in turn will keep all Jurisdiction address fields disabled in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG").parentElement.parentElement.style["display"] = "none";
            }
            //To hide Permenant Addr Expiry date in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").disabled = true;
            }
            //To hide Correspodance Addr Expiry date in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("CORR_ADD_PROOF_REF_EXPIRY").disabled = true;
            }
            //To hide fax in case of ckyc individual
            if (EntityType == 1 && KRACode == 3) {
                document.all("FAX_TEL_ISD").parentElement.parentElement.style["display"] = "none";
            }
            //hide/show doc rcvd ddl for Applicant details tab
            var selectAppDOCRcvd = document.getElementById("DOCUMENT_RECIECVED");
            if (KRACode == 3 && EntityType == 2) {
                while (selectAppDOCRcvd.options.length > 0) {
                    selectAppDOCRcvd.remove(0);
                }
                selectAppDOCRcvd.add(new Option('Certified Copies', '01'));
                selectAppDOCRcvd.add(new Option('Equivalent e-document', '02'));
            } else {
                while (selectAppDOCRcvd.options.length > 0) {
                    selectAppDOCRcvd.remove(0);
                }
                selectAppDOCRcvd.add(new Option('Certified Copies', '01'));
                selectAppDOCRcvd.add(new Option('E-KYC data received from UIDAI', '02'));
                selectAppDOCRcvd.add(new Option('Data received from offline verification', '03'));
                selectAppDOCRcvd.add(new Option('Digital KYC process', '04'));
                selectAppDOCRcvd.add(new Option('Equivalent e-document', '05'));
                selectAppDOCRcvd.add(new Option('Video-based KYC', '06'));
            }
            //hide/show Document rcdv ddl for Related person tab
            var selectDOCRcvd = document.getElementById("REL_PER_DOCUMENT_RECIECVED");
            if (KRACode == 3 && EntityType == 2) {
                while (selectDOCRcvd.options.length > 0) {
                    selectDOCRcvd.remove(0);
                }
                selectDOCRcvd.add(new Option('Certified Copies', '01'));
                selectDOCRcvd.add(new Option('Equivalent e-document', '02'));
            } else {
                while (selectDOCRcvd.options.length > 0) {
                    selectDOCRcvd.remove(0);
                }
                selectDOCRcvd.add(new Option('Certified Copies', '01'));
                selectDOCRcvd.add(new Option('E-KYC data received from UIDAI', '02'));
                selectDOCRcvd.add(new Option('Data received from offline verification', '03'));
                selectDOCRcvd.add(new Option('Digital KYC process', '04'));
                selectDOCRcvd.add(new Option('Equivalent e-document', '05'));
                selectDOCRcvd.add(new Option('Video-based KYC', '06'));
            }
            if (KRACode == 3 && EntityType == 2) {
                document.all("HideShowMobile2").style["display"] = "inline";
                document.all("HideShowEmail2").style["display"] = "inline";
            } else {
                document.all("HideShowMobile2").style["display"] = "none";
                document.all("HideShowEmail2").style["display"] = "none";
            }
            /* ManojK | 10th June 2026 | CKYC File format changes starts*/
            if (KRACode == 3 && EntityType == 1 && ConstitutionType == 1) {
                document.all("DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "inline";
                document.all("IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "inline";
                document.all("IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "inline";
                document.all("UDID_NUMBER").parentElement.parentElement.style["display"] = "inline";
                document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "inline";
                document.all("REL_IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "inline";
                document.all("REL_IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "inline";
                document.all("REL_UDID_NUMBER").parentElement.parentElement.style["display"] = "inline";

            }
            else {
                document.all("DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "none";
                document.all("IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "none";
                document.all("IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "none";
                document.all("UDID_NUMBER").parentElement.parentElement.style["display"] = "none";
                document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "none";
                document.all("REL_IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "none";
                document.all("REL_IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "none";
                document.all("REL_UDID_NUMBER").parentElement.parentElement.style["display"] = "none";
            }
            /* ManojK | 10th June 2026 | CKYC File format changes ends*/

            fnSetControlSpans();
            enableDisableExpiryDetails();
            enableDisableIPVDetail();
        }
        function fnSetControlSpans() {
            var xmlDOMControl = new ActiveXObject("Microsoft.XMLDOM");
            if (!xmlDOMControl.loadXML(document.all("xmlKYCContrlSpans").innerHTML)) {
                var Err = "XML string incorrect ";
                alert(Err);
                return;
            }

            var EntityType = document.all("ENTITY_TYPE").value;
            var KRACode = document.all("KRA_CODE").value;

            var nodes = xmlDOMControl.getElementsByTagName("CONTROL");
            for (var i = 0; i < nodes.length; i++) {
                var fldName = nodes.item(i).attributes.item(0).text;
                var KRACatg = nodes.item(i).attributes.item(1).text;
                var Entity = nodes.item(i).attributes.item(2).text;
                var mlstCtrlName = document.getElementById(fldName);
                if (mlstCtrlName == null) {
                    alert("mlstCtrlName is null : " + fldName + " : " + masterName);
                    InvalidCtrlName = InvalidCtrlName + " ,  " + fldName;
                }
                else {
                    if (((Entity == EntityType && KRACatg == 0)) || ((Entity == "IN" && KRACatg == KRACode) || (Entity == "IN" && KRACatg == KRACode))) {
                        mlstCtrlName.style["display"] = "none";
                    }
                    else {
                        mlstCtrlName.style["display"] = "inline";
                    }
                }
            }
            if (KRACode == "2")
                document.all("spnGROSS_ANNUAL_INCOME").style["display"] = "inline";
            else
                document.all("spnGROSS_ANNUAL_INCOME").style["display"] = "none";

            if (EntityType == "N" && KRACode == "2")
                document.all("spnIPV_PERFORMED").style["display"] = "none";

            if (KRACode == "3")
                document.all("spnplaceofdeclaration").style["display"] = "inline";
            else
                document.all("spnplaceofdeclaration").style["display"] = "none";
        }
        function hideshowother() {

            var ConstitutionType = document.all("CONSTITUTION_TYPE").value;

            if (ConstitutionType == "R") {
                document.all("trReason").style["display"] = "inline";
            }
            else {
                document.all("trReason").style["display"] = "none";
                document.all("CONSTITUTION_TYPE_OTHERS").value = "";
            }
        }

        function HideShowconstitutionType() {


            hideshowother();
            var KRACode = document.all("KRA_CODE").value;
            var EntityType = document.all("ENTITY_TYPE").value;
            if (KRACode == "3") {
                if (document.all("CONSTITUTION_TYPE").value == 01) {
                    document.all("APPLICANT_FIRST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_LAST_NAME").parentElement.parentElement.style["display"] = "inline";

                    //document.all("FATHER_SPOUSE_FLAG").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_PREFIX").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("FATHER_SPOUSE_LAST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("IMAGE_TYPE1").parentElement.parentElement.style["display"] = "inline";
                    document.all("Applicant_Mother_Name_Prefix").parentElement.parentElement.style["display"] = "inline";
                    document.all("MOTHER_FIRST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MOTHER_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MOTHER_LAST_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MOTHER_FULL_NAME").parentElement.parentElement.style["display"] = "inline";

                    document.all("MAIDEN_NAME_PREFIX").parentElement.parentElement.style["display"] = "inline";
                    document.all("MAIDEN_FIRST_NAME").parentElement.parentElement.style["display"] = "inline";

                    document.all("MAIDEN_MIDDLE_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MAIDEN_FULL_NAME").parentElement.parentElement.style["display"] = "inline";
                    document.all("MAIDEN_LAST_NAME").parentElement.parentElement.style["display"] = "inline";

                    document.all("COUNTRY_OF_BIRTH").parentElement.parentElement.style["display"] = "inline";
                    document.all("PLACE_OF_BIRTH").parentElement.parentElement.style["display"] = "inline";
                    document.all("ACCOUNT_TYPE").parentElement.parentElement.style["display"] = "inline";
                    document.all("ACCOUNT_HOLDER_TYPE_FLAG").parentElement.parentElement.style["display"] = "none";
                    document.all("ACCT_HOLDER_TYPE").parentElement.parentElement.style["display"] = "none";
                    document.all("CONSTITUTION_TYPE").parentElement.parentElement.style["display"] = "inline";

                    document.all("COUNTRY_OF_RESIDENCE").parentElement.parentElement.style["display"] = "none";
                    document.all("UNIQUE_IDENTIFICATION_TYPE").parentElement.parentElement.style["display"] = "none";
                    document.all("TIN").parentElement.parentElement.style["display"] = "none";
                    document.all("TIN_COUNTRY").parentElement.parentElement.style["display"] = "none";
                    //document.all("RESIDENTIAL_STATUS").parentElement.parentElement.style["display"] = "inline";
                    document.all("RISK_CATEGORY").parentElement.parentElement.style["display"] = "inline";
                    // document.all("FatherSpouseFlag").parentElement.parentElement.style["display"] = "inline";
                    document.all("FatherSpouseFlag").style["display"] = "inline";
                    document.all("FORM60").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_TIN").parentElement.parentElement.style["display"] = "none";
                    document.all("APPLICANT_GST").parentElement.parentElement.style["display"] = "none";

                    if (EntityType == "1" || EntityType == "I") {
                        document.all("DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "inline";
                        document.all("IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "inline";
                        document.all("IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "inline";
                        document.all("UDID_NUMBER").parentElement.parentElement.style["display"] = "inline";
                        document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "inline";
                        document.all("REL_IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "inline";
                        document.all("REL_IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "inline";
                        document.all("REL_UDID_NUMBER").parentElement.parentElement.style["display"] = "inline";
                    }
                    
                }
                if (document.all("CONSTITUTION_TYPE").value != 01) {
                    document.all("APPLICANT_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("APPLICANT_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("APPLICANT_LAST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("IMAGE_TYPE1").parentElement.parentElement.style["display"] = "inline";

                    //    document.all("FATHER_SPOUSE_FLAG").parentElement.parentElement.style["display"] = "none";
                    document.all("FATHER_SPOUSE_PREFIX").parentElement.parentElement.style["display"] = "none";
                    document.all("FATHER_SPOUSE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("FATHER_SPOUSE_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("FATHER_SPOUSE_LAST_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("Applicant_Mother_Name_Prefix").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_FIRST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_LAST_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MOTHER_FULL_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("MAIDEN_NAME_PREFIX").parentElement.parentElement.style["display"] = "none";
                    document.all("MAIDEN_FIRST_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("MAIDEN_MIDDLE_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MAIDEN_FULL_NAME").parentElement.parentElement.style["display"] = "none";
                    document.all("MAIDEN_LAST_NAME").parentElement.parentElement.style["display"] = "none";

                    document.all("COUNTRY_OF_BIRTH").parentElement.parentElement.style["display"] = "none";
                    document.all("PLACE_OF_BIRTH").parentElement.parentElement.style["display"] = "none";
                    document.all("ACCOUNT_TYPE").parentElement.parentElement.style["display"] = "none";
                    document.all("ACCOUNT_HOLDER_TYPE_FLAG").parentElement.parentElement.style["display"] = "inline";
                    document.all("ACCT_HOLDER_TYPE").parentElement.parentElement.style["display"] = "inline";
                    document.all("CONSTITUTION_TYPE").parentElement.parentElement.style["display"] = "inline";

                    document.all("COUNTRY_OF_RESIDENCE").parentElement.parentElement.style["display"] = "inline";
                    document.all("UNIQUE_IDENTIFICATION_TYPE").parentElement.parentElement.style["display"] = "inline";
                    document.all("TIN").parentElement.parentElement.style["display"] = "inline";
                    document.all("TIN_COUNTRY").parentElement.parentElement.style["display"] = "inline";
                    document.all("RESIDENTIAL_STATUS").parentElement.parentElement.style["display"] = "none";
                    document.all("RISK_CATEGORY").parentElement.parentElement.style["display"] = "none";
                    // document.all("FatherSpouseFlag").parentElement.parentElement.style["display"] = "none";
                    document.all("FatherSpouseFlag").style["display"] = "none";
                    document.all("FORM60").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_TIN").parentElement.parentElement.style["display"] = "inline";
                    document.all("APPLICANT_GST").parentElement.parentElement.style["display"] = "inline";
                    if (EntityType == "1" || EntityType == "I")
                    {
                        document.all("DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "none";
                        document.all("IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "none";
                        document.all("IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "none";
                        document.all("UDID_NUMBER").parentElement.parentElement.style["display"] = "none";
                        document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").parentElement.parentElement.style["display"] = "none";
                        document.all("REL_IMPAIRMENT_TYPE").parentElement.parentElement.style["display"] = "none";
                        document.all("REL_IMPAIRMENT_PERCENTAGE").parentElement.parentElement.style["display"] = "none";
                        document.all("REL_UDID_NUMBER").parentElement.parentElement.style["display"] = "none";
                    }
                }
            }


        }
        function MakeReadOnlyWriteOnly() {//document.all('hdnMode').value='View';
            if (document.all('hdnFormAction').value == 'VIEW' || document.all('hdnFormAction').value == 'CANCEL' || document.all('hdnFormAction').value == 'RELEASE' || document.all('hdnFormAction').value == 'REJECT') {
                //To disable master controls  
                var nodes = xmlDOMKRAMasters.getElementsByTagName("FIELDMASTERMAP");
                for (var i = 0; i < nodes.length; i++)//loop is created to find all the control names present
                {
                    try {
                        var fldName = nodes.item(i).attributes.item(0).text;
                        document.getElementById(fldName).disabled = true;
                    }
                    catch (e) { }
                }
                //To disable Holder info's other controls   
                if (xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA")) {
                    var nodes = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA");
                    for (var i = 0; i < nodes.childNodes.length; i++)//loop is created to find all the control names present
                    {
                        try {
                            var fldName = nodes.childNodes.item(i).tagName;
                            document.getElementById(fldName).disabled = true;
                        }
                        catch (e1) { }
                    }
                }
                //To disable Signatory info's other controls   
                if (xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA1"))//for Non-Indivdual case only
                {
                    var nodes = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA1");
                    for (var i = 0; i < nodes.childNodes.length; i++)//loop is created to find all the control names present
                    {
                        try {//alert(nodes.childNodes.item(i).tagName);
                            var fldName = nodes.childNodes.item(i).tagName;
                            document.getElementById(fldName).disabled = true;
                        }
                        catch (e1) { }
                    }
                }
                document.all("cmdNew").disabled = true;
                document.all("cmdSave").disabled = true;
                document.all("cmdClear").disabled = true;
                document.all("cmdDelete").disabled = true;
                document.all("imgFile").disabled = true;
                document.all("Upload").disabled = true;

                document.all("btnDelete").disabled = true;
                document.all("btnReset").disabled = true;
                document.all("RESIDENTIAL_STATUS_PROOF").disabled = true;
                document.all("PAN_EXEMPTION_PROOF").disabled = true;

                //to disable all controls whose type is text and checkbox and dropdown
                for (var i = 0; i < document.KRAform.elements.length; i++) {
                    if (document.KRAform.elements[i].type == "text" || document.KRAform.elements[i].type == "checkbox" || document.KRAform.elements[i].type == "select-one" || document.KRAform.elements[i].type == "radio") {
                        document.KRAform.elements[i].disabled = true;
                    }

                }

            }

        }
        function clearHolderInfo() {
            document.all("PAN").value = '';
            document.all("KRA_CODE").selectedIndex = 0;
            document.all("ENTITY_TYPE").selectedIndex = 0;
            document.all("APPLICATION_NO").value = '';
            document.all("DATE_OF_APPLICATION").value = 'dd/mm/yyyy';
            document.all("HOLDER_NAME").value = '';
            document.all("PAN_EXEMPTION_FLAG").selectedIndex = 0;
            document.all("PAN_EXEMPTION_CATEGORY").selectedIndex = 0;
            document.all("PAN_EXEMPTION_PROOF").selectedIndex = 0;
            document.all("ENTITY_STATUS").selectedIndex = 0;
            document.all("ENTITY_STATUS_OTHERS").value = '';
            document.all("RESIDENTIAL_STATUS_PROOF").selectedIndex = 0;
            document.all("HOLDER_FATHER_NAME").value = '';
            document.all("GENDER").selectedIndex = 0;
            document.all("MARITAL_STATUS").selectedIndex = 0;
            document.all("DATE_OF_BIRTH").value = 'dd/mm/yyyy';
            document.all("DATE_OF_COMMENCEMENT").value = 'dd/mm/yyyy';
            document.all("NATIONALITY_FLAG").selectedIndex = 0;
            document.all("NATIONALITY").value = '';
            document.all("UID_DID").value = '';
            document.all("ID_PROOF").selectedIndex = 0;
            document.all("ID_PROOF_OTHERS").value = '';
            document.all("CORR_ADD_PROOF").selectedIndex = 0;
            document.all("CORR_ADD_PROOF_OTHERS").value = '';
            document.all("CORR_ADD_PROOF_REF").value = '';
            document.all("CORR_ADD_PROOF_REF_EXPIRY").value = 'dd/mm/yyyy';
            document.all("CORR_ADDRESS_1").value = '';
            document.all("CORR_ADDRESS_2").value = '';
            document.all("CORR_ADDRESS_3").value = '';
            document.all("CORR_CITY").value = '';
            document.all("CORR_COUNTRY").selectedIndex = 0;
            document.all("CORR_COUNTRY_OTHERS").value = '';
            document.all("CORR_PIN").value = '';
            document.all("CORR_STATE").selectedIndex = 0;
            document.all("CORR_STATE_OTHERS").value = '';
            document.all("RES_TEL_ISD").value = '';
            document.all("RES_TEL_NO").value = '';
            document.all("RES_TEL_STD").value = '';
            document.all("OFF_TEL_ISD").value = '';
            document.all("OFF_TEL_NO").value = '';
            document.all("OFF_TEL_STD").value = '';
            document.all("MOB_TEL_ISD").value = '';
            document.all("MOB_TEL_NO").value = '';
            document.all("FAX_TEL_ISD").value = '';
            document.all("FAX_TEL_NO").value = '';
            document.all("FAX_TEL_STD").value = '';
            document.all("GROSS_ANNUAL_INCOME").selectedIndex = 0;
            document.all("HOLDER_EMAIL_ID").value = '';
            document.all("IPV_DATE").value = 'dd/mm/yyyy';
            document.all("IPV_PERFORMED").selectedIndex = 0;
            document.all("NETWORTH").value = '';
            document.all("NETWORTH_DATE").value = 'dd/mm/yyyy';
            document.all("OCCUPATION").selectedIndex = 0;
            document.all("OCCUPATION_OTHERS").value = '';
            document.all("PERM_FORN_ADD_PROOF").selectedIndex = 0;
            document.all("PERM_FORN_ADD_PROOF_OTHERS").value = '';
            document.all("PERM_FORN_ADD_PROOF_REF").value = '';
            document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").value = 'dd/mm/yyyy';
            document.all("PERM_FORN_ADD_SAME_AS_CORR").checked = false;
            document.all("CORR_ADD_SAME_AS_PERM").checked = false;
            document.all("PERM_FORN_ADDRESS_1").value = '';
            document.all("PERM_FORN_ADDRESS_2").value = '';
            document.all("PERM_FORN_ADDRESS_3").value = '';
            document.all("PERM_FORN_CITY").value = '';
            document.all("PERM_FORN_PIN").value = '';
            document.all("PERM_FORN_STATE").selectedIndex = 0;
            document.all("PERM_FORN_STATE_OTHERS").value = '';
            document.all("PERM_FORN_COUNTRY").selectedIndex = 0;
            document.all("PERM_FORN_ADD_COUNTRY_OTHERS").value = '';
            document.all("PLACE_OF_INCORPORATION").value = '';
            document.all("POLITICAL_CONNECTION").selectedIndex = 0;
            document.all("RECEIVED_SELF_CERTIFIED_COPIES").checked = false;
            document.all("RECEIVED_NOTARY").checked = false;
            document.all("RECEIVED_TRUE_COPIES").checked = false;
            document.all("OTHER_INFO_FLAG").selectedIndex = 0;
            document.all("REL_PER_DOB").value = 'dd/mm/yyyy';
            document.all("REL_PER_DATE_OF_DECLARATION").value = 'dd/mm/yyyy';
            document.all("REL_PER_KYC_VERIFICATION_DATE").value = 'dd/mm/yyyy';
            document.all("REL_PER_PASSPORT_EXPIRYDATE").value = 'dd/mm/yyyy';
            document.all("REL_PER_DRIVING_LICENSE_EXPIRYDATE").value = 'dd/mm/yyyy';
            document.all("REL_PER_PLACE_OF_DECLARATION").value = '';
            document.all("REL_PER_DOCUMENT_RECIECVED").value = '';
            document.all("REL_PER_PAN_CARD").value = '';
            document.all("REL_PER_VOTER_ID").value = '';
            document.all("REL_PER_PASSPORT_NUMBER").value = '';
            document.all("REL_PER_DRIVING_LICENSE").value = '';
            document.all("REL_PER_UID").value = '';
            document.all("REL_PER_NREGA_JOBCARD").value = '';
            document.all("REL_PER_OTHERS_NAME").value = '';
            document.all("REL_PER_OTHER_IDENTIFICATION_NUMBER").value = '';
            document.all("FORM60").checked = false;
            document.all("EMAIL_ID_2").value = '';
            document.all("ISD_2").value = '';
            document.all("MOBILE_NO_2").value = '';
            document.all("DOCUMENT_RECIECVED").selectedIndex = 0;

            /*document.all("DIFFERENTLY_ABLED_FLAG_YES").checked = false;
            document.all("IMPAIRMENT_TYPE").selectedIndex = 0;
            document.all("IMPAIRMENT_PERCENTAGE")..value = '';
            document.all("UDID_NUMBER").value = '';
            document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").checked = false;
            document.all("REL_IMPAIRMENT_TYPE").selectedIndex = 0;
            document.all("REL_IMPAIRMENT_PERCENTAGE").value = '';
            document.all("REL_UDID_NUMBER").value = '';*/

        }
        function clearSignatoryDetails() {
            document.all("hdn_SERIAL_NO").value = 0;
            document.all("SIGNATORY_NAME").value = '';
            document.all("SIGNATORY_UID_DID").value = '';
            document.all("SIGNATORY_UID").value = '';
            document.all("RELATION_WITH_APPLICANT").selectedIndex = 0;
            document.all("RELATION_WITH_APPLICANT_OTHERS").value = '';
            document.all("SIGNATORY_PAN").value = '';
            document.all("SIGNATORY_POLITICAL_CONNECTION").selectedIndex = 0;
            document.all("PERM_ADDRESS_LINE_1").value = '';
            document.all("PERM_ADDRESS_LINE_2").value = '';
            document.all("PERM_ADDRESS_LINE_3").value = '';
            document.all("PERM_CITY").value = '';
            document.all("PERM_PIN").value = '';
            document.all("PERM_STATE").selectedIndex = 0;
            document.all("PERM_STATE_OTHERS").value = '';
            document.all("PERM_COUNTRY").selectedIndex = 0;
            document.all("PERM_COUNTRY_OTHERS").value = '';
            document.all("SIGNATORY_PAN_EXEMPTION_PROOF").selectedIndex = 0;
            document.all("SIGNATORY_PAN_EXEMPTION_PROOF").disabled = false;

            document.all("cmdSave").innerText = "Save";
            document.all("hdnIsSaveOrUpdateSignatory").value = "Save";

            if (document.all("cmdDelete"))
                document.all("cmdDelete").style.display = "none";



        }
        function ManageNewButton() {
            if (confirm('Do you want to clear the form for new entry, Changes will be lost?')) {
                clearHolderInfo();
                document.all('hdnFormAction').value = "";
                return true;
            }
            else {
                return false;
            }
        }
        function DeleteImage() {
            if (confirm('Are you sure you want to delete Image ?')) {
                return true;
            }
            else {
                return false;
            }
        }

        // function to validate email id
        function ValidateEmailId(Ctrl, sEmailId) {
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

        function chkAdd_onkeydown() {
            document.all('PERM_FORN_ADD_SAME_AS_CORR').checked = false;
            document.all('CORR_ADD_SAME_AS_PERM').checked = false;
        }

        function fnClearCheckBoxes(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                if ((e.name == "CORR_ADDRESS_1")
                    || (e.name == "CORR_ADDRESS_2")
                    || (e.name == "CORR_ADDRESS_3")
                    || (e.name == "CORR_CITY")
                    || (e.name == "CORR_PIN")
                    || (e.name == "CORR_ADD_PROOF_REF")
                    || (e.name == "PERM_FORN_ADDRESS_1")
                    || (e.name == "PERM_FORN_ADDRESS_2")
                    || (e.name == "PERM_FORN_ADDRESS_3")
                    || (e.name == "PERM_FORN_CITY")
                    || (e.name == "PERM_FORN_PIN")
                    || (e.name == "PERM_FORN_ADD_PROOF_REF")
                ) {
                    e.onkeydown = new Function("chkAdd_onkeydown();");
                    continue;
                }
            }
        }
        function addhandlers(f) {

            for (var i = 0; i < f.length; i++) {
                var e = f[i];

                //Date
                if ((e.name == "DATE_OF_APPLICATION")
                    || (e.name == "DATE_OF_BIRTH")
                    || (e.name == "DATE_OF_COMMENCEMENT")
                    || (e.name == "CORR_ADD_PROOF_REF_EXPIRY")
                    || (e.name == "PERM_FORN_ADD_PROOF_REF_EXPIRY")
                    || (e.name == "NETWORTH_DATE")
                    || (e.name == "IPV_DATE")
                    || (e.name == "DATE_OF_DECLARATION")
                    || (e.name == "CLIENT_ACTIVATION_DATE")
                    || (e.name == "CLIENT_UPDATION_DATE")
                    || (e.name == "DOC_RECEIPT_DATE_AT_KRA")
                    || (e.name == "REL_PER_DOB")
                    || (e.name == "ID_EXPIRY_DATE1")
                    || (e.name == "ID_EXPIRY_DATE2")
                    || (e.name == "ID_EXPIRY_DATE3")
                    || (e.name == "ID_EXPIRY_DATE4")
                    || (e.name == "ID_EXPIRY_DATE5")
                    || (e.name == "REL_PER_DATE_OF_DECLARATION")
                    || (e.name == "REL_PER_KYC_VERIFICATION_DATE")
                    || (e.name == "REL_PER_PASSPORT_EXPIRYDATE")
                    || (e.name == "REL_PER_DRIVING_LICENSE_EXPIRYDATE")




                ) {
                    //e.onkeypress = new Function ("eventHandler('DATE','')") ;		
                    e.onkeydown = new Function("date_onkeydown();");
                    continue;
                }
                //Numbers         
                else if (
                    (e.name == "CORR_PIN")
                    || (e.name == "RES_TEL_ISD")
                    || (e.name == "RES_TEL_NO")
                    || (e.name == "RES_TEL_STD")
                    || (e.name == "OFF_TEL_ISD")
                    || (e.name == "OFF_TEL_NO")
                    || (e.name == "OFF_TEL_STD")
                    || (e.name == "MOB_TEL_ISD")
                    || (e.name == "ISD_2")
                    || (e.name == "MOB_TEL_NO")
                    || (e.name == "MOBILE_NO_2")
                    || (e.name == "FAX_TEL_ISD")
                    || (e.name == "FAX_TEL_NO")
                    || (e.name == "FAX_TEL_STD")
                    || (e.name == "PERM_FORN_PIN")
                    || (e.name == "PERM_PIN")
                    || (e.name == "NETWORTH")
                    || (e.name == "SIGNATORY_UID_DID")
                    || (e.name == "UID_DID")
                    || (e.name == "SIGNATORY_UID")
                    || (e.name == "JURISDICTION_ADDRESS_PIN")
                    || (e.name == "REL_PER_UID")
                    || (e.name == "REL_PER_DOCUMENT_RECIECVED" || e.name == "RESI_TEL_ISD"
                        || e.name == "RESI_TEL_NO"
                        || e.name == "OFFICE_TEL_ISD"
                        || e.name == "OFFICE_TEL_NO"
                        || e.name == "MOBILE_NO_ISD"
                        || e.name == "MOBILE_NO"
                        || e.name == "CURR_ADDRESS_PIN"
                        || e.name == "IMPAIRMENT_PERCENTAGE"
                        || e.name == "REL_IMPAIRMENT_PERCENTAGE"
                    )
                ) {

                    e.onkeypress = new Function("eventHandler('NUMBER','')");
                    continue;
                }
                //String mask
                else if ((e.name == "APPLICATION_NO")
                    || (e.name == "ID_PROOF_OTHERS")
                    || (e.name == "ENTITY_STATUS_OTHERS")
                    || (e.name == "NATIONALITY")

                    || (e.name == "CORR_ADD_PROOF_OTHERS")
                    || (e.name == "CORR_ADDRESS_1")
                    || (e.name == "CORR_ADDRESS_2")
                    || (e.name == "CORR_ADDRESS_3")
                    || (e.name == "CORR_CITY")
                    || (e.name == "CORR_COUNTRY_OTHERS")
                    || (e.name == "CORR_STATE_OTHERS")
                    || (e.name == "OCCUPATION_OTHERS")
                    || (e.name == "PERM_FORN_ADD_PROOF_OTHERS")
                    || (e.name == "PERM_FORN_ADD_PROOF_REF")
                    || (e.name == "PERM_FORN_ADDRESS_1")
                    || (e.name == "PERM_FORN_ADDRESS_2")
                    || (e.name == "PERM_FORN_ADDRESS_3")
                    || (e.name == "PERM_FORN_CITY")
                    || (e.name == "PERM_FORN_STATE_OTHERS")
                    || (e.name == "PERM_FORN_ADD_COUNTRY_OTHERS")
                    || (e.name == "PLACE_OF_INCORPORATION")
                    || (e.name == "SIGNATORY_NAME")
                    || (e.name == "PERM_ADDRESS_LINE_1")
                    || (e.name == "PERM_ADDRESS_LINE_2")
                    || (e.name == "PERM_ADDRESS_LINE_3")
                    || (e.name == "PERM_CITY")
                    || (e.name == "PERM_STATE_OTHERS")
                    || (e.name == "PERM_COUNTRY_OTHERS")
                    || (e.name == "JURISDICTION_ADDRESS_ADD1")
                    || (e.name == "JURISDICTION_ADDRESS_ADD2")
                    || (e.name == "JURISDICTION_ADDRESS_ADD3")
                    || (e.name == "JURISDICTION_ADDRESS_CITY")
                    || (e.name == "JURISDICTION_ADDRESS_PIN")
                    || (e.name == "JURISDICTION_ADDRESS_COUNTRY")
                    || (e.name == "JURISDICTION_ADDRESS_STATE")
                    || (e.name == "REL_PER_IPV_OFFICER_NAME")
                    || (e.name == "REL_PER_IPV_OFFICER_DESIGNATION")
                    || (e.name == "REL_PER_IPV_OFFICER_BRANCH")
                    || (e.name == "REL_PER_IPV_OFFICER_CODE")
                    || (e.name == "REL_PER_IPV_ORGANIZATION")
                    || (e.name == "CORR_ADD_DISTIRCT")
                    || (e.name == "PERM_FORN_ADD_DISTIRCT")

                ) {
                    e.onkeypress = new Function("eventHandler('STRING')");
                    continue;
                }
                //Pan Mask
                else if (e.name == "PAN" || (e.name == "SIGNATORY_PAN") || (e.name == "REL_PER_PAN_CARD")) {
                    e.onkeypress = new Function("eventHandler('PAN')");
                    continue;
                }
                //Email Mask
                else if (e.name == "EMAIL_ID") {
                    var genericMask = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";
                    e.onkeypress = new Function("eventHandler('EMAIL','" + genericMask + "');");
                    e.onblur = new Function("ValidateEmailId(document.all('EMAIL_ID'),document.all('EMAIL_ID').value)");
                    continue;
                }
                else if (e.name == "HOLDER_EMAIL_ID" || e.name == "EMAIL_ID") {
                    var genericMask = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";
                    e.onkeypress = new Function("eventHandler('EMAIL','" + genericMask + "');");
                    e.onblur = new Function("ValidateEmailId(document.all('HOLDER_EMAIL_ID'),document.all('HOLDER_EMAIL_ID').value)");
                    continue;
                }
                else if (e.name == "EMAIL_ID_2") {
                    var genericMask = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";
                    e.onkeypress = new Function("eventHandler('EMAIL','" + genericMask + "');");
                    e.onblur = new Function("ValidateEmailId(document.all('EMAIL_ID_2'),document.all('EMAIL_ID_2').value)");
                    continue;
                }

                //Name - Added By Chandni
                else if ((e.name == "APPLICANT_NAME_PREFIX")
                    || (e.name == "APPLICANT_FIRST_NAME")
                    || (e.name == "APPLICANT_MIDDLE_NAME")
                    || (e.name == "APPLICANT_LAST_NAME")
                    || (e.name == "HOLDER_NAME")

                    || (e.name == "MAIDEN_NAME_PREFIX")
                    || (e.name == "MAIDEN_FIRST_NAME")
                    || (e.name == "MAIDEN_MIDDLE_NAME")
                    || (e.name == "MAIDEN_LAST_NAME")
                    || (e.name == "MAIDEN_FULL_NAME")

                    || (e.name == "FATHER_SPOUSE_PREFIX")
                    || (e.name == "HOLDER_FATHER_NAME")
                    || (e.name == "FATHER_SPOUSE_NAME")
                    || (e.name == "FATHER_SPOUSE_MIDDLE_NAME")
                    || (e.name == "FATHER_SPOUSE_LAST_NAME")
                    || (e.name == "Applicant_Mother_Name_Prefix")

                    || (e.name == "MOTHER_FIRST_NAME")
                    || (e.name == "MOTHER_MIDDLE_NAME")
                    || (e.name == "MOTHER_LAST_NAME")
                    || (e.name == "MOTHER_FULL_NAME")

                    || (e.name == "REL_PER_PREFIX")
                    || (e.name == "REL_PER_FIRST_NAME")
                    || (e.name == "REL_PER_MIDDLE_NAME")
                    || (e.name == "REL_PER_LAST_NAME")

                    || (e.name == "ID_NUMBER1")
                    || (e.name == "ID_NUMBER2")
                    || (e.name == "ID_NUMBER3")
                    || (e.name == "ID_NUMBER4")
                    || (e.name == "ID_NUMBER5")

                    || (e.name == "REL_PER_PASSPORT_NUMBER")
                    || (e.name == "REL_PER_DRIVING_LICENSE")
                    || (e.name == "REL_PER_VOTER_ID")
                    || (e.name == "REL_PER_OTHERS_NAME")
                    || (e.name == "REL_PER_PLACE_OF_DECLARATION")
                    || (e.name == "REL_PER_KYC_NO")
                    || (e.name == "REL_PER_IPV_ORGANIZATION_CODE")


                ) {
                    var genericMask = "!@#$%^&*_\\'{}\\\<>[]?+=|\"";
                    e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
                    continue;
                }
                else if (e.name == "UDID_NUMBER"
                    || e.name == "REL_UDID_NUMBER") {
                    e.onkeypress = new Function("eventHandler('UDID')");
                    continue;
                    }
                //End


            }

        }
        function setCORR_ADD_TO_PERM_ADD() {
            if (document.all("PERM_FORN_ADD_SAME_AS_CORR").checked == true) {
                document.all("PERM_FORN_ADD_TYPE").value = document.all("CORR_ADD_TYPE").value;
                document.all("PERM_FORN_ADDRESS_1").value = document.all("CORR_ADDRESS_1").value;
                document.all("PERM_FORN_ADDRESS_2").value = document.all("CORR_ADDRESS_2").value;
                document.all("PERM_FORN_ADDRESS_3").value = document.all("CORR_ADDRESS_3").value;
                document.all("PERM_FORN_CITY").value = document.all("CORR_CITY").value;
                document.all("PERM_FORN_PIN").value = document.all("CORR_PIN").value;
                document.all("PERM_FORN_COUNTRY").value = document.all("CORR_COUNTRY").value;
                document.all("PERM_FORN_ADD_COUNTRY_OTHERS").value = document.all("CORR_COUNTRY_OTHERS").value;
                document.all("PERM_FORN_STATE").value = document.all("CORR_STATE").value;
                document.all("PERM_FORN_STATE_OTHERS").value = document.all("CORR_STATE_OTHERS").value;
                document.all("PERM_FORN_ADD_PROOF").value = document.all("CORR_ADD_PROOF").value;
                document.all("PERM_FORN_ADD_PROOF_OTHERS").value = document.all("CORR_ADD_PROOF_OTHERS").value;
                document.all("PERM_FORN_ADD_PROOF_REF").value = document.all("CORR_ADD_PROOF_REF").value;
                document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").value = document.all("CORR_ADD_PROOF_REF_EXPIRY").value;
                document.all("PERM_FORN_ADD_DISTIRCT").value = document.all("CORR_ADD_DISTIRCT").value;

            }
            else {
                document.all("PERM_FORN_ADD_TYPE").selectedIndex = 0;
                document.all("PERM_FORN_ADDRESS_1").value = "";
                document.all("PERM_FORN_ADDRESS_2").value = "";
                document.all("PERM_FORN_ADDRESS_3").value = "";
                document.all("PERM_FORN_CITY").value = "";
                document.all("PERM_FORN_PIN").value = "";
                document.all("PERM_FORN_COUNTRY").selectedIndex = 0;
                document.all("PERM_FORN_ADD_COUNTRY_OTHERS").value = "";
                document.all("PERM_FORN_STATE").selectedIndex = 0;
                document.all("PERM_FORN_STATE_OTHERS").value = "";
                document.all("PERM_FORN_ADD_PROOF").selectedIndex = 0;
                document.all("PERM_FORN_ADD_PROOF_OTHERS").value = "";
                document.all("PERM_FORN_ADD_PROOF_REF").value = "";
                document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").value = "dd/mm/yyyy";
                document.all("PERM_FORN_ADD_DISTIRCT").value = "";

            }
            disableOtherFields();
        }
        function setPERM_ADD_TO_CORR_ADD() {
            if (document.all("CORR_ADD_SAME_AS_PERM").checked == true) {
                document.all("CORR_ADD_TYPE").value = document.all("PERM_FORN_ADD_TYPE").value;

                document.all("CORR_ADDRESS_1").value = document.all("PERM_FORN_ADDRESS_1").value;
                document.all("CORR_ADDRESS_2").value = document.all("PERM_FORN_ADDRESS_2").value;
                document.all("CORR_ADDRESS_3").value = document.all("PERM_FORN_ADDRESS_3").value;
                document.all("CORR_CITY").value = document.all("PERM_FORN_CITY").value;
                document.all("CORR_PIN").value = document.all("PERM_FORN_PIN").value;
                document.all("CORR_COUNTRY").value = document.all("PERM_FORN_COUNTRY").value;
                document.all("CORR_COUNTRY_OTHERS").value = document.all("PERM_FORN_ADD_COUNTRY_OTHERS").value;
                document.all("CORR_STATE").value = document.all("PERM_FORN_STATE").value;
                document.all("CORR_STATE_OTHERS").value = document.all("PERM_FORN_STATE_OTHERS").value;
                document.all("CORR_ADD_PROOF").value = document.all("PERM_FORN_ADD_PROOF").value;
                document.all("CORR_ADD_PROOF_OTHERS").value = document.all("PERM_FORN_ADD_PROOF_OTHERS").value;
                document.all("CORR_ADD_PROOF_REF").value = document.all("PERM_FORN_ADD_PROOF_REF").value;
                document.all("CORR_ADD_PROOF_REF_EXPIRY").value = document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").value;
                document.all("CORR_ADD_DISTIRCT").value = document.all("PERM_FORN_ADD_DISTIRCT").value;


            }
            else {
                document.all("CORR_ADD_TYPE").selectedIndex = 0;

                document.all("CORR_ADDRESS_1").value = "";
                document.all("CORR_ADDRESS_2").value = "";
                document.all("CORR_ADDRESS_3").value = "";
                document.all("CORR_CITY").value = "";
                document.all("CORR_PIN").value = "";
                document.all("CORR_COUNTRY").selectedIndex = 0;
                document.all("CORR_COUNTRY_OTHERS").value = "";
                document.all("CORR_STATE").selectedIndex = 0;
                document.all("CORR_STATE_OTHERS").value = "";
                document.all("CORR_ADD_PROOF").selectedIndex = 0;
                document.all("CORR_ADD_PROOF_OTHERS").value = "";
                document.all("CORR_ADD_PROOF_REF").value = "";
                document.all("CORR_ADD_PROOF_REF_EXPIRY").value = "dd/mm/yyyy";
                document.all("CORR_ADD_DISTIRCT").value = "";

            }
            disableOtherFields();
        }
        //////Added by Kajal on 28-12-16
        function setJURISDICTION_ADD_TO_PERM_ADD() {
            if (document.all("JUR_ADD_ADD_SAME_AS_PERM").value == '2') {
                document.all("JURISDICTION_ADDRESS_TYPE").value = document.all("CORR_ADD_TYPE").value;
                document.all("JURISDICTION_ADDRESS_ADD1").value = document.all("CORR_ADDRESS_1").value;
                document.all("JURISDICTION_ADDRESS_ADD2").value = document.all("CORR_ADDRESS_2").value;
                document.all("JURISDICTION_ADDRESS_ADD3").value = document.all("CORR_ADDRESS_3").value;
                document.all("JURISDICTION_ADDRESS_CITY").value = document.all("CORR_CITY").value;
                document.all("JURISDICTION_ADDRESS_PIN").value = document.all("CORR_PIN").value;
                document.all("JURISDICTION_ADDRESS_COUNTRY").value = document.all("CORR_COUNTRY").value;
                document.all("JURISDICTION_ADDRESS_STATE").value = document.all("CORR_STATE").value;
                document.all("JURISDICTION_ADDRESS_PROOF_ID").value = document.all("CORR_ADD_PROOF").value;

            }
            else if (document.all("JUR_ADD_ADD_SAME_AS_PERM").value == '1') {
                document.all("JURISDICTION_ADDRESS_TYPE").value = document.all("PERM_FORN_ADD_TYPE").value;
                document.all("JURISDICTION_ADDRESS_ADD1").value = document.all("PERM_FORN_ADDRESS_1").value;
                document.all("JURISDICTION_ADDRESS_ADD2").value = document.all("PERM_FORN_ADDRESS_2").value;
                document.all("JURISDICTION_ADDRESS_ADD3").value = document.all("PERM_FORN_ADDRESS_3").value;
                document.all("JURISDICTION_ADDRESS_CITY").value = document.all("PERM_FORN_CITY").value;
                document.all("JURISDICTION_ADDRESS_PIN").value = document.all("PERM_FORN_PIN").value;
                document.all("JURISDICTION_ADDRESS_COUNTRY").value = document.all("PERM_FORN_COUNTRY").value;
                document.all("JURISDICTION_ADDRESS_STATE").value = document.all("PERM_FORN_STATE").value;
                document.all("JURISDICTION_ADDRESS_PROOF_ID").value = document.all("PERM_FORN_ADD_PROOF").value;
            }
            else {
                document.all("JURISDICTION_ADDRESS_TYPE").selectedIndex = 0;
                document.all("JURISDICTION_ADDRESS_ADD1").value = "";
                document.all("JURISDICTION_ADDRESS_ADD2").value = "";
                document.all("JURISDICTION_ADDRESS_ADD3").value = "";
                document.all("JURISDICTION_ADDRESS_CITY").value = "";
                document.all("JURISDICTION_ADDRESS_PIN").value = "";
                document.all("JURISDICTION_ADDRESS_COUNTRY").selectedIndex = 0;
                document.all("JURISDICTION_ADDRESS_STATE").selectedIndex = 0;


            }
            disableOtherFields();
        }
        //End
        function cmdReject_onlick() {
            var retVal = window.showModalDialog("../NSDL/frameKYCRejectionReason.htm", "", "dialogHeight:200px;dialogWidth:350px");
            if (retVal == null || retVal.reason == null || retVal.reason.trim().length == 0) {
                return false;
            }
            else {
                document.all("hdnRejectionCode").value = retVal.reason;
                return true
            }
            return false;
        }

        function disableOtherFields() {
            document.all("PERM_FORN_ADD_PROOF_OTHERS").disabled = false;
            document.all("PERM_FORN_ADD_COUNTRY_OTHERS").disabled = false;
            document.all("PERM_FORN_STATE_OTHERS").disabled = false;

            document.all("CORR_ADD_PROOF_OTHERS").disabled = false;
            document.all("CORR_COUNTRY_OTHERS").disabled = false;
            document.all("CORR_STATE_OTHERS").disabled = false;

            if (document.all("KRA_CODE").value == 1 && (document.all("NATIONALITY_FLAG").selectedIndex == 0 || document.all("NATIONALITY_FLAG").value != 99))
                document.all("NATIONALITY").disabled = true;
            if (document.all("KRA_CODE").value == 2 && (document.all("NATIONALITY_FLAG").selectedIndex == 0 || document.all("NATIONALITY_FLAG").value != 2))
                document.all("NATIONALITY").disabled = true;
            if (document.all("ENTITY_STATUS").selectedIndex == 0 || document.all("ENTITY_STATUS").value != 99)
                document.all("ENTITY_STATUS_OTHERS").disabled = true;
            if (document.all("CORR_COUNTRY").selectedIndex == 0 || document.all("CORR_COUNTRY").value != -1)
                document.all("CORR_COUNTRY_OTHERS").disabled = true;
            if (document.all("CORR_STATE").selectedIndex == 0 || document.all("CORR_STATE").value != 99)
                document.all("CORR_STATE_OTHERS").disabled = true;
            if (document.all("CORR_ADD_PROOF").selectedIndex == 0 || document.all("CORR_ADD_PROOF").value != 99)
                document.all("CORR_ADD_PROOF_OTHERS").disabled = true;
            if (document.all("PERM_FORN_COUNTRY").selectedIndex == 0 || document.all("PERM_FORN_COUNTRY").value != -1)
                document.all("PERM_FORN_ADD_COUNTRY_OTHERS").disabled = true;
            if (document.all("PERM_FORN_STATE").selectedIndex == 0 || document.all("PERM_FORN_STATE").value != 99)
                document.all("PERM_FORN_STATE_OTHERS").disabled = true;
            if (document.all("PERM_FORN_ADD_PROOF").selectedIndex == 0 || document.all("PERM_FORN_ADD_PROOF").value != 99) {
                document.all("PERM_FORN_ADD_PROOF_OTHERS").disabled = true;
                document.all("PERM_FORN_ADD_PROOF_OTHERS").value = '';
            }
            if (document.all("PERM_COUNTRY").selectedIndex == 0 || document.all("PERM_COUNTRY").value != -1)
                document.all("PERM_COUNTRY_OTHERS").disabled = true;
            if (document.all("PERM_STATE").selectedIndex == 0 || document.all("PERM_STATE").value != 99)
                document.all("PERM_STATE_OTHERS").disabled = true;
            if (document.all("OCCUPATION").selectedIndex == 0 || document.all("OCCUPATION").value != 99)
                document.all("OCCUPATION_OTHERS").disabled = true;
        }
        function disableSignatoryPanExemtion() {
            if (document.all("SIGNATORY_PAN").value.length == 0) {
                document.all("SIGNATORY_PAN_EXEMPTION_PROOF").disabled = false;
            }
            else {
                document.all("SIGNATORY_PAN_EXEMPTION_PROOF").disabled = true;
                document.all("SIGNATORY_PAN_EXEMPTION_PROOF").value = 0;
            }
        }
        function disablePanExemtionDetails() {
            if (document.all("PAN").value.length == 0) {
                document.all("PAN_EXEMPTION_FLAG").disabled = false;
                document.all("PAN_EXEMPTION_CATEGORY").disabled = false;
                document.all("PAN_EXEMPTION_PROOF").disabled = false;
            }
            else {
                document.all("PAN_EXEMPTION_FLAG").disabled = true;
                document.all("PAN_EXEMPTION_CATEGORY").disabled = true;
                document.all("PAN_EXEMPTION_PROOF").disabled = true;

                document.all("PAN_EXEMPTION_FLAG").value = 0;
                document.all("PAN_EXEMPTION_CATEGORY").value = 0;
                document.all("PAN_EXEMPTION_PROOF").value = 0;

            }
        }
        function manageSpecifyOtherFields(ddl, Other_ctl) {
            if (document.all(ddl).value == 99 || (document.all('NATIONALITY_FLAG').value == 2 && document.all('KRA_CODE').value == 2) || ((document.all('CORR_COUNTRY').value == -1 || document.all('PERM_FORN_COUNTRY').value == -1 || document.all('PERM_COUNTRY').value == -1) || document.all(ddl).value == -1))//Country_master contain -1 for Other 
            {
                document.all(Other_ctl).disabled = false;
                document.all(Other_ctl).value = "";
                if (Other_ctl == 'NATIONALITY')
                    document.all('NATIONALITY').selectedIndex = 0;
            }
            else {
                document.all(Other_ctl).value = "";
                document.all(Other_ctl).disabled = true;
                if (Other_ctl == 'NATIONALITY')
                    document.all('NATIONALITY').selectedIndex = 0;
            }
            document.all('hdnCorrAddProof').value = document.all('CORR_ADD_PROOF').value;
            document.all('hdnPermAddProof').value = document.all('PERM_FORN_ADD_PROOF').value;
            disableOtherFields();
        }
        function manageOptionalfields(ddl) {
            if (document.all(ddl).value == 15 || document.all(ddl).value == 19 || document.all(ddl).value == 20 || document.all(ddl).value == 21) {
                document.all("PERM_COUNTRY").selectedIndex = 0;
            }

        }
        function changeCountryAsPerNationality() {
            if (document.all('NATIONALITY_FLAG').value == 1) {
                setIndiaAsDefaultCountry();
            }
            else {
                document.all('CORR_COUNTRY').selectedIndex = 0;
                document.all('PERM_FORN_COUNTRY').selectedIndex = 0;
                document.all('PERM_COUNTRY').selectedIndex = 0;
            }
        }
        function setIndiaAsDefaultCountry() {
            if (document.all('KRA_CODE').value == 1) {
                document.all('CORR_COUNTRY').value = 85;
                document.all('PERM_FORN_COUNTRY').value = 85;
                document.all('PERM_COUNTRY').value = 85;
            }
            else if (document.all('KRA_CODE').value == 2) {
                document.all('CORR_COUNTRY').value = 101;
                document.all('PERM_FORN_COUNTRY').value = 101;
                document.all('PERM_COUNTRY').value = 101;
            }
            else {
                document.all('CORR_COUNTRY').value = 'IN';
                document.all('PERM_FORN_COUNTRY').value = 'IN';
                document.all('PERM_COUNTRY').value = 'IN';
                document.all('JURISDICTION_RESIDENCE_COUNTRY').value = 'IN';
                document.all('JURISDICTION_ADDRESS_COUNTRY').value = 'IN';
                document.all('COUNTRY_OF_BIRTH').value = 'IN';
                document.all('COUNTRY_OF_INCORPORATION').value = 'IN';
                document.all("NATIONALITY_FLAG").value = "IN";
                document.all("CORR_STATE").value = "MH";
                document.all("PERM_FORN_STATE").value = "MH";
                document.all("JURISDICTION_ADDRESS_STATE").value = "MH";
                document.all("RESIDENTIAL_STATUS").value = "01";
                document.all("ID_PROOF").value = "C";
                document.all("CORR_ADD_PROOF").value = "01";
                document.all("PERM_FORN_ADD_PROOF").value = "01";
                if ((window.parent.frames("Header").document.all("lblNSDLDpId").innerText == 'IN300280') || (window.parent.frames("Header").document.all("lblNSDLDpId").innerText == '13014200')) {
                    document.all("PLACE_OF_DECLARATION").value = "PUNE";
                    document.all("ORGANISATION_CODE").value = "01031";

                }
            }
        }
        function setRemarksMaxSize() {
            var txtRemark = document.all('OTHER_INFO_REMARKS').innerText;
            if (txtRemark.length > 99)
                return false;
        }
        function ValidateSignatory() {
            var sErrors = "";
            if (document.all("SIGNATORY_NAME").value.length == 0) {
                sErrors = "Signatory Details: Signatory name is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("SIGNATORY_PAN").value.length == 0 && (document.all('SIGNATORY_PAN_EXEMPTION_PROOF').selectedIndex == 0 || document.all('SIGNATORY_PAN_EXEMPTION_PROOF').value == '')) {
                sErrors = "Signatory Details: Signatory pan exemption proof is mandatory, if signatory pan is not available.";
                populateErrorTable(sErrors);
            }
            else {
                disableSignatoryPanExemtion();
            }
            if (document.all("ENTITY_STATUS").value == 3 && document.all("RELATION_WITH_APPLICANT").value == 5) {
                if (document.all("SIGNATORY_PAN").value.length != 0) {
                    sErrors = "Signatory Details: Signatory pan should be blank.";
                    populateErrorTable(sErrors);
                }
            }
            if (document.all("ENTITY_STATUS").value != 15 && document.all("ENTITY_STATUS").value != 19 && document.all("ENTITY_STATUS").value != 20 && document.all("ENTITY_STATUS").value != 21) {
                if (document.all("PERM_ADDRESS_LINE_1").value.length == 0) {
                    sErrors = "Signatory Details: Signatory address1 is mandatory.";
                    populateErrorTable(sErrors);
                }
                if (document.all("PERM_CITY").value.length == 0) {
                    sErrors = "Signatory Details: Signatory city is mandatory.";
                    populateErrorTable(sErrors);
                }
                if (document.all("PERM_PIN").value.length == 0) {
                    sErrors = "Signatory Details: Signatory pin is mandatory.";
                    populateErrorTable(sErrors);
                }
                if (document.all("PERM_COUNTRY").value == 0) {
                    sErrors = "Signatory Details: Signatory country is mandatory.";
                    populateErrorTable(sErrors);
                }
                if (document.all("PERM_STATE").value == 0) {
                    sErrors = "Signatory Details: Signatory state is mandatory.";
                    populateErrorTable(sErrors);
                }
            }
            else if ((document.all("PERM_ADDRESS_LINE_1").value.length == 0) && (document.all("PERM_CITY").value.length == 0) && (document.all("PERM_PIN").value.length == 0) && (document.all("PERM_COUNTRY").value == 0) && (document.all("PERM_STATE").value == 0)) {

            }
            else {
                if ((document.all("PERM_ADDRESS_LINE_1").value.length != 0) && (document.all("PERM_CITY").value.length != 0) && (document.all("PERM_PIN").value.length != 0) && (document.all("PERM_COUNTRY").value != 0) && (document.all("PERM_STATE").value != 0)) {
                    //sErrors=""
                    //populateErrorTable(sErrors);
                }
                else {
                    sErrors = "Signatory Details: Please Enter Proper Address Details:-Address1,City,Postal Code,Country and State.";
                    populateErrorTable(sErrors);
                }

            }

            if ((document.all('KRA_CODE').value == '2') && (document.all("SIGNATORY_PAN").value.length == 0) && (document.all("SIGNATORY_UID_DID").value.length == 0)) {
                sErrors = "Signatory Details: Signatory DID no is mandatory, if signatory pan is not available.";
                populateErrorTable(sErrors);
            }

            //Added By Chandani 30-12-2016
            if (document.all("KRA_CODE").value != "3" && document.all("ENTITY_TYPE").value == "N") {

                if (document.all("RELATION_WITH_APPLICANT").value == 0) {
                    sErrors = "Signatory Details: Signatory relation with company is mandatory.";
                    populateErrorTable(sErrors);
                }
            }
            //End
            if (document.all("SIGNATORY_POLITICAL_CONNECTION").value == '0' && document.all('KRA_CODE').value == '2') {
                sErrors = "Signatory Details: Signatory political connection is mandatory.";
                populateErrorTable(sErrors);
            }

            if (sErrors.length != 0) {
                return false;
            }
            else
                return true;
        }

        function ValidateHolder() {
            var sErrors = "";

           

            //ADD by pooja show prefix validation only for constituation type indivisual personal detail 

            var applicantprefix = document.getElementById("APPLICANT_NAME_PREFIX").value;
            if (document.all("KRA_CODE").value == "3") {
                if (document.all("ENTITY_TYPE").value == 'I') {
                    if (document.all("CONSTITUTION_TYPE").value == 01) {
                        if (applicantprefix == "") {
                            sErrors = " Person Details : Please enter APPLICANT NAME PREFIX indivisual";
                            populateErrorTable(sErrors);
                        }
                    }
                }
            }
            //poojap to displya option  for ID Proof Type are allowed for Non-Individual(first dd 1-10 option valid)

            var valueID_TYPE1 = document.getElementById("ID_TYPE1").selectedIndex;
            var valueID_TYPE2 = document.getElementById("ID_TYPE2").selectedIndex;
            var valueID_TYPE3 = document.getElementById("ID_TYPE3").selectedIndex;
            var valueID_TYPE4 = document.getElementById("ID_TYPE4").selectedIndex;
            var valueID_TYPE5 = document.getElementById("ID_TYPE5").selectedIndex;

            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "N") {


                if (valueID_TYPE1 != null) {

                    var fetchvalue = document.getElementById("ID_TYPE1").selectedIndex
                    if (fetchvalue == "11" || fetchvalue == "12" || fetchvalue == "13" || fetchvalue == "14" || fetchvalue == "15" || fetchvalue == "16" || fetchvalue == "17" || fetchvalue == "18" || fetchvalue == "19" || fetchvalue == "20" || fetchvalue == "21") {
                        sErrors = "Selected ID Proof Type is not valid for Non-Individual TYPE1";
                        populateErrorTable(sErrors);
                    }

                }
                if (valueID_TYPE2 != null) {

                    var fetchvalue = document.getElementById("ID_TYPE2").selectedIndex

                    if (fetchvalue == "11" || fetchvalue == "12" || fetchvalue == "13" || fetchvalue == "14" || fetchvalue == "15" || fetchvalue == "16" || fetchvalue == "17" || fetchvalue == "18" || fetchvalue == "19" || fetchvalue == "20" || fetchvalue == "21") {
                        sErrors = "Selected ID Proof Type is not valid for Non-Individual TYPE2";
                        populateErrorTable(sErrors);
                    }

                }
                if (valueID_TYPE3 != null) {

                    var fetchvalue = document.getElementById("ID_TYPE3").selectedIndex

                    if (fetchvalue == "11" || fetchvalue == "12" || fetchvalue == "13" || fetchvalue == "14" || fetchvalue == "15" || fetchvalue == "16" || fetchvalue == "17" || fetchvalue == "18" || fetchvalue == "19" || fetchvalue == "20" || fetchvalue == "21") {
                        sErrors = "Selected ID Proof Type is not valid for Non-Individual TYPE3";
                        populateErrorTable(sErrors);
                    }

                }
                if (valueID_TYPE4 != null) {

                    var fetchvalue = document.getElementById("ID_TYPE4").selectedIndex
                    if (fetchvalue == "11" || fetchvalue == "12" || fetchvalue == "13" || fetchvalue == "14" || fetchvalue == "15" || fetchvalue == "16" || fetchvalue == "17" || fetchvalue == "18" || fetchvalue == "19" || fetchvalue == "20" || fetchvalue == "21") {
                        sErrors = "Selected ID Proof Type is not valid for Non-Individual TYPE4";
                        populateErrorTable(sErrors);
                    }

                }
                if (valueID_TYPE5 != null) {

                    var fetchvalue = document.getElementById("ID_TYPE5").selectedIndex
                    if (fetchvalue == "11" || fetchvalue == "12" || fetchvalue == "13" || fetchvalue == "14" || fetchvalue == "15" || fetchvalue == "16" || fetchvalue == "17" || fetchvalue == "18" || fetchvalue == "19" || fetchvalue == "20" || fetchvalue == "21") {
                        sErrors = "Selected ID Proof Type is not valid for Non-Individual TYPE5";
                        populateErrorTable(sErrors);
                    }

                }
            }



            //poojap validation for constitution type for other R  id 19 mandatory
            var CONSTITUTION_TYPE1 = document.getElementById("CONSTITUTION_TYPE");
            var CONSTITUTION_TYPE2 = CONSTITUTION_TYPE1.options[CONSTITUTION_TYPE1.selectedIndex].value;
            var CONSTITUTION_TYPE_OTHERS1 = document.all("CONSTITUTION_TYPE_OTHERS").value;
            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "N")
            {
                if (CONSTITUTION_TYPE2 !== "0") {
                    if (CONSTITUTION_TYPE2 == "R") /*&&  document.all("CONSTITUTION_TYPE_OTHERS").value == " ")*/
                    {
                        if (CONSTITUTION_TYPE_OTHERS1 == "")
                        {
                            sErrors = " Constitution Type is Other(R) so  ACCT_HOLDER_TYPE is mandatory ";
                            populateErrorTable(sErrors);
                        }
                    }
                }
            }



            //shweta to disable options for non-individual for c2 proof of permanent address
            var value = document.getElementById("PERM_FORN_ADD_PROOF");
            var getvalueperm = value.options[value.selectedIndex].value;
            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "N") {
                if (getvalueperm == "01" || getvalueperm == "02" || getvalueperm == "03" || getvalueperm == "04" || getvalueperm == "05"
                    || getvalueperm == "08" || getvalueperm == "09" || getvalueperm == "10" || getvalueperm == "11" || getvalueperm == "12" || getvalueperm == "13" || getvalueperm == "14" || getvalueperm == "S01"
                    || getvalueperm == "S02" || getvalueperm == "S03" || getvalueperm == "S04" || getvalueperm == "S05" || getvalueperm == "S06") {
                    sErrors = "Selected C2.Proof of Permanent addresss is not valid for Non-Individual";
                    populateErrorTable(sErrors);
                }
            }
            //shweta to disable options for non-individual for c5 proof of correspondenec address
            var valuecorrespondence = document.getElementById("CORR_ADD_PROOF");
            var getvaluecoress = valuecorrespondence.options[valuecorrespondence.selectedIndex].value;

            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "N") {
                if (getvaluecoress == "01" || getvaluecoress == "02" || getvaluecoress == "03" || getvaluecoress == "04" || getvaluecoress == "05"
                    || getvaluecoress == "08" || getvaluecoress == "09" || getvaluecoress == "10" || getvaluecoress == "11" || getvaluecoress == "12" || getvaluecoress == "13" || getvaluecoress == "14" || getvaluecoress == "S01"
                    || getvaluecoress == "S02" || getvaluecoress == "S03" || getvaluecoress == "S04" || getvaluecoress == "S05" || getvaluecoress == "S06") {
                    sErrors = "Selected C5.Proof of Correspondence addresss is not valid for Non-Individual";
                    populateErrorTable(sErrors);
                }
            }
            //shweta to disable the options for non-individual for image type
            var imagetype = document.getElementById("IMAGE_TYPE1");
            var getimagetype = imagetype.options[imagetype.selectedIndex].value;

            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "N") {
                if (getimagetype == "02" || getimagetype == "03" || getimagetype == "04" || getimagetype == "05" || getimagetype == "06" || getimagetype == "07" || getimagetype == "08"
                    || getimagetype == "09" || getimagetype == "10" || getimagetype == "11" || getimagetype == "12" || getimagetype == "13" || getimagetype == "14" || getimagetype == "15" || getimagetype == "16" || getimagetype == "17" || getimagetype == "35" || getimagetype == "36" || getimagetype == "37" || getimagetype == "98" || getimagetype == "291"
                    || getimagetype == "292" || getimagetype == "293") {
                    sErrors = "Selected Image Type is not valid for Non-Individual";
                    populateErrorTable(sErrors);
                }
            }


            if (document.all("HOLDER_NAME").value.length == 0) {
                sErrors = "Please enter holder name.";
                populateErrorTable(sErrors);
            }
            if (document.all("KRA_CODE").value == "3") {
                if (document.all("CONSTITUTION_TYPE").value == 01) {

                    if (document.all("GENDER").value == "0") {
                        sErrors = "Applicant Details: Select Gender Option";
                        populateErrorTable(sErrors);
                    }
                }
            }
            if (document.all("KRA_CODE").value == "3") {
                if (document.all("CONSTITUTION_TYPE").value == 0 || document.all("CONSTITUTION_TYPE").value == -1) {
                    sErrors = "Please Select Constitution Type";
                    populateErrorTable(sErrors);
                }
            }
            if (document.all("KRA_CODE").value == "3") {
                if (document.all("CONSTITUTION_TYPE").value != 01) {
                    if (document.all("ACCOUNT_HOLDER_TYPE_FLAG").value == 0 || document.all("ACCOUNT_HOLDER_TYPE_FLAG").value == -1) {
                        sErrors = "Please Select Account Holder Type Flag";
                        populateErrorTable(sErrors);
                    }
                }
            }
            if (document.all("KRA_CODE").value == "3" && (document.all("CONSTITUTION_TYPE").value != 0)) {
                if (((document.all("ENTITY_TYPE").value == "I") && (document.all("CONSTITUTION_TYPE").value != 01)) || ((document.all("ENTITY_TYPE").value == "N") && (document.all("CONSTITUTION_TYPE").value == 01))) {
                    sErrors = "Please Select Constitution Type Other then Individual Otherwise change Applicant Type";
                    populateErrorTable(sErrors);
                }
                if (document.all("CONSTITUTION_TYPE").value == "X" || document.all("CONSTITUTION_TYPE").value == "Z") {
                    sErrors = "The option selected for Constitution type is not applicable for CKYC.";
                    populateErrorTable(sErrors);
                }
            }
            if (document.all("KRA_CODE").value == "3") {
                if (document.all("CONSTITUTION_TYPE").value != 01) {
                    if (document.all("ACCT_HOLDER_TYPE").value == 0 || document.all("ACCT_HOLDER_TYPE").value == -1) {
                        sErrors = "Please Select Account Holder Type";
                        populateErrorTable(sErrors);
                    }
                }
            }







            /*    if (document.all("KRA_CODE").value == "3")
                {
                    if (document.all("CONSTITUTION_TYPE").value == 01)
                    {
                        if (document.all("APPLICANT_FIRST_NAME").value.length == 0)
                        {
                            sErrors = "Please Enter Applicant First Name";
                            populateErrorTable(sErrors);
                        }
                        if (document.all("APPLICANT_LAST_NAME").value.length == 0) {
                            sErrors = "Please Enter Applicant Last Name";
                            populateErrorTable(sErrors);
                        }
                      
                    }
                }*/
            /*if(document.all("APPLICATION_NO").value == "" && document.all("KRA_CODE").value=="2")
			{
				sErrors="Please enter application no.";
				populateErrorTable(sErrors);
			}*/
            if (document.all("DATE_OF_APPLICATION").value == "dd/mm/yyyy" && document.all("KRA_CODE").value == "2") {
                sErrors = "Please enter application date.";
                populateErrorTable(sErrors);
            }
            if (document.all("DATE_OF_APPLICATION").value != "dd/mm/yyyy") {


                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                if (document.all("KRA_CODE").value == "2")
                    BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                var AppDate = document.all("DATE_OF_APPLICATION").value;
                if ((isDate(AppDate, "dd-MM-yyyy")) || (isDate(AppDate, "dd/MM/yyyy"))) {
                    var retValCompare = compareDates(AppDate, BusinessDate);

                    if (!retValCompare) {
                        sErrors = "Application date must be less than or equal to business date.";
                        populateErrorTable(sErrors);  //add by pooja
                    }
                }
                else {
                    sErrors = "Invalid application date format.";
                    populateErrorTable(sErrors);  ////add by pooja
                }
                //populateErrorTable(sErrors);    //commented by pooja
            }
            //Added By Chandani 
            if (document.all("KRA_CODE").value == "2" || document.all("KRA_CODE").value == "1") {
                if (document.all("ENTITY_STATUS").value == 0) {
                    sErrors = "Applicant Details: Select applicant status.";
                    populateErrorTable(sErrors);
                }
            }

            //End

            if (document.all("ENTITY_TYPE").value == "I") {
                if (document.all("PAN").value.length == 0 && document.all("PAN_EXEMPTION_CATEGORY").value == 0) {
                    sErrors = "Please enter PAN either select exemption details.";
                    populateErrorTable(sErrors);
                }
                if (document.all("PAN").value.length == 0) {
                    if (document.all("PAN_EXEMPTION_FLAG").value == 0) {
                        sErrors = "Exemption Details: select pan exemption type.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("PAN_EXEMPTION_CATEGORY").value == 0) {
                        sErrors = "Exemption Details: select pan exemption category.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("PAN_EXEMPTION_PROOF").value == 0) {
                        sErrors = "Exemption Details: Select Pan Exemption Proof.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("RESIDENTIAL_STATUS_PROOF").value == 0 && document.all("ENTITY_TYPE").value == "I" && document.all("KRA_CODE").value != "3") {
                        sErrors = "Applicant Details: Select residential status proof.";
                        populateErrorTable(sErrors);
                    }

                }
            }
            else {
                if (document.all("ENTITY_STATUS").value != 15) {

                    if (document.all("ENTITY_STATUS").value != 19) {
                        if (document.all("ENTITY_STATUS").value != 20) {
                            if (document.all("ENTITY_STATUS").value != 21) {
                                if (document.all("PAN").value.length == 0 && document.all("PAN_EXEMPTION_CATEGORY").value == 0) {
                                    sErrors = "Please enter PAN either select exemption details.";
                                    populateErrorTable(sErrors);
                                }
                                if (document.all("PAN").value.length == 0) {
                                    if (document.all("PAN_EXEMPTION_FLAG").value == 0) {
                                        sErrors = "Exemption Details: select pan exemption type.";
                                        populateErrorTable(sErrors);
                                    }
                                    if (document.all("PAN_EXEMPTION_CATEGORY").value == 0) {
                                        sErrors = "Exemption Details: select pan exemption category.";
                                        populateErrorTable(sErrors);
                                    }
                                    if (document.all("PAN_EXEMPTION_PROOF").value == 0) {
                                        sErrors = "Exemption Details: Select Pan Exemption Proof.";
                                        populateErrorTable(sErrors);
                                    }
                                }
                            }
                        }
                    }
                }
            }

            //added by kiran for adhar and adharvaultreference validation 29/3/2019
            if (document.all("hdnMenu").value == "NDML") {
                //alert("NSDL")
                var dp_id = getdpID();
                var sAADHAR_FIELD_VALIDATE_NSDL = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'NSDL');
                //alert(sAADHAR_FIELD_VALIDATE_NSDL)
                if (sAADHAR_FIELD_VALIDATE_NSDL.toString().toUpperCase().trim() == 'Y') {
                    if (document.all("UID_DID").value != "" && document.all("AADHAR_VAULT_REF_NO").value == "" && dp_id != 'IN301098') {
                        sErrors = "Applicant Details: adharvaultreference Number is required.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("UID_DID").value == "" && document.all("AADHAR_VAULT_REF_NO").value != "") {
                        sErrors = "Applicant Details: Adhar Number is required.";
                        populateErrorTable(sErrors);
                    }
                }
            }
            else {
                //alert("CDSL")
                var sAADHAR_FIELD_VALIDATE_CDSL = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'CDSL');
                //alert(sAADHAR_FIELD_VALIDATE_CDSL);
                if (sAADHAR_FIELD_VALIDATE_CDSL.toString().toUpperCase().trim() == 'Y') {
                    if (document.all("UID_DID").value != "" && document.all("AADHAR_VAULT_REF_NO").value == "") {
                        sErrors = "Applicant Details: adharvaultreference Number is required.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("UID_DID").value == "" && document.all("AADHAR_VAULT_REF_NO").value != "") {
                        sErrors = "Applicant Details: Adhar Number is required.";
                        populateErrorTable(sErrors);
                    }
                }

            }

            //

            if (document.all("DATE_OF_COMMENCEMENT").value == "dd/mm/yyyy" && document.all("ENTITY_TYPE").value == "N")//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Applicant Details: Commencement date is mandatory.";
                populateErrorTable(sErrors);
            }
            //byp
            if (document.all("KRA_CODE").value != "3") {
               if (document.all("ID_PROOF_OTHERS").value == '' && document.all("ENTITY_TYPE").value == "N")//&& document.all("KRA_CODE").value=="2"
                {
                    sErrors = "Applicant Details: Entity registration number is mandatory.";
                   populateErrorTable(sErrors);
                }

            }
            if (document.all("KRA_CODE").value == "3") {
                if (document.all("CONSTITUTION_TYPE").value != 01 && document.all("CONSTITUTION_TYPE").value != 0) {
                    if (document.all("TIN").value == "") {
                        //commented by pooja
                        //sErrors = "Applicant Details: TIN is mandatory for constitution type other than Individual.";
                        //populateErrorTable(sErrors);
                    }
                    if (document.all("APPLICANT_TIN").checked == false && document.all("APPLICANT_GST").checked == false) {
                        //commented by pooja
                        //sErrors = "Applicant Details: Either select TIN or GST option for constitution type other than Individual.";
                        //populateErrorTable(sErrors);
                    }
                    if (document.all("TIN").value.trim() != "" && document.all("APPLICANT_TIN").checked == true && (document.all("TIN_COUNTRY").value.trim() == "0" || document.all("TIN_COUNTRY").value.trim() == "")) {
                        sErrors = "Applicant Details: TIN Country is mandatory if TIN is provided.";
                        populateErrorTable(sErrors);
                    }
                }
                if (document.all("JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG").checked == true && document.all("COUNTRY_OF_BIRTH").value == 0) {
                    sErrors = "Applicant Details: Country of birth is mandatory if jurisdiction address is provided.";
                    populateErrorTable(sErrors);
                }
            }

            if (document.all("KRA_CODE").value == "3") {
                //Validation added by Abhilash to remove Acct type fields 2 and 3 not applicable for CKYC individual
                if (document.all("ENTITY_TYPE").value == "I") {
                    if (document.all("ACCOUNT_TYPE").value == "2" || document.all("ACCOUNT_TYPE").value == "3") {
                        sErrors = "The option selected for Account type is not applicable for CKYC individual.";
                        populateErrorTable(sErrors);
                    }
                }

                if (document.all("ID_PROOF_OTHERS").value == '' && document.all("ENTITY_TYPE").value == "N" && document.all("CONSTITUTION_TYPE").value != 01) {
                    sErrors = "Applicant Details: Entity registration number is mandatory.";
                    populateErrorTable(sErrors);
                }
                //Validations for Mobile 1
                if (document.all("MOB_TEL_ISD").value != "" && document.all("MOB_TEL_NO").value == "") {
                    sErrors = "Contact Details: If mobile No (ISD) code is provided, mobile telephone number is mandatory and vice versa";
                    populateErrorTable(sErrors);
                }
                if (document.all("MOB_TEL_ISD").value == "" && document.all("MOB_TEL_NO").value != "") {
                    sErrors = "Contact Details: If mobile No is provided, mobile No (ISD) is mandatory and vice versa.";
                    populateErrorTable(sErrors);
                }
                if (document.all("KRA_CODE").value == 3 && (document.all("MOB_TEL_ISD").value != '+91' || document.all("MOB_TEL_ISD").value != '91') && document.all("MOB_TEL_NO").value.length > '20') {
                    sErrors = "Contact Details: Mobile no Should be upto 20 digit. ";
                    populateErrorTable(sErrors);
                }

                if (document.all("KRA_CODE").value == 3 && (document.all("MOB_TEL_ISD").value == '+91' || document.all("MOB_TEL_ISD").value == '91') && document.all("MOB_TEL_NO").value.length != '10') {
                    sErrors = "Contact Details: Mobile no Should be 10 digit. ";
                    populateErrorTable(sErrors);
                }
                //Validations for Mobile 2
                if (document.all("ENTITY_TYPE").value == "N") {
                    if (document.all("ISD_2").value != "" && document.all("MOBILE_NO_2").value == "") {
                        sErrors = "Contact Details: If mobile No 2. (ISD) code is provided, mobile telephone number is mandatory and vice versa";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("ISD_2").value == "" && document.all("MOBILE_NO_2").value != "") {
                        sErrors = "Contact Details: If mobile No 2 is provided, mobile No 2. (ISD) is mandatory and vice versa.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("KRA_CODE").value == 3 && (document.all("ISD_2").value != '+91' || document.all("ISD_2").value != '91') && document.all("MOBILE_NO_2").value.length > '20') {
                        sErrors = "Contact Details: Mobile no 2 Should be upto 20 digit. ";
                        populateErrorTable(sErrors);
                    }

                    if (document.all("KRA_CODE").value == 3 && (document.all("ISD_2").value == '+91' || document.all("ISD_2").value == '91') && document.all("MOBILE_NO_2").value.length != '10') {
                        sErrors = "Contact Details: Mobile no 2 Should be 10 digit. ";
                        populateErrorTable(sErrors);
                    }
                }
            }
            if (document.all("CORR_COUNTRY").value == 0) {
                sErrors = "Contact Details: Select correspondence country.";
                populateErrorTable(sErrors);
            }
            if (document.all("CORR_PIN").value.length == 0) {
                sErrors = "Contact Details: Select correspondence pin.";
                populateErrorTable(sErrors);
            }
            if (document.all("CORR_STATE").value == 0) {
                sErrors = "Contact Details: Select correspondence state.";
                populateErrorTable(sErrors);
            }
            if (document.all("CORR_ADD_PROOF").value == 0) {
                sErrors = "Contact Details: Select correspondence address proof.";
                populateErrorTable(sErrors);
            }
            if (document.all("PERM_FORN_COUNTRY").value == 0) {
                sErrors = "Contact Details: Select permanent country.";
                populateErrorTable(sErrors);
            }
            if (document.all("PERM_FORN_STATE").value == 0) {
                sErrors = "Contact Details: Select permanent state.";
                populateErrorTable(sErrors);
            }
            if (document.all("PERM_FORN_ADD_PROOF").value == 0) {
                sErrors = "Contact Details: Select permanent address proof.";
                populateErrorTable(sErrors);
            }
            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "N") {
                if (document.all("FAX_TEL_STD").value != "" && document.all("FAX_TEL_NO").value == "") {
                    sErrors = "Contact Details: If Fax No. (STD) code is provided, Fax number is mandatory and vice versa.";
                    populateErrorTable(sErrors);
                }

                if (document.all("FAX_TEL_STD").value == "" && document.all("FAX_TEL_NO").value != "") {
                    sErrors = "Contact Details: If Fax No. (STD) code is provided, Fax number is mandatory and vice versa.";
                    populateErrorTable(sErrors);
                }
            }
            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "I") {
                if (document.all("PERM_FORN_ADD_PROOF").value == '06' || document.all("PERM_FORN_ADD_PROOF").value == '07' || document.all("PERM_FORN_ADD_PROOF").value == '99'
                    || document.all("PERM_FORN_ADD_PROOF").value == '11' || document.all("PERM_FORN_ADD_PROOF").value == '12' || document.all("PERM_FORN_ADD_PROOF").value == '13' || document.all("PERM_FORN_ADD_PROOF").value == '14'
                    || document.all("PERM_FORN_ADD_PROOF").value == 'S01' || document.all("PERM_FORN_ADD_PROOF").value == 'S02' || document.all("PERM_FORN_ADD_PROOF").value == 'S03'
                    || document.all("PERM_FORN_ADD_PROOF").value == 'S04' || document.all("PERM_FORN_ADD_PROOF").value == 'S05' || document.all("PERM_FORN_ADD_PROOF").value == 'S06') {
                    sErrors = "Contact Details: The option selected for Proof of Permanent Address is not applicable for CKYC Individual.";
                    populateErrorTable(sErrors);
                }
            }
            if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "I") {
                if (document.all("CORR_ADD_PROOF").value == '06' || document.all("CORR_ADD_PROOF").value == '07' || document.all("CORR_ADD_PROOF").value == '99'
                    || document.all("CORR_ADD_PROOF").value == 'S01' || document.all("CORR_ADD_PROOF").value == 'S02' || document.all("CORR_ADD_PROOF").value == 'S03'
                    || document.all("CORR_ADD_PROOF").value == 'S04' || document.all("CORR_ADD_PROOF").value == 'S05' || document.all("CORR_ADD_PROOF").value == 'S06') {
                    sErrors = "Contact Details: The option selected for Proof of Correspondence Address is not applicable for CKYC Individual.";
                    populateErrorTable(sErrors);
                }
                if (document.all("RES_TEL_ISD").value != "" && document.all("RES_TEL_STD").value != "") {
                    sErrors = "Contact Details: Either provide Resident Telephone ISD or STD code.";
                    populateErrorTable(sErrors);
                }
                if (document.all("RES_TEL_ISD").value != "" && document.all("RES_TEL_NO").value == "") {
                    sErrors = "Contact Details: If Tel.(Res) ISD code is provided, Res. telephone number is mandatory and vice versa";
                    populateErrorTable(sErrors);
                }
                if (document.all("RES_TEL_STD").value != "" && document.all("RES_TEL_NO").value == "") {
                    sErrors = "Contact Details: If Tel.(Res) STD code is provided, Res. telephone number is mandatory and vice versa";
                    populateErrorTable(sErrors);
                }
                if ((document.all("RES_TEL_ISD").value == "" && document.all("RES_TEL_STD").value == "") && document.all("RES_TEL_NO").value != "") {
                    sErrors = "Contact Details: If Res. telephone number is provided, Either ISD or STD code is mandatory and vice versa";
                    populateErrorTable(sErrors);
                }
            }
            if (document.all("GROSS_ANNUAL_INCOME").value == '0' && document.all("KRA_CODE").value == "2")//&& document.all("ENTITY_TYPE").value=="N" 
            {
                sErrors = "Other Details: Select gross annual income.";
                populateErrorTable(sErrors);
            }
            if (document.all("KRA_CODE").value == "2" || document.all("KRA_CODE").value == "1") {
                if (document.all("GROSS_ANNUAL_INCOME").value == '0' && document.all("NETWORTH").value == '' && document.all("ENTITY_TYPE").value == "I") // && document.all("KRA_CODE").value=="1"
                {
                    sErrors = "Other Details: Select gross annual income or enter networth details";
                    populateErrorTable(sErrors);
                }
            }
            if (document.all("NETWORTH").value == '' && document.all("ENTITY_TYPE").value == "N") {
                sErrors = "Other Details: Networth is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("NETWORTH_DATE").value == "dd/mm/yyyy" && document.all("ENTITY_TYPE").value == "N") {
                sErrors = "Other Details: Networth date is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("NETWORTH").value == '' && document.all("NETWORTH_DATE").value != "dd/mm/yyyy") {
                sErrors = "Other Details: Enter networth, if networth date is available.";
                populateErrorTable(sErrors);
            }
            if (document.all("OCCUPATION").value == '0' && document.all("ENTITY_TYPE").value == "I" && document.all("KRA_CODE").value != "3") {
                sErrors = "Other Details: Select occupation.";
                populateErrorTable(sErrors);
            }
            if (document.all("OCCUPATION").value == '99' && document.all("OCCUPATION_OTHERS").value == '' && document.all("ENTITY_TYPE").value == "I" && document.all("KRA_CODE").value != "3") {
                sErrors = "Other Details: Occupation description is mandatory, if occupation is set as others";
                populateErrorTable(sErrors);
            }
            //if (document.all("OCCUPATION").value == '0' && document.all("CONSTITUTION_TYPE").value == 01) {
            //    sErrors = "Other Details: Select occupation.";
            //    populateErrorTable(sErrors);
            //}
            if (document.all("OCCUPATION").value == '99' && document.all("OCCUPATION_OTHERS").value == '' && document.all("CONSTITUTION_TYPE").value == 01) {
                sErrors = "Other Details: Occupation description is mandatory, if occupation is set as others";
                populateErrorTable(sErrors);
            }
            if (document.all("POLITICAL_CONNECTION").value == '0' && document.all("KRA_CODE").value == "1")//&& document.all("ENTITY_TYPE").value=="N" 
            {
                sErrors = "Other Details: Holder politically exposed person code is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("POLITICAL_CONNECTION").value == '0' && document.all("KRA_CODE").value == "2" && document.all("ENTITY_TYPE").value == "I") {
                sErrors = "Other Details: Holder politically exposed person code is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("DATE_OF_DECLARATION").value == "dd/mm/yyyy") {
                sErrors = "Other Details: Enter declaration date.";
                populateErrorTable(sErrors);
            }
            if (document.all("DATE_OF_DECLARATION").value != "dd/mm/yyyy") {
                var Declar_Date = document.all("DATE_OF_DECLARATION").value;
                var TodaysDate = new Date();

                var day = TodaysDate.getDate();
                var month = TodaysDate.getMonth() + 1;
                var year = TodaysDate.getFullYear();
                TodaysDate = day + "/" + month + "/" + year;
                if ((isDate(Declar_Date, "dd-MM-yyyy")) || (isDate(Declar_Date, "dd/MM/yyyy"))) {
                    if (!compareDates(Declar_Date, TodaysDate)) {
                        sErrors = "Other Details: Declaration Date Should not be future date.";
                        populateErrorTable(sErrors);
                    }
                    
                }
                //populateErrorTable(sErrors); //by p
            }
            if (document.all("PLACE_OF_DECLARATION").value == "" && document.all("KRA_CODE").value == "3") {
                sErrors = "Other Details: Place of declaration is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("IPV_PERFORMED").value == 'N' && document.all("KRA_CODE").value == "2" && document.all("ENTITY_TYPE").value == "I") {
                sErrors = "Other Details: IPV details are mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("IPV_PERFORMED").value == 'Y' && document.all("IPV_OFFICER_NAME").value == "")//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Other Details: IPV officer name is mandatory.";
                populateErrorTable(sErrors);
            }
            //Added By Chandni
            if (document.all("KRA_CODE").value == "3") {
                if (document.all("IPV_PERFORMED").value == 'Y' && document.all("IPV_OFFICER_CODE").value == "")//&& document.all("KRA_CODE").value=="1"
                {
                    sErrors = "Other Details: IPV officer Code is mandatory.";
                    populateErrorTable(sErrors);
                }
            }
            //End
            if (document.all("IPV_PERFORMED").value == 'Y' && document.all("IPV_OFFICER_DESIGNATION").value == "")//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Other Details: IPV officer designation is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("IPV_PERFORMED").value == 'Y' && document.all("IPV_ORGANIZATION").value == "")//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Other Details: IPV organization is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("IPV_PERFORMED").value == 'Y' && document.all("IPV_DATE").value == "dd/mm/yyyy")//&& document.all("KRA_CODE").value=="1" 
            {
                sErrors = "Other Details: IPV date is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("IS_OLD_CLIENT").value == 'Y' && document.all("CLIENT_ACTIVATION_DATE").value == "dd/mm/yyyy")//&& document.all("KRA_CODE").value=="1" 
            {
                sErrors = "Other Details: Old client activation date is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("IS_OLD_CLIENT").value == 'Y' && document.all("CLIENT_ID").value == "")//&& document.all("KRA_CODE").value=="1" 
            {
                sErrors = "Other Details: Old client id is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("NO_OF_DOCUMENTS_SUBMITTED").value == "")//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Other Details: No of documents received is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("DOC_RECEIPT_DATE_AT_KRA").value == "dd/mm/yyyy")//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Other Details: No of documents received date is mandatory.";
                populateErrorTable(sErrors);
            }
            if (document.all("RECEIVED_TRUE_COPIES").checked == false)//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Other Details: Holder document is not received.";
                populateErrorTable(sErrors);
            }
            if (document.all("RECEIVED_SELF_CERTIFIED_COPIES").checked == false)//&& document.all("KRA_CODE").value=="1"
            {
                sErrors = "Other Details: Holder self certified document is not received.";
                populateErrorTable(sErrors);
            }
            // Related Person Detail Validation for CKYC
            if (document.all("KRA_CODE").value == 3 && document.all("DATE_OF_BIRTH").value == 'dd/mm/yyyy') {
                sErrors = "Applicant Details: Date of Birth is required.";
                populateErrorTable(sErrors);
            }

            //VALIDATION ADDED BY KIRAN
            //BEGIN
            if (document.all("KRA_CODE").value == 3 && document.all("CURR_ADDRESS_COUNTRY").value == '0' && document.getElementById("REL_PER_RELATION_TYPE").value != "0") {
                sErrors = "Related Person Details: Country is required.";
                populateErrorTable(sErrors);
            }

            if (document.all("KRA_CODE").value == 3 && document.all("CURR_ADDRESS_COUNTRY").value == 'IN' && document.all("CURR_ADDRESS_PIN").value.length != '6'
                && document.getElementById("REL_PER_RELATION_TYPE").value != "0") {
                sErrors = "Related Person Details: Length of CURRENT ADDRESS PIN Should be 6 Digit for Country india";
                populateErrorTable(sErrors);
            }
            if (document.all("KRA_CODE").value == 3 && document.all("RESI_TEL_ISD").value != '' && document.all("RESI_TEL_NO").value == '') {
                sErrors = "Related Person Details:Tel.(Res) is required. ";
                populateErrorTable(sErrors);
            }


            if (document.all("KRA_CODE").value == 3 && document.all("RESI_TEL_ISD").value == '' && document.all("RESI_TEL_NO").value != '') {
                sErrors = "Related Person Details:Tel.(Res) ISD is required. ";
                populateErrorTable(sErrors);
            }


            if (document.all("KRA_CODE").value == 3 && document.all("RESI_TEL_ISD").value == '' && document.all("RESI_TEL_NO").value != '') {
                sErrors = "Related Person Details:Tel.(Res) ISD is required. ";
                populateErrorTable(sErrors);
            }

            if (document.all("KRA_CODE").value == 3 && document.all("OFFICE_TEL_ISD").value == '' && document.all("OFFICE_TEL_NO").value != '') {
                sErrors = "Related Person Details:Tel.(off) ISD is required. ";
                populateErrorTable(sErrors);
            }

            if (document.all("KRA_CODE").value == 3 && document.all("OFFICE_TEL_ISD").value != '' && document.all("OFFICE_TEL_NO").value == '') {
                sErrors = "Related Person Details:Tel.(off)  is required. ";
                populateErrorTable(sErrors);
            }


            if (document.all("KRA_CODE").value == 3 && document.all("MOBILE_NO_ISD").value != '' && document.all("MOBILE_NO").value == '') {
                sErrors = "Related Person Details: If mobile No. (ISD) code is provided, mobile telephone number is mandatory and vice versa";
                populateErrorTable(sErrors);
            }

            if (document.all("KRA_CODE").value == 3 && document.all("MOBILE_NO_ISD").value == '' && document.all("MOBILE_NO").value != '') {
                sErrors = "Related Person Details: If mobile No. is provided, mobile No (ISD) is mandatory and vice versa.";
                populateErrorTable(sErrors);
            }

            if (document.all("POI_SAME_AS_CURR_ADD").checked == false && document.all("PROOF_OF_ADDRESS").value == '') {
                sErrors = "Related Person Details:PROOF OF ADDRESS  is required. ";
                populateErrorTable(sErrors);
            }

            if (document.all("KRA_CODE").value == 3 && document.all("PROOF_OF_ADDRESS").value == '') {
                sErrors = "Related Person Details:PAN as a Proof of address is not applicable for CKYC. ";
                populateErrorTable(sErrors);
            }

            if (document.all("KRA_CODE").value == 3 && (document.all("MOBILE_NO_ISD").value != '+91' || document.all("MOBILE_NO_ISD").value != '91') && document.all("MOBILE_NO").value.length > '20') {
                sErrors = "Related Person Details:Mobile no Should be upto 20 digit. ";
                populateErrorTable(sErrors);
            }

            if (document.all("KRA_CODE").value == 3 && (document.all("MOBILE_NO_ISD").value == '+91' || document.all("MOBILE_NO_ISD").value == '91') && document.all("MOBILE_NO").value.length != '10') {
                sErrors = "Related Person Details:Mobile no Should be 10 digit. ";
                populateErrorTable(sErrors);
            }
            //END

            if (document.all("KRA_CODE").value == 3 && document.all("DATE_OF_BIRTH").value != 'dd/mm/yyyy') {

                var AppDob = document.all("DATE_OF_BIRTH").value;
                if ((isDate(AppDob, "dd-MM-yyyy")) || (isDate(AppDob, "dd/MM/yyyy"))) {
                    var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    var retValCompare = getDateDiff(AppDob, BusinessDate);
                    if (retValCompare < 6470) {
                        //if (document.getElementById("REL_PER_RELATION_TYPE").checked == false && document.getElementById("REL_PER_RELATION_TYPE1").checked == false && document.getElementById("REL_PER_RELATION_TYPE2").checked == false && document.getElementById("REL_PER_ID_PROOF").value == 0 &&  document.getElementById("REL_PER_FIRST_NAME").value == "" && document.getElementById("REL_PER_LAST_NAME").value == "") 
                        //    {
                        //        sErrors = "Applicant is Minor please enter Related Person Details";
                        //        populateErrorTable(sErrors);
                        //    }

                        //if (document.getElementById("REL_PER_RELATION_TYPE").checked == false && document.getElementById("REL_PER_RELATION_TYPE1").checked == false && document.getElementById("REL_PER_RELATION_TYPE2").checked == false) {
                        //    sErrors = "Related Person Details : Please enter Related Person Type";
                        //    populateErrorTable(sErrors);
                        //}
                        if (document.getElementById("REL_PER_RELATION_TYPE").value == "0") {
                            sErrors = "Related Person Details : Please enter Related Person Type";
                            populateErrorTable(sErrors);
                        }

                        if (document.getElementById("REL_PER_FIRST_NAME").value == "" && document.getElementById("REL_PER_LAST_NAME").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person Name ";
                            populateErrorTable(sErrors);
                        }
                        /*
                        if (document.getElementById("REL_PER_ID_PROOF").value == 0) {
                            sErrors = "Related Person Details : Please select Related Person ID Proof ";
                            populateErrorTable(sErrors);
                        } */
                        if (document.getElementById("REL_PER_FIRST_NAME").value != "" && document.getElementById("REL_PER_GENDER").value == "") {
                            sErrors = "Related Person Details : Please select Related Person Gender ";
                            populateErrorTable(sErrors);
                        }

                        if (document.getElementById("REL_PER_UID").value != "" && document.getElementById("REL_PER_UID").value.length < 12) {
                            sErrors = "Related Person Details : Related Person UID length must not be less than 12 digit.";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_PAN_CARD").value != "" && document.getElementById("REL_PER_PAN_CARD").value.length < 10) {
                            sErrors = "Related Person Details : Related Person PAN length must not be less than 10 digit.";
                            populateErrorTable(sErrors);
                        }
                        //Added by chandni
                        if (document.getElementById("REL_PER_PREFIX").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person Prefix";
                            populateErrorTable(sErrors);
                        }








                        if (document.getElementById("REL_PER_PLACE_OF_DECLARATION").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person Place of Declaration";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_DATE_OF_DECLARATION").value == "dd/mm/yyyy") {
                            sErrors = "Related Person Details : Please enter Related Person Date of Declaration ";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_KYC_VERIFICATION_DATE").value == "dd/mm/yyyy") {
                            sErrors = "Related Person Details : Please enter Related Person KYC Verification Date";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_IPV_OFFICER_NAME").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person KYC Verification Name";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_IPV_OFFICER_DESIGNATION").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person KYC Verification Designation";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_IPV_OFFICER_BRANCH").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person KYC Verification Branch";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_IPV_OFFICER_CODE").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person KYC Verification EMP code";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_IPV_ORGANIZATION").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person Organization Name";
                            populateErrorTable(sErrors);
                        }
                        if (document.getElementById("REL_PER_IPV_ORGANIZATION_CODE").value == "") {
                            sErrors = "Related Person Details : Please enter Related Person Organization Code";
                            populateErrorTable(sErrors);
                        }
                        //End
                    }

                }
            }
            //Validation for Related person DOB is mandatory for CKYC both Indv/Non-Indv on 06/10/2020
            if (document.all("KRA_CODE").value == 3 && document.getElementById("REL_PER_RELATION_TYPE").value != "0") {
                if (document.all("ENTITY_TYPE").value == 'N') {
                    if (document.all("REL_PER_RELATION_TYPE").value == 'G' || document.all("REL_PER_RELATION_TYPE").value == 'A' || document.all("REL_PER_RELATION_TYPE").value == 'R') {
                        sErrors = "Related Person Details : The option selected for Related Person Type is not applicable for CKYC Non-Individual.";
                        populateErrorTable(sErrors);
                    }
                }
                if (document.all("ENTITY_TYPE").value == 'I') {
                    if (document.all("REL_PER_RELATION_TYPE").value == 'D' || document.all("REL_PER_RELATION_TYPE").value == 'PRM' || document.all("REL_PER_RELATION_TYPE").value == 'K'
                        || document.all("REL_PER_RELATION_TYPE").value == 'T' || document.all("REL_PER_RELATION_TYPE").value == 'P' || document.all("REL_PER_RELATION_TYPE").value == 'PRP'
                        || document.all("REL_PER_RELATION_TYPE").value == 'CAO' || document.all("REL_PER_RELATION_TYPE").value == 'B' || document.all("REL_PER_RELATION_TYPE").value == 'S'
                        || document.all("REL_PER_RELATION_TYPE").value == 'O' || document.all("REL_PER_RELATION_TYPE").value == 'POA' || document.all("REL_PER_RELATION_TYPE").value == 'OT') {

                        sErrors = "Related Person Details : The option selected for Related Person Type is not applicable for CKYC Individual.";
                        populateErrorTable(sErrors);
                    }
                }
                if (document.all("REL_PER_DOB").value == 'dd/mm/yyyy') {
                    sErrors = "Related Person Details : Date of Birth is required.";
                    populateErrorTable(sErrors);
                }
                if (document.all("REL_PER_GENDER").value == 'O') {
                    sErrors = "Related Person Details : The option selected for Gender is not applicable for CKYC.";
                    populateErrorTable(sErrors);
                }
                //Validation by Abhilash for Image names to be mandatory and extensions should be tiff/pdf/jpeg/jpg on 8/10/2020
                /* var imgPhotograph = document.all("IMG_NAME_PHOTOGRAPH").value;
                 if (imgPhotograph.split('.')[1] != 'tiff' && imgPhotograph.split('.')[1] != 'pdf' && imgPhotograph.split('.')[1] != 'jpeg' && imgPhotograph.split('.')[1] != 'jpg') {
                     sErrors = "Related Person Details : Image name in the folder for Photograph is mandatory and should be a tiff/pdf/jpeg/jpg image";
                     populateErrorTable(sErrors);
                 }
                 var imgNamePOA = document.all("IMG_NAME_POI").value;
                 if (imgNamePOA.split('.')[1] != 'tiff' && imgNamePOA.split('.')[1] != 'pdf' && imgNamePOA.split('.')[1] != 'jpeg' && imgNamePOA.split('.')[1] != 'jpg') {
                     sErrors = "Related Person Details : Image name for Proof of Identity and Address is mandatory and should be a tiff/pdf/jpeg/jpg image";
                     populateErrorTable(sErrors);
                 }
                 var imgNamePOCA = document.all("IMG_NAME_POA_CURRENT_ADD").value;
                 if (imgNamePOCA.split('.')[1] != 'tiff' && imgNamePOCA.split('.')[1] != 'pdf' && imgNamePOCA.split('.')[1] != 'jpeg' && imgNamePOCA.split('.')[1] != 'jpg') {
                     sErrors = "Related Person Details : Image name for Proof submitted for Current Address is mandatory and should be a tiff/pdf/jpeg/jpg image";
                     populateErrorTable(sErrors);
                 }*/
                if (document.all("PROOF_OF_ADDRESS").value == "08" && document.all("NATIONAL_POP_REG_LETTER").value == "") {
                    sErrors = "Related Person Details : National Population register letter is mandatory.";
                    populateErrorTable(sErrors);
                }
                if (document.all("PROOF_OF_ADDRESS").value == "09" && document.all("E_KYC_AUTHENTICATION").value == "") {
                    sErrors = "Related Person Details : E-KYC Authentication is mandatory.";
                    populateErrorTable(sErrors);
                }
                if (document.all("PROOF_OF_ADDRESS").value == "10" && document.all("OFFLINE_VERIFICATION_UID").value == "") {
                    sErrors = "Related Person Details : Offline verification of Aadhaar is mandatory.";
                    populateErrorTable(sErrors);
                }
                if (document.all("POI_SAME_AS_CURR_ADD").checked == false && document.all("CURR_ADDRESS_1").value == "") {
                    sErrors = "Related Person Details : Correspondence / Local Address Line 1 field is empty.";
                    populateErrorTable(sErrors);
                }
                if (document.all("POI_SAME_AS_CURR_ADD").checked == false && document.all("CURR_ADDRESS_STATE").value == "0" && document.all("CURR_ADDRESS_COUNTRY").value == 'IN') {
                    sErrors = "Related Person Details : Correspondence/ Local Address - State field is empty.";
                    populateErrorTable(sErrors);
                }
                if (document.all("POI_SAME_AS_CURR_ADD").checked == false && document.all("CURR_ADDRESS_DISTRICT").value == "" && document.all("CURR_ADDRESS_COUNTRY").value == 'IN') {
                    sErrors = "Related Person Details : Correspondence/ Local Address - District is empty.";
                    populateErrorTable(sErrors);
                }
                if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "I") {
                    if (document.all("PROOF_OF_ADDRESS").value == '01' || document.all("PROOF_OF_ADDRESS").value == '99' || document.all("PROOF_OF_ADDRESS").value == 'S01'
                        || document.all("PROOF_OF_ADDRESS").value == 'S02' || document.all("PROOF_OF_ADDRESS").value == 'S03' || document.all("PROOF_OF_ADDRESS").value == 'S04'
                        || document.all("PROOF_OF_ADDRESS").value == 'S05' || document.all("PROOF_OF_ADDRESS").value == 'S06') {
                        sErrors = "Related Person Details: The option selected for Proof of Address is not applicable for CKYC Individual.";
                        populateErrorTable(sErrors);
                    }
                }
                if (document.all("ENTITY_TYPE").value == "N" && document.all("REL_PER_RELATION_TYPE").value == "OT" && document.all("REL_PER_TYPE_OTHERS").value == "") {
                    sErrors = "Related Person Details : Related Person Type others is Mandatory if related person type is other (OT).";
                    populateErrorTable(sErrors);
                }
            }
            //Added By Chandni for Id Proof Validation on 16-03-2017
            if (document.all("KRA_CODE").value == 3) {
                if (document.all("ENTITY_TYPE").value == "I") {
                    if (document.getElementById("ID_TYPE1").selectedIndex == 0 /*&& document.getElementById("ID_TYPE2").selectedIndex == 0 && document.getElementById("ID_TYPE3").selectedIndex == 0
                        && document.getElementById("ID_TYPE4").selectedIndex == 0 && document.getElementById("ID_TYPE5").selectedIndex == 0*/) {
                        sErrors = "Proof of Identification : Proof of Identity is mandatory in case of CKYC Individual.";
                        populateErrorTable(sErrors);
                    }
                }
                //For Id Proof Details1
                if (
                    (document.getElementById("ID_TYPE1").selectedIndex != 0 && (document.getElementById("ID_NUMBER1").value == "")) ||
                    (document.getElementById("ID_TYPE1").selectedIndex == 0 && (document.getElementById("ID_NUMBER1").value != ""))
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 1 Details";
                    populateErrorTable(sErrors);
                }
                if (
                    (document.all("ID_PROOF_SUBMITTED1").checked == true || document.all("ID_VERIFICATION1").checked == true)
                    &&
                    (document.getElementById("ID_TYPE1").selectedIndex == 0 || document.getElementById("ID_NUMBER1").value == "")
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 1 Details otherwise Uncheck CheckBox";
                    populateErrorTable(sErrors);
                }
                //For Id Proof Details2       
                if (
                    (document.getElementById("ID_TYPE2").selectedIndex != 0 && (document.getElementById("ID_NUMBER2").value == "")) ||
                    (document.getElementById("ID_TYPE2").selectedIndex == 0 && (document.getElementById("ID_NUMBER2").value != ""))
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 2 Details";
                    populateErrorTable(sErrors);
                }
                if (
                    (document.all("ID_PROOF_SUBMITTED2").checked == true || document.all("ID_VERIFICATION2").checked == true)
                    &&
                    (document.getElementById("ID_TYPE2").selectedIndex == 0 || document.getElementById("ID_NUMBER2").value == "")
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 2 Details otherwise Uncheck CheckBox";
                    populateErrorTable(sErrors);
                }
                //For Id Proof Details3
                if (
                    (document.getElementById("ID_TYPE3").selectedIndex != 0 && (document.getElementById("ID_NUMBER3").value == "")) ||
                    (document.getElementById("ID_TYPE3").selectedIndex == 0 && (document.getElementById("ID_NUMBER3").value != ""))
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 3 Details";
                    populateErrorTable(sErrors);
                }
                if (
                    (document.all("ID_PROOF_SUBMITTED3").checked == true || document.all("ID_VERIFICATION3").checked == true)
                    &&
                    (document.getElementById("ID_TYPE3").selectedIndex == 0 || document.getElementById("ID_NUMBER3").value == "")
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 3 Details otherwise Uncheck CheckBox";
                    populateErrorTable(sErrors);
                }
                //For Id Proof Details4
                if (
                    (document.getElementById("ID_TYPE4").selectedIndex != 0 && (document.getElementById("ID_NUMBER4").value == "")) ||
                    (document.getElementById("ID_TYPE4").selectedIndex == 0 && (document.getElementById("ID_NUMBER4").value != ""))
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 4 Details";
                    populateErrorTable(sErrors);
                }
                if (
                    (document.all("ID_PROOF_SUBMITTED4").checked == true || document.all("ID_VERIFICATION4").checked == true)
                    &&
                    (document.getElementById("ID_TYPE4").selectedIndex == 0 || document.getElementById("ID_NUMBER4").value == "")
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 4 Details otherwise Uncheck CheckBox";
                    populateErrorTable(sErrors);
                }
                //For Id Proof Details5
                if (
                    (document.getElementById("ID_TYPE5").selectedIndex != 0 && (document.getElementById("ID_NUMBER5").value == "")) ||
                    (document.getElementById("ID_TYPE5").selectedIndex == 0 && (document.getElementById("ID_NUMBER5").value != ""))
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 5 Details";
                    populateErrorTable(sErrors);
                }
                if (
                    (document.all("ID_PROOF_SUBMITTED5").checked == true || document.all("ID_VERIFICATION5").checked == true)
                    &&
                    (document.getElementById("ID_TYPE5").selectedIndex == 0 || document.getElementById("ID_NUMBER5").value == "")
                ) {
                    sErrors = "Proof of Identification : Please select ID Proof 5 Details otherwise Uncheck CheckBox";
                    populateErrorTable(sErrors);
                }

                for (var i = 1; i <= 5; i++) {
                    if (document.all("ENTITY_TYPE").value == "I") {
                        if (document.all("ID_TYPE" + (i)).value == "1" || document.all("ID_TYPE" + (i)).value == "10" || document.all("ID_TYPE" + (i)).value == "2"
                            || document.all("ID_TYPE" + (i)).value == "3" || document.all("ID_TYPE" + (i)).value == "4" || document.all("ID_TYPE" + (i)).value == "5"
                            || document.all("ID_TYPE" + (i)).value == "6" || document.all("ID_TYPE" + (i)).value == "7" || document.all("ID_TYPE" + (i)).value == "8"
                            || document.all("ID_TYPE" + (i)).value == "9" || document.all("ID_TYPE" + (i)).value == "C" || document.all("ID_TYPE" + (i)).value == "Z"
                            || document.all("ID_TYPE" + (i)).value == "S01" || document.all("ID_TYPE" + (i)).value == "S02") {
                            sErrors = "Proof of Identification : The option selected for ID Proof " + i + " Details is not applicable for CKYC Individual.";
                            populateErrorTable(sErrors);
                        }
                    }
                    if (document.all("ID_TYPE" + (i)).value == "A" && document.all("ID_EXPIRY_DATE" + (i)).value == "dd/mm/yyyy" && document.all("ENTITY_TYPE").value == "N") {
                        sErrors = "Proof of Identification : Please enter Expiry date for Passport";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("ID_TYPE" + (i)).value == "D" && document.all("ID_EXPIRY_DATE" + (i)).value == "dd/mm/yyyy" && document.all("ENTITY_TYPE").value == "N") {
                        sErrors = "Proof of Identification : Please enter Expiry date for Driving License";
                        populateErrorTable(sErrors);
                    }
                }

                if (document.all("KRA_CODE").value == "3") {
                    if (document.all("PAN").value.length == 0 && document.all("FORM60").checked == false) {
                        sErrors = "Applicant Details: Please enter PAN or select FORM 60.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("PAN").value.length != 0 && document.all("FORM60").checked == true) {
                        sErrors = "Applicant Details: Please enter either PAN or select FORM 60. Both at the same time are not allowed";
                        populateErrorTable(sErrors);
                    }
                }
                if (document.all("KRA_CODE").value == "3" && document.getElementById("REL_PER_RELATION_TYPE").value != "0") {
                    if (document.all("REL_PER_PAN_CARD").value.length == 0 && document.all("REL_PER_FORM60").checked == false) {
                        sErrors = "Related Person Details: Please enter PAN details either select FORM 60.";
                        populateErrorTable(sErrors);
                    }
                    if (document.all("REL_PER_PAN_CARD").value.length != 0 && document.all("REL_PER_FORM60").checked == true) {
                        sErrors = "Related Person Details: Please enter either PAN or select FORM 60. Both at the same time are not allowed";
                        populateErrorTable(sErrors);
                    }
                }
                if ((document.all("IMAGE_TYPE1").value == "291" || document.all("IMAGE_TYPE1").value == "292" || document.all("IMAGE_TYPE1").value == "293")
                    && document.all("REL_PER_RELATION_TYPE").value == "0") {
                    sErrors = "Document upload:Image type 291, 292, 293 are allowed for related person only. Please select related person type.";
                    populateErrorTable(sErrors);
                }

                /*ManojK | 10th June 2026 | COSMOS CKYC file format changes starts */
                if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I")
                {
                    if (document.all("DIFFERENTLY_ABLED_FLAG_YES").checked == false && document.all("DIFFERENTLY_ABLED_FLAG_NO").checked == false) {
                        sErrors = "Applicant Details: Please select differently abled flag.";
                        populateErrorTable(sErrors);
                    }
                }

                if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" && document.getElementById("REL_PER_RELATION_TYPE").value != "0") {
                    if (document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").checked == false && document.all("REL_DIFFERENTLY_ABLED_FLAG_NO").checked == false) {
                        sErrors = "Related Person Details: Please select differently abled flag.";
                        populateErrorTable(sErrors);
                    }
                }

                if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I") {
                    if (document.all("DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("IMPAIRMENT_TYPE").value == -1 || document.all("IMPAIRMENT_TYPE").value == "")) {
                        sErrors = "Applicant Details: Please select impairment type.";
                        populateErrorTable(sErrors);
                    }
                }

                if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I") {
                    if (document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("REL_IMPAIRMENT_TYPE").value == -1 || document.all("REL_IMPAIRMENT_TYPE").value == "")) {
                        sErrors = "Related Person Details: Please select impairment type.";
                        populateErrorTable(sErrors);
                    }
                }

                if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I") {
                    if (document.all("DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("IMPAIRMENT_PERCENTAGE").value == 0 || document.all("IMPAIRMENT_PERCENTAGE").value == "")) {
                        sErrors = "Applicant Details: Please enter impairment percentage.";
                        populateErrorTable(sErrors);
                    }
                }

                if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" ) {
                    if (document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("REL_IMPAIRMENT_PERCENTAGE").value == 0 || document.all("REL_IMPAIRMENT_PERCENTAGE").value == "")) {
                        sErrors = "Related Person Details: Please enter impairment percentage.";
                        populateErrorTable(sErrors);
                    }
                }

            if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" ) {
                    if (document.all("DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("IMPAIRMENT_PERCENTAGE").value > 100)) {
                        sErrors = "Applicant Details: Please enter valid impairment percentage.";
                        populateErrorTable(sErrors);
                    }
                }

        if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" ) {
                    if (document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("REL_IMPAIRMENT_PERCENTAGE").value > 100)) {
                        sErrors = "Related Person Details: Please enter valid impairment percentage.";
                        populateErrorTable(sErrors);
                    }
                }

        if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" ) {
                    if (document.all("DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("UDID_NUMBER").value == 0 || document.all("UDID_NUMBER").value == "")) {
                        sErrors = "Applicant Details: Please enter UDID number.";
                        populateErrorTable(sErrors);
                    }
                }

        if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" ) {
                    if (document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("REL_UDID_NUMBER").value == 0 || document.all("REL_UDID_NUMBER").value == "")) {
                        sErrors = "Related Person Details: Please enter UDID number.";
                        populateErrorTable(sErrors);
                    }
                }

        if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" ) {
                    if (document.all("DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("UDID_NUMBER").value != "" && document.all("UDID_NUMBER").value.length != 18)) {
                        sErrors = "Applicant Details: Please enter valid UDID number.";
                        populateErrorTable(sErrors);
                    }
                }

        if (document.all("KRA_CODE").value == "3" && document.all("CONSTITUTION_TYPE").value == 01 && document.all("ENTITY_TYPE").value == "I" ) {
                    if (document.all("REL_DIFFERENTLY_ABLED_FLAG_YES").checked == true && (document.all("REL_UDID_NUMBER").value != "" && document.all("REL_UDID_NUMBER").value.length != 18)) {
                        sErrors = "Related Person Details: Please enter valid UDID number.";
                        populateErrorTable(sErrors);
                    }
                }
                
                /*ManojK | 10th June 2026 | COSMOS CKYC file format changes ends */
            }


            //End
            if (sErrors.length != 0) {
                return false;
            }
            else
                return true;
        }
        function enableDisableOldClientDetail() {
            if (document.all("IS_OLD_CLIENT").value == 'Y') {
                document.all("CLIENT_ID").disabled = false;
                document.all("CLIENT_ACTIVATION_DATE").disabled = false;
                document.all("CLIENT_UPDATION_DATE").disabled = false;
            }
            else {

                document.all("CLIENT_ID").disabled = true;
                document.all("CLIENT_ACTIVATION_DATE").disabled = true;
                document.all("CLIENT_UPDATION_DATE").disabled = true;

            }
        }
        function ClearOldClientDetail() {
            if (document.all("CLIENT_ACTIVATION_DATE").value != "dd/mm/yyyy" || document.all("CLIENT_ID").value != '' || document.all("CLIENT_UPDATION_DATE").value != "dd/mm/yyyy")
                if (!confirm('Are you sure, Do you want to clear the old client details?')) {
                    document.all("IS_OLD_CLIENT").value = 'Y';
                    return;
                }
                else {
                    document.all("CLIENT_ID").value = '';
                    document.all("CLIENT_ACTIVATION_DATE").value = 'dd/mm/yyyy';
                    document.all("CLIENT_UPDATION_DATE").value = 'dd/mm/yyyy';
                    return;
                }
        }
        function enableDisableExpiryDetails() {
            for (var i = 1; i <= 5; i++) {
                if (document.all("KRA_CODE").value == "3" && document.all("ENTITY_TYPE").value == "I") {
                    if (document.all("ID_TYPE" + (i)).value == "A") {
                        document.all("ID_EXPIRY_DATE" + (i)).value = "dd/mm/yyyy";
                        document.all("ID_EXPIRY_DATE" + (i)).disabled = true;
                    }
                    else if (document.all("ID_TYPE" + (i)).value == "D") {
                        document.all("ID_EXPIRY_DATE" + (i)).value = "dd/mm/yyyy";
                        document.all("ID_EXPIRY_DATE" + (i)).disabled = true;
                    }
                    else {
                        document.all("ID_EXPIRY_DATE" + (i)).value = "dd/mm/yyyy";
                        document.all("ID_EXPIRY_DATE" + (i)).disabled = true;
                    }
                } else {
                    if (document.all("ID_TYPE" + (i)).value == "A") {

                        document.all("ID_EXPIRY_DATE" + (i)).disabled = false;
                    }
                    else if (document.all("ID_TYPE" + (i)).value == "D") {
                        document.all("ID_EXPIRY_DATE" + (i)).disabled = false;
                    }
                    else {
                        document.all("ID_EXPIRY_DATE" + (i)).value = "dd/mm/yyyy";
                        document.all("ID_EXPIRY_DATE" + (i)).disabled = true;
                    }
                }
            }
            if (document.all('hdnMode').value == 'COPPY') {
                //Added by kajal to fetch id proof details
                var nodes = xmlIdMasters.getElementsByTagName("KYC_TMP_IDENTIFICATION_TYPE_DETAILS");
                if (nodes.length > 0) {
                    for (var i = 0; i < nodes.length; i++) {
                        var BO_KYC_REFERENCE_NO = nodes.item(i).attributes.item("0").text;
                        var ID_TYPE = nodes.item(i).attributes.item("1").text;
                        var ID_NUMBER = nodes.item(i).attributes.item("2").text;
                        var ID_EXPIRY_DATE = nodes.item(i).attributes.item("3").text;
                        var ID_PROOF_SUBMITTED = nodes.item(i).attributes.item("4").text;
                        var ID_VERIFICATION = nodes.item(i).attributes.item("5").text;

                        //    document.all("BO_KYC_REFERENCE_NO" + (i + 1)).value = BO_KYC_REFERENCE_NO;
                        document.all("ID_TYPE" + (i + 1)).value = ID_TYPE;
                        document.all("ID_NUMBER" + (i + 1)).value = ID_NUMBER;
                        if (ID_EXPIRY_DATE == "01/01/1900")
                            ID_EXPIRY_DATE = "dd/mm/yyyy";
                        document.all("ID_EXPIRY_DATE" + (i + 1)).value = ID_EXPIRY_DATE;
                        var chkIDPROOFSUBMITTED = document.all("ID_PROOF_SUBMITTED" + (i + 1))
                        if (ID_PROOF_SUBMITTED == "Y" || ID_PROOF_SUBMITTED == "on")
                            chkIDPROOFSUBMITTED.checked = true;
                        else
                            chkIDPROOFSUBMITTED.checked = false;

                        var chkIDVerification = document.all("ID_VERIFICATION" + (i + 1))
                        if (ID_VERIFICATION == "Y" || ID_VERIFICATION == "on")
                            chkIDVerification.checked = true;
                        else
                            chkIDVerification.checked = false;

                    }
                } else {
                    if (xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA")) {
                        var x = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA");
                        if (x.childNodes.length == 0)
                            return "";

                        //document.all("ID_TYPE1").value = "C";
                        for (var i = 0; i < x.childNodes.length; i++) {
                            //if (x.childNodes[i].tagName == "UID_DID" && x.childNodes[i].text != "") {
                            //    document.all("ID_TYPE1").value = "E";         //Removed to avoid setting UID(E) by default in Proof of identity, let user select manually 
                            //}
                            for (var j = 1; j <= 5; j++) {
                                if (x.childNodes[i].tagName == "PAN") {
                                    if (document.all("ID_TYPE" + (j)).value == "C") {
                                        if (x.childNodes[i].text != "") {
                                            document.all("ID_NUMBER" + (j)).value = x.childNodes[i].text;
                                        } else {
                                            document.all("ID_NUMBER" + (j)).value = "";
                                        }
                                    } else {
                                        document.all("ID_NUMBER" + (j)).value = "";
                                    }
                                }
                            }
                            if (x.childNodes[i].tagName == "UID_DID") {
                                for (var j = 1; j <= 5; j++) {
                                    if (document.all("ID_TYPE" + (j)).value == "E") {
                                        if (x.childNodes[i].text != "") {
                                            document.all("ID_NUMBER" + (j)).value = x.childNodes[i].text;
                                            document.all("PERM_FORN_ADD_PROOF_REF").value = x.childNodes[i].text;
                                            document.all("CORR_ADD_PROOF_REF").value = x.childNodes[i].text;
                                        } else {
                                            document.all("ID_NUMBER" + (j)).value = "";
                                        }
                                    } else {
                                        if (document.all("ID_TYPE" + (j)).value != "C") {
                                            document.all("ID_NUMBER" + (j)).value = "";
                                        }
                                    }

                                }
                            }
                        }
                    }
                }
            }
            //End
        }
        function CountNoOfDocuments() {
            var CountDoc = 0;
            for (var i = 0; i < 5; i++) {
                if (document.all("ID_PROOF_SUBMITTED" + (i + 1)).checked == true) {
                    CountDoc++;
                }
            }

            document.getElementById("NO_OF_DOCUMENTS_SUBMITTED").value = CountDoc;
        }
        /*  function enableDisableDiv()
          {
              if(document.getElementById("KRA_CODE").value == 3)
              {
                  alert(787);
                  document.getElementById("tabs1").style.width = "2PX";
                  document.getElementById("tabs1").style.visibility = "hidden";
                  document.getElementById("DetailsDiv").style.visibility = "hidden";
              }
          }*/
        function enableDisableIPVDetail() {
            if (document.all("IPV_PERFORMED").value == 'Y') {
                document.all("IPV_OFFICER_NAME").disabled = false;
                document.all("IPV_DATE").disabled = false;
                document.all("IPV_OFFICER_CODE").disabled = false;
                document.all("IPV_OFFICER_DESIGNATION").disabled = false;
                document.all("IPV_ORGANIZATION").disabled = false;
                //kajal
                if ((document.all("KRA_CODE").value == 3) && (document.all('hdnMode').value == 'NEW' || document.all('hdnMode').value == 'COPPY')) {

                    document.getElementById("IPV_OFFICER_CODE").value = document.getElementById("hdnIPV_OFFICER_CODE").value;
                    document.getElementById("IPV_OFFICER_NAME").value = document.getElementById("hdnIPV_OFFICER_NAME").value;
                    document.getElementById("IPV_OFFICER_DESIGNATION").value = document.getElementById("hdnIPV_OFFICER_DESIGNATION").value;
                    document.getElementById("IPV_ORGANIZATION").value = document.getElementById("hdnIPV_ORGANIZATION").value;
                }
                else {
                    //document.getElementById("IPV_OFFICER_NAME").value = "";
                    //document.getElementById("IPV_OFFICER_CODE").value = "";
                    //document.getElementById("IPV_OFFICER_DESIGNATION").value = "";
                    //document.getElementById("IPV_ORGANIZATION").value = "";

                    if (xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA")) {
                        var KRANode = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA");

                        for (var i = 0; i < KRANode.childNodes.length; i++) {
                            if (KRANode.childNodes[i].tagName == "IPV_OFFICER_NAME") {
                                if (KRANode.childNodes[i].text != "" || KRANode.childNodes[i].text != null) {
                                    document.getElementById("IPV_OFFICER_NAME").value = KRANode.childNodes[i].text;
                                }
                            }
                            if (KRANode.childNodes[i].tagName == "IPV_OFFICER_CODE") {
                                if (KRANode.childNodes[i].text != "" || KRANode.childNodes[i].text != null) {
                                    document.getElementById("IPV_OFFICER_CODE").value = KRANode.childNodes[i].text;
                                }
                            }
                            if (KRANode.childNodes[i].tagName == "IPV_OFFICER_DESIGNATION") {
                                if (KRANode.childNodes[i].text != "" || KRANode.childNodes[i].text != null) {
                                    document.getElementById("IPV_OFFICER_DESIGNATION").value = KRANode.childNodes[i].text;
                                }
                            }
                            if (KRANode.childNodes[i].tagName == "IPV_ORGANIZATION") {
                                if (KRANode.childNodes[i].text != "" || KRANode.childNodes[i].text != null) {
                                    document.getElementById("IPV_ORGANIZATION").value = KRANode.childNodes[i].text;
                                }
                            }
                        }
                    }

                }
                //  end
            }
            else {
                document.all("IPV_OFFICER_NAME").disabled = true;
                document.all("IPV_OFFICER_CODE").disabled = true;
                document.all("IPV_DATE").disabled = true;
                document.all("IPV_OFFICER_DESIGNATION").disabled = true;
                document.all("IPV_ORGANIZATION").disabled = true;

            }
        }
        function ClearIpv() {
            if (document.all("IPV_OFFICER_NAME").value != '' || document.all("IPV_OFFICER_CODE").value != '' || document.all("IPV_DATE").value != 'dd/mm/yyyy' || document.all("IPV_OFFICER_DESIGNATION").value != '' || document.all("IPV_ORGANIZATION").value != '') {
                if (confirm('Are you sure you want to clear IPV Details')) {
                    document.all("IPV_OFFICER_NAME").value = '';
                    document.all("IPV_OFFICER_CODE").value = '';
                    document.all("IPV_DATE").value = 'dd/mm/yyyy';
                    document.all("IPV_OFFICER_DESIGNATION").value = '';
                    document.all("IPV_ORGANIZATION").value = '';
                    return true;
                }
                else {
                    document.all("IPV_PERFORMED").value = 'Y'
                    return false;
                }
            }
        }

        function ValidateServerSideErrors() {	
            var strErrors = document.all("hdnErrorMessages").value;
            var errorString = strErrors.split("~");
            for (var i = 0; i < errorString.length; i++) {
                populateErrorTable(errorString[i]);
            }
            document.getElementById("errorDialog").style.visibility = "visible";
            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "inline";
            //document.all("cmdSave").style.display="inline";
            //return false ;		
        }

        function isSignatoryValid() {
            clearErrorTable();
            var isDateValid;
            isDateValid = ValidateSignatory();
            if (isDateValid) {

                return true;
            }
            else {
                document.getElementById("errorDialog").style.visibility = "visible";
                var errDlg = parent.frames("main").Tblerror;
                if (errDlg.style.display == "none")
                    errDlg.style.display = "inline";
                document.all("cmdSave").style.display = "inline";
                return false;
            }
        }

        function isHolderValid() {
            clearErrorTable();
            var isDateValid;
            isDateValid = ValidateHolder();
            if (isDateValid) {

                var Count = 0;
                var i;
                for (i = 1; i <= 5; i++) {

                    if (document.getElementById("ID_TYPE" + i).selectedIndex != 0 && document.getElementById("ID_NUMBER" + i).value != "")
                        Count = Count + 1;

                }
                document.getElementById("hdncount").value = Count;
                return true;
            }
            else {
                document.getElementById("errorDialog").style.visibility = "visible";
                var errDlg = parent.frames("main").Tblerror;
                if (errDlg.style.display == "none")
                    errDlg.style.display = "inline";
                document.all("cmdSave").style.display = "inline";
                return false;
            }
        }

        //To Hide Validation Summary
        function cmd_DisplayErrDialog_onclick() {
            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "block";
            else
                errDlg.style.display = "none";
        }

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
            return;
        }
        //----------------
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
        //----------------
        function clearErrorTable() {
            var oTable;
            oTable = document.all("Tblerror");
            for (curr_row = oTable.rows.length - 1; curr_row >= 0; curr_row--) {
                oTable.deleteRow(curr_row);
            }
        }

        function loadjscssfile(filename, filetype) {
            if (filetype == "js") { //if filename is a external JavaScript file
                var fileref = document.createElement('script')
                fileref.setAttribute("type", "text/javascript")
                fileref.setAttribute("src", filename)
            }
            else if (filetype == "css") { //if filename is an external CSS file
                var fileref = document.createElement("link")
                fileref.setAttribute("rel", "stylesheet")
                fileref.setAttribute("type", "text/css")
                fileref.setAttribute("href", filename)
            }
            if (typeof fileref != "undefined")
                document.getElementsByTagName("head")[0].appendChild(fileref)
        }

        function validateFileExtension(component) {
            var flag = 0;
            with (component) {
                var ext = value.substring(value.lastIndexOf('.') + 1);
                if (ext.toLowerCase() == 'tiff' || ext.toLowerCase() == 'jpg' || ext.toLowerCase() == 'jpeg' || ext.toLowerCase() == 'pdf') {
                    return true;
                }
                else {
                    return false;
                }
            }
        }
        function Upload_Click(type) {
            var sErrors = "";
            var FileSelector = document.getElementById("imgFile");
            if (document.getElementById("IMAGE_TYPE1").value == -1) {
                sErrors += "<li>Select Image Type to Upload.</li>";
            }
            if (type == "Upload") {
                if (document.getElementById("imgFile").value == "") {
                    sErrors += "<li>Browse File to Upload.</li>";
                }
                else if (!validateFileExtension(FileSelector)) {
                    sErrors += "<li>Select Proper file to upload. Allowed files are tiff/jpg/jpeg.</li>";
                }
            }
            if (sErrors != "") {
                document.getElementById("divError").innerHTML = sErrors;
                return false;
            }
        }
        function btnReset_click() {
            document.getElementById("IMAGE_TYPE1").value = -1;
            document.getElementById("imgFile").value = '';
            document.getElementById("imgFile").Text = "";

        }
        function DisableFullName() {
            if ((document.all("FATHER_SPOUSE_NAME").value != "") && (document.all("FATHER_SPOUSE_LAST_NAME").value != "")) {
                document.all("HOLDER_FATHER_NAME").value = "";
                document.all("HOLDER_FATHER_NAME").disabled = true;
            }
            else {
                document.all("HOLDER_FATHER_NAME").disabled = false;
            }

            if ((document.all("MOTHER_FIRST_NAME").value != "") && (document.all("MOTHER_LAST_NAME").value != "")) {
                document.all("MOTHER_FULL_NAME").value = "";
                document.all("MOTHER_FULL_NAME").disabled = true;
            }
            else {
                document.all("MOTHER_FULL_NAME").disabled = false;
            }

            if ((document.all("MAIDEN_FIRST_NAME").value != "") && (document.all("MAIDEN_LAST_NAME").value != "")) {
                document.all("MAIDEN_FULL_NAME").value = "";
                document.all("MAIDEN_FULL_NAME").disabled = true;
            }
            else {
                document.all("MAIDEN_FULL_NAME").disabled = false;
            }
        }
        function cmdAddSignatory_onClick(signame, category, SigrefNo) {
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
            //  newCell.innerHTML = "<input  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName" + refNo + "' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + signame + "'>"
            newCell.innerHTML = "<select name='PERM_FORN_ADD_PROOF' id='PERM_FORN_ADD_PROOF'></select>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  type='text' size='19' name='txtCategoryText' value = '" + category + "' >"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<input  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtSigReference' name = 'txtSigReferences' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"


            newCell = newRow.insertCell();
            newCell.innerHTML = "<input class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveSignatory'>";


        }
        function cmdRemoveSignatory_onClick(targetRow) {
            oTable = document.all("tblSignatories");

            // if ((targetRow.all("txtCategoryvalue").value * 1) <= (3))
            //  return;

            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);

            if ((oTable.rows.length) == rowIndex)
                document.all("hdnRefNo").value = (document.all("hdnRefNo").value * 1) - 1;

            if ((oTable.rows.length) == rowIndex)
                document.all("hdnSigRefNo").value = (document.all("hdnSigRefNo").value * 1) - 1;
        }

        function EnableJurisdiction() {

            if (document.all("JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG").checked == true) {
                document.all("JURISDICTION_RESIDENCE_COUNTRY").disabled = false;
                document.all("JUR_ADD_ADD_SAME_AS_PERM").disabled = false;
                document.all("JURISDICTION_ADDRESS_TYPE").disabled = false;
                document.all("JURISDICTION_ADDRESS_ADD1").disabled = false;
                document.all("JURISDICTION_ADDRESS_ADD2").disabled = false;
                document.all("JURISDICTION_ADDRESS_ADD3").disabled = false;
                document.all("JURISDICTION_ADDRESS_CITY").disabled = false;
                document.all("JURISDICTION_ADDRESS_COUNTRY").disabled = false;
                document.all("JURISDICTION_ADDRESS_STATE").disabled = false;
                document.all("JURISDICTION_ADDRESS_PROOF_ID").disabled = false;
                document.all("JURISDICTION_ADDRESS_PIN").disabled = false;

                return true;

            }
            else {
                document.all("JURISDICTION_RESIDENCE_COUNTRY").disabled = true;
                document.all("JUR_ADD_ADD_SAME_AS_PERM").disabled = true;
                document.all("JURISDICTION_ADDRESS_TYPE").disabled = true;
                document.all("JURISDICTION_ADDRESS_ADD1").disabled = true;
                document.all("JURISDICTION_ADDRESS_ADD2").disabled = true;
                document.all("JURISDICTION_ADDRESS_ADD3").disabled = true;
                document.all("JURISDICTION_ADDRESS_CITY").disabled = true;
                document.all("JURISDICTION_ADDRESS_COUNTRY").disabled = true;
                document.all("JURISDICTION_ADDRESS_STATE").disabled = true;
                document.all("JURISDICTION_ADDRESS_PROOF_ID").disabled = true;
                document.all("JURISDICTION_ADDRESS_PIN").disabled = true;

                return false;
            }
        }

        function enableDisableRelatedDetails() {
            if (document.getElementById("REL_PER_PASSPORT_NUMBER").value != "") {
                document.getElementById("REL_PER_PASSPORT_EXPIRYDATE").disabled = false;
            } else {
                document.all("REL_PER_PASSPORT_EXPIRYDATE").value = 'dd/mm/yyyy';
                document.getElementById("REL_PER_PASSPORT_EXPIRYDATE").disabled = true;
            }

            if (document.getElementById("REL_PER_DRIVING_LICENSE").value != "") {
                document.getElementById("REL_PER_DRIVING_LICENSE_EXPIRYDATE").disabled = false;
            } else {
                document.all("REL_PER_DRIVING_LICENSE_EXPIRYDATE").value = 'dd/mm/yyyy';
                document.getElementById("REL_PER_DRIVING_LICENSE_EXPIRYDATE").disabled = true;
            }

            if (document.getElementById("REL_PER_OTHERS_NAME").value != "") {
                document.getElementById("REL_PER_OTHER_IDENTIFICATION_NUMBER").disabled = false;
            } else {
                document.getElementById("REL_PER_OTHER_IDENTIFICATION_NUMBER").disabled = true;
            }
        }



    </script>
    <style type="text/css">
        .auto-style1 {
            WIDTH: 45px
        }

        .auto-style2 {
            WIDTH: 127px
        }

        .auto-style3 {
            WIDTH: 64px
        }
    </style>
</head>
<body onload="InitializeMenuArea();body_onload();">
    <div id="outerDiv" style="z-index: 1; position: absolute; width: 95%; visibility: visible; top: 10px; left: 50px">
        <form id="KRAform" method="post" runat="server">
            <label class="PageTitle">KYC Registration Details </label>
            <br>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label></TD>
				<div style="color: red" id="divError" runat="server"></div>
            <div id="mainDetailsDiv">
                <table id="mainDetailstTbl" cellspacing="0" cellpadding="0" width="100%">
                    <tr>
                        <td width="60%">
                            <table id="lftTbl" cellspacing="0" cellpadding="2" width="100%">
                                <tr>
                                    <td width="20%">KYC Agency</td>
                                    <td width="20%">
                                        
                                        <select id="KRA_CODE" dir="ltr" style="width: 129px" onchange="populateKRAMASTERS();fnSetControlPropertiesForKRAType();"
                                            name="KRA_CODE" runat="server">
                                            <%--<option value="1" selected>NDML</option>
												<option value="2">CVL-KRA</option>--%>
                                        </select></td>
                                    <td width="20%">Applicant Type<input id="hdnIsIndividualOrNonIndividual" style="width: 16px; height: 20px" type="hidden"
                                        size="1" value="I" name="hdnIsIndividualOrNonIndividual" runat="server"></td>
                                    <td width="30%">

                                        <select id="ENTITY_TYPE" style="width: 155px" onchange="ToggleFieldsForEntityType(this.value);populateKRAMASTERS();"
                                            name="ENTITY_TYPE" runat="server">
                                            <option value="I" selected>Individual</option>
                                            <option value="N">Non-Individual</option>
                                        </select></td>
                                </tr>
                                <tr>
                                    <td>Account Type</td>
                                    <td>
                                        <select id="ACCOUNT_TYPE" style="width: 129px" name="ACCOUNT_TYPE" runat="server">
                                        </select>
                                    </td>
                                    <td>Constitution Type
                                    </td>
                                    <td>
                                        <select id="CONSTITUTION_TYPE" style="width: 129px" name="CONSTITUTION_TYPE" runat="server"
                                            onchange="HideShowconstitutionType()">
                                        </select>
                                        <font color="red">*</font>
                                           
										</td>
                                        
									</tr>

                                    <tr id="trReason" style="display:none">
										<td></td>
										
										<td>
										</td>
                                        <td>
                                            Constitution Type Others
                                        </td>
										<td>
											 <input class="InputText" id="CONSTITUTION_TYPE_OTHERS" name="CONSTITUTION_TYPE_OTHERS" style="WIDTH: 300px; HEIGHT: 20px" maxlength="100" />
                                    </td>
                                        
                                </tr>
                                    
                                <tr>
                                    <td width="20%">Account Holder Type Flag</td>
                                    <td width="20%">
                                        <select id="ACCOUNT_HOLDER_TYPE_FLAG" style="width: 129px" name="ACCOUNT_HOLDER_TYPE_FLAG"
                                            runat="server">
                                        </select><font color="red">*</font>
                                    </td>
                                    <td width="20%">Account Holder Type</td>
                                    <td>
                                        <select id="ACCT_HOLDER_TYPE" style="width: 200px" name="ACCT_HOLDER_TYPE" runat="server">
                                        </select><font color="red">*</font>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Applicant First Name</td>
                                    <td colspan="4">
                                        <input class="InputText" id="APPLICANT_NAME_PREFIX" style="width: 40px; height: 20px" maxlength="5"
                                            size="33" name="APPLICANT_NAME_PREFIX" runat="server">&nbsp;<input class="InputText" id="APPLICANT_FIRST_NAME" style="width: 286px; height: 20px" maxlength="100"
                                                size="33" name="APPLICANT_FIRST_NAME" runat="server"><font color="red">*</font></FONT></td>
                                </tr>
                                <tr>
                                    <td>Applicant Middle Name</td>
                                    <td style="width: 4px" colspan="4">
                                        <input class="InputText" id="APPLICANT_MIDDLE_NAME" style="width: 330px; height: 20px"
                                            maxlength="100" size="49" name="APPLICANT_MIDDLE_NAME" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Applicant Last Name</td>
                                    <td style="width: 4px" colspan="4">
                                        <input class="InputText" id="APPLICANT_LAST_NAME" style="width: 330px; height: 20px" maxlength="100"
                                            size="49" name="APPLICANT_LAST_NAME" runat="server"><font color="red">*</font></FONT></td>
                                </tr>
                                <tr>
                                    <td>Applicant/Entity Full Name</td>
                                    <td style="width: 4px" colspan="4">
                                        <input class="InputText" id="HOLDER_NAME" style="width: 330px; height: 20px" maxlength="100"
                                            size="49" name="HOLDER_NAME" runat="server"><font color="red">*</font></FONT></td>
                                </tr>
                                <tr>
                                    <td>Pan No</td>
                                    <td>
                                        <input class="InputText" id="PAN" onblur="disablePanExemtionDetails();" style="height: 20px"
                                            maxlength="10" size="19" name="PAN" runat="server"><font color="red">*</font></FONT></td>
                                    <td>Appl No/Date</td>
                                    <td>
                                        <input class="InputText" id="APPLICATION_NO" style="width: 72px; height: 20px" maxlength="20"
                                            size="7" name="APPLICATION_NO" runat="server">
                                        <input class="InputText" id="DATE_OF_APPLICATION" style="width: 80px; height: 20px" maxlength="10"
                                            size="8" value="dd/mm/yyyy" name="DATE_OF_APPLICATION" runat="server" ctrlType="date"><span id="spnAPPLICATION_NO" style="color: red">*</span></td>
                                </tr>
                            </table>
                            <!--end of lftTbl-->
                        </td>
                        <td width="40%">
                            <table id="rgtTbl" cellspacing="0" cellpadding="2" align="right" border="1">
                                <tr>
                                    <td style="background-color: #99ccff" colspan="4">
                                        <label id="lblHolderInfoTitle" runat="server">
                                            <strong>Other Holders in this Applicant's 
													selected account</strong></label>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="4">
                                        <asp:DataGrid ID="grdHolderInfo" runat="server" Font-Names="Courier New" OnItemCommand="DataGrid_ItemCommand"
                                            AutoGenerateColumns="False" Width="100%" DataKeyField="KRA_KEY">
                                            <HeaderStyle BackColor="#99CCFF"></HeaderStyle>
                                            <Columns>
                                                <asp:ButtonColumn DataTextField="ACCT_ID" HeaderText="ACCT ID" CommandName="select"></asp:ButtonColumn>
                                                <asp:BoundColumn DataField="HOLDER" HeaderText="HOLDER"></asp:BoundColumn>
                                                <asp:BoundColumn DataField="HOLDER_NAME" HeaderText="HOLDER_NAME"></asp:BoundColumn>
                                                <asp:BoundColumn DataField="PAN" HeaderText="PAN"></asp:BoundColumn>
                                                <asp:BoundColumn DataField="KYC_STATUS" HeaderText="KYC_STATUS"></asp:BoundColumn>
                                                <asp:BoundColumn Visible="False" DataField="BO_KYC_REF_NO" HeaderText="KYC_ID"></asp:BoundColumn>
                                                <asp:BoundColumn Visible="False" DataField="KRA_KEY" HeaderText="KRA_KEY"></asp:BoundColumn>
                                            </Columns>
                                        </asp:DataGrid></td>
                                </tr>
                            </table>
                            <!--end of rgtTbl-->
                        </td>
                    </tr>
                </table>
                <!--end of mainTbl-->
            </div>
            <div id="buttonsDiv">
                <table class="clsTabSelected" id="buttonTbl" width="100%">
                    <tr>
                        <td class="clsTab" id="tabs1" style="width: 12%" onclick="DetailsDiv()">Exemption 
								Details<input accesskey="1" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                        <td class="clsTab" id="tabs2" style="width: 12%" onclick="applDetailsDiv()">Applicant 
								Details<input accesskey="2" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                        <td class="clsTab" id="tabs3" style="width: 12%" onclick="contactDetailsDiv()">Contact 
								Details
                            <input accesskey="3" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                        <td class="clsTab" id="tabs4" style="width: 13%" onclick="ProofofIdentityDiv()" width="15%">Proof 
								of Identity
                            <input accesskey="4" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                        <td class="clsTab" id="tabs5" style="width: 13%" onclick="otherDetailsDiv()" width="14%">Other 
								Details<input accesskey="5" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                        <td class="clsTab" id="tabs6" style="width: 13%" onclick="documentDetailsDiv()" width="15%">Document 
								Upload<input accesskey="6" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                        <td class="clsTab" id="tabs7" style="width: 13%" onclick="RelatedPersonDiv()" width="15%">Related 
								Person Details<input accesskey="7" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                        <td class="clsTab" id="tabs8" style="width: 12%" onclick="signatoryDiv()" width="14%">Signatory 
								Details<input accesskey="8" style="width: 0px; height: 0px" onclick="this.blur(); " type="button"></td>
                    </tr>
                </table>
                <input style="width: 8px; height: 22px" id="hdnCurrenttab" size="1" type="hidden" name="hdnCurrenttab"
                    runat="server">
                <div>
                    <table id="tblFrm" cellspacing="0" cellpadding="5" width="100%" border="1">
                        <tr>
                            <td>
                                <div id="DetailsDiv" style="display: block">
                                    <table id="DetailsTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td colspan="2"><strong>A. Exemption Details</strong></td>
                                        </tr>
                                        <tr>
                                            <td width="27%">Exempt Type</td>
                                            <td width="73%">
                                                <select id="PAN_EXEMPTION_FLAG" style="width: 150px" name="PAN_EXEMPTION_FLAG" runat="server">
                                                    <option value="0" selected>--Select--</option>
                                                    <option value="1">Regular</option>
                                                    <option value="2">Non-Regular</option>
                                                </select>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Exempt Category</td>
                                            <td>
                                                <select id="PAN_EXEMPTION_CATEGORY" style="width: 472px" name="PAN_EXEMPTION_CATEGORY" runat="server">
                                                </select></td>
                                        </tr>
                                        <tr>
                                            <td>Proof of ID for exempt cases</td>
                                            <td>
                                                <select id="PAN_EXEMPTION_PROOF" style="width: 472px" name="PAN_EXEMPTION_PROOF" runat="server">
                                                </select></td>
                                        </tr>
                                    </table>
                                    <!--end DetailsTbl-->
                                </div>
                                <!--end DetailsDiv    -->
                                <div id="applDetailsDiv" style="display: none">
                                    <table id="appDetailsTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td colspan="2"><strong>B. Applicant Details</strong></td>
                                        </tr>
                                        <tr>
                                            <td width="30%"></td>
                                            <td width="70%"></td>
                                        </tr>
                                        <tr id="FatherSpouseFlag">
                                            <td></td>
                                            <td>
                                                <input type="radio" id="FATHER_FLAG" name="FATHER_SPOUSE_FLAG" value="1" runat="server">Father 
													Name
                                                <input type="radio" id="SPOUSE_FLAG" name="FATHER_SPOUSE_FLAG" value="2" runat="server">Spouse 
													Name</td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Father/Spouse Name</td>
                                            <td>
                                                <input class="InputText" id="FATHER_SPOUSE_PREFIX" style="width: 40px; height: 20px" maxlength="5"
                                                    size="33" name="FATHER_SPOUSE_PREFIX" runat="server">&nbsp;
                                                <input class="InputText" id="FATHER_SPOUSE_NAME" style="width: 100px; height: 20px" maxlength="100"
                                                    onchange="DisableFullName()" size="33" name="FATHER_SPOUSE_NAME" runat="server">
                                                <input class="InputText" id="FATHER_SPOUSE_MIDDLE_NAME" style="width: 100px; height: 20px"
                                                    maxlength="100" size="33" name="FATHER_SPOUSE_MIDDLE_NAME" runat="server">
                                                <input class="InputText" id="FATHER_SPOUSE_LAST_NAME" style="width: 100px; height: 20px"
                                                    maxlength="100" size="33" name="FATHER_SPOUSE_LAST_NAME" runat="server" onchange="DisableFullName()"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Father/Spouse Full Name</td>
                                            <td>
                                                <input class="InputText" id="HOLDER_FATHER_NAME" style="width: 282px; height: 20px" maxlength="100"
                                                    size="33" name="HOLDER_FATHER_NAME" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Mother Name</td>
                                            <td>
                                                <input class="InputText" id="Applicant_Mother_Name_Prefix" style="width: 40px; height: 20px"
                                                    maxlength="5" size="33" name="Applicant_Mother_Name_Prefix" runat="server">&nbsp;
													<input class="InputText" id="MOTHER_FIRST_NAME" style="width: 100px; height: 20px" maxlength="100"
                                                        onchange="DisableFullName()" size="33" name="MOTHER_FIRST_NAME" runat="server">
                                                <input class="InputText" id="MOTHER_MIDDLE_NAME" style="width: 100px; height: 20px" maxlength="100"
                                                    size="33" name="MOTHER_MIDDLE_NAME" runat="server">
                                                <input class="InputText" id="MOTHER_LAST_NAME" style="width: 100px; height: 20px" maxlength="100"
                                                    size="33" name="MOTHER_LAST_NAME" runat="server" onchange="DisableFullName()"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Mother Full Name</td>
                                            <td>
                                                <input class="InputText" id="MOTHER_FULL_NAME" style="width: 282px; height: 20px" maxlength="100"
                                                    size="33" name="MOTHER_FULL_NAME" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Applicant Maiden Name</td>
                                            <td>
                                                <input class="InputText" id="MAIDEN_NAME_PREFIX" style="width: 40px; height: 20px" maxlength="5"
                                                    size="33" name="MAIDEN_NAME_PREFIX" runat="server">&nbsp;
                                                <input class="InputText" id="MAIDEN_FIRST_NAME" style="width: 100px; height: 20px" maxlength="100"
                                                    size="33" name="MAIDEN_FIRST_NAME" runat="server" onchange="DisableFullName()">
                                                <input class="InputText" id="MAIDEN_MIDDLE_NAME" style="width: 100px; height: 20px" maxlength="100"
                                                    size="33" name="MAIDEN_MIDDLE_NAME" runat="server">
                                                <input class="InputText" id="MAIDEN_LAST_NAME" style="width: 100px; height: 20px" maxlength="100"
                                                    size="33" name="MAIDEN_LAST_NAME" runat="server" onchange="DisableFullName()"></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Applicant Maiden Full Name</td>
                                            <td>
                                                <input class="InputText" id="MAIDEN_FULL_NAME" style="width: 282px; height: 20px" maxlength="100"
                                                    size="33" name="MAIDEN_FULL_NAME" runat="server"></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Gender</td>
                                            <td>
                                                <select id="GENDER" style="width: 100px" name="GENDER" runat="server">
                                                    <option value="0" selected>--Select--</option>
                                                    <option value="M">Male</option>
                                                    <option value="F">Female</option>
                                                    <option value="T">Transgender</option>
                                                </select><font color="red">*</font></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Marital Status</td>
                                            <td>
                                                <select id="MARITAL_STATUS" name="MARITAL_STATUS" runat="server">
                                                    <option value="01" selected>Married</option>
                                                    <option value="02">UnMarried</option>
                                                    <option value="03">Others</option>
                                                </select><font color="red">*</font></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Nationality</td>
                                            <td>
                                                <select id="NATIONALITY_FLAG" style="width: 240px" onchange="manageSpecifyOtherFields(this.name,'NATIONALITY');changeCountryAsPerNationality();"
                                                    name="NATIONALITY_FLAG" runat="server">
                                                </select>&nbsp;Specify if others&nbsp;<select id="NATIONALITY" style="width: 359px" name="NATIONALITY" runat="server"></select><font color="red">*</font></td>
                                            <tr>
                                                <td>Applicant Status
                                                </td>
                                                <td>
                                                    <select id="ENTITY_STATUS" style="width: 240px" onchange="manageSpecifyOtherFields(this.name,'ENTITY_STATUS_OTHERS');manageOptionalfields(this.name)"
                                                        name="ENTITY_STATUS" runat="server">
                                                    </select>&nbsp;Specify if others&nbsp;<input class="InputText" id="ENTITY_STATUS_OTHERS" style="height: 20px" maxlength="70"
                                                        name="ENTITY_STATUS_OTHERS" runat="server"><font color="red">*</font>
                                                </td>
                                            </tr>
                                        <tr>
                                            <td>Residential Status
                                            </td>
                                            <td>
                                                <select id="RESIDENTIAL_STATUS" style="width: 240px" name="RESIDENTIAL_STATUS" runat="server">
                                                </select>
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>ID Proof
                                            </td>
                                            <td>
                                                <select id="ID_PROOF" style="width: 700px" name="ID_PROOF" runat="server">
                                                </select><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Residential Status Proof</td>
                                            <td>
                                                <select id="RESIDENTIAL_STATUS_PROOF" style="width: 240px" name="RESIDENTIAL_STATUS_PROOF"
                                                    runat="server">
                                                </select></td>
                                        </tr>
                                        <tr>
                                            <td>Aadhar No.(UID No)/ Registration No</td>
                                            <td>
                                                <input class="InputText" id="UID_DID" style="height: 20px" maxlength="12" name="UID_DID"
                                                    runat="server">
                                                <input style="width: 80px; height: 20px" id="btnGetTokenFirstHolder" class="inputButton"
                                                    runat="server" value="Get Token" type="submit" name="btnGetTokenFirstHolder">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Aadhar Vault Ref. No</td>
                                            <td>
                                                <input class="InputText" id="AADHAR_VAULT_REF_NO" style="height: 20px" maxlength="75" name="AADHAR_VAULT_REF_NO"
                                                    runat="server">
                                                <input style="width: 80px; height: 20px" id="btnGetAadhar" class="inputButton" runat="server"
                                                    value="Get Aadhar" type="submit" name="btnGetAadhar">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Country of Incorporation</td>
                                            <td>
                                                <select id="COUNTRY_OF_INCORPORATION" style="width: 350px" name="COUNTRY_OF_INCORPORATION"
                                                    runat="server">
                                                </select>
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Country of residence as per Tax Laws</td>
                                            <td>
                                                <select id="COUNTRY_OF_RESIDENCE" style="width: 350px" name="COUNTRY_OF_RESIDENCE" runat="server">
                                                </select>
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Identification Type</td>
                                            <td>
                                                <select id="UNIQUE_IDENTIFICATION_TYPE" style="width: 350px" name="UNIQUE_IDENTIFICATION_TYPE"
                                                    runat="server"></select>

                                                   <%--commented by poojap--%>
                                                <%--<font color="red">*</font>--%>
                                            </td>
                                        </tr>
                                        <tr>
												<td></td>
												<td width="30%" colspan="2">
                                                    <asp:RadioButton ID="APPLICANT_TIN" Text="TIN" groupname="TIN&GST" value="T" runat="server" />
                                                    <asp:RadioButton ID="APPLICANT_GST" Text="GST" groupname="TIN&GST" value="G" runat="server" />
												</td>
											</tr>
                                        <tr>
                                            <td>Tax Identification Number (TIN) / GST</td>
                                            <td>
                                                <input class="InputText" id="TIN" style="height: 20px" maxlength="100" name="TIN" runat="server"></SELECT>
                                                <%--commented by poojap--%>
                                                <%--<font color="red">*</font>--%>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>TIN Issuing Country</td>
                                            <td>
                                                <select id="TIN_COUNTRY" style="width: 350px" name="TIN_COUNTRY" runat="server">
                                                </select><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="height: 18px"><span id="lblID_PROOF_OTHERS">PASSPORT / PIO Card / OCI Card 
														no.</span></td>
                                            <td style="height: 18px">
                                                <input class="InputText" id="ID_PROOF_OTHERS" style="height: 20px" maxlength="75" name="ID_PROOF_OTHERS"
                                                    runat="server">
                                                <span id="lblID_PROOF_OTHERS_REMARKS"></span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Date Of Birth /
													<br>
                                                Date Of Incorporation
                                            </td>
                                            <td>
                                                <input class="InputText" id="DATE_OF_BIRTH" style="width: 80px; height: 20px" maxlength="10"
                                                    size="8" value="dd/mm/yyyy" name="DATE_OF_BIRTH" runat="server" ctrlType="date"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <!-- added By Kajal -->
                                        <tr>
                                            <td>Country of Birth</td>
                                            <td>
                                                <select id="COUNTRY_OF_BIRTH" style="width: 350px" name="COUNTRY_OF_BIRTH" runat="server">
                                                </select>
                                                <!-- &nbsp;Specify if others&nbsp;<input class="InputText" id="COUNTRY_OF_BIRTH_OTHERS" maxLength="30" name="COUNTRY_OF_BIRTH_OTHERS"
														runat="server"> -->
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Place of Birth</td>
                                            <td>
                                                <input class="InputText" id="PLACE_OF_BIRTH" style="height: 20px" maxlength="100" name="PLACE_OF_BIRTH"
                                                    runat="server"></td>
                                        </tr>
                                        <!-- ManojK | 09th June 2026 | CKYC File fomat Changes for COSMOS -->
                                        <tr id="DifferentlyAbledStatusFlag" fieldcatg="Ind">
                                            <td>Differently Abled status flag</td>
                                            <td>
                                                <input type="radio" id="DIFFERENTLY_ABLED_FLAG_YES" name="DIFFERENTLY_ABLED_FLAG" value="1" runat="server">Yes
                                                <input type="radio" id="DIFFERENTLY_ABLED_FLAG_NO" name="DIFFERENTLY_ABLED_FLAG" value="2" runat="server">No  <font color="red">*</font></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Type of Impairment</td>
                                            <td>
                                                <select id="IMPAIRMENT_TYPE" style="width: 400px" name="IMPAIRMENT_TYPE" runat="server"></select>
                                            </td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Percentage of Impairment</td>
                                            <td>
                                                <input type="text" id="IMPAIRMENT_PERCENTAGE" style="width: 100px" name="IMPAIRMENT_PERCENTAGE" runat="server" maxlength="3">
                                            </td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>UDID Number</td>
                                            <td>
                                                <input type="text" id="UDID_NUMBER" style="width: 100px" name="UDID_NUMBER" runat="server" maxlength="18">
                                            </td>
                                         </tr>
                                        <!-- CKYC File format changes Ends -->
                                        <!-- end -->
                                        <tr>
                                            <td>Place of Incorporation</td>
                                            <td>
                                                <input class="InputText" id="PLACE_OF_INCORPORATION" style="height: 20px" maxlength="150"
                                                    name="PLACE_OF_INCORPORATION" runat="server"><font color="red">*</font></td>
                                        </tr>
                                        <tr fieldcatg="nonInd">
                                            <td>Date of Commencement</td>
                                            <td>
                                                <input class="InputText" id="DATE_OF_COMMENCEMENT" style="width: 80px; height: 20px" maxlength="10"
                                                    size="10" value="dd/mm/yyyy" name="DATE_OF_COMMENCEMENT" runat="server" ctrlType="date"><font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                                <td></td>
												<td>
													<input id="FORM60" type="checkbox" name="FORM60" runat="server">Form 60
												</td>
											</tr>
                                        <tr>
												<td>Document Recieved</td>
												<td>
													<%--<input class="InputText" id="DOCUMENT_RECIECVED" style="width: 282px; height: 20px" maxlength="3"
                                                    size="33" name="DOCUMENT_RECIECVED" runat="server">--%>
													<select id="DOCUMENT_RECIECVED" style="WIDTH: 150px" name="DOCUMENT_RECIECVED" runat="server">
														<option value="01" selected>Certified Copies</option>
														<option value="02">E-KYC data received from UIDAI</option>
														<option value="03">Data received from offline verification</option>
														<option value="04">Digital KYC process</option>
														<option value="05">Equivalent e-document</option>
														<option value="06">Video-based KYC</option>
													</select>
												</td>
                                            </tr>
                                    </table>
                                    <!--end appDetailsTbl-->
                                </div>
                                <!--end appDetailsDiv-->
                                <div id="contactDetailsDiv" style="display: none">
                                    <table id="contactDetailsTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td colspan="2"><strong>C1. Register Address (Permanent Address Details of Resident 
														Applicant/ Overseas Address for Non-Resident) </strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td></td>
                                            <td>
                                                <input id="PERM_FORN_ADD_SAME_AS_CORR" onclick="setCORR_ADD_TO_PERM_ADD();" type="checkbox"
                                                    name="PERM_FORN_ADD_SAME_AS_CORR" runat="server">
                                                <i>Permanent Address same as 
														above</i></td>
                                        </tr>
                                        <tr id="HideShowAdd">
                                            <td>Address Type</td>
                                            <td>
                                                <select id="PERM_FORN_ADD_TYPE" name="PERM_FORN_ADD_TYPE" runat="server">
                                                    <option value="01" selected>Resident/Business</option>
                                                    <option value="02">Residential</option>
                                                    <option value="03">Business</option>
                                                    <option value="04">Registered Office</option>
                                                    <option value="05">Unspecified</option>
                                                </select></td>
                                        </tr>
                                        <tr>
                                            <td>Address1</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_ADDRESS_1" style="width: 300px; height: 20px" maxlength="100"
                                                    name="PERM_FORN_ADDRESS_1" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>Address2</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_ADDRESS_2" style="width: 300px; height: 20px" maxlength="100"
                                                    name="PERM_FORN_ADDRESS_2" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Address3</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_ADDRESS_3" style="width: 300px; height: 20px" maxlength="100"
                                                    name="PERM_FORN_ADDRESS_3" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>City</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_CITY" style="width: 300px; height: 20px" maxlength="30"
                                                    name="PERM_FORN_CITY" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>Postal Code</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_PIN" style="height: 20px" maxlength="10" name="PERM_FORN_PIN"
                                                    runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>District</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_ADD_DISTIRCT" style="width: 300px; height: 20px"
                                                    name="PERM_FORN_ADD_DISTIRCT" runat="server" maxlength="50"></td>
                                        </tr>
                                        <tr>
                                            <td>Country</td>
                                            <td>
                                                <select id="PERM_FORN_COUNTRY" style="width: 350px" onchange="manageSpecifyOtherFields(this.name,'PERM_FORN_ADD_COUNTRY_OTHERS');"
                                                    name="PERM_FORN_COUNTRY" runat="server">
                                                </select>&nbsp;Specify if others&nbsp;<input class="InputText" id="PERM_FORN_ADD_COUNTRY_OTHERS" maxlength="30" name="PERM_FORN_ADD_COUNTRY_OTHERS"
                                                    runat="server"><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>State</td>
                                            <td>
                                                <select id="PERM_FORN_STATE" style="width: 350px" onchange="manageSpecifyOtherFields(this.name,'PERM_FORN_STATE_OTHERS');"
                                                    name="PERM_FORN_STATE" runat="server">
                                                </select>&nbsp;Specify if others&nbsp;<input class="InputText" id="PERM_FORN_STATE_OTHERS" maxlength="30" name="PERM_FORN_STATE_OTHERS"
                                                    runat="server"><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="2"><strong>C2.Proof of Permanent Address</strong></td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">Proof of Address Provided by Applicant</td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">
                                                <select id="PERM_FORN_ADD_PROOF" style="width: 900px" onchange="manageSpecifyOtherFields(this.name,'PERM_FORN_ADD_PROOF_OTHERS');"
                                                    name="PERM_FORN_ADD_PROOF" runat="server">
                                                </select><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Specify if others</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_ADD_PROOF_OTHERS" style="width: 500px; height: 20px"
                                                    name="PERM_FORN_ADD_PROOF_OTHERS" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Proof Ref. No.</td>
                                            <td>
                                                <input class="InputText" id="PERM_FORN_ADD_PROOF_REF" style="height: 20px" maxlength="100"
                                                    name="PERM_FORN_ADD_PROOF_REF" runat="server">&nbsp;Expiry Date&nbsp;
                                                <input class="InputText" id="PERM_FORN_ADD_PROOF_REF_EXPIRY" style="width: 80px; height: 20px"
                                                    maxlength="10" size="10" value="dd/mm/yyyy" name="PERM_FORN_ADD_PROOF_REF_EXPIRY" runat="server" ctrlType="date"><%--<span id="spnPERM_FORN_ADD_PROOF_REF" style="COLOR: red">*</span>--%>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td width="30%"><strong>C3. Address for Correspondence </strong>
                                            </td>
                                            <td width="70%">
                                                <input id="CORR_ADD_SAME_AS_PERM" onclick="setPERM_ADD_TO_CORR_ADD();" type="checkbox"
                                                    name="CORR_ADD_SAME_AS_PERM" runat="server"><i>&nbsp;Correspondence Address 
														same as below</i></td>
                                        </tr>
                                        <tr id="HideShowCorrAdd">
                                            <td>Address Type</td>
                                            <td>
                                                <select id="CORR_ADD_TYPE" name="CORR_ADD_TYPE" runat="server">
                                                    <option value="01" selected>Resident/Business</option>
                                                    <option value="02">Residential</option>
                                                    <option value="03">Business</option>
                                                    <option value="04">Registered Office</option>
                                                    <option value="05">Unspecified</option>
                                                </select></td>
                                        </tr>
                                        <tr>
                                            <td width="30%">Address1</td>
                                            <td width="70%">
                                                <input class="InputText" id="CORR_ADDRESS_1" style="width: 300px; height: 20px" maxlength="120"
                                                    name="CORR_ADDRESS_1" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>Address2</td>
                                            <td>
                                                <input class="InputText" id="CORR_ADDRESS_2" style="width: 300px; height: 20px" maxlength="120"
                                                    name="CORR_ADDRESS_2" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Address3</td>
                                            <td>
                                                <input class="InputText" id="CORR_ADDRESS_3" style="width: 300px; height: 20px" maxlength="120"
                                                    name="CORR_ADDRESS_3" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>City</td>
                                            <td>
                                                <input class="InputText" id="CORR_CITY" style="width: 300px; height: 20px" maxlength="30"
                                                    name="CORR_CITY" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>Postal Code</td>
                                            <td>
                                                <input class="InputText" id="CORR_PIN" style="height: 20px" maxlength="10" name="CORR_PIN"
                                                    runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>District</td>
                                            <td>
                                                <input class="InputText" id="CORR_ADD_DISTIRCT" name="CORR_ADD_DISTIRCT" style="width: 300px; height: 20px"
                                                    runat="server" maxlength="50"></td>
                                        </tr>
                                        <tr>
                                            <td>Country</td>
                                            <td>
                                                <select id="CORR_COUNTRY" style="width: 350px" onchange="manageSpecifyOtherFields(this.name,'CORR_COUNTRY_OTHERS');"
                                                    name="CORR_COUNTRY" runat="server">
                                                </select>&nbsp;Specify if others&nbsp;<input class="InputText" id="CORR_COUNTRY_OTHERS" maxlength="30" name="CORR_COUNTRY_OTHERS"
                                                    runat="server"><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>State</td>
                                            <td>
                                                <select id="CORR_STATE" style="width: 350px" onchange="manageSpecifyOtherFields(this.name,'CORR_STATE_OTHERS');"
                                                    name="CORR_STATE" runat="server">
                                                </select>&nbsp;Specify if others&nbsp;<input class="InputText" id="CORR_STATE_OTHERS" maxlength="30" name="CORR_STATE_OTHERS"
                                                    runat="server"><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td><strong>C4. Contact Details </strong>
                                            </td>
                                            <td>&nbsp;ISD&nbsp;&nbsp;&nbsp; STD &nbsp; No.</td>
                                            <tr>
                                        <tr>
                                            <td>Tel.(Off)</td>
                                            <td>
                                                <input class="InputText" id="OFF_TEL_ISD" style="width: 58px; height: 20px" maxlength="9"
                                                    name="OFF_TEL_ISD" runat="server">
                                                <input class="InputText" id="OFF_TEL_STD" style="width: 60px; height: 20px" maxlength="9"
                                                    name="OFF_TEL_STD" runat="server">
                                                <input class="InputText" id="OFF_TEL_NO" style="width: 138px; height: 20px" maxlength="13"
                                                    name="OFF_TEL_NO" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Tel.(Res)</td>
                                            <td>
                                                <input class="InputText" id="RES_TEL_ISD" style="width: 58px; height: 20px" maxlength="9"
                                                    name="RES_TEL_ISD" runat="server">
                                                <input class="InputText" id="RES_TEL_STD" style="width: 60px; height: 20px" maxlength="9"
                                                    name="RES_TEL_STD" runat="server">
                                                <input class="InputText" id="RES_TEL_NO" style="width: 138px; height: 20px" maxlength="13"
                                                    name="RES_TEL_NO" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Mobile</td>
                                            <td>
                                                <input class="InputText" id="MOB_TEL_ISD" style="width: 58px; height: 20px" maxlength="9"
                                                    name="MOB_TEL_ISD" runat="server">&nbsp;
                                                <input class="InputText" id="MOB_TEL_NO" style="width: 138px; height: 20px; margin-left: 60px"
                                                    maxlength="13" name="MOB_TEL_NO" runat="server"></td>
                                        </tr>
                                        <tr id="HideShowMobile2">
												<td>Mobile 2</td>
												<td>
													<input class="InputText" id="ISD_2" style="WIDTH: 58px; HEIGHT: 20px" maxlength="9"
														name="ISD_2" runat="server">&nbsp; <input class="InputText" id="MOBILE_NO_2" style="WIDTH: 138px; HEIGHT: 20px; MARGIN-LEFT: 60px"
														maxlength="20" name="MOBILE_NO_2" runat="server"></td>
											</tr>
                                        <tr>
                                            <td>Office Fax</td>
                                            <td>
                                                <input class="InputText" id="FAX_TEL_ISD" style="width: 58px; height: 20px" maxlength="9"
                                                    name="FAX_TEL_ISD" runat="server">
                                                <input class="InputText" id="FAX_TEL_STD" style="width: 60px; height: 20px" maxlength="9"
                                                    name="FAX_TEL_STD" runat="server">
                                                <input class="InputText" id="FAX_TEL_NO" style="width: 138px; height: 20px" maxlength="13"
                                                    name="FAX_TEL_NO" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Email</td>
                                            <td>
                                                <input class="InputText" id="HOLDER_EMAIL_ID" style="width: 352px; height: 18px" maxlength="50"
                                                    size="53" name="HOLDER_EMAIL_ID" runat="server"></td>
                                        </tr>
                                        <tr id="HideShowEmail2">
												<td>Email 2</td>
												<td>
													<input class="InputText" id="EMAIL_ID_2" style="WIDTH: 352px; HEIGHT: 18px" maxlength="50"
														size="53" name="EMAIL_ID_2" runat="server"></td>
											</tr>
                                        <tr>
                                            <td colspan="2"><strong>C5.Proof of Correspondence Address</strong></td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">Proof of Address Provided by Applicant</td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">
                                                <select id="CORR_ADD_PROOF" style="width: 900px" onchange="manageSpecifyOtherFields(this.name,'CORR_ADD_PROOF_OTHERS');"
                                                    name="CORR_ADD_PROOF" runat="server">
                                                </select><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td width="27%">Specify if others</td>
                                            <td width="73%">
                                                <input class="InputText" id="CORR_ADD_PROOF_OTHERS" style="width: 500px; height: 20px"
                                                    name="CORR_ADD_PROOF_OTHERS" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td width="27%">Proof Ref. No.</td>
                                            <td width="73%">
                                                <input class="InputText" id="CORR_ADD_PROOF_REF" style="height: 20px" maxlength="100" name="CORR_ADD_PROOF_REF"
                                                    runat="server">&nbsp;Expiry Date&nbsp;
                                                <input class="InputText" id="CORR_ADD_PROOF_REF_EXPIRY" style="width: 80px; height: 20px"
                                                    maxlength="10" size="8" value="dd/mm/yyyy" name="CORR_ADD_PROOF_REF_EXPIRY" runat="server" ctrlType="date"><%--<span id="spnCORR_ADD_PROOF_REF" style="COLOR: red">*</span>--%>
                                            </td>
                                        </tr>
                                    </table>
                                    <!-- Added By Kajal -->
                                    <table id="Juri_Add" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td colspan="2"><strong>C6. Jurisdiction Address </strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td></td>
                                            <td>
                                                <input id="JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG" type="checkbox" name="JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG"
                                                    onclick="EnableJurisdiction();" runat="server">If applicant resident for 
													tax purposes in Jurisdiction outside India
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Jurisdiction Residence Country</td>
                                            <td>
                                                <select id="JURISDICTION_RESIDENCE_COUNTRY" style="width: 350px" name="JURISDICTION_RESIDENCE_COUNTRY"
                                                    disabled runat="server">
                                                </select>
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>same as Current/ Permanent/ Overseas or Correspondence/ Local address
                                            </td>
                                            <td>
                                                <select id="JUR_ADD_ADD_SAME_AS_PERM" style="width: 350px" name="JUR_ADD_ADD_SAME_AS_PERM"
                                                    disabled runat="server" onchange="setJURISDICTION_ADD_TO_PERM_ADD();">
                                                    <option value="0" selected>--Select--</option>
                                                    <option value="1">Address in jurisdiction same as Current/Permanent/ Overseas 
															address</option>
                                                    <option value="2">Address in jurisdiction same as Correspondence/ Local address</option>
                                                    <option value="3">Address in jurisdiction is different</option>
                                                </select></td>
                                        </tr>
                                        <tr>
                                            <td>Address Type</td>
                                            <td>
                                                <select id="JURISDICTION_ADDRESS_TYPE" name="JURISDICTION_ADDRESS_TYPE" disabled runat="server">
                                                    <option value="01" selected>Resident/Business</option>
                                                    <option value="02">Residential</option>
                                                    <option value="03">Business</option>
                                                    <option value="04">Registered Office</option>
                                                    <option value="05">Unspecified</option>
                                                </select></td>
                                        </tr>
                                        <tr>
                                            <td>Address1</td>
                                            <td>
                                                <input class="InputText" id="JURISDICTION_ADDRESS_ADD1" style="width: 300px; height: 20px"
                                                    disabled maxlength="55" name="JURISDICTION_ADDRESS_ADD1" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>Address2</td>
                                            <td>
                                                <input class="InputText" id="JURISDICTION_ADDRESS_ADD2" style="width: 300px; height: 20px"
                                                    disabled maxlength="55" name="JURISDICTION_ADDRESS_ADD2" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Address3</td>
                                            <td>
                                                <input class="InputText" id="JURISDICTION_ADDRESS_ADD3" style="width: 300px; height: 20px"
                                                    disabled maxlength="55" name="JURISDICTION_ADDRESS_ADD3" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>City</td>
                                            <td>
                                                <input class="InputText" id="JURISDICTION_ADDRESS_CITY" style="width: 300px; height: 20px"
                                                    disabled maxlength="50" name="JURISDICTION_ADDRESS_CITY" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>Postal Code</td>
                                            <td>
                                                <input class="InputText" id="JURISDICTION_ADDRESS_PIN" style="height: 20px" maxlength="10"
                                                    disabled name="JURISDICTION_ADDRESS_PIN" runat="server"><font color="red">*</font></FONT></td>
                                        </tr>
                                        <tr>
                                            <td>Country</td>
                                            <td>
                                                <select id="JURISDICTION_ADDRESS_COUNTRY" style="width: 350px" name="JURISDICTION_ADDRESS_COUNTRY"
                                                    disabled runat="server">
                                                </select>
                                                <!-- &nbsp;Specify if 
													others&nbsp;<input class="InputText" id="Jurisdiction_Address_Country_OTHERS" maxLength="30" name="Jurisdiction_Address_Country_OTHERS"
														runat="server"> -->
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>State</td>
                                            <td>
                                                <select id="JURISDICTION_ADDRESS_STATE" style="width: 350px" name="JURISDICTION_ADDRESS_STATE"
                                                    disabled runat="server">
                                                </select>
                                                <!--  &nbsp;Specify if 
													others&nbsp;<input class="InputText" id="Jurisdiction_Address_StateOTHERS" maxLength="30" name="Jurisdiction_Address_StateOTHERS"
														runat="server"> -->
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="2"><strong>C7.Proof of Jurisdiction Address</strong></td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">Proof of Address Provided by Applicant</td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">
                                                <select id="JURISDICTION_ADDRESS_PROOF_ID" style="width: 900px" name="JURISDICTION_ADDRESS_PROOF_ID"
                                                    disabled runat="server">
                                                </select>
                                            </td>
                                        </tr>
                                    </table>
                                    <!--
                                            <TR>
												<TD width="27%">Specify if others</TD>
												<TD width="73%"><INPUT class="InputText" id="JURISDICTION_ADDRESS_PROOF_ID_OTHERS" style="WIDTH: 500px; HEIGHT: 20px"
														name="JURISDICTION_ADDRESS_PROOF_ID_OTHERS" runat="server"></TD>
											</TR> -->
                                    <!-- end -->
                                    <!--end contactDetailsTbl-->
                                </div>
                                <!--end contactDetailsDiv-->
                                <!-- Start Proof of Identification -->
                                <div id="ProofofIdentityDiv" style="display: none">
                                    <table id="ProofofIdentityTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td>
                                                <strong>Id Proof Type</strong>
                                            </td>
                                            <td>
                                                <strong>Proof Ref. No. </strong>
                                            </td>
                                            <td>
                                                <strong>Expiry Date</strong>
                                            </td>
                                            <td>
                                                <strong>Id Proof Submitted </strong>
                                            </td>
                                            <td>
                                                <strong>Id Verification</strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <select id="ID_TYPE1" style="width: 400px" onchange="enableDisableExpiryDetails();" name="ID_TYPE1"
                                                    runat="server">
                                                </select></td>
                                            <td>
                                                <input class="InputText" id="ID_NUMBER1" style="height: 20px" maxlength="20" name="ID_NUMBER1"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input class="InputText" id="ID_EXPIRY_DATE1" style="width: 80px; height: 20px" ctrlType="date"
                                                    maxlength="10" size="10" value="dd/mm/yyyy" name="ID_EXPIRY_DATE1" runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_PROOF_SUBMITTED1" type="checkbox" name="ID_PROOF_SUBMITTED1" onchange="CountNoOfDocuments();"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_VERIFICATION1" type="checkbox" name="ID_VERIFICATION1" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <select id="ID_TYPE2" style="width: 400px" onchange="enableDisableExpiryDetails();" name="ID_TYPE2"
                                                    runat="server">
                                                </select></td>
                                            <td>
                                                <input class="InputText" id="ID_NUMBER2" style="height: 20px" maxlength="20" name="ID_NUMBER2"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input class="InputText" id="ID_EXPIRY_DATE2" style="width: 80px; height: 20px" ctrlType="date"
                                                    maxlength="10" size="10" value="dd/mm/yyyy" name="ID_EXPIRY_DATE2" runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_PROOF_SUBMITTED2" type="checkbox" name="ID_PROOF_SUBMITTED2" onchange="CountNoOfDocuments();"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_VERIFICATION2" type="checkbox" name="ID_VERIFICATION2" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <select id="ID_TYPE3" style="width: 400px" onchange="enableDisableExpiryDetails();" name="ID_TYPE3"
                                                    runat="server">
                                                </select></td>
                                            <td>
                                                <input class="InputText" id="ID_NUMBER3" style="height: 20px" maxlength="20" name="ID_NUMBER3"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input class="InputText" id="ID_EXPIRY_DATE3" style="width: 80px; height: 20px" ctrlType="date"
                                                    maxlength="10" size="10" value="dd/mm/yyyy" name="ID_EXPIRY_DATE3" runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_PROOF_SUBMITTED3" type="checkbox" name="ID_PROOF_SUBMITTED3" onchange="CountNoOfDocuments();"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_VERIFICATION3" type="checkbox" name="ID_VERIFICATION3" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <select id="ID_TYPE4" style="width: 400px" onchange="enableDisableExpiryDetails();" name="ID_TYPE4"
                                                    runat="server">
                                                </select></td>
                                            <td>
                                                <input class="InputText" id="ID_NUMBER4" style="height: 20px" maxlength="20" name="ID_NUMBER4"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input class="InputText" id="ID_EXPIRY_DATE4" style="width: 80px; height: 20px" ctrlType="date"
                                                    maxlength="10" size="10" value="dd/mm/yyyy" name="ID_EXPIRY_DATE4" runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_PROOF_SUBMITTED4" type="checkbox" name="ID_PROOF_SUBMITTED4" onchange="CountNoOfDocuments();"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_VERIFICATION4" type="checkbox" name="ID_VERIFICATION4" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <select id="ID_TYPE5" style="width: 400px" onchange="enableDisableExpiryDetails();" name="ID_TYPE5"
                                                    runat="server">
                                                </select></td>
                                            <td>
                                                <input class="InputText" id="ID_NUMBER5" style="height: 20px" maxlength="20" name="ID_NUMBER5"
                                                    runat="server">
                                            </td>
                                            <td>
                                                <input class="InputText" id="ID_EXPIRY_DATE5" style="width: 80px; height: 20px" ctrlType="date"
                                                    maxlength="10" size="10" value="dd/mm/yyyy" name="ID_EXPIRY_DATE5" runat="server">
                                            </td>
                                            <td>
                                                <input id="ID_PROOF_SUBMITTED5" type="checkbox" name="ID_PROOF_SUBMITTED5" onchange="CountNoOfDocuments();"
                                                    runat="server">&nbsp;
                                            </td>
                                            <td>
                                                <input id="ID_VERIFICATION5" type="checkbox" name="ID_VERIFICATION5" runat="server">&nbsp;
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <!-- end -->
                                <div id="otherDetailsDiv" style="display: none">
                                    <table id="otherDetailsTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td colspan="2"><strong>D. Other Details</strong></td>
                                        </tr>
                                        <tr>
                                            <td width="27%">Gross Annual Income Details</td>
                                            <td width="73%">
                                                <select id="GROSS_ANNUAL_INCOME" style="width: 281px" name="GROSS_ANNUAL_INCOME" runat="server">
                                                </select><span id="spnGROSS_ANNUAL_INCOME" style="color: red">*</span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Net Worth Details</td>
                                            <td>
                                                <input class="InputText" id="NETWORTH" style="width: 152px; height: 20px" maxlength="17"
                                                    name="NETWORTH" runat="server">&nbsp; as on&nbsp;
                                                <input class="InputText" id="NETWORTH_DATE" style="width: 81px; height: 20px" maxlength="10"
                                                    size="8" value="dd/mm/yyyy" name="NETWORTH_DATE" runat="server" ctrlType="date"><span id="spnNETWORTH" style="color: red">*</span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Occupation Details</td>
                                            <td>
                                                <select id="OCCUPATION" style="width: 281px" onchange="manageSpecifyOtherFields(this.name,'OCCUPATION_OTHERS');"
                                                    name="OCCUPATION" runat="server">
                                                </select><font color="red">*</font>&nbsp;Specify if others&nbsp;<input class="InputText" id="OCCUPATION_OTHERS" style="width: 258px; height: 20px" maxlength="50"
                                                    size="37" name="OCCUPATION_OTHERS" runat="server"><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Political Connection</td>
                                            <td>
                                                <select id="POLITICAL_CONNECTION" style="width: 281px" name="POLITICAL_CONNECTION" runat="server">
                                                </select><span id="POLITICAL_CONNECTIONspn"><font color="red">*</font></span></td>
                                        </tr>
                                        <tr>
                                            <td>Additionally Applicable</td>
                                            <td>
                                                <select id="OTHER_INFO_FLAG" style="width: 150px" name="OTHER_INFO_FLAG" runat="server">
                                                    <option value="Y" selected>Applicable</option>
                                                    <option value="N">Not-Applicable</option>
                                                </select>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Any other Information</td>
                                            <td>
                                                <textarea class="InputText" onkeypress="return setRemarksMaxSize();" id="OTHER_INFO_REMARKS"
                                                    style="width: 282px; height: 74px" name="OTHER_INFO_REMARKS" rows="4" cols="32" runat="server"></textarea></td>
                                        </tr>
                                        <tr>
                                            <td>Declaration Date</td>
                                            <td>
                                                <input class="InputText" id="DATE_OF_DECLARATION" style="width: 80px; height: 20px" maxlength="10"
                                                    size="8" value="dd/mm/yyyy" name="DATE_OF_DECLARATION" runat="server" ctrlType="date"><font color="red">*</font></td>
                                        </tr>
                                        <!-- Added by kajal -->
                                        <tr>
                                            <td>Place of Declaration</td>
                                            <td>
                                                <input class="InputText" id="PLACE_OF_DECLARATION" style="width: 282px; height: 20px" maxlength="50"
                                                    size="37" name="PLACE_OF_DECLARATION" runat="server"><span id="spnplaceofdeclaration"><font color="red">*</font></span></td>
                                        </tr>
                                        <tr>
                                            <td>Risk Category</td>
                                            <td>
                                                <select id="Risk_Category" style="width: 150px" name="Risk_Category" runat="server">
                                                    <option value="01">High</option>
                                                    <option value="02">Medium</option>
                                                    <option value="03" selected>Low</option>
                                                </select></td>
                                        </tr>
                                        <tr>
                                            <td>Organisation Code</td>
                                            <td>
                                                <input class="InputText" id="ORGANISATION_CODE" style="width: 282px; height: 20px" maxlength="20"
                                                    size="37" name="ORGANISATION_CODE" runat="server"></td>
                                        </tr>
                                        <!-- end -->
                                        <tr>
                                            <td>In-Person Verification (IPV) Performed</td>
                                            <td>
                                                <select id="IPV_PERFORMED" style="width: 56px" onchange="ClearIpv();enableDisableIPVDetail();"
                                                    name="IPV_PERFORMED" runat="server">
                                                    <option value="Y" selected>Yes</option>
                                                    <option value="N">No</option>
                                                </select>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;IPV 
													done on&nbsp;
                                                <input class="InputText" id="IPV_DATE" style="width: 80px; height: 20px" maxlength="10"
                                                    size="8" value="dd/mm/yyyy" name="IPV_DATE" runat="server" ctrlType="date"><span id="spnIPV_PERFORMED" style="color: red">*</span></td>
                                        </tr>
                                        <tr>
                                            <td>IPV Officer Name</td>
                                            <td>
                                                <input class="InputText" id="IPV_OFFICER_NAME" style="width: 282px; height: 20px" maxlength="30"
                                                    size="41" name="IPV_OFFICER_NAME" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>IPV Officer Code</td>
                                            <td>
                                                <input class="InputText" id="IPV_OFFICER_CODE" style="width: 282px; height: 20px" maxlength="50"
                                                    size="41" name="IPV_OFFICER_CODE" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>IPV Officer Designation</td>
                                            <td>
                                                <input class="InputText" id="IPV_OFFICER_DESIGNATION" style="width: 282px; height: 20px"
                                                    maxlength="20" size="41" name="IPV_OFFICER_DESIGNATION" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>IPV <span lang="EN-US">Organization</span> Name</td>
                                            <td>
                                                <input class="InputText" id="IPV_ORGANIZATION" style="width: 282px; height: 20px" maxlength="70"
                                                    size="41" name="IPV_ORGANIZATION" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Old Client</td>
                                            <td>
                                                <select id="IS_OLD_CLIENT" style="width: 56px" onchange="ClearOldClientDetail();enableDisableOldClientDetail();"
                                                    name="IS_OLD_CLIENT" runat="server">
                                                    <option value="Y" selected>Yes</option>
                                                    <option value="N">No</option>
                                                </select>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Client activation on
                                                <input class="InputText" id="CLIENT_ACTIVATION_DATE" style="width: 80px; height: 20px"
                                                    maxlength="10" size="8" value="dd/mm/yyyy" name="CLIENT_ACTIVATION_DATE" runat="server" ctrlType="date">&nbsp;Client 
													updation on
                                                <input class="InputText" id="CLIENT_UPDATION_DATE" style="width: 80px; height: 20px" maxlength="10"
                                                    size="8" value="dd/mm/yyyy" name="CLIENT_UPDATION_DATE" runat="server" ctrlType="date"></td>
                                        </tr>
                                        <tr>
                                            <td>Client ID</td>
                                            <td>
                                                <input class="InputText" id="CLIENT_ID" style="width: 282px; height: 20px" maxlength="16"
                                                    size="41" name="CLIENT_ID" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>No. of Document Received</td>
                                            <td>
                                                <input class="InputText" id="NO_OF_DOCUMENTS_SUBMITTED" style="width: 56px; height: 20px"
                                                    maxlength="4" name="NO_OF_DOCUMENTS_SUBMITTED" runat="server">&nbsp;&nbsp; 
													Document received on
                                                <input class="InputText" id="DOC_RECEIPT_DATE_AT_KRA" style="width: 80px; height: 20px"
                                                    maxlength="10" value="dd/mm/yyyy" name="DOC_RECEIPT_DATE_AT_KRA" runat="server" ctrlType="date"><font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td>Documents Verification Checklist</td>
                                            <td>
                                                <input id="RECEIVED_TRUE_COPIES" type="checkbox" name="RECEIVED_TRUE_COPIES" runat="server"
                                                    checked>&nbsp;True copies of documents received (Originals verified)<font color="red">*</font></FONT>
													<br>
                                                <input id="RECEIVED_SELF_CERTIFIED_COPIES" type="checkbox" name="RECEIVED_SELF_CERTIFIED_COPIES"
                                                    checked runat="server">&nbsp;Self Certified Document copies received 
													(Self-Attested)<font color="red">*</font></FONT>
													<br>
                                                <input id="RECEIVED_NOTARY" type="checkbox" name="RECEIVED_NOTARY" runat="server">&nbsp; 
													Notary
                                            </td>
                                        </tr>
                                    </table>
                                    <!--end otherDetailsTbl-->
                                </div>
                                <!--end of otherDetailsDiv -->
                                <!-- Start Document Div 2-2-2017-->
                                <div id="documentDetailsDiv" style="display: none">
                                    <table id="documentDetailsTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td>Image Type</td>
                                            <td>
                                                <asp:DropDownList ID="IMAGE_TYPE1" runat="server" name="IMAGE_TYPE1" Width="550"></asp:DropDownList>
                                                <font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Select File
                                            </td>
                                            <td colspan="2">
                                                <input id="imgFile" size="55" type="file" runat="server" accesskey="B" tabindex="8">
                                            </td>
                                            <td>
                                                <input id="Upload" value="Upload" onclick="return Upload_Click('Upload');" type="submit"
                                                    name="Upload" runat="server" accesskey="U" tabindex="9">
                                                <%-- <input id="btnSave" value="Save" type="submit" name="btnSave" disabled runat="server" accessKey="S"
														tabIndex="10">--%>
                                                <input id="btnReset" onclick="return btnReset_click()" value="Clear" type="submit" accesskey="C"
                                                    tabindex="11">
                                                <input id="btnDelete" value="Delete" type="submit" accesskey="C" tabindex="11" onclick="return DeleteImage()"
                                                    runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <input id="hdnFileName" type="hidden" runat="server">
                                                <input id="hdnPngPath" type="hidden" runat="server">
                                                <input id="hdnModevalue" type="hidden" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="4">
                                                <iframe id="iImage" runat="server" width="100%" height="350"></iframe>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <!-- End Document Div -->
                                <!-- Start Related Person Details -->
                                <!-- Start Document Div 2-2-2017-->
                                <div id="RelatedPersonDiv" style="display: none">
                                    <table id="RelatedPersonTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td>
                                                <input id="hdn_REL_PER_SERIAL_NO" style="width: 16px; height: 20px" type="hidden" value="0"
                                                    name="hdn_REL_PER_SERIAL_NO" runat="server">
                                                Related Person Type</td>
                                            <td width="30%" colspan="2">
                                                <%--<input id="REL_PER_RELATION_TYPE" type="radio" name="REL_PER_RELATION_TYPE" value="G" runat="server">&nbsp;Guardian 
													of Minor
                                                <input id="REL_PER_RELATION_TYPE1" type="radio" name="REL_PER_RELATION_TYPE" value="A"
                                                    runat="server">&nbsp;Assignee
                                                <input id="REL_PER_RELATION_TYPE2" type="radio" name="REL_PER_RELATION_TYPE" value="R"
                                                    runat="server">&nbsp;Authorized Representative&nbsp;<font color="red">*</font>--%>
                                                <select id="REL_PER_RELATION_TYPE" name="REL_PER_RELATION_TYPE" runat="server">
													</select><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td width="30%">Related Person Name</td>
                                            <td width="30%" colspan="2">
                                                <input class="InputText" id="REL_PER_PREFIX" style="width: 40px; height: 20px" maxlength="5"
                                                    size="33" name="REL_PER_PREFIX" runat="server">&nbsp;<input class="InputText" id="REL_PER_FIRST_NAME" style="width: 100px; height: 20px" maxlength="50"
                                                        size="33" name="REL_PER_FIRST_NAME" runat="server">
                                                <input class="InputText" id="REL_PER_MIDDLE_NAME" style="width: 100px; height: 20px" maxlength="50"
                                                    size="33" name="REL_PER_MIDDLE_NAME" runat="server">
                                                <input class="InputText" id="REL_PER_LAST_NAME" style="width: 100px; height: 20px" maxlength="50"
                                                    size="33" name="REL_PER_LAST_NAME" runat="server">&nbsp;<font color="red">*</font></td>
                                            <td width="30%"></td>
                                            <td width="10%"></td>
                                        </tr>
                                        <tr>
                                            <td>Gender</td>
                                            <td>
                                                <select id="REL_PER_GENDER" style="width: 100px" name="GENDER" runat="server">
                                                    <option value="" selected>--Select--</option>
                                                    <option value="M">Male</option>
                                                    <option value="F">Female</option>
                                                    <option value="T">Transgender</option>
                                                    <option value="O">Others</option>
                                                </select><font color="red">*</font></td>
                                        </tr>
                                        <tr>
                                            <td>Date Of Birth</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_DOB" style="width: 80px; height: 20px" maxlength="10"
                                                    size="8" value="dd/mm/yyyy" name="REL_PER_DOB" runat="server" ctrlType="date">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>KYC No</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_KYC_NO" style="width: 282px; height: 20px" maxlength="10"
                                                    size="33" name="REL_PER_KYC_NO" runat="server"></td>
                                            <td></td>
											<td>
												<input id="REL_PER_FORM60" type="checkbox" name="REL_PER_FORM60" runat="server">Form 60
											</td>
                                        </tr>
                                        <tr style="display: none">
                                            <td>Related Person ID Proof
                                            </td>
                                            <td>
                                                <select id="REL_PER_ID_PROOF" style="width: 700px" name="REL_PER_ID_PROOF" runat="server">
                                                </select><font color="red">*</font>
                                            </td>
                                        </tr>
                                        <!--Added By Chandni on 7-8-2018 strat -->
                                        <tr>
                                            <td>PAN Card</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_PAN_CARD" style="width: 282px; height: 20px" maxlength="10"
                                                    size="33" name="REL_PER_PAN_CARD" runat="server">
                                            </td>
                                            <td>UID(Aadhaar)</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_UID" style="width: 282px; height: 20px" maxlength="12"
                                                    size="33" name="REL_PER_UID" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Passport No
                                            </td>
                                            <td>
                                                <input class="InputText" id="REL_PER_PASSPORT_NUMBER" style="width: 282px; height: 20px"
                                                    size="33" onchange="enableDisableRelatedDetails()" name="REL_PER_PASSPORT_NUMBER" runat="server">
                                            </td>
                                            <td width="30%">Passport Expiry Date
                                            </td>
                                            <td>
                                                <input class="InputText" id="REL_PER_PASSPORT_EXPIRYDATE" style="width: 80px; height: 20px"
                                                    maxlength="10" size="8" value="dd/mm/yyyy" name="REL_PER_PASSPORT_EXPIRYDATE" runat="server"
                                                    ctrlType="date">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Driving License No
                                            </td>
                                            <td>
                                                <input class="InputText" id="REL_PER_DRIVING_LICENSE" style="width: 282px; height: 20px"
                                                    size="33" name="REL_PER_DRIVING_LICENSE" onchange="enableDisableRelatedDetails()" runat="server">
                                            </td>
                                            <td width="30%">Driving License Expiry Date
                                            </td>
                                            <td>
                                                <input class="InputText" id="REL_PER_DRIVING_LICENSE_EXPIRYDATE" style="width: 80px; height: 20px"
                                                    maxlength="10" size="8" value="dd/mm/yyyy" name="REL_PER_DRIVING_LICENSE_EXPIRYDATE"
                                                    runat="server" ctrlType="date">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Voter Id Card</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_VOTER_ID" style="width: 282px; height: 20px" maxlength="10"
                                                    size="33" name="REL_PER_VOTER_ID" runat="server">
                                            </td>
                                            <td>NREGA job card</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_NREGA_JOBCARD" style="width: 282px; height: 20px"
                                                    maxlength="12" size="33" name="REL_PER_NREGA_JOBCARD" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Others Id Proof Name</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_OTHERS_NAME" style="width: 282px; height: 20px" onchange="enableDisableRelatedDetails()"
                                                    maxlength="10" size="33" name="REL_PER_OTHERS_NAME" runat="server">
                                            </td>
                                            <td>Others Proof Identification Number</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_OTHER_IDENTIFICATION_NUMBER" style="width: 282px; height: 20px"
                                                    maxlength="12" size="33" name="REL_PER_OTHER_IDENTIFICATION_NUMBER" runat="server">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Place of declaration</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_PLACE_OF_DECLARATION" style="width: 282px; height: 20px"
                                                    maxlength="10" size="33" name="REL_PER_PLACE_OF_DECLARATION" runat="server">
                                            </td>
                                            <td>Date of declaration</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_DATE_OF_DECLARATION" style="width: 80px; height: 20px"
                                                    maxlength="10" size="8" value="dd/mm/yyyy" name="REL_PER_DATE_OF_DECLARATION" runat="server"
                                                    ctrlType="date">
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Document Recieved</td>
                                            <td>
                                                <%--<input class="InputText" id="REL_PER_DOCUMENT_RECIECVED" style="width: 282px; height: 20px" maxlength="3"
                                                    size="33" name="REL_PER_DOCUMENT_RECIECVED" runat="server">--%>
                                                <select id="REL_PER_DOCUMENT_RECIECVED" style="width: 150px" name="GENDER" runat="server">
                                                    <option value="01" selected>Certified Copies</option>
                                                    <option value="02">E-KYC data received from UIDAI</option>
													<option value="03">Data received from offline verification</option>
													<option value="04">Digital KYC process</option>
													<option value="05">Equivalent e-document</option>
													<option value="06">Video-based KYC</option>
                                                </select>
                                            </td>
                                            <td>KYC verification date</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_KYC_VERIFICATION_DATE" style="width: 80px; height: 20px"
                                                    maxlength="10" size="8" value="dd/mm/yyyy" name="REL_PER_KYC_VERIFICATION_DATE" runat="server"
                                                    ctrlType="date">
                                            </td>
                                        </tr>
                                        <!--Added By Chandni on 7-8-2018 End -->
                                        <tr>
                                            <td>KYC verification Name</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_IPV_OFFICER_NAME" style="width: 282px; height: 20px"
                                                    maxlength="50" size="41" name="REL_PER_IPV_OFFICER_NAME" runat="server"></td>
                                            <td>National Population register letter</td>
												<td>
													<input class="InputText" id="NATIONAL_POP_REG_LETTER" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="40" size="41" name="NATIONAL_POP_REG_LETTER" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>KYC verification Designation</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_IPV_OFFICER_DESIGNATION" style="width: 282px; height: 20px"
                                                    maxlength="50" size="41" name="REL_PER_IPV_OFFICER_DESIGNATION" runat="server"></td>
                                            <td>E-KYC Authentication</td>
                                                <td>
													<input class="InputText" id="E_KYC_AUTHENTICATION" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="4" size="41" name="E_KYC_AUTHENTICATION" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>KYC verification Branch</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_IPV_OFFICER_BRANCH" style="width: 282px; height: 20px"
                                                    maxlength="50" size="41" name="REL_PER_IPV_OFFICER_BRANCH" runat="server"></td>
                                            <td>Offline verification of Aadhaar</td>
                                                <td>
													<input class="InputText" id="OFFLINE_VERIFICATION_UID" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="4" size="41" name="OFFLINE_VERIFICATION_UID" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>KYC verification EMP code</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_IPV_OFFICER_CODE" style="width: 282px; height: 20px"
                                                    maxlength="50" size="41" name="REL_PER_IPV_OFFICER_CODE" runat="server"></td>
                                            <td style="display:none">Image name in the folder for Photograph</td>
                                                <td style="display:none">
													<input class="InputText" id="IMG_NAME_PHOTOGRAPH" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="50" size="41" name="IMG_NAME_PHOTOGRAPH" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Organization Name</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_IPV_ORGANIZATION" style="width: 282px; height: 20px"
                                                    maxlength="150" size="41" name="REL_PER_IPV_ORGANIZATION" runat="server"></td>
                                            <td style="display:none">Image name for Proof of Identity and Address</td>
                                                <td style="display:none">
													<input class="InputText" id="IMG_NAME_POI" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="50" name="IMG_NAME_POI" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Organization Code</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_IPV_ORGANIZATION_CODE" style="width: 282px; height: 20px"
                                                    maxlength="7" size="41" name="REL_PER_IPV_ORGANIZATION_CODE" runat="server"></td>
                                            <td style="display:none">Image name for Proof submitted for Current Address</td>
                                                <td style="display:none">
													<input class="InputText" id="IMG_NAME_POA_CURRENT_ADD" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="50" name="IMG_NAME_POA_CURRENT_ADD" runat="server"></td>
                                        </tr>
                                        <!-- ManojK | 09th June 2026 | CKYC File fomat Changes for COSMOS -->
                                        <tr id="RelDifferentlyAbledStatusFlag" fieldcatg="Ind">
                                             <td>Differently Abled status flag</td>
                                            <td>
                                                <input type="radio" id="REL_DIFFERENTLY_ABLED_FLAG_YES" name="REL_DIFFERENTLY_ABLED_FLAG" value="1" runat="server">Yes
                                                <input type="radio" id="REL_DIFFERENTLY_ABLED_FLAG_NO" name="REL_DIFFERENTLY_ABLED_FLAG" value="2" runat="server">No <font color="red">*</font>
                                            </td>
                                            <td></td>
                                            <td></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Type of Impairment</td>
                                            <td>
                                                <select id="REL_IMPAIRMENT_TYPE" style="width: 400px" name="REL_IMPAIRMENT_TYPE" runat="server"></select>
                                            </td>
                                            <td></td>
                                            <td></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>Percentage of Impairment</td>
                                            <td>
                                                <input type="text" id="REL_IMPAIRMENT_PERCENTAGE" style="width: 100px" name="REL_IMPAIRMENT_PERCENTAGE" runat="server" maxlength="3">
                                            </td>
                                            <td></td>
                                            <td></td>
                                        </tr>
                                        <tr fieldcatg="Ind">
                                            <td>UDID Number</td>
                                            <td>
                                                <input type="text" id="REL_UDID_NUMBER" style="width: 100px" name="REL_UDID_NUMBER" runat="server" maxlength="18">
                                            </td>
                                        </tr>
                                        <!-- CKYC File format changes Ends -->
                                        <tr>
                                            <td><strong> Current Address Details </strong>
                                            </td>
                                            <td></td>
                                            </tr>
                                        <tr>
												<td>Current Address Line 1</td>
												<td>
													<input class="InputText" id="CURR_ADDRESS_1" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="55" name="CURR_ADDRESS_1" runat="server"></td>
                                                <td>Current Address Line 2</td>
                                                <td>
													<input class="InputText" id="CURR_ADDRESS_2" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="55" name="CURR_ADDRESS_2" runat="server"></td>
											</tr>
                                            <tr>
												<td>Current Address Line 3</td>
												<td>
													<input class="InputText" id="CURR_ADDRESS_3" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="55" name="CURR_ADDRESS_3" runat="server"></td>
                                                <td>Current Address - City/Town/Village</td>
                                                <td>
													<input class="InputText" id="CURR_ADDRESS_CITY" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="50" name="CURR_ADDRESS_CITY" runat="server"></td>
											</tr>
                                            <tr>
												<td>Current Address - District</td>
												<td>
													<input class="InputText" id="CURR_ADDRESS_DISTRICT" style="WIDTH: 282px; HEIGHT: 20px"
														maxlength="50" name="CURR_ADDRESS_DISTRICT" runat="server"></td>  
                                                <td></td>
												<td>
													<input id="POI_SAME_AS_CURR_ADD" type="checkbox" name="POI_SAME_AS_CURR_ADD" runat="server">Proof of Identity same as Current Address
												</td>
											</tr>
                                            <%--end--%>
                                            <%--Added by Kiran --%>
                                            <tr>
                                            <td>Country</td>
                                            <td>
                                                <select id="CURR_ADDRESS_COUNTRY" style="width: 282px" 
                                                    name="CURR_ADDRESS_COUNTRY" runat="server"></select>
                                                
                                            </td>
                                        </tr>

                                        <tr>
                                            <td>State</td>
                                            <td>
                                                <select id="CURR_ADDRESS_STATE" style="width: 282px" 
                                                    name="CURR_ADDRESS_STATE" runat="server"></select>
                                                
                                            </td>
                                        </tr>

                                        <tr>

                                            <td>Current Address Pin</td>
                                            <td>
                                                <input class="InputText" id="CURR_ADDRESS_PIN" style="width: 282px; height: 20px"
                                                    maxlength="10" size="41" name="CURR_ADDRESS_PIN" runat="server"></td>
                                        </tr>
                                        <tr>
                                            <td>Proof Of Address</td>
                                            <td>
                                                <select id="PROOF_OF_ADDRESS" style="width: 282px" 
                                                    name="PROOF_OF_ADDRESS" runat="server"></select>
                                                
                                            </td>
                                        </tr>

                                        
                                         <tr>
                                            <td><strong> Contact Details </strong>
                                            </td>
                                            <td>ISD/STD&nbsp;&nbsp;&nbsp; </td>
                                            </tr>
                                        <tr>
                                            <td>Tel.(Res)</td>
                                            <td>
                                                <input class="InputText" id="RESI_TEL_ISD" style="width: 50px; height: 20px"
                                                    maxlength="4"  name="RESI_TEL_ISD" runat="server">
                                             
                                                <input class="InputText" id="RESI_TEL_NO" style="width: 220px; height: 20px"
                                                    maxlength="10" size="41" name="RESI_TEL_NO" runat="server">

                                        </tr>

                                         <tr><td>
                                             Tel.(off)
                                             </td>
                                            <td>
                                                <input class="InputText" id="OFFICE_TEL_ISD" style="width: 50px; height: 20px"
                                                    maxlength="4"  name="OFFICE_TEL_ISD" runat="server">
                                             
                                                <input class="InputText" id="OFFICE_TEL_NO" style="width: 220px; height: 20px"
                                                    maxlength="10" size="41" name="OFFICE_TEL_NO" runat="server">
                                        </tr>
                                         <tr>
                                            <td>Mobile no</td>
                                            <td>
                                                <input class="InputText" id="MOBILE_NO_ISD" style="width: 50px; height: 20px"
                                                    maxlength="3" size="41" name="MOBILE_NO_ISD" runat="server">
                                             
                                            
                                                <input class="InputText" id="MOBILE_NO" style="width: 220px; height: 20px"
                                                    maxlength="20" size="41" name="MOBILE_NO" runat="server">
                                        </tr>
                                         
                                         <tr>
                                            <td>Email ID</td>
                                            <td>
                                                <input class="InputText" id="EMAIL_ID" style="width: 282px; height: 20px"
                                                    maxlength="100" size="41" name="EMAIL_ID" runat="server"></td>
                                        </tr>
                                         <tr>
                                            <td>Remarks</td>
                                            <td>
                                                <input class="InputText" id="REMARKS" style="width: 282px; height: 20px"
                                                    maxlength="300"  name="REMARKS" runat="server"></td>
                                        </tr>
                                         <tr>
                                            <td>Related Person Type Others</td>
                                            <td>
                                                <input class="InputText" id="REL_PER_TYPE_OTHERS" style="width: 282px; height: 20px"
                                                    maxlength="150"  name="REL_PER_TYPE_OTHERS" runat="server"></td>
                                        </tr>
                                    </table>
                                </div>
                                <!-- End Related Peraon Details -->
                                <div id="signatoryDiv" style="display: none">
                                    <table id="signatoryTbl" cellspacing="0" cellpadding="3" width="100%">
                                        <tr>
                                            <td colspan="2"><strong>D. Signatory Details </strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="7"><strong>Promoters / Partner / Karta / Trustees &amp; Whole Time 
														Directors forming a part of KYC Application Form</strong></td>
                                        </tr>
                                        <tr>
                                            <td valign="top" width="35%">
                                                <table cellspacing="0" cellpadding="3" width="100%">
                                                    <tr>
                                                        <td class="tab1" colspan="3"><strong>Signatory List</strong></td>
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                            <asp:Xml ID="XmlSignatoryDetails" runat="server" TransformSource="css/KYCSignatoryDetails.xslt"></asp:Xml></td>
                                                    </tr>
                                                </table>
                                                <!--end of signatoryAddnTbl-->
                                                <input id="HdnProcessTokenNo" style="width: 16px; height: 20px" type="hidden" name="HdnProcessTokenNo"
                                                    runat="server"><input id="hdnKRAXML" style="width: 16px; height: 20px" type="hidden" name="hdnKRAXML"
                                                        runat="server"><input id="hdnKRAMasterData" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnKRAMasterData"
                                                            runat="server"></td>
                                            <td style="border-left: #999 1px solid" valign="top" width="65%">
                                                <table id="signatoryDetailsTbl" cellspacing="0" cellpadding="3" width="100%">
                                                    <!--<tr>
                                    <td cols="3"><strong>Details of Promoters / Partner / Karta / Trustees & Whole Time signatoryectors</strong></td>
                                </tr>-->
                                                    <tr>
                                                        <td class="tab1" colspan="2"><strong>Signatory Information</strong></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Name</td>
                                                        <td>
                                                            <input class="InputText" id="SIGNATORY_NAME" style="width: 366px; height: 20px" maxlength="100"
                                                                size="55" name="SIGNATORY_NAME" runat="server"><font color="red">*</font></FONT></td>
                                                    </tr>
                                                    <tr>
                                                        <td width="35%">Pan No</td>
                                                        <td width="65%">
                                                            <input class="InputText" id="SIGNATORY_PAN" onkeyup="disableSignatoryPanExemtion();" style="width: 138px; height: 20px"
                                                                maxlength="10" size="17" name="SIGNATORY_PAN" runat="server"><font color="red">*</font></td>
                                                    </tr>
                                                    <tr>
                                                        <td>DIN No.</td>
                                                        <td>
                                                            <input class="InputText" id="SIGNATORY_UID_DID" style="width: 138px; height: 20px" maxlength="12"
                                                                size="17" name="SIGNATORY_UID_DID" runat="server"></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Unique Identification Number (UID) (Aadhaar)</td>
                                                        <td>
                                                            <input style="width: 138px; height: 20px" id="SIGNATORY_UID" class="InputText" maxlength="12"
                                                                size="17" name="SIGNATORY_UID" runat="server"></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Relationship With Company</td>
                                                        <td>
                                                            <select id="RELATION_WITH_APPLICANT" style="width: 258px" onchange="manageSpecifyOtherFields(this.name,'RELATION_WITH_APPLICANT_OTHERS');"
                                                                name="RELATION_WITH_APPLICANT" runat="server">
                                                            </select><font color="red">*</font></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Relationship Others</td>
                                                        <td>
                                                            <input class="InputText" id="RELATION_WITH_APPLICANT_OTHERS" style="width: 258px; height: 20px"
                                                                maxlength="75" size="37" name="RELATION_WITH_APPLICANT_OTHERS" runat="server">
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>Political Connection</td>
                                                        <td>
                                                            <select id="SIGNATORY_POLITICAL_CONNECTION" style="width: 258px" name="SIGNATORY_POLITICAL_CONNECTION"
                                                                runat="server">
                                                            </select><font color="red">*</font></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Provided Evidence / Documents in case of PAN exemption</td>
                                                        <td>
                                                            <select id="SIGNATORY_PAN_EXEMPTION_PROOF" style="width: 368px; height: 20px" name="SIGNATORY_PAN_EXEMPTION_PROOF"
                                                                runat="server">
                                                            </select></td>
                                                    </tr>
                                                    <tr>
                                                        <td style="font-weight: bold" colspan="2">Residential / Registered Address :</td>
                                                    </tr>
                                                    <tr>
                                                        <td>Address1</td>
                                                        <td>
                                                            <input class="InputText" id="PERM_ADDRESS_LINE_1" style="width: 300px; height: 20px" maxlength="36"
                                                                size="37" name="PERM_ADDRESS_LINE_1" runat="server"><font color="red">*</font></FONT></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Address2</td>
                                                        <td>
                                                            <input class="InputText" id="PERM_ADDRESS_LINE_2" style="width: 300px; height: 20px" maxlength="36"
                                                                size="37" name="PERM_ADDRESS_LINE_2" runat="server"></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Address3</td>
                                                        <td>
                                                            <input class="InputText" id="PERM_ADDRESS_LINE_3" style="width: 300px; height: 20px" maxlength="36"
                                                                size="37" name="PERM_ADDRESS_LINE_3" runat="server"></td>
                                                    </tr>
                                                    <tr>
                                                        <td>City</td>
                                                        <td>
                                                            <input class="InputText" id="PERM_CITY" style="width: 300px; height: 20px" maxlength="36"
                                                                name="PERM_CITY" runat="server"><font color="red">*</font></FONT></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Postal Code</td>
                                                        <td>
                                                            <input class="InputText" id="PERM_PIN" style="height: 20px" maxlength="10" name="PERM_PIN"
                                                                runat="server"><font color="red">*</font></FONT></td>
                                                    </tr>
                                                    <tr>
                                                        <td>Country</td>
                                                        <td>
                                                            <select id="PERM_COUNTRY" style="width: 168px" onchange="manageSpecifyOtherFields(this.name,'PERM_COUNTRY_OTHERS');"
                                                                name="PERM_COUNTRY" runat="server">
                                                            </select>&nbsp; if others&nbsp;<input class="InputText" id="PERM_COUNTRY_OTHERS" style="width: 134px" maxlength="30" size="17"
                                                                name="PERM_COUNTRY_OTHERS" runat="server"><font color="red">*</font>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>State</td>
                                                        <td>
                                                            <select id="PERM_STATE" style="width: 168px" onchange="manageSpecifyOtherFields(this.name,'PERM_STATE_OTHERS');"
                                                                name="PERM_STATE" runat="server">
                                                            </select>&nbsp; if others&nbsp;<input class="InputText" id="PERM_STATE_OTHERS" maxlength="30" name="PERM_STATE_OTHERS"
                                                                runat="server"><font color="red">*</font>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>&nbsp;<input id="hdn_SERIAL_NO" style="width: 16px; height: 20px" type="hidden" value="0" name="hdn_SERIAL_NO"
                                                            runat="server"><input id="hdnIsSaveOrUpdateSignatory" style="width: 16px; height: 20px" type="hidden"
                                                                value="Save" name="hdnIsSaveOrUpdateSignatory" runat="server"></td>
                                                        <td align="right">
                                                            <input class="InputButton" id="cmdNew" onclick="clearSignatoryDetails();" type="button"
                                                                value="New" name="cmdNew" runat="server">&nbsp;
                                                            <input class="InputButton" id="cmdSave" style="width: 56px; height: 18px" onclick="return isSignatoryValid();"
                                                                type="submit" value="Save" name="cmdSave" runat="server" onserverclick="cmdSave_ServerClick">&nbsp;
																<input class="InputButton" id="cmdClear" onclick="clearSignatoryDetails();" type="button"
                                                                    value="Clear" name="cmdClear">&nbsp;
                                                            <input class="InputButton" id="cmdDelete" accesskey="D" onclick="return confirm('Are you sure, Do you want to delete this signatory permanently?');"
                                                                type="submit" value="Delete" name="cmdDelete" runat="server" onserverclick="cmdDelete_ServerClick">&nbsp;</td>
                                                    </tr>
                                                </table>
                                                <!--end of signatoryAddnTbl-->
                                            </td>
                                        </tr>
                                    </table>
                                    <!--end of signatoryTbl-->
                                </div>
                                <!--end of signatoryDiv-->
                                <%--</td>--%>
                            </td>
                        </tr>
                    </table>
                    <!--end of tblForm-->
                </div>
                <div id="statusDiv">
                    <table id="statusTbl" cellspacing="0" cellpadding="0" width="100%" bgcolor="#cccccc">
                        <tr>
                            <td class="auto-style1">BO KYC ID:</td>
                            <td>
                                <asp:Label ID="BO_KYC_REFERENCE_NO1" runat="server">[NEW]</asp:Label></td>
                            <td class="auto-style2">ACKNOWLEDGEMENT NO:</td>
                            <td>
                                <asp:Label ID="KRA_ACKNOWLEDGEMENT_NO1" runat="server">[NEW]</asp:Label></td>
                            <td class="auto-style3">CURRENT STATUS:</td>
                            <td>
                                <asp:Label ID="CURRENT_STATUS" runat="server">[NEW]</asp:Label></td>
                            <td>BO STATUS:</td>
                            <td>
                                <asp:Label ID="BO_STATUS1" runat="server">[NEW]</asp:Label></td>
                            <td>KYC STATUS:</td>
                            <td>
                                <asp:Label ID="KYC_STATUS1" runat="server">[NEW]</asp:Label></td>
                            <td align="right">
                                <input class="InputButton" id="saveBtn" accesskey="S" onclick="return isHolderValid();"
                                    type="submit" value="Save" name="saveBtn" runat="server" onserverclick="saveBtn_ServerClick">
                                <input class="InputButton" id="NewBtn" style="width: 38px; height: 18px" accesskey="N"
                                    onclick="return ManageNewButton();" type="submit" value="New" name="NewBtn" runat="server"
                                    onserverclick="NewBtn_ServerClick">
                                <input class="InputButton" id="ModifyBtn" accesskey="M" onclick="return isHolderValid();"
                                    type="submit" value="Modify" name="ModifyBtn" runat="server" onserverclick="ModifyBtn_ServerClick">
                                <input class="InputButton" id="ReleaseBtn" accesskey="L" type="submit" value="Release"
                                    name="ReleaseBtn" runat="server" onserverclick="ReleaseBtn_ServerClick">
                                <input class="InputButton" id="RejectBtn" accesskey="R" onclick="return cmdReject_onlick();"
                                    type="submit" value="Reject" name="RejectBtn" runat="server" onserverclick="RejectBtn_ServerClick">
                                <input class="InputButton" id="CancelBtn" accesskey="C" onclick="return cmdReject_onlick();"
                                    type="submit" value="Cancel" name="CancelBtn" runat="server" onserverclick="CancelBtn_ServerClick">
                                <input class="InputButton" id="BackBtn" accesskey="B" type="submit" value="Back" name="BackBtn"
                                    runat="server" onserverclick="BackBtn_ServerClick">
                                <input class="InputButton" id="PreviousBtn" accesskey="P" type="submit" value="Previous"
                                    name="PreviousBtn" runat="server" onserverclick="PreviousBtn_ServerClick">
                                <input class="InputButton" id="NextBtn" accesskey="N" type="submit" value="Next" name="NextBtn"
                                    runat="server" onserverclick="NextBtn_ServerClick">
                            </td>
                        </tr>
                    </table>
                    <!--end of statusTbl-->
                </div>
                <!--start of errortable-->
                <div id="errorDialog" style="border-bottom: #ffffcc 1px solid; position: absolute; filter: CheckerBoard; border-left: #ffffcc 1px solid; background-color: #ffffcc; font: messagebox; visibility: hidden; border-top: #ffffcc 1px solid; top: 0px; cursor: hand; border-right: #ffffcc 1px solid; left: 550px"
                    runat="server">
                    <table id="TblerrorHeader" style="width: 100%; cursor: hand">
                        <tr>
                            <th align="left">
                                <font color="#0000f">Validation summary </font>
                            </th>
                            <th align="right">
                                <a id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" href="#" name="DisplayErrDialog">V </a>
                            </th>
                        </tr>
                        <tr>
                            <th align="left">
                                <table id="Tblerror" runat="server">
                                </table>
                            </th>
                        </tr>
                    </table>
                </div>
                <!--end of errortable-->
                <input id="hdnErrorMessages" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnErrorMessages"
                    runat="server"><input id="hdnDatabase" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnDatabase"
                        runat="server">
                <input id="hdnBoKYCRefNo" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnBoKYCRefNo"
                    runat="server"><input id="hdnKRAType" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnKRAType"
                        runat="server"><input id="hdnMode" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnMode"
                            runat="server"><input id="hdnFormAction" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnFormAction"
                                runat="server">
                <input id="hdnMenu" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnMenu"
                    runat="server">
                <input id="hdnHolderIndicator" style="width: 16px; height: 20px" type="hidden" size="1"
                    name="hdnHolderIndicator" runat="server">
                <input id="hdnRejectionCode" style="width: 16px; height: 20px" type="hidden" size="1" name="hdnRejectionCode"
                    runat="server"><input id="hdnIdProofDetails" style="width: 16px; height: 20px" type="hidden" size="1"
                        name="hdnIdProofDetails" runat="server"><input id="hdncount" style="width: 16px; height: 20px" type="hidden" name="hdncount" value="0"
                            runat="server"><input id="hdnIdMaster" style="width: 16px; height: 20px" type="hidden" name="hdnIdMaster"
                                runat="server"><input id="hdnFileType" style="width: 16px; height: 20px" type="hidden" name="hdnFileType"
                                    runat="server"><input id="hdnNumber" style="width: 16px; height: 20px" type="hidden" name="hdnNumber"
                                        runat="server"><input id="hdnCorrAddProof" style="width: 16px; height: 20px" type="hidden" name="hdnCorrAddProof"
                                            runat="server"><input id="hdnPermAddProof" style="width: 16px; height: 20px" type="hidden" name="hdnPermAddProof"
                                                runat="server"><input id="hdnIPV_OFFICER_CODE" style="width: 16px; height: 20px" type="hidden" name="hdnIPV_OFFICER_CODE"
                                                    runat="server"><input id="hdnIPV_OFFICER_DESIGNATION" style="width: 16px; height: 20px" type="hidden"
                                                        name="hdnIPV_OFFICER_DESIGNATION" runat="server"><input id="hdnIPV_ORGANIZATION" style="width: 16px; height: 20px" type="hidden" name="hdnIPV_ORGANIZATION"
                                                            runat="server"><input id="hdnIPV_OFFICER_NAME" style="width: 16px; height: 20px" type="hidden" name="hdnIPV_OFFICER_NAME"
                                                                runat="server">
            </div>
        </form>
    </div>
    <xml id="xmlKYCContrls">
			<CONTROLS>
				<CONTROL CONTROLNAME="APPLICANT_NAME_PREFIX" KRACATG="1" NDMLMaxLength="5" CVLMaxLength="5"
					CKYCMaxLength="5"></CONTROL>
				<CONTROL CONTROLNAME="HOLDER_NAME" KRACATG="0" NDMLMaxLength="45" CVLMaxLength="100" CKYCMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="APPLICANT_FIRST_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="APPLICANT_MIDDLE_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="APPLICANT_LAST_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="HOLDER_FATHER_NAME" KRACATG="1" NDMLMaxLength="45" CVLMaxLength="100"
					CKYCMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="FATHER_SPOUSE_FLAG" KRACATG="3" NDMLMaxLength="2" CVLMaxLength="2"
					CKYCMaxLength="2"></CONTROL>
				<CONTROL CONTROLNAME="FATHER_SPOUSE_PREFIX" KRACATG="3" NDMLMaxLength="5" CVLMaxLength="5"
					CKYCMaxLength="5"></CONTROL>
				<CONTROL CONTROLNAME="FATHER_SPOUSE_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="FATHER_SPOUSE_MIDDLE_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="FATHER_SPOUSE_LAST_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="MAIDEN_NAME_PREFIX" KRACATG="3" NDMLMaxLength="5" CVLMaxLength="5"
					CKYCMaxLength="5"></CONTROL>
				<CONTROL CONTROLNAME="MAIDEN_FIRST_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="MAIDEN_MIDDLE_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="MAIDEN_LAST_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="MAIDEN_FULL_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="Applicant_Mother_Name_Prefix" KRACATG="3" NDMLMaxLength="5" CVLMaxLength="5"
					CKYCMaxLength="5"></CONTROL>
				<CONTROL CONTROLNAME="MOTHER_FIRST_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="MOTHER_MIDDLE_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="MOTHER_LAST_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="MOTHER_FULL_NAME" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="50"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="GENDER" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0" CKYCMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="CORR_PIN" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10" CKYCMaxLength="6"></CONTROL>
				<CONTROL CONTROLNAME="PERM_PIN" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10" CKYCMaxLength="6"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_PIN" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10" CKYCMaxLength="6"></CONTROL>
				<CONTROL CONTROLNAME="RES_TEL_ISD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4" CKYCMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="RES_TEL_STD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4" CKYCMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="RES_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10" CKYCMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="OFF_TEL_ISD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4" CKYCMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="OFF_TEL_STD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4" CKYCMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="OFF_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10" CKYCMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="MOB_TEL_ISD" KRACATG="0" NDMLMaxLength="5" CVLMaxLength="5" CKYCMaxLength="5"></CONTROL>
				<CONTROL CONTROLNAME="MOB_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10" CKYCMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="FAX_TEL_ISD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4" CKYCMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="FAX_TEL_STD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4" CKYCMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="FAX_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10" CKYCMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="PLACE_OF_INCORPORATION" KRACATG="2" NDMLMaxLength="75" CVLMaxLength="100"
					CKYCMaxLength="150"></CONTROL>
				<CONTROL CONTROLNAME="DATE_OF_COMMENCEMENT" KRACATG="2" NDMLMaxLength="10" CVLMaxLength="10"
					CKYCMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="MARITAL_STATUS" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0" CKYCMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="NATIONALITY_FLAG" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0" CKYCMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="ID_PROOF" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0" CKYCMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="UID_DID" KRACATG="1" NDMLMaxLength="12" CVLMaxLength="12" CKYCMaxLength="12"></CONTROL>
				<CONTROL CONTROLNAME="OCCUPATION" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0" CKYCMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADDRESS_1" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120" CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADDRESS_2" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120" CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADDRESS_3" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120" CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="CORR_CITY" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="30" CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADDRESS_1" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADDRESS_2" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADDRESS_3" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_CITY" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="30" CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="ID_PROOF_OTHERS" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="75" CKYCMaxLength="75"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADD_PROOF_OTHERS" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="100"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADD_PROOF_OTHERS" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="100"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="HOLDER_EMAIL_ID" KRACATG="0" NDMLMaxLength="50" CVLMaxLength="100"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="RESIDENTIAL_STATUS_PROOF" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0"
					CKYCMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_ADDRESS_ADD1" KRACATG="0" NDMLMaxLength="55" CVLMaxLength="120"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_ADDRESS_ADD2" KRACATG="0" NDMLMaxLength="55" CVLMaxLength="120"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_ADDRESS_ADD3" KRACATG="0" NDMLMaxLength="55" CVLMaxLength="120"
					CKYCMaxLength="55"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_ADDRESS_CITY" KRACATG="0" NDMLMaxLength="55" CVLMaxLength="30"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_ADDRESS_PROOF_ID" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="75"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_ADDRESS_PIN" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"
					CKYCMaxLength="6"></CONTROL>
				<CONTROL CONTROLNAME="PLACE_OF_BIRTH" KRACATG="1" NDMLMaxLength="50" CVLMaxLength="10" CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="PLACE_OF_DECLARATION" KRACATG="0" NDMLMaxLength="50" CVLMaxLength="10"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="ORGANISATION_CODE" KRACATG="0" NDMLMaxLength="20" CVLMaxLength="10"
					CKYCMaxLength="20"></CONTROL>
				<CONTROL CONTROLNAME=" TIN" KRACATG="3" NDMLMaxLength="20" CVLMaxLength="20" CKYCMaxLength="20"></CONTROL>
				<CONTROL CONTROLNAME="COUNTRY_OF_RESIDENCE" KRACATG="3" NDMLMaxLength="120" CVLMaxLength="120"
					CKYCMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="UNIQUE_IDENTIFICATION_TYPE" KRACATG="3" NDMLMaxLength="120" CVLMaxLength="120"
					CKYCMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="TIN_COUNTRY" KRACATG="3" NDMLMaxLength="20" CVLMaxLength="20" CKYCMaxLength="20"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADD_DISTIRCT" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADD_DISTIRCT" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="ACCT_HOLDER_TYPE" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="100"
					CKYCMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="ACCOUNT_HOLDER_TYPE_FLAG" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="100"
					CKYCMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="ACCOUNT_TYPE" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="100" CKYCMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="COUNTRY_OF_INCORPORATION" KRACATG="2" NDMLMaxLength="120" CVLMaxLength="120"
					CKYCMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_RESIDENT_OUTSIDE_INDIA_FLAG" KRACATG="1" NDMLMaxLength="1"
					CVLMaxLength="1" CKYCMaxLength="1"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_RESIDENCE_COUNTRY" KRACATG="1" NDMLMaxLength="120" CVLMaxLength="120"
					CKYCMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="COUNTRY_OF_BIRTH" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="10"
					CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="PLACE_OF_BIRTH" KRACATG="3" NDMLMaxLength="50" CVLMaxLength="10" CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADD_TYPE" KRACATG="2" NDMLMaxLength="50" CVLMaxLength="10" CKYCMaxLength="50"></CONTROL>
				<CONTROL CONTROLNAME="JURISDICTION_ADDRESS_TYPE" KRACATG="2" NDMLMaxLength="50" CVLMaxLength="10"
					CKYCMaxLength="50"></CONTROL>
				<%--   <CONTROL CONTROLNAME="ENTITY_STATUS" KRACATG="3" NDMLMaxLength="2" CVLMaxLength="2"></CONTROL>--%>
				<CONTROL CONTROLNAME="CONSTITUTION_TYPE" KRACATG="3" NDMLMaxLength="02" CVLMaxLength="02"
					CKYCMaxLength="02"></CONTROL>
				<CONTROL CONTROLNAME="IMAGE_TYPE1" KRACATG="3" NDMLMaxLength="02" CVLMaxLength="02" CKYCMaxLength="02"></CONTROL>
                <CONTROL CONTROLNAME="FORM60" KRACATG="3" NDMLMaxLength="1" CVLMaxLength="1" CKYCMaxLength="1"></CONTROL>
                 <CONTROL CONTROLNAME="DIFFERENTLY_ABLED_FLAG_YES" KRACATG="3" NDMLMaxLength="1" CVLMaxLength="1" CKYCMaxLength="1"></CONTROL>
                 <CONTROL CONTROLNAME="DIFFERENTLY_ABLED_FLAG_NO" KRACATG="3" NDMLMaxLength="1" CVLMaxLength="1" CKYCMaxLength="1"></CONTROL>
                 <CONTROL CONTROLNAME="REL_DIFFERENTLY_ABLED_FLAG_YES" KRACATG="3" NDMLMaxLength="1" CVLMaxLength="1" CKYCMaxLength="1"></CONTROL>
                 <CONTROL CONTROLNAME="REL_DIFFERENTLY_ABLED_FLAG_NO" KRACATG="3" NDMLMaxLength="1" CVLMaxLength="1" CKYCMaxLength="1"></CONTROL>
                 <CONTROL CONTROLNAME="IMPAIRMENT_TYPE" KRACATG="3" NDMLMaxLength="0" CVLMaxLength="0" CKYCMaxLength="0"></CONTROL>
                 <CONTROL CONTROLNAME="REL_IMPAIRMENT_TYPE" KRACATG="3" NDMLMaxLength="0" CVLMaxLength="0" CKYCMaxLength="0"></CONTROL>
                <CONTROL CONTROLNAME="IMPAIRMENT_PERCENTAGE" KRACATG="3" NDMLMaxLength="3" CVLMaxLength="3" CKYCMaxLength="3"></CONTROL>
                <CONTROL CONTROLNAME="REL_IMPAIRMENT_PERCENTAGE" KRACATG="3" NDMLMaxLength="3" CVLMaxLength="3" CKYCMaxLength="3"></CONTROL>
                <CONTROL CONTROLNAME="UDID_NUMBER" KRACATG="3" NDMLMaxLength="18" CVLMaxLength="18" CKYCMaxLength="18"></CONTROL>
                <CONTROL CONTROLNAME="REL_UDID_NUMBER" KRACATG="3" NDMLMaxLength="18" CVLMaxLength="18" CKYCMaxLength="18"></CONTROL>

			</CONTROLS>
		</xml>
    <xml id="xmlKYCContrlSpans">
			<CONTROLS>
				<CONTROL CONTROLNAME="spnGROSS_ANNUAL_INCOME" KRACATG="1" EntityType="IN"></CONTROL>
				<CONTROL CONTROLNAME="spnNETWORTH" KRACATG="0" EntityType="I"></CONTROL>
				<%--<CONTROL CONTROLNAME="spnCORR_ADD_PROOF_REF" KRACATG="1" EntityType="IN"></CONTROL>
				<CONTROL CONTROLNAME="spnPERM_FORN_ADD_PROOF_REF" KRACATG="1" EntityType="IN"></CONTROL>--%>
				<CONTROL CONTROLNAME="spnIPV_PERFORMED" KRACATG="1" EntityType="IN"></CONTROL>
				<CONTROL CONTROLNAME="spnAPPLICATION_NO" KRACATG="1" EntityType="IN"></CONTROL>
			</CONTROLS>
		</xml>
</body>
</html>
