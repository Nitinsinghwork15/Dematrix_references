<%@ Page Language="c#" CodeBehind="ClientAccountModification.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ClientAccountModification" EnableSessionState="true" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>ClientAccountModification</title>
    <meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <link href="css/tabsheet.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script>
        var SigrefNo = "";
        var refNo = 0;
        var refNoSign = 0;
        var refCMIDs = 0;
        var gModificationTypeCode = 0;

        function getAccountId() {
            return document.getElementById("hdnAcctId").value;
        }

        function getSignatureClientId() {
            if (document.all("txtClientId").value == "") {
                return "";
            }
            return document.all("txtDPId").value + document.all("txtClientId").value;
        }


        function bodyOnLoad() {
            InitializeMenuArea();

            if (typeof addhandlers == 'function')
                addhandlers();

            var eleClientId = document.getElementById("txtClientId");
            document.getElementById("cmdSearchClients").disabled = eleClientId.readOnly;
            if (eleClientId.value != "")
                txtClientId_onBlur();

            refNo = parseInt(document.all("hdnRefNo").value);
            refNoSign = parseInt(document.all("hdnSigRefNo").value);
            refCMIDs = parseInt(document.all("hdnRefCMIDs").value);

            eleClientId.focus();
            eleClientId.onkeypress = new Function("eventHandler('NUMBER','');");

            // Manage check box state
            var eleTabContent = document.getElementsByTagName("input");

            for (var i = 0; i < eleTabContent.length; i++) {
                var ele = eleTabContent[i];

                if (ele.outerHTML.indexOf("type=checkbox") != -1)
                    if (ele.id.indexOf("DUMMY_") != -1)
                        if (ele.id.indexOf('#') != -1)
                            SetChklstValueToChkbox(ele.id);
            }

            for (var i = 0; i < eleTabContent.length; i++) {
                var ele = eleTabContent[i];
                
                if (ele.outerHTML.indexOf("type=checkbox") != -1)
                    if (ele.id.indexOf("DUMMY_") != -1)
                        fnCheckBoxSelection(ele.id.replace("DUMMY_", ""), ele.checked)
            }

            if (document.getElementById('divErrors').innerText == "")
                document.getElementById('DivToggleErros').style["display"] = "none";
            else
                document.getElementById('DivToggleErros').style["display"] = "block";

            if (document.all("hdnModificationForCSV").value == "") {
                document.all("btnNext").style["display"] = "none";
                document.all("btnPrev").style["display"] = "none";
            }
            else {
                document.all("btnNext").style["display"] = "inline";
                document.all("btnPrev").style["display"] = "inline";
            }

            ManageButtons();

            if (document.all("hdnModificationForCSV").value.split(',').length > 1) {
                document.getElementById("btnNext").disabled = false;
            }

            fnSetModificationTypeSelection();

            // Minor nominee event
            if (document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR") != null)
                document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").onclick = new Function("ManageMinorNomineeDetails();");

            document.all("chkSelectAll").checked = false;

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
            lstImageNoClient_OnClick();
            lstPOANumber_OnClick();
            //Assign Existing Value

            if (document.all("19O.TRUST_FLAG") != null) {
                if (document.all("19O.TRUST_FLAG").value == 'Y') {
                    document.all("chkTrustSupport").checked = true;
                }
                else {
                    document.all("chkTrustSupport").checked = false;
                }
                if (document.all("OLD_19O.TRUST_FLAG").innerHTML == 'Yes') {
                    document.all("chkoldTrustSupport").checked = true;
                }
                else {
                    document.all("chkoldTrustSupport").checked = false;
                }
            }
            chkTrustSupport_click('OnLoad');

            NegativeNomination_onclick(false);
        }
        function ManageMinorNomineeDetails() {
            var IsMinorIndicatorChecked;
            try {
                IsMinorIndicatorChecked = document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").checked;

                if (IsMinorIndicatorChecked)
                    document.all("O.NOMINEE_MINOR_INDICATOR").value = "Y";
                else
                    document.all("O.NOMINEE_MINOR_INDICATOR").value = "N";

                //alert(IsMinorIndicatorChecked);
                try {
                    document.all("chkModificationFor512").checked = IsMinorIndicatorChecked;
                    document.all("chkModificationFor512").disabled = !IsMinorIndicatorChecked;
                } catch (e1) { }

                if (!IsMinorIndicatorChecked)
                    document.all("O.MINOR_NOMINEE_DOB").value = "dd/mm/yyyy";


                document.all("O.MINOR_NOMINEE_DOB").readOnly = !IsMinorIndicatorChecked;

				/*
		
				document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").value = "";
				document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").value = "";
				*/
                document.all("O.MINOR_NOMINEE_DOB").readOnly = !IsMinorIndicatorChecked;
                document.all("O.NOMINEE_MINOR_INDICATOR").disabled = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").disabled = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").disabled = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").disabled = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").disabled = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").disabled = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").disabled = !IsMinorIndicatorChecked;

                document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly = !IsMinorIndicatorChecked;
                document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = !IsMinorIndicatorChecked;

                if (IsMinorIndicatorChecked == false) {
                    document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").value = "";
                }

            }
            catch (e) { }
        }
        function ManageButtons() {
            document.getElementById("btnNew").style["display"] = "none";
            document.getElementById("btnSave").style["display"] = "none";
            document.getElementById("btnAuthorize").style["display"] = "none";
            document.getElementById("btnReject").style["display"] = "none";
            document.getElementById("cmdSetRejectionReason").style["display"] = "none";
            document.getElementById("btnCancel").style["display"] = "none";
            document.getElementById("btnEnableCriteria").disabled = true;
            document.getElementById("btnShowDetails").disabled = true;
            document.getElementById("btnPrev").disabled = true;
            document.getElementById("btnNext").disabled = true;
            document.getElementById("btnGetToken").style["display"] = "none";
            document.getElementById("btnGetAadhar").style["display"] = "none";
            switch (document.getElementById("hdnMode").value) {
                case "NEW":
                    document.getElementById("btnShowDetails").disabled = false;
                    break;

                case "MODIFY":
                    document.getElementById("btnNew").style["display"] = "inline";
                    document.getElementById("btnSave").style["display"] = "inline";
                    document.getElementById("btnGetToken").style["display"] = "none";
                    document.getElementById("btnGetAadhar").style["display"] = "none";
                    document.getElementById("btnEnableCriteria").disabled = false;

                    var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'CDSL');
                    if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
                        document.getElementById("btnGetToken").style["display"] = "inline";
                        document.getElementById("btnGetAadhar").style["display"] = "inline";
                    } else {
                        document.getElementById("btnGetToken").style["display"] = "none";
                        document.getElementById("btnGetAadhar").style["display"] = "none";
                    }
                    break;

                case "RELEASE":
                    document.getElementById("btnAuthorize").style["display"] = "inline";
                    break;

                case "REJECT":
                    document.getElementById("btnReject").style["display"] = "inline";
                    document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
                    break;

                case "CANCEL":
                    document.getElementById("btnCancel").style["display"] = "inline";
                    document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
                    document.getElementById("btnSave").style["display"] = "inline";
                    var sAADHAR_FIELD_VALIDATE = getKeyValueSetting('AADHAR_FIELD_VALIDATE', 'CDSL');
                    if (sAADHAR_FIELD_VALIDATE.toString().toUpperCase().trim() == 'Y') {
                        document.getElementById("btnGetToken").style["display"] = "inline";
                        document.getElementById("btnGetAadhar").style["display"] = "inline";
                    } else {
                        document.getElementById("btnGetToken").style["display"] = "none";
                        document.getElementById("btnGetAadhar").style["display"] = "none";
                    }
                    break;

                case "VIEW":
                    if (document.getElementById("hdnStatus").value == "1008" || document.getElementById("hdnStatus").value == "1003") {
                        if (document.getElementById("hdnFormAction").value == "RELEASE") {
                            document.getElementById("btnAuthorize").style["display"] = "inline";
                            document.getElementById("btnReject").style["display"] = "inline";
                            document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
                        }
                        else if (document.getElementById("hdnFormAction").value == "REJECT") {
                            document.getElementById("btnReject").style["display"] = "inline";
                            document.getElementById("cmdSetRejectionReason").style["display"] = "inline";
                        }
                    }
                    break;
            }
        }
        function fnSetModificationTypeSelection() {
            var sModificationForCSV = document.all("hdnModificationForCSV").value;
            if (sModificationForCSV != "") {
                var FirstModificationTab = "";
                var arrModificationFor = sModificationForCSV.split(',');
                for (var i = 0; i < arrModificationFor.length; i++) {
                    var sModificationFor = arrModificationFor[i];
                    document.getElementById("chkModificationFor" + sModificationFor).checked = "true";

                    // Check first tab
                    if (i == 0) {
                        FirstModificationTab = sModificationFor;
                    }
                }
                if (FirstModificationTab != "")
                    fnShowTab(FirstModificationTab);
            }
            if (document.getElementById("hdnMode").value == "VIEW") {
                var chkBoxList = document.getElementsByName("chkModificationFor");
                for (var i = 0; i < chkBoxList.length; i++) {
                    chkBoxList[i].disabled = true;
                }
            }
            if (document.all("hdnCurrenttab").value != "") {
                fnShowTab(document.all("hdnCurrenttab").value);
            }
        }
        function cmdSearchSourceClient_Onclick() {
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm");
            if (retVal != null) {
                document.all("txtDpId").value = retVal.ClientId.trim().substring(0, 8);
                document.all("txtClientId").value = retVal.ClientId.trim().substring(8);
                document.all("tdHolder1").innerText = retVal.FirstHolderName.trim();
                document.all("tdHolder2").innerText = retVal.SecondHolderName.trim();
                document.all("tdHolder3").innerText = retVal.ThirdHolderName.trim();
                document.all("tdCategory").innerText = "";
                document.all("tdTypeSubtype").innerText = "";
                document.all("tdACOpenDate").innerText = "";
                document.all("tdStatus").innerText = "";
                txtClientId_onBlur();
            }
        }
        function cmdSetRejectionReason_onclick() {
            var rejectionReasonCode;
            var retVal;
            rejReasonCode = document.all("hdnRejectionCode").value;
            var oArg = new Object();
            oArg.rejReasonCode = rejReasonCode;
            var retVal = window.showModalDialog("../CDSL/Frame_RejectionReason.htm", oArg, "dialogWidth:450px;dialogHeight:400px");

            if (retVal == null) {

                return;
            }
            else {
                document.all("hdnRejectionCode").value = retVal;
                return
            }
        }

        function btnCancel_click() {
            if (document.all("hdnRejectionCode").value == "0") {
                alert("Please select rejection reason ");
                return false;
            }
        }
        function btnReject_click() {
            if (document.all("hdnRejectionCode").value == "0") {
                alert("Please select rejection reason ");
                return false;
            }
        }

        function cmdAddPOADetails_onClick(PoaId, category) {
            var SecHldrFlag = false;
            var TrdHldrFlag = false;

            var sSecName = tdHolder2.innerText.trim();
            var sTrdName = tdHolder3.innerText.trim();

            if (sSecName != "")
                SecHldrFlag = true;
            if (sTrdName != "")
                TrdHldrFlag = true;

            var oTable;
            var newRow;
            var newCell;

            refNo += 1;
            document.all("hdnRefNo").value = refNo;

            oTable = document.all("tblPOADetails");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id;
            newCell = newRow.insertCell();

            if (SecHldrFlag == false && TrdHldrFlag == false)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='4' >All Holders</option></select>";
            else if (SecHldrFlag == true && TrdHldrFlag == false)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='4' >All Holders</option></select>";
            else if (SecHldrFlag == true && TrdHldrFlag == true)
                newCell.innerHTML = "<select name='lstHolderNo' id='lstHolderNo'><option value='0' selected>--Select--</option><option value='1' >1st Holder</option><option value='2' >2nd Holder</option><option value='3' >3rd Holder</option><option value='4' >All Holders</option></select>";

            newCell = newRow.insertCell();

            newCell.innerHTML = "<select name='lstPoaType' id='lstPoaType' > <option value='0' selected>--Select--</option><option value='G' >General POA</option><option value='B' >Bank POA</option><option value='S'>Settlement</option><option value='P'>Margin Pledge</option><option value='M'>Mutual Fund</option><option value='T'>Tender Offer</option></select>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT MaxLength='16' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtPoaId" + refNo + "' name = 'txtPoaId' style='WIDTH: 115px; HEIGHT: 20px' type='text' size='19' value = '" + PoaId + "'>&nbsp;<INPUT  onclick='cmdPOAHelpList_OnClick(" + refNo + ");' class = 'InputButton' id='cmdPOAHelpList' name = 'cmdPOAHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveFrom' name = 'txtEffectiveFrom' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()' class = 'inputText' id='txtEffectiveTo' name = 'txtEffectiveTo' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' >"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='50' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUserTxt1' name = 'txtUserTxt1' style='WIDTH: 200px; HEIGHT: 20px' type='text' size='19' >"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemovePOADetails_onClick(" + id + ")' type='button' value='-' name='cmdRemoveSignatory'>";
        }

        function cmdRemovePOADetails_onClick(targetRow) {
            oTable = document.all("tblPOADetails");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }

        function cmdAddUCCDetails_onClick() {
            
            var oTable;
            var newRow;
            var newCell;

            refNo += 1;
            document.all("hdnUCCRefNo").value = refNo;

            oTable = document.all("tblUCCDetails");
            newRow = oTable.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id;
            newCell = newRow.insertCell();

            
            newCell.innerHTML = "<select name='lstUCCConsentFlag' id='lstUCCConsentFlag'><option value='1' selected>linking only for BOID</option><option value='2' >linking for all bo accounts with same 1st holder PAN</option></select>";
            newCell = newRow.insertCell();
            
            newCell.innerHTML = "<INPUT MaxLength='2' onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtUCCExchangeId" + refNo + "' name = 'txtUCCExchangeId' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT  MaxLength='11' class = 'inputText' id='txtUniqueClientCode' name = 'txtUniqueClientCode' style='WIDTH: 120px; HEIGHT: 20px' type='text' size='18' >"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT class='inputText' id='txtUCCSegmentcode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'   style='WIDTH: 80px; HEIGHT: 20px' tabIndex='17' type='text' maxLength='2' size='11' name='txtUCCSegmentcode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputText' id='txtUCCCMID'  onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'  style='WIDTH: 120px; HEIGHT: 20px' tabIndex='17' type='text' maxLength='8' size='11' name='txtUCCCMID'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputText' id='txtUCCTMCode' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")'   style='WIDTH: 80px; HEIGHT: 20px' tabIndex='17' type='text' maxLength='8' size='11' name='txtUCCTMCode'>"

            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveUCC' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveUCC_onClick(" + id + ")' type='button' value='-' name='cmdRemoveUCC'>";
        }

        function cmdRemoveUCC_onClick(targetRow) {
            oTable = document.all("tblUCCDetails");
            var rowIndex = targetRow.rowIndex;
            oTable.deleteRow(rowIndex);
        }

        function cmdAddSignatory_onClick(signame, category) {
            var oTableSig;
            var newRow;
            var newCell;

            if (document.all("tblSignatories").rows.length == 1)
                refNoSign = 0;

            refNoSign += 1;
            oTableSig = document.all("tblSignatories");
            newRow = oTableSig.insertRow();
            var id = newRow.uniqueID;
            newRow.id = id
            newCell = newRow.insertCell();
            //Removed Masking because in reference Alpha Numeric Value is allowed
            //onkeypress='eventHandler(\"NUMBER\",\"!*@{}[]:-#$%^\")'			
            newCell.innerHTML = "<INPUT  MaxLength='15'  class = 'inputText'  id='txtReference' name= 'txtReference' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '" + refNoSign + "'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSignatoryName' name = 'txtSignatoryName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSigMiddleName' name = 'txtSigMiddleName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='255'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtSigSurname' name = 'txtSigSurname' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19'>"
            newCell = newRow.insertCell();

            newCell.innerHTML = "<INPUT class = 'inputText'  id='txtCategoryText' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly onclick='txtCategoryText_onclick()' type='text' size='19' name='txtCategoryText' value = '" + category + "' >"
                + "<INPUT  type = hidden id='txtCategoryValue' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' name='txtCategoryValue' value ='" + CategoryVal(category) + "' >";
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveClientSignatory' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSignatory_onClick(" + id + ")' type='button' value='-' name='cmdRemoveClientSignatory'>";
        }

        function cmdRemoveSignatory_onClick(targetRow) {
            oTableSig = document.all("tblSignatories");
            var rowIndex = targetRow.rowIndex;
            oTableSig.deleteRow(rowIndex);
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
            newCell.innerHTML = "<INPUT  MaxLength='10' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText'  id='txtCMID" + refCMIDs + "' name= 'txtCMID' style='WIDTH: 145px; HEIGHT: 20px' type='text' size='18' value = '' readonly> <INPUT  onclick='cmdSearchCMID_OnClick(" + refCMIDs + ");' class = 'InputButton' id='cmdCMIDHelpList" + refCMIDs + "' name = 'cmdCMIDHelpList' style='WIDTH: 20px; HEIGHT: 20px' type='button' value = '...'>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='100'onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' class = 'inputText' id='txtCMName" + refCMIDs + "' name = 'txtCMName' style='WIDTH: 148px; HEIGHT: 20px' type='text' size='19' value = '" + CMName + "' readonly>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class = 'inputText'  id='txtExCodeName" + refCMIDs + "' style='WIDTH: 200px; HEIGHT: 20px' onkeypress='eventHandler(\"STRING\",\"!*@{}[]:-#$%^\")' readonly  type='text' size='19' name='txtExCodeName' value = '" + ExCodeName + "' readonly >"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()'  class = 'inputText' id='txtLinkedDate" + refCMIDs + "' name = 'txtLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' readonly>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT  MaxLength='10' onkeydown='date_onkeydown()'  class = 'inputText' id='txtDLinkedDate" + refCMIDs + "' name = 'txtDLinkedDate' style='WIDTH: 80px; HEIGHT: 20px' type='text' size='10' value = 'dd/mm/yyyy' readonly>"
            newCell = newRow.insertCell();
            newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveCMID" + refCMIDs + "' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCMID_onClick(" + id + ")' type='button' value='-' name='cmdRemoveCMID'>";
        }
        // for disable and clear table on Trust Support flag change
        function chkTrustSupport_click(sLoadMode) {
            var oTable = document.getElementById("tblCMIDs");

            var oTbody = oTable.getElementsByTagName('tbody')[0];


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
                document.getElementById("cmdCMIDs").disabled = false;
            }
            if (document.all("19O.TRUST_FLAG") != null) {
                fnCheckBoxSelection('19O.TRUST_FLAG', document.all("chkTrustSupport").checked)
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

            if (document.all("tdHolder1").innerText != "") {

                //1st Holder Authorised signaroty 		
                newRow = oTable.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "1st Holder Authorised signaroty";
                newCell = newRow.insertCell();
                newCell.innerHTML = "11";
            }

            if (document.all("tdHolder2").innerText != "") {
                //2nd  Holder Authorised signaroty 
                newRow = oTable.insertRow();
                newRow.attachEvent("onclick", selectCategory);
                newRow.style.cursor = "HAND";
                newCell = newRow.insertCell();
                newCell.innerHTML = "2nd  Holder Authorised signaroty ";
                newCell = newRow.insertCell();
                newCell.innerHTML = "12";
            }

            if (document.all("tdHolder3").innerText != "") {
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

        function txtClientId_onChange() {
            document.all("tdHolder1").innerText = "";
            document.all("tdHolder2").innerText = "";
            document.all("tdHolder3").innerText = "";
            document.all("tdCategory").innerText = "";
            document.all("tdTypeSubtype").innerText = "";
            document.all("tdACOpenDate").innerText = "";
            document.all("tdStatus").innerText = "";
        }
        function txtClientId_onBlur() {
            if (document.all("txtClientId").value == "") {
                document.all("tdHolder1").innerText = "";
                return;
            }
            addZerosToLeft(document.all("txtClientId"));

            var isNumber = parseInt(document.all("txtClientId").value);
            if (isNumber.toString() == "NaN") {
                alert("Invalid Client Id");
                document.all("txtClientId").value = "";
                document.all("txtClientId").focus();
                document.all("btnShowDetails").disabled = true;
                return;
            }
            fnManageModificationOptions();
            ManageMinorNomineeDetails();
        }
        function fnManageModificationOptions() {
            if (document.all("btnEnableCriteria").disabled && document.getElementById("hdnMode").value != "VIEW")
                document.all("btnShowDetails").disabled = false;

            GET_DECRIPTION_FOR_CODE('CLIENTMODIFICATION', 'CLIENTINFO', document.all("txtDpId").value + document.all("txtClientId").value, 'tdHolder1,null,null,hdnClientAcType,hdnBENEFICIARY_TYPE_CODE,hdnBENEFICIARY_SUBTYPE_CODE,hdnBENEFICIARY_CATEGORY_CODE,hdnBENEFICIARY_STATUS_CODE,hdnNOMINEE_GUARDIAN_INDICATOR,hdnIS_ACHOLDER_MINOR,hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG');

            if (document.all("hdnBENEFICIARY_STATUS_CODE").value.trim() == '') {
                document.all("btnShowDetails").disabled = "disabled";
                alert("Account of this client is Pending For Activation. Therefore can not be modified.");
                return;
            }

            if (document.all("hdnBENEFICIARY_STATUS_CODE").value == '3') {
                document.all("btnShowDetails").disabled = "disabled";
                alert("Invalid or Inactive Client Id. Modification is not allowed for Invalid or Inactive Accounts.");
                return;
            }

            if (document.all("hdnClientAcType").value != '00' || document.all("hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG").value == 'NONOMINEEGUARDIAN') {
                document.all("chkModificationFor2").checked = false;
                try {
                    document.all("chkModificationFor512").checked = false;
                } catch (e1) { }
                document.all("chkModificationFor2").disabled = "disabled";
                try {
                    document.all("chkModificationFor512").disabled = "disabled";
                } catch (e1) { }
            }
            else {
                document.all("chkModificationFor2").disabled = false;
                try {
                    document.all("chkModificationFor512").disabled = false;
                } catch (e1) { }

                //disable Minor Nominee Guardian for minor clients
                if (document.all("hdnIS_ACHOLDER_MINOR").value == 'Y') {
                    try {
                        document.all("chkModificationFor512").checked = false;
                        document.all("chkModificationFor512").disabled = "disabled";
                    } catch (e1) { }

                    try {
                        document.all("O.NOMINEE_GUARDIAN_INDICATOR_0").disabled = "disabled";
                        document.all("O.NOMINEE_GUARDIAN_INDICATOR_1").disabled = "disabled";
                        document.all("O.NOMINEE_GUARDIAN_INDICATOR_2").disabled = false;
                        fnOptNomineeGuardianIndicator_click("Onload");
                    }
                    catch (e) {
                    }
                }
                else {
                    try {
                        document.all("chkModificationFor512").disabled = false;
                    } catch (e1) { }

                    //disable guarid
                    try {
                        document.all("O.NOMINEE_GUARDIAN_INDICATOR_0").disabled = false;
                        document.all("O.NOMINEE_GUARDIAN_INDICATOR_1").disabled = false;
                        document.all("O.NOMINEE_GUARDIAN_INDICATOR_2").disabled = "disabled";
                        fnOptNomineeGuardianIndicator_click("Onload");
                    }
                    catch (e) {
                    }
                }

            }

            //disable PAN option for active clients, pan modification is not allowed for active clients
            if (document.all("hdnBENEFICIARY_STATUS_CODE").value != '1') {
                document.all("chkModificationFor512").disabled = false;
            }
            else {
                document.all("chkModificationFor512").checked = false;
                document.all("chkModificationFor512").disabled = "disabled";
            }
            document.all("div4194304").style["display"] = "none"
            if (document.all("hdnClientAcType").value == '00') {
                if (document.all("tdTypeSubtype").innerHTML.toUpperCase().indexOf("HUF") == -1)
                    document.all("div4194304").style["display"] = "inline"
            }
        }

        function NegativeNomination_onclick(ToConfirm) {
            try {
                //Changes As Per CDSL Circular DP - 119
                fnCheckBoxSelection('99O.NEGATIVE_NOMINATION_FLAG', document.all("DUMMY_99O.NEGATIVE_NOMINATION_FLAG").checked)
                //fnCheckBoxSelection('01O.NEGATIVE_NOMINATION_FLAG', document.all("DUMMY_01O.NEGATIVE_NOMINATION_FLAG").checked)
            } catch (e) { }

            try {
                if (document.all("DUMMY_99O.NEGATIVE_NOMINATION_FLAG").checked) {
                    var IsConfirm = false;
                    //DUMMY_01O.NEGATIVE_NOMINATION_FLAG
                    if (!ToConfirm)
                        IsConfirm = true;
                    else if (ToConfirm && confirm("Selection of 'Negative Nomination Flag' will remove all Nominee/NomineeGuardian Details, Are you sure?"))
                        IsConfirm = true;

                    if (IsConfirm) {
                        try {
                            document.all("DUMMY_06N.IS_MINOR").disabled = true;
                            document.all("06C.DATE_OF_BIRTH").disabled = true
                            document.all("06C.FIRSTNAME").disabled = true;
                            document.all("06C.MIDDLENAME").disabled = true;
                            document.all("06C.LASTNAME").disabled = true;
                            document.all("06C.TITLE").disabled = true;
                            document.all("06C.SUFFIX").disabled = true;
                            document.all("06C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("06C.ADDRESS_1").disabled = true;
                            document.all("06C.ADDRESS_2").disabled = true;
                            document.all("06C.ADDRESS_3").disabled = true;
                            document.all("06C.CITY").disabled = true;
                            document.all("06C.STATE").disabled = true;
                            document.all("06C.COUNTRY").disabled = true;
                            document.all("06C.ZIP").disabled = true;
                            document.all("06C.PHONE_INDICATOR").disabled = true;
                            document.all("06C.PHONE").disabled = true;
                            document.all("06C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("06C.ALT_PHONE_NO").disabled = true;
                            document.all("06C.ADD_PHONE_NO").disabled = true;
                            document.all("06C.FAX").disabled = true;
                            document.all("06C.IT_CIRCLE").disabled = true;
                            document.all("06C.EMAIL_ID").disabled = true;
                            //Added By Chandni on 27-1-2017
                            document.all("06C.PAN").disabled = true;
                            document.all("06C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("06C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("06C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("06C.OTHER_BANK_CODE").disabled = true;
                            document.all("06C.OTHER_BANK_NAME").disabled = true;
                            document.all("06C.OTHER_CLIENT_ID").disabled = true;
                            document.all("06C.RELATIONSHIP_CODE").disabled = true;
                            document.all("06C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_06C.RESIDUAL_SECURITIES_FLAG").disabled = true;

                            //End

                        } catch (e) { }
                        /*
                        try{
                        document.all("07C.FIRSTNAME").disabled = true;
                        document.all("07C.MIDDLENAME").disabled = true;
                        document.all("07C.LASTNAME").disabled = true;
                        document.all("07C.ADDRESS_1").disabled = true;
                        document.all("07C.ADDRESS_2").disabled = true;
                        document.all("07C.ADDRESS_3").disabled = true;
                        document.all("07C.CITY").disabled = true;
                        document.all("07C.STATE").disabled = true;
                        document.all("07C.COUNTRY").disabled = true;
                        document.all("07C.ZIP").disabled = true;
                        document.all("07C.PHONE_INDICATOR").disabled = true;
                        document.all("07C.PHONE").disabled = true;
                        document.all("07C.ALT_PHONE_INDICATOR").disabled = true;
                        document.all("07C.ALT_PHONE_NO").disabled = true;
                        document.all("07C.FAX").disabled = true;
                        document.all("07C.IT_CIRCLE").disabled = true;
                        document.all("07C.EMAIL_ID").disabled = true;
                        } catch(e){}
                        */
                        try {
                            document.all("08C.TITLE").disabled = true;
                            document.all("08C.SUFFIX").disabled = true;
                            document.all("08C.FIRSTNAME").disabled = true;
                            document.all("08C.MIDDLENAME").disabled = true;
                            document.all("08C.LASTNAME").disabled = true;
                            document.all("08C.ADDRESS_1").disabled = true;
                            document.all("08C.ADDRESS_2").disabled = true;
                            document.all("08C.ADDRESS_3").disabled = true;
                            document.all("08C.CITY").disabled = true;
                            document.all("08C.STATE").disabled = true;
                            document.all("08C.COUNTRY").disabled = true;
                            document.all("08C.ZIP").disabled = true;
                            document.all("08C.PHONE_INDICATOR").disabled = true;
                            document.all("08C.PHONE").disabled = true;
                            document.all("08C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("08C.ALT_PHONE_NO").disabled = true;
                            document.all("08C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }

                        try {
                            document.all("DUMMY_06N.IS_MINOR").checked = false;
                            document.all("06C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("06C.SUFFIX").value = "";
                            document.all("06C.TITLE").value = "";
                            document.all("06C.FIRSTNAME").value = "";
                            document.all("06C.MIDDLENAME").value = "";
                            document.all("06C.LASTNAME").value = "";
                            document.all("06C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("06C.ADDRESS_1").value = "";
                            document.all("06C.ADDRESS_2").value = "";
                            document.all("06C.ADDRESS_3").value = "";
                            document.all("06C.CITY").value = "";
                            document.all("06C.STATE").value = "";
                            document.all("06C.COUNTRY").value = "";
                            document.all("06C.ZIP").value = "";
                            document.all("06C.PHONE_INDICATOR").value = "";
                            document.all("06C.PHONE").value = "";
                            document.all("06C.ALT_PHONE_INDICATOR").value = "";
                            document.all("06C.ALT_PHONE_NO").value = "";
                            document.all("06C.ADD_PHONE_NO").value = "";
                            document.all("06C.FAX").value = "";
                            document.all("06C.IT_CIRCLE").value = "";
                            document.all("06C.EMAIL_ID").value = "";
                            //Added by Chandni
                            document.all("06C.PAN").value = "";
                            document.all("06C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("06C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("06C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("06C.OTHER_BANK_CODE").value = "";
                            document.all("06C.OTHER_BANK_NAME").value = "";
                            document.all("06C.OTHER_CLIENT_ID").value = "";
                            document.all("06C.RELATIONSHIP_CODE").value = "";
                            document.all("06C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_06C.RESIDUAL_SECURITIES_FLAG").checked = false;
                            //End

                        } catch (e) { }
                        /*
                        try{
                        document.all("07C.FIRSTNAME").value = "";
                        document.all("07C.MIDDLENAME").value = "";
                        document.all("07C.LASTNAME").value = "";
                        document.all("07C.ADDRESS_1").value = "";
                        document.all("07C.ADDRESS_2").value = "";
                        document.all("07C.ADDRESS_3").value = "";
                        document.all("07C.CITY").value = "";
                        document.all("07C.STATE").value = "";
                        document.all("07C.COUNTRY").value = "";
                        document.all("07C.ZIP").value = "";
                        document.all("07C.PHONE_INDICATOR").value = "";
                        document.all("07C.PHONE").value = "";
                        document.all("07C.ALT_PHONE_INDICATOR").value = "";
                        document.all("07C.ALT_PHONE_NO").value = "";
                        document.all("07C.FAX").value = "";
                        document.all("07C.IT_CIRCLE").value = "";
                        document.all("07C.EMAIL_ID").value = "";
                        } catch(e){}
                        */
                        try {
                            document.all("08C.FIRSTNAME").value = "";
                            document.all("08C.MIDDLENAME").value = "";
                            document.all("08C.LASTNAME").value = "";
                            document.all("08C.ADDRESS_1").value = "";
                            document.all("08C.ADDRESS_2").value = "";
                            document.all("08C.ADDRESS_3").value = "";
                            document.all("08C.CITY").value = "";
                            document.all("08C.STATE").value = "";
                            document.all("08C.COUNTRY").value = "";
                            document.all("08C.ZIP").value = "";
                            document.all("08C.PHONE_INDICATOR").value = "";
                            document.all("08C.PHONE").value = "";
                            document.all("08C.ALT_PHONE_INDICATOR").value = "";
                            document.all("08C.ALT_PHONE_NO").value = "";
                            document.all("08C.TITLE").value = "";
                            document.all("08C.SUFFIX").value = "";
                            document.all("08C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        //Added By Chandni on 27-01-2017


                        try {
                            document.all("DUMMY_6002N.IS_MINOR").disabled = true;
                            document.all("6002C.DATE_OF_BIRTH").disabled = true
                            document.all("6002C.FIRSTNAME").disabled = true;
                            document.all("6002C.MIDDLENAME").disabled = true;
                            document.all("6002C.LASTNAME").disabled = true;
                            document.all("6002C.TITLE").disabled = true;
                            document.all("6002C.SUFFIX").disabled = true;
                            document.all("6002C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6002C.ADDRESS_1").disabled = true;
                            document.all("6002C.ADDRESS_2").disabled = true;
                            document.all("6002C.ADDRESS_3").disabled = true;
                            document.all("6002C.CITY").disabled = true;
                            document.all("6002C.STATE").disabled = true;
                            document.all("6002C.COUNTRY").disabled = true;
                            document.all("6002C.ZIP").disabled = true;
                            document.all("6002C.PHONE_INDICATOR").disabled = true;
                            document.all("6002C.PHONE").disabled = true;
                            document.all("6002C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6002C.ALT_PHONE_NO").disabled = true;
                            document.all("6002C.ADD_PHONE_NO").disabled = true;
                            document.all("6002C.FAX").disabled = true;
                            document.all("6002C.IT_CIRCLE").disabled = true;
                            document.all("6002C.EMAIL_ID").disabled = true;

                            document.all("6002C.PAN").disabled = true;
                            document.all("6002C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6002C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6002C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6002C.OTHER_BANK_CODE").disabled = true;
                            document.all("6002C.OTHER_BANK_NAME").disabled = true;
                            document.all("6002C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6002C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6002C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6002C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6003N.IS_MINOR").disabled = true;
                            document.all("6003C.DATE_OF_BIRTH").disabled = true
                            document.all("6003C.FIRSTNAME").disabled = true;
                            document.all("6003C.MIDDLENAME").disabled = true;
                            document.all("6003C.LASTNAME").disabled = true;
                            document.all("6003C.TITLE").disabled = true;
                            document.all("6003C.SUFFIX").disabled = true;
                            document.all("6003C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6003C.ADDRESS_1").disabled = true;
                            document.all("6003C.ADDRESS_2").disabled = true;
                            document.all("6003C.ADDRESS_3").disabled = true;
                            document.all("6003C.CITY").disabled = true;
                            document.all("6003C.STATE").disabled = true;
                            document.all("6003C.COUNTRY").disabled = true;
                            document.all("6003C.ZIP").disabled = true;
                            document.all("6003C.PHONE_INDICATOR").disabled = true;
                            document.all("6003C.PHONE").disabled = true;
                            document.all("6003C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6003C.ALT_PHONE_NO").disabled = true;
                            document.all("6003C.ADD_PHONE_NO").disabled = true;
                            document.all("6003C.FAX").disabled = true;
                            document.all("6003C.IT_CIRCLE").disabled = true;
                            document.all("6003C.EMAIL_ID").disabled = true;

                            document.all("6003C.PAN").disabled = true;
                            document.all("6003C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6003C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6003C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6003C.OTHER_BANK_CODE").disabled = true;
                            document.all("6003C.OTHER_BANK_NAME").disabled = true;
                            document.all("6003C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6003C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6003C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6003C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6002N.IS_MINOR").checked = false;
                            document.all("6002C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6002C.SUFFIX").value = "";
                            document.all("6002C.TITLE").value = "";
                            document.all("6002C.FIRSTNAME").value = "";
                            document.all("6002C.MIDDLENAME").value = "";
                            document.all("6002C.LASTNAME").value = "";
                            document.all("6002C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6002C.ADDRESS_1").value = "";
                            document.all("6002C.ADDRESS_2").value = "";
                            document.all("6002C.ADDRESS_3").value = "";
                            document.all("6002C.CITY").value = "";
                            document.all("6002C.STATE").value = "";
                            document.all("6002C.COUNTRY").value = "";
                            document.all("6002C.ZIP").value = "";
                            document.all("6002C.PHONE_INDICATOR").value = "";
                            document.all("6002C.PHONE").value = "";
                            document.all("6002C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6002C.ALT_PHONE_NO").value = "";
                            document.all("6002C.ADD_PHONE_NO").value = "";
                            document.all("6002C.FAX").value = "";
                            document.all("6002C.IT_CIRCLE").value = "";
                            document.all("6002C.EMAIL_ID").value = "";

                            document.all("6002C.PAN").value = "";
                            document.all("6002C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6002C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6002C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6002C.OTHER_BANK_CODE").value = "";
                            document.all("6002C.OTHER_BANK_NAME").value = "";
                            document.all("6002C.OTHER_CLIENT_ID").value = "";
                            document.all("6002C.RELATIONSHIP_CODE").value = "";
                            document.all("6002C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6002C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        try {
                            document.all("DUMMY_6003N.IS_MINOR").checked = false;
                            document.all("6003C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6003C.SUFFIX").value = "";
                            document.all("6003C.TITLE").value = "";
                            document.all("6003C.FIRSTNAME").value = "";
                            document.all("6003C.MIDDLENAME").value = "";
                            document.all("6003C.LASTNAME").value = "";
                            document.all("6003C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6003C.ADDRESS_1").value = "";
                            document.all("6003C.ADDRESS_2").value = "";
                            document.all("6003C.ADDRESS_3").value = "";
                            document.all("6003C.CITY").value = "";
                            document.all("6003C.STATE").value = "";
                            document.all("6003C.COUNTRY").value = "";
                            document.all("6003C.ZIP").value = "";
                            document.all("6003C.PHONE_INDICATOR").value = "";
                            document.all("6003C.PHONE").value = "";
                            document.all("6003C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6003C.ALT_PHONE_NO").value = "";
                            document.all("6003C.ADD_PHONE_NO").value = "";
                            document.all("6003C.FAX").value = "";
                            document.all("6003C.IT_CIRCLE").value = "";
                            document.all("6003C.EMAIL_ID").value = "";

                            document.all("6003C.PAN").value = "";
                            document.all("6003C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6003C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6003C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6003C.OTHER_BANK_CODE").value = "";
                            document.all("6003C.OTHER_BANK_NAME").value = "";
                            document.all("6003C.OTHER_CLIENT_ID").value = "";
                            document.all("6003C.RELATIONSHIP_CODE").value = "";
                            document.all("6003C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6003C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility
                        try {
                            document.all("DUMMY_6004N.IS_MINOR").disabled = true;
                            document.all("6004C.DATE_OF_BIRTH").disabled = true
                            document.all("6004C.FIRSTNAME").disabled = true;
                            document.all("6004C.MIDDLENAME").disabled = true;
                            document.all("6004C.LASTNAME").disabled = true;
                            document.all("6004C.TITLE").disabled = true;
                            document.all("6004C.SUFFIX").disabled = true;
                            document.all("6004C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6004C.ADDRESS_1").disabled = true;
                            document.all("6004C.ADDRESS_2").disabled = true;
                            document.all("6004C.ADDRESS_3").disabled = true;
                            document.all("6004C.CITY").disabled = true;
                            document.all("6004C.STATE").disabled = true;
                            document.all("6004C.COUNTRY").disabled = true;
                            document.all("6004C.ZIP").disabled = true;
                            document.all("6004C.PHONE_INDICATOR").disabled = true;
                            document.all("6004C.PHONE").disabled = true;
                            document.all("6004C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6004C.ALT_PHONE_NO").disabled = true;
                            document.all("6004C.ADD_PHONE_NO").disabled = true;
                            document.all("6004C.FAX").disabled = true;
                            document.all("6004C.IT_CIRCLE").disabled = true;
                            document.all("6004C.EMAIL_ID").disabled = true;

                            document.all("6004C.PAN").disabled = true;
                            document.all("6004C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6004C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6004C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6004C.OTHER_BANK_CODE").disabled = true;
                            document.all("6004C.OTHER_BANK_NAME").disabled = true;
                            document.all("6004C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6004C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6004C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6004C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6004N.IS_MINOR").checked = false;
                            document.all("6004C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6004C.SUFFIX").value = "";
                            document.all("6004C.TITLE").value = "";
                            document.all("6004C.FIRSTNAME").value = "";
                            document.all("6004C.MIDDLENAME").value = "";
                            document.all("6004C.LASTNAME").value = "";
                            document.all("6004C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6004C.ADDRESS_1").value = "";
                            document.all("6004C.ADDRESS_2").value = "";
                            document.all("6004C.ADDRESS_3").value = "";
                            document.all("6004C.CITY").value = "";
                            document.all("6004C.STATE").value = "";
                            document.all("6004C.COUNTRY").value = "";
                            document.all("6004C.ZIP").value = "";
                            document.all("6004C.PHONE_INDICATOR").value = "";
                            document.all("6004C.PHONE").value = "";
                            document.all("6004C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6004C.ALT_PHONE_NO").value = "";
                            document.all("6004C.ADD_PHONE_NO").value = "";
                            document.all("6004C.FAX").value = "";
                            document.all("6004C.IT_CIRCLE").value = "";
                            document.all("6004C.EMAIL_ID").value = "";

                            document.all("6004C.PAN").value = "";
                            document.all("6004C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6004C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6004C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6004C.OTHER_BANK_CODE").value = "";
                            document.all("6004C.OTHER_BANK_NAME").value = "";
                            document.all("6004C.OTHER_CLIENT_ID").value = "";
                            document.all("6004C.RELATIONSHIP_CODE").value = "";
                            document.all("6004C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6004C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        try {
                            document.all("DUMMY_6005N.IS_MINOR").disabled = true;
                            document.all("6005C.DATE_OF_BIRTH").disabled = true
                            document.all("6005C.FIRSTNAME").disabled = true;
                            document.all("6005C.MIDDLENAME").disabled = true;
                            document.all("6005C.LASTNAME").disabled = true;
                            document.all("6005C.TITLE").disabled = true;
                            document.all("6005C.SUFFIX").disabled = true;
                            document.all("6005C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6005C.ADDRESS_1").disabled = true;
                            document.all("6005C.ADDRESS_2").disabled = true;
                            document.all("6005C.ADDRESS_3").disabled = true;
                            document.all("6005C.CITY").disabled = true;
                            document.all("6005C.STATE").disabled = true;
                            document.all("6005C.COUNTRY").disabled = true;
                            document.all("6005C.ZIP").disabled = true;
                            document.all("6005C.PHONE_INDICATOR").disabled = true;
                            document.all("6005C.PHONE").disabled = true;
                            document.all("6005C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6005C.ALT_PHONE_NO").disabled = true;
                            document.all("6005C.ADD_PHONE_NO").disabled = true;
                            document.all("6005C.FAX").disabled = true;
                            document.all("6005C.IT_CIRCLE").disabled = true;
                            document.all("6005C.EMAIL_ID").disabled = true;

                            document.all("6005C.PAN").disabled = true;
                            document.all("6005C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6005C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6005C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6005C.OTHER_BANK_CODE").disabled = true;
                            document.all("6005C.OTHER_BANK_NAME").disabled = true;
                            document.all("6005C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6005C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6005C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6005C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6005N.IS_MINOR").checked = false;
                            document.all("6005C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6005C.SUFFIX").value = "";
                            document.all("6005C.TITLE").value = "";
                            document.all("6005C.FIRSTNAME").value = "";
                            document.all("6005C.MIDDLENAME").value = "";
                            document.all("6005C.LASTNAME").value = "";
                            document.all("6005C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6005C.ADDRESS_1").value = "";
                            document.all("6005C.ADDRESS_2").value = "";
                            document.all("6005C.ADDRESS_3").value = "";
                            document.all("6005C.CITY").value = "";
                            document.all("6005C.STATE").value = "";
                            document.all("6005C.COUNTRY").value = "";
                            document.all("6005C.ZIP").value = "";
                            document.all("6005C.PHONE_INDICATOR").value = "";
                            document.all("6005C.PHONE").value = "";
                            document.all("6005C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6005C.ALT_PHONE_NO").value = "";
                            document.all("6005C.ADD_PHONE_NO").value = "";
                            document.all("6005C.FAX").value = "";
                            document.all("6005C.IT_CIRCLE").value = "";
                            document.all("6005C.EMAIL_ID").value = "";

                            document.all("6005C.PAN").value = "";
                            document.all("6005C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6005C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6005C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6005C.OTHER_BANK_CODE").value = "";
                            document.all("6005C.OTHER_BANK_NAME").value = "";
                            document.all("6005C.OTHER_CLIENT_ID").value = "";
                            document.all("6005C.RELATIONSHIP_CODE").value = "";
                            document.all("6005C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6005C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        try {
                            document.all("DUMMY_6006N.IS_MINOR").disabled = true;
                            document.all("6006C.DATE_OF_BIRTH").disabled = true
                            document.all("6006C.FIRSTNAME").disabled = true;
                            document.all("6006C.MIDDLENAME").disabled = true;
                            document.all("6006C.LASTNAME").disabled = true;
                            document.all("6006C.TITLE").disabled = true;
                            document.all("6006C.SUFFIX").disabled = true;
                            document.all("6006C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6006C.ADDRESS_1").disabled = true;
                            document.all("6006C.ADDRESS_2").disabled = true;
                            document.all("6006C.ADDRESS_3").disabled = true;
                            document.all("6006C.CITY").disabled = true;
                            document.all("6006C.STATE").disabled = true;
                            document.all("6006C.COUNTRY").disabled = true;
                            document.all("6006C.ZIP").disabled = true;
                            document.all("6006C.PHONE_INDICATOR").disabled = true;
                            document.all("6006C.PHONE").disabled = true;
                            document.all("6006C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6006C.ALT_PHONE_NO").disabled = true;
                            document.all("6006C.ADD_PHONE_NO").disabled = true;
                            document.all("6006C.FAX").disabled = true;
                            document.all("6006C.IT_CIRCLE").disabled = true;
                            document.all("6006C.EMAIL_ID").disabled = true;

                            document.all("6006C.PAN").disabled = true;
                            document.all("6006C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6006C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6006C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6006C.OTHER_BANK_CODE").disabled = true;
                            document.all("6006C.OTHER_BANK_NAME").disabled = true;
                            document.all("6006C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6006C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6006C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6006C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6006N.IS_MINOR").checked = false;
                            document.all("6006C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6006C.SUFFIX").value = "";
                            document.all("6006C.TITLE").value = "";
                            document.all("6006C.FIRSTNAME").value = "";
                            document.all("6006C.MIDDLENAME").value = "";
                            document.all("6006C.LASTNAME").value = "";
                            document.all("6006C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6006C.ADDRESS_1").value = "";
                            document.all("6006C.ADDRESS_2").value = "";
                            document.all("6006C.ADDRESS_3").value = "";
                            document.all("6006C.CITY").value = "";
                            document.all("6006C.STATE").value = "";
                            document.all("6006C.COUNTRY").value = "";
                            document.all("6006C.ZIP").value = "";
                            document.all("6006C.PHONE_INDICATOR").value = "";
                            document.all("6006C.PHONE").value = "";
                            document.all("6006C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6006C.ALT_PHONE_NO").value = "";
                            document.all("6006C.ADD_PHONE_NO").value = "";
                            document.all("6006C.FAX").value = "";
                            document.all("6006C.IT_CIRCLE").value = "";
                            document.all("6006C.EMAIL_ID").value = "";

                            document.all("6006C.PAN").value = "";
                            document.all("6006C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6006C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6006C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6006C.OTHER_BANK_CODE").value = "";
                            document.all("6006C.OTHER_BANK_NAME").value = "";
                            document.all("6006C.OTHER_CLIENT_ID").value = "";
                            document.all("6006C.RELATIONSHIP_CODE").value = "";
                            document.all("6006C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6006C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        try {
                            document.all("DUMMY_6007N.IS_MINOR").disabled = true;
                            document.all("6007C.DATE_OF_BIRTH").disabled = true
                            document.all("6007C.FIRSTNAME").disabled = true;
                            document.all("6007C.MIDDLENAME").disabled = true;
                            document.all("6007C.LASTNAME").disabled = true;
                            document.all("6007C.TITLE").disabled = true;
                            document.all("6007C.SUFFIX").disabled = true;
                            document.all("6007C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6007C.ADDRESS_1").disabled = true;
                            document.all("6007C.ADDRESS_2").disabled = true;
                            document.all("6007C.ADDRESS_3").disabled = true;
                            document.all("6007C.CITY").disabled = true;
                            document.all("6007C.STATE").disabled = true;
                            document.all("6007C.COUNTRY").disabled = true;
                            document.all("6007C.ZIP").disabled = true;
                            document.all("6007C.PHONE_INDICATOR").disabled = true;
                            document.all("6007C.PHONE").disabled = true;
                            document.all("6007C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6007C.ALT_PHONE_NO").disabled = true;
                            document.all("6007C.ADD_PHONE_NO").disabled = true;
                            document.all("6007C.FAX").disabled = true;
                            document.all("6007C.IT_CIRCLE").disabled = true;
                            document.all("6007C.EMAIL_ID").disabled = true;

                            document.all("6007C.PAN").disabled = true;
                            document.all("6007C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6007C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6007C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6007C.OTHER_BANK_CODE").disabled = true;
                            document.all("6007C.OTHER_BANK_NAME").disabled = true;
                            document.all("6007C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6007C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6007C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6007C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6007N.IS_MINOR").checked = false;
                            document.all("6007C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6007C.SUFFIX").value = "";
                            document.all("6007C.TITLE").value = "";
                            document.all("6007C.FIRSTNAME").value = "";
                            document.all("6007C.MIDDLENAME").value = "";
                            document.all("6007C.LASTNAME").value = "";
                            document.all("6007C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6007C.ADDRESS_1").value = "";
                            document.all("6007C.ADDRESS_2").value = "";
                            document.all("6007C.ADDRESS_3").value = "";
                            document.all("6007C.CITY").value = "";
                            document.all("6007C.STATE").value = "";
                            document.all("6007C.COUNTRY").value = "";
                            document.all("6007C.ZIP").value = "";
                            document.all("6007C.PHONE_INDICATOR").value = "";
                            document.all("6007C.PHONE").value = "";
                            document.all("6007C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6007C.ALT_PHONE_NO").value = "";
                            document.all("6007C.ADD_PHONE_NO").value = "";
                            document.all("6007C.FAX").value = "";
                            document.all("6007C.IT_CIRCLE").value = "";
                            document.all("6007C.EMAIL_ID").value = "";

                            document.all("6007C.PAN").value = "";
                            document.all("6007C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6007C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6007C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6007C.OTHER_BANK_CODE").value = "";
                            document.all("6007C.OTHER_BANK_NAME").value = "";
                            document.all("6007C.OTHER_CLIENT_ID").value = "";
                            document.all("6007C.RELATIONSHIP_CODE").value = "";
                            document.all("6007C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6007C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        try {
                            document.all("DUMMY_6008N.IS_MINOR").disabled = true;
                            document.all("6008C.DATE_OF_BIRTH").disabled = true
                            document.all("6008C.FIRSTNAME").disabled = true;
                            document.all("6008C.MIDDLENAME").disabled = true;
                            document.all("6008C.LASTNAME").disabled = true;
                            document.all("6008C.TITLE").disabled = true;
                            document.all("6008C.SUFFIX").disabled = true;
                            document.all("6008C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6008C.ADDRESS_1").disabled = true;
                            document.all("6008C.ADDRESS_2").disabled = true;
                            document.all("6008C.ADDRESS_3").disabled = true;
                            document.all("6008C.CITY").disabled = true;
                            document.all("6008C.STATE").disabled = true;
                            document.all("6008C.COUNTRY").disabled = true;
                            document.all("6008C.ZIP").disabled = true;
                            document.all("6008C.PHONE_INDICATOR").disabled = true;
                            document.all("6008C.PHONE").disabled = true;
                            document.all("6008C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6008C.ALT_PHONE_NO").disabled = true;
                            document.all("6008C.ADD_PHONE_NO").disabled = true;
                            document.all("6008C.FAX").disabled = true;
                            document.all("6008C.IT_CIRCLE").disabled = true;
                            document.all("6008C.EMAIL_ID").disabled = true;

                            document.all("6008C.PAN").disabled = true;
                            document.all("6008C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6008C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6008C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6008C.OTHER_BANK_CODE").disabled = true;
                            document.all("6008C.OTHER_BANK_NAME").disabled = true;
                            document.all("6008C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6008C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6008C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6008C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6008N.IS_MINOR").checked = false;
                            document.all("6008C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6008C.SUFFIX").value = "";
                            document.all("6008C.TITLE").value = "";
                            document.all("6008C.FIRSTNAME").value = "";
                            document.all("6008C.MIDDLENAME").value = "";
                            document.all("6008C.LASTNAME").value = "";
                            document.all("6008C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6008C.ADDRESS_1").value = "";
                            document.all("6008C.ADDRESS_2").value = "";
                            document.all("6008C.ADDRESS_3").value = "";
                            document.all("6008C.CITY").value = "";
                            document.all("6008C.STATE").value = "";
                            document.all("6008C.COUNTRY").value = "";
                            document.all("6008C.ZIP").value = "";
                            document.all("6008C.PHONE_INDICATOR").value = "";
                            document.all("6008C.PHONE").value = "";
                            document.all("6008C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6008C.ALT_PHONE_NO").value = "";
                            document.all("6008C.ADD_PHONE_NO").value = "";
                            document.all("6008C.FAX").value = "";
                            document.all("6008C.IT_CIRCLE").value = "";
                            document.all("6008C.EMAIL_ID").value = "";

                            document.all("6008C.PAN").value = "";
                            document.all("6008C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6008C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6008C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6008C.OTHER_BANK_CODE").value = "";
                            document.all("6008C.OTHER_BANK_NAME").value = "";
                            document.all("6008C.OTHER_CLIENT_ID").value = "";
                            document.all("6008C.RELATIONSHIP_CODE").value = "";
                            document.all("6008C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6008C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        try {
                            document.all("DUMMY_6009N.IS_MINOR").disabled = true;
                            document.all("6009C.DATE_OF_BIRTH").disabled = true
                            document.all("6009C.FIRSTNAME").disabled = true;
                            document.all("6009C.MIDDLENAME").disabled = true;
                            document.all("6009C.LASTNAME").disabled = true;
                            document.all("6009C.TITLE").disabled = true;
                            document.all("6009C.SUFFIX").disabled = true;
                            document.all("6009C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6009C.ADDRESS_1").disabled = true;
                            document.all("6009C.ADDRESS_2").disabled = true;
                            document.all("6009C.ADDRESS_3").disabled = true;
                            document.all("6009C.CITY").disabled = true;
                            document.all("6009C.STATE").disabled = true;
                            document.all("6009C.COUNTRY").disabled = true;
                            document.all("6009C.ZIP").disabled = true;
                            document.all("6009C.PHONE_INDICATOR").disabled = true;
                            document.all("6009C.PHONE").disabled = true;
                            document.all("6009C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6009C.ALT_PHONE_NO").disabled = true;
                            document.all("6009C.ADD_PHONE_NO").disabled = true;
                            document.all("6009C.FAX").disabled = true;
                            document.all("6009C.IT_CIRCLE").disabled = true;
                            document.all("6009C.EMAIL_ID").disabled = true;

                            document.all("6009C.PAN").disabled = true;
                            document.all("6009C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6009C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6009C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6009C.OTHER_BANK_CODE").disabled = true;
                            document.all("6009C.OTHER_BANK_NAME").disabled = true;
                            document.all("6009C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6009C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6009C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6009C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6009N.IS_MINOR").checked = false;
                            document.all("6009C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6009C.SUFFIX").value = "";
                            document.all("6009C.TITLE").value = "";
                            document.all("6009C.FIRSTNAME").value = "";
                            document.all("6009C.MIDDLENAME").value = "";
                            document.all("6009C.LASTNAME").value = "";
                            document.all("6009C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6009C.ADDRESS_1").value = "";
                            document.all("6009C.ADDRESS_2").value = "";
                            document.all("6009C.ADDRESS_3").value = "";
                            document.all("6009C.CITY").value = "";
                            document.all("6009C.STATE").value = "";
                            document.all("6009C.COUNTRY").value = "";
                            document.all("6009C.ZIP").value = "";
                            document.all("6009C.PHONE_INDICATOR").value = "";
                            document.all("6009C.PHONE").value = "";
                            document.all("6009C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6009C.ALT_PHONE_NO").value = "";
                            document.all("6009C.ADD_PHONE_NO").value = "";
                            document.all("6009C.FAX").value = "";
                            document.all("6009C.IT_CIRCLE").value = "";
                            document.all("6009C.EMAIL_ID").value = "";

                            document.all("6009C.PAN").value = "";
                            document.all("6009C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6009C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6009C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6009C.OTHER_BANK_CODE").value = "";
                            document.all("6009C.OTHER_BANK_NAME").value = "";
                            document.all("6009C.OTHER_CLIENT_ID").value = "";
                            document.all("6009C.RELATIONSHIP_CODE").value = "";
                            document.all("6009C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6009C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }
                        try {
                            document.all("DUMMY_6010N.IS_MINOR").disabled = true;
                            document.all("6010C.DATE_OF_BIRTH").disabled = true
                            document.all("6010C.FIRSTNAME").disabled = true;
                            document.all("6010C.MIDDLENAME").disabled = true;
                            document.all("6010C.LASTNAME").disabled = true;
                            document.all("6010C.TITLE").disabled = true;
                            document.all("6010C.SUFFIX").disabled = true;
                            document.all("6010C.FATHER_HUSBANDS_NAME").disabled = true;
                            document.all("6010C.ADDRESS_1").disabled = true;
                            document.all("6010C.ADDRESS_2").disabled = true;
                            document.all("6010C.ADDRESS_3").disabled = true;
                            document.all("6010C.CITY").disabled = true;
                            document.all("6010C.STATE").disabled = true;
                            document.all("6010C.COUNTRY").disabled = true;
                            document.all("6010C.ZIP").disabled = true;
                            document.all("6010C.PHONE_INDICATOR").disabled = true;
                            document.all("6010C.PHONE").disabled = true;
                            document.all("6010C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("6010C.ALT_PHONE_NO").disabled = true;
                            document.all("6010C.ADD_PHONE_NO").disabled = true;
                            document.all("6010C.FAX").disabled = true;
                            document.all("6010C.IT_CIRCLE").disabled = true;
                            document.all("6010C.EMAIL_ID").disabled = true;

                            document.all("6010C.PAN").disabled = true;
                            document.all("6010C.UNIQUE_IDENTIFICATION_NUMBER").disabled = true;
                            document.all("6010C.OTHER_BANK_ACCT_TYPE").disabled = true;
                            document.all("6010C.OTHER_BANK_ACCT_NO").disabled = true;
                            document.all("6010C.OTHER_BANK_CODE").disabled = true;
                            document.all("6010C.OTHER_BANK_NAME").disabled = true;
                            document.all("6010C.OTHER_CLIENT_ID").disabled = true;
                            document.all("6010C.RELATIONSHIP_CODE").disabled = true;
                            document.all("6010C.SHARE_PERCENTAGE").disabled = true;
                            document.all("DUMMY_6010C.RESIDUAL_SECURITIES_FLAG").disabled = true;
                        }
                        catch (e) { }

                        try {
                            document.all("DUMMY_6010N.IS_MINOR").checked = false;
                            document.all("6010C.DATE_OF_BIRTH").value = "dd/mm/yyyy";
                            document.all("6010C.SUFFIX").value = "";
                            document.all("6010C.TITLE").value = "";
                            document.all("6010C.FIRSTNAME").value = "";
                            document.all("6010C.MIDDLENAME").value = "";
                            document.all("6010C.LASTNAME").value = "";
                            document.all("6010C.FATHER_HUSBANDS_NAME").value = "";
                            document.all("6010C.ADDRESS_1").value = "";
                            document.all("6010C.ADDRESS_2").value = "";
                            document.all("6010C.ADDRESS_3").value = "";
                            document.all("6010C.CITY").value = "";
                            document.all("6010C.STATE").value = "";
                            document.all("6010C.COUNTRY").value = "";
                            document.all("6010C.ZIP").value = "";
                            document.all("6010C.PHONE_INDICATOR").value = "";
                            document.all("6010C.PHONE").value = "";
                            document.all("6010C.ALT_PHONE_INDICATOR").value = "";
                            document.all("6010C.ALT_PHONE_NO").value = "";
                            document.all("6010C.ADD_PHONE_NO").value = "";
                            document.all("6010C.FAX").value = "";
                            document.all("6010C.IT_CIRCLE").value = "";
                            document.all("6010C.EMAIL_ID").value = "";

                            document.all("6010C.PAN").value = "";
                            document.all("6010C.UNIQUE_IDENTIFICATION_NUMBER").value = "";
                            document.all("6010C.OTHER_BANK_ACCT_TYPE").value = "";
                            document.all("6010C.OTHER_BANK_ACCT_NO").value = "";
                            document.all("6010C.OTHER_BANK_CODE").value = "";
                            document.all("6010C.OTHER_BANK_NAME").value = "";
                            document.all("6010C.OTHER_CLIENT_ID").value = "";
                            document.all("6010C.RELATIONSHIP_CODE").value = "";
                            document.all("6010C.SHARE_PERCENTAGE").value = "";
                            document.all("DUMMY_6010C.RESIDUAL_SECURITIES_FLAG").checked = false;
                        } catch (e) { }

                        try {
                            document.all("8004C.TITLE").disabled = true;
                            document.all("8004C.SUFFIX").disabled = true;
                            document.all("8004C.FIRSTNAME").disabled = true;
                            document.all("8004C.MIDDLENAME").disabled = true;
                            document.all("8004C.LASTNAME").disabled = true;
                            document.all("8004C.ADDRESS_1").disabled = true;
                            document.all("8004C.ADDRESS_2").disabled = true;
                            document.all("8004C.ADDRESS_3").disabled = true;
                            document.all("8004C.CITY").disabled = true;
                            document.all("8004C.STATE").disabled = true;
                            document.all("8004C.COUNTRY").disabled = true;
                            document.all("8004C.ZIP").disabled = true;
                            document.all("8004C.PHONE_INDICATOR").disabled = true;
                            document.all("8004C.PHONE").disabled = true;
                            document.all("8004C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8004C.ALT_PHONE_NO").disabled = true;
                            document.all("8004C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8004C.FIRSTNAME").value = "";
                            document.all("8004C.MIDDLENAME").value = "";
                            document.all("8004C.LASTNAME").value = "";
                            document.all("8004C.ADDRESS_1").value = "";
                            document.all("8004C.ADDRESS_2").value = "";
                            document.all("8004C.ADDRESS_3").value = "";
                            document.all("8004C.CITY").value = "";
                            document.all("8004C.STATE").value = "";
                            document.all("8004C.COUNTRY").value = "";
                            document.all("8004C.ZIP").value = "";
                            document.all("8004C.PHONE_INDICATOR").value = "";
                            document.all("8004C.PHONE").value = "";
                            document.all("8004C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8004C.ALT_PHONE_NO").value = "";
                            document.all("8004C.TITLE").value = "";
                            document.all("8004C.SUFFIX").value = "";
                            document.all("8004C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        try {
                            document.all("8005C.TITLE").disabled = true;
                            document.all("8005C.SUFFIX").disabled = true;
                            document.all("8005C.FIRSTNAME").disabled = true;
                            document.all("8005C.MIDDLENAME").disabled = true;
                            document.all("8005C.LASTNAME").disabled = true;
                            document.all("8005C.ADDRESS_1").disabled = true;
                            document.all("8005C.ADDRESS_2").disabled = true;
                            document.all("8005C.ADDRESS_3").disabled = true;
                            document.all("8005C.CITY").disabled = true;
                            document.all("8005C.STATE").disabled = true;
                            document.all("8005C.COUNTRY").disabled = true;
                            document.all("8005C.ZIP").disabled = true;
                            document.all("8005C.PHONE_INDICATOR").disabled = true;
                            document.all("8005C.PHONE").disabled = true;
                            document.all("8005C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8005C.ALT_PHONE_NO").disabled = true;
                            document.all("8005C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8005C.FIRSTNAME").value = "";
                            document.all("8005C.MIDDLENAME").value = "";
                            document.all("8005C.LASTNAME").value = "";
                            document.all("8005C.ADDRESS_1").value = "";
                            document.all("8005C.ADDRESS_2").value = "";
                            document.all("8005C.ADDRESS_3").value = "";
                            document.all("8005C.CITY").value = "";
                            document.all("8005C.STATE").value = "";
                            document.all("8005C.COUNTRY").value = "";
                            document.all("8005C.ZIP").value = "";
                            document.all("8005C.PHONE_INDICATOR").value = "";
                            document.all("8005C.PHONE").value = "";
                            document.all("8005C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8005C.ALT_PHONE_NO").value = "";
                            document.all("8005C.TITLE").value = "";
                            document.all("8005C.SUFFIX").value = "";
                            document.all("8005C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        try {
                            document.all("8006C.TITLE").disabled = true;
                            document.all("8006C.SUFFIX").disabled = true;
                            document.all("8006C.FIRSTNAME").disabled = true;
                            document.all("8006C.MIDDLENAME").disabled = true;
                            document.all("8006C.LASTNAME").disabled = true;
                            document.all("8006C.ADDRESS_1").disabled = true;
                            document.all("8006C.ADDRESS_2").disabled = true;
                            document.all("8006C.ADDRESS_3").disabled = true;
                            document.all("8006C.CITY").disabled = true;
                            document.all("8006C.STATE").disabled = true;
                            document.all("8006C.COUNTRY").disabled = true;
                            document.all("8006C.ZIP").disabled = true;
                            document.all("8006C.PHONE_INDICATOR").disabled = true;
                            document.all("8006C.PHONE").disabled = true;
                            document.all("8006C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8006C.ALT_PHONE_NO").disabled = true;
                            document.all("8006C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8006C.FIRSTNAME").value = "";
                            document.all("8006C.MIDDLENAME").value = "";
                            document.all("8006C.LASTNAME").value = "";
                            document.all("8006C.ADDRESS_1").value = "";
                            document.all("8006C.ADDRESS_2").value = "";
                            document.all("8006C.ADDRESS_3").value = "";
                            document.all("8006C.CITY").value = "";
                            document.all("8006C.STATE").value = "";
                            document.all("8006C.COUNTRY").value = "";
                            document.all("8006C.ZIP").value = "";
                            document.all("8006C.PHONE_INDICATOR").value = "";
                            document.all("8006C.PHONE").value = "";
                            document.all("8006C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8006C.ALT_PHONE_NO").value = "";
                            document.all("8006C.TITLE").value = "";
                            document.all("8006C.SUFFIX").value = "";
                            document.all("8006C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        try {
                            document.all("8007C.TITLE").disabled = true;
                            document.all("8007C.SUFFIX").disabled = true;
                            document.all("8007C.FIRSTNAME").disabled = true;
                            document.all("8007C.MIDDLENAME").disabled = true;
                            document.all("8007C.LASTNAME").disabled = true;
                            document.all("8007C.ADDRESS_1").disabled = true;
                            document.all("8007C.ADDRESS_2").disabled = true;
                            document.all("8007C.ADDRESS_3").disabled = true;
                            document.all("8007C.CITY").disabled = true;
                            document.all("8007C.STATE").disabled = true;
                            document.all("8007C.COUNTRY").disabled = true;
                            document.all("8007C.ZIP").disabled = true;
                            document.all("8007C.PHONE_INDICATOR").disabled = true;
                            document.all("8007C.PHONE").disabled = true;
                            document.all("8007C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8007C.ALT_PHONE_NO").disabled = true;
                            document.all("8007C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8007C.FIRSTNAME").value = "";
                            document.all("8007C.MIDDLENAME").value = "";
                            document.all("8007C.LASTNAME").value = "";
                            document.all("8007C.ADDRESS_1").value = "";
                            document.all("8007C.ADDRESS_2").value = "";
                            document.all("8007C.ADDRESS_3").value = "";
                            document.all("8007C.CITY").value = "";
                            document.all("8007C.STATE").value = "";
                            document.all("8007C.COUNTRY").value = "";
                            document.all("8007C.ZIP").value = "";
                            document.all("8007C.PHONE_INDICATOR").value = "";
                            document.all("8007C.PHONE").value = "";
                            document.all("8007C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8007C.ALT_PHONE_NO").value = "";
                            document.all("8007C.TITLE").value = "";
                            document.all("8007C.SUFFIX").value = "";
                            document.all("8007C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        try {
                            document.all("8008C.TITLE").disabled = true;
                            document.all("8008C.SUFFIX").disabled = true;
                            document.all("8008C.FIRSTNAME").disabled = true;
                            document.all("8008C.MIDDLENAME").disabled = true;
                            document.all("8008C.LASTNAME").disabled = true;
                            document.all("8008C.ADDRESS_1").disabled = true;
                            document.all("8008C.ADDRESS_2").disabled = true;
                            document.all("8008C.ADDRESS_3").disabled = true;
                            document.all("8008C.CITY").disabled = true;
                            document.all("8008C.STATE").disabled = true;
                            document.all("8008C.COUNTRY").disabled = true;
                            document.all("8008C.ZIP").disabled = true;
                            document.all("8008C.PHONE_INDICATOR").disabled = true;
                            document.all("8008C.PHONE").disabled = true;
                            document.all("8008C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8008C.ALT_PHONE_NO").disabled = true;
                            document.all("8008C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8008C.FIRSTNAME").value = "";
                            document.all("8008C.MIDDLENAME").value = "";
                            document.all("8008C.LASTNAME").value = "";
                            document.all("8008C.ADDRESS_1").value = "";
                            document.all("8008C.ADDRESS_2").value = "";
                            document.all("8008C.ADDRESS_3").value = "";
                            document.all("8008C.CITY").value = "";
                            document.all("8008C.STATE").value = "";
                            document.all("8008C.COUNTRY").value = "";
                            document.all("8008C.ZIP").value = "";
                            document.all("8008C.PHONE_INDICATOR").value = "";
                            document.all("8008C.PHONE").value = "";
                            document.all("8008C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8008C.ALT_PHONE_NO").value = "";
                            document.all("8008C.TITLE").value = "";
                            document.all("8008C.SUFFIX").value = "";
                            document.all("8008C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        try {
                            document.all("8009C.TITLE").disabled = true;
                            document.all("8009C.SUFFIX").disabled = true;
                            document.all("8009C.FIRSTNAME").disabled = true;
                            document.all("8009C.MIDDLENAME").disabled = true;
                            document.all("8009C.LASTNAME").disabled = true;
                            document.all("8009C.ADDRESS_1").disabled = true;
                            document.all("8009C.ADDRESS_2").disabled = true;
                            document.all("8009C.ADDRESS_3").disabled = true;
                            document.all("8009C.CITY").disabled = true;
                            document.all("8009C.STATE").disabled = true;
                            document.all("8009C.COUNTRY").disabled = true;
                            document.all("8009C.ZIP").disabled = true;
                            document.all("8009C.PHONE_INDICATOR").disabled = true;
                            document.all("8009C.PHONE").disabled = true;
                            document.all("8009C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8009C.ALT_PHONE_NO").disabled = true;
                            document.all("8009C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8009C.FIRSTNAME").value = "";
                            document.all("8009C.MIDDLENAME").value = "";
                            document.all("8009C.LASTNAME").value = "";
                            document.all("8009C.ADDRESS_1").value = "";
                            document.all("8009C.ADDRESS_2").value = "";
                            document.all("8009C.ADDRESS_3").value = "";
                            document.all("8009C.CITY").value = "";
                            document.all("8009C.STATE").value = "";
                            document.all("8009C.COUNTRY").value = "";
                            document.all("8009C.ZIP").value = "";
                            document.all("8009C.PHONE_INDICATOR").value = "";
                            document.all("8009C.PHONE").value = "";
                            document.all("8009C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8009C.ALT_PHONE_NO").value = "";
                            document.all("8009C.TITLE").value = "";
                            document.all("8009C.SUFFIX").value = "";
                            document.all("8009C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        try {
                            document.all("8010C.TITLE").disabled = true;
                            document.all("8010C.SUFFIX").disabled = true;
                            document.all("8010C.FIRSTNAME").disabled = true;
                            document.all("8010C.MIDDLENAME").disabled = true;
                            document.all("8010C.LASTNAME").disabled = true;
                            document.all("8010C.ADDRESS_1").disabled = true;
                            document.all("8010C.ADDRESS_2").disabled = true;
                            document.all("8010C.ADDRESS_3").disabled = true;
                            document.all("8010C.CITY").disabled = true;
                            document.all("8010C.STATE").disabled = true;
                            document.all("8010C.COUNTRY").disabled = true;
                            document.all("8010C.ZIP").disabled = true;
                            document.all("8010C.PHONE_INDICATOR").disabled = true;
                            document.all("8010C.PHONE").disabled = true;
                            document.all("8010C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8010C.ALT_PHONE_NO").disabled = true;
                            document.all("8010C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8010C.FIRSTNAME").value = "";
                            document.all("8010C.MIDDLENAME").value = "";
                            document.all("8010C.LASTNAME").value = "";
                            document.all("8010C.ADDRESS_1").value = "";
                            document.all("8010C.ADDRESS_2").value = "";
                            document.all("8010C.ADDRESS_3").value = "";
                            document.all("8010C.CITY").value = "";
                            document.all("8010C.STATE").value = "";
                            document.all("8010C.COUNTRY").value = "";
                            document.all("8010C.ZIP").value = "";
                            document.all("8010C.PHONE_INDICATOR").value = "";
                            document.all("8010C.PHONE").value = "";
                            document.all("8010C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8010C.ALT_PHONE_NO").value = "";
                            document.all("8010C.TITLE").value = "";
                            document.all("8010C.SUFFIX").value = "";
                            document.all("8010C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility END
                        try {
                            document.all("8002C.TITLE").disabled = true;
                            document.all("8002C.SUFFIX").disabled = true;
                            document.all("8002C.FIRSTNAME").disabled = true;
                            document.all("8002C.MIDDLENAME").disabled = true;
                            document.all("8002C.LASTNAME").disabled = true;
                            document.all("8002C.ADDRESS_1").disabled = true;
                            document.all("8002C.ADDRESS_2").disabled = true;
                            document.all("8002C.ADDRESS_3").disabled = true;
                            document.all("8002C.CITY").disabled = true;
                            document.all("8002C.STATE").disabled = true;
                            document.all("8002C.COUNTRY").disabled = true;
                            document.all("8002C.ZIP").disabled = true;
                            document.all("8002C.PHONE_INDICATOR").disabled = true;
                            document.all("8002C.PHONE").disabled = true;
                            document.all("8002C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8002C.ALT_PHONE_NO").disabled = true;
                            document.all("8002C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8002C.FIRSTNAME").value = "";
                            document.all("8002C.MIDDLENAME").value = "";
                            document.all("8002C.LASTNAME").value = "";
                            document.all("8002C.ADDRESS_1").value = "";
                            document.all("8002C.ADDRESS_2").value = "";
                            document.all("8002C.ADDRESS_3").value = "";
                            document.all("8002C.CITY").value = "";
                            document.all("8002C.STATE").value = "";
                            document.all("8002C.COUNTRY").value = "";
                            document.all("8002C.ZIP").value = "";
                            document.all("8002C.PHONE_INDICATOR").value = "";
                            document.all("8002C.PHONE").value = "";
                            document.all("8002C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8002C.ALT_PHONE_NO").value = "";
                            document.all("8002C.TITLE").value = "";
                            document.all("8002C.SUFFIX").value = "";
                            document.all("8002C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        try {
                            document.all("8003C.TITLE").disabled = true;
                            document.all("8003C.SUFFIX").disabled = true;
                            document.all("8003C.FIRSTNAME").disabled = true;
                            document.all("8003C.MIDDLENAME").disabled = true;
                            document.all("8003C.LASTNAME").disabled = true;
                            document.all("8003C.ADDRESS_1").disabled = true;
                            document.all("8003C.ADDRESS_2").disabled = true;
                            document.all("8003C.ADDRESS_3").disabled = true;
                            document.all("8003C.CITY").disabled = true;
                            document.all("8003C.STATE").disabled = true;
                            document.all("8003C.COUNTRY").disabled = true;
                            document.all("8003C.ZIP").disabled = true;
                            document.all("8003C.PHONE_INDICATOR").disabled = true;
                            document.all("8003C.PHONE").disabled = true;
                            document.all("8003C.ALT_PHONE_INDICATOR").disabled = true;
                            document.all("8003C.ALT_PHONE_NO").disabled = true;
                            document.all("8003C.RELATIONSHIP_CODE").disabled = true;
                        } catch (e) { }
                        try {
                            document.all("8003C.FIRSTNAME").value = "";
                            document.all("8003C.MIDDLENAME").value = "";
                            document.all("8003C.LASTNAME").value = "";
                            document.all("8003C.ADDRESS_1").value = "";
                            document.all("8003C.ADDRESS_2").value = "";
                            document.all("8003C.ADDRESS_3").value = "";
                            document.all("8003C.CITY").value = "";
                            document.all("8003C.STATE").value = "";
                            document.all("8003C.COUNTRY").value = "";
                            document.all("8003C.ZIP").value = "";
                            document.all("8003C.PHONE_INDICATOR").value = "";
                            document.all("8003C.PHONE").value = "";
                            document.all("8003C.ALT_PHONE_INDICATOR").value = "";
                            document.all("8003C.ALT_PHONE_NO").value = "";
                            document.all("8003C.TITLE").value = "";
                            document.all("8003C.SUFFIX").value = "";
                            document.all("8003C.RELATIONSHIP_CODE").value = "";
                        } catch (e) { }
                        //End Chandni
                        try {
                            document.all("01O.NEGATIVE_NOMINATION_REMARKS").disabled = false;
                            document.all("01O.NEGATIVE_NOMINATION_REMARKS").focus();
                        } catch (e) { }
                    }
                    else {
                        try {
                            document.all("DUMMY_01O.NEGATIVE_NOMINATION_FLAG").checked = false;
                            document.all("01O.NEGATIVE_NOMINATION_REMARKS").value = "";
                            document.all("01O.NEGATIVE_NOMINATION_REMARKS").disabled = true;
                        } catch (e) { }
                    }
                }
                else {
                    try {
                        document.all("DUMMY_06N.IS_MINOR").disabled = false;
                        document.all("06C.DATE_OF_BIRTH").disabled = false;
                        document.all("06C.FIRSTNAME").disabled = false;
                        document.all("06C.MIDDLENAME").disabled = false;
                        document.all("06C.LASTNAME").disabled = false;
                        document.all("06C.SUFFIX").disabled = false;
                        document.all("06C.TITLE").disabled = false;
                        document.all("06C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("06C.ADDRESS_1").disabled = false;
                        document.all("06C.ADDRESS_2").disabled = false;
                        document.all("06C.ADDRESS_3").disabled = false;
                        document.all("06C.CITY").disabled = false;
                        document.all("06C.STATE").disabled = false;
                        document.all("06C.COUNTRY").disabled = false;
                        document.all("06C.ZIP").disabled = false;
                        document.all("06C.PHONE_INDICATOR").disabled = false;
                        document.all("06C.PHONE").disabled = false;
                        document.all("06C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("06C.ALT_PHONE_NO").disabled = false;
                        document.all("06C.ADD_PHONE_NO").disabled = false;
                        document.all("06C.FAX").disabled = false;
                        document.all("06C.IT_CIRCLE").disabled = false;
                        document.all("06C.EMAIL_ID").disabled = false;

                        document.all("06C.PAN").disabled = false;
                        document.all("06C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("06C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("06C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("06C.OTHER_BANK_CODE").disabled = false;
                        document.all("06C.OTHER_BANK_NAME").disabled = false;
                        document.all("06C.OTHER_CLIENT_ID").disabled = false;
                        document.all("06C.RELATIONSHIP_CODE").disabled = false;
                        document.all("06C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_06C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    /*
                    try{
                    document.all("07C.FIRSTNAME").disabled = false;
                    document.all("07C.MIDDLENAME").disabled = false;
                    document.all("07C.LASTNAME").disabled = false;
                    document.all("07C.ADDRESS_1").disabled = false;
                    document.all("07C.ADDRESS_2").disabled = false;
                    document.all("07C.ADDRESS_3").disabled = false;
                    document.all("07C.CITY").disabled = false;
                    document.all("07C.STATE").disabled = false;
                    document.all("07C.COUNTRY").disabled = false;
                    document.all("07C.ZIP").disabled = false;
                    document.all("07C.PHONE_INDICATOR").disabled = false;
                    document.all("07C.PHONE").disabled = false;
                    document.all("07C.ALT_PHONE_INDICATOR").disabled = false;
                    document.all("07C.ALT_PHONE_NO").disabled = false;
                    document.all("07C.FAX").disabled = false;
                    document.all("07C.IT_CIRCLE").disabled = false;
                    document.all("07C.EMAIL_ID").disabled = false;
                    } catch(e){}
                    */
                    try {
                        document.all("08C.TITLE").disabled = false;
                        document.all("08C.SUFFIX").disabled = false;
                        document.all("08C.FIRSTNAME").disabled = false;
                        document.all("08C.MIDDLENAME").disabled = false;
                        document.all("08C.LASTNAME").disabled = false;
                        document.all("08C.ADDRESS_1").disabled = false;
                        document.all("08C.ADDRESS_2").disabled = false;
                        document.all("08C.ADDRESS_3").disabled = false;
                        document.all("08C.CITY").disabled = false;
                        document.all("08C.STATE").disabled = false;
                        document.all("08C.COUNTRY").disabled = false;
                        document.all("08C.ZIP").disabled = false;
                        document.all("08C.PHONE_INDICATOR").disabled = false;
                        document.all("08C.PHONE").disabled = false;
                        document.all("08C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("08C.ALT_PHONE_NO").disabled = false;
                        document.all("08C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    //Added By Chandni on 27-01-2017
                    try {
                        document.all("DUMMY_6002N.IS_MINOR").disabled = false;
                        document.all("6002C.DATE_OF_BIRTH").disabled = false;
                        document.all("6002C.FIRSTNAME").disabled = false;
                        document.all("6002C.MIDDLENAME").disabled = false;
                        document.all("6002C.LASTNAME").disabled = false;
                        document.all("6002C.SUFFIX").disabled = false;
                        document.all("6002C.TITLE").disabled = false;
                        document.all("6002C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6002C.ADDRESS_1").disabled = false;
                        document.all("6002C.ADDRESS_2").disabled = false;
                        document.all("6002C.ADDRESS_3").disabled = false;
                        document.all("6002C.CITY").disabled = false;
                        document.all("6002C.STATE").disabled = false;
                        document.all("6002C.COUNTRY").disabled = false;
                        document.all("6002C.ZIP").disabled = false;
                        document.all("6002C.PHONE_INDICATOR").disabled = false;
                        document.all("6002C.PHONE").disabled = false;
                        document.all("6002C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6002C.ALT_PHONE_NO").disabled = false;
                        document.all("6002C.ADD_PHONE_NO").disabled = false;
                        document.all("6002C.FAX").disabled = false;
                        document.all("6002C.IT_CIRCLE").disabled = false;
                        document.all("6002C.EMAIL_ID").disabled = false;

                        document.all("6002C.PAN").disabled = false;
                        document.all("6002C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6002C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6002C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6002C.OTHER_BANK_CODE").disabled = false;
                        document.all("6002C.OTHER_BANK_NAME").disabled = false;
                        document.all("6002C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6002C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6002C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6002C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }

                    try {
                        document.all("8002C.TITLE").disabled = false;
                        document.all("8002C.SUFFIX").disabled = false;
                        document.all("8002C.FIRSTNAME").disabled = false;
                        document.all("8002C.MIDDLENAME").disabled = false;
                        document.all("8002C.LASTNAME").disabled = false;
                        document.all("8002C.ADDRESS_1").disabled = false;
                        document.all("8002C.ADDRESS_2").disabled = false;
                        document.all("8002C.ADDRESS_3").disabled = false;
                        document.all("8002C.CITY").disabled = false;
                        document.all("8002C.STATE").disabled = false;
                        document.all("8002C.COUNTRY").disabled = false;
                        document.all("8002C.ZIP").disabled = false;
                        document.all("8002C.PHONE_INDICATOR").disabled = false;
                        document.all("8002C.PHONE").disabled = false;
                        document.all("8002C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8002C.ALT_PHONE_NO").disabled = false;
                        document.all("8002C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }

                    try {
                        document.all("DUMMY_6003N.IS_MINOR").disabled = false;
                        document.all("6003C.DATE_OF_BIRTH").disabled = false;
                        document.all("6003C.FIRSTNAME").disabled = false;
                        document.all("6003C.MIDDLENAME").disabled = false;
                        document.all("6003C.LASTNAME").disabled = false;
                        document.all("6003C.SUFFIX").disabled = false;
                        document.all("6003C.TITLE").disabled = false;
                        document.all("6003C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6003C.ADDRESS_1").disabled = false;
                        document.all("6003C.ADDRESS_2").disabled = false;
                        document.all("6003C.ADDRESS_3").disabled = false;
                        document.all("6003C.CITY").disabled = false;
                        document.all("6003C.STATE").disabled = false;
                        document.all("6003C.COUNTRY").disabled = false;
                        document.all("6003C.ZIP").disabled = false;
                        document.all("6003C.PHONE_INDICATOR").disabled = false;
                        document.all("6003C.PHONE").disabled = false;
                        document.all("6003C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6003C.ALT_PHONE_NO").disabled = false;
                        document.all("6003C.ADD_PHONE_NO").disabled = false;
                        document.all("6003C.FAX").disabled = false;
                        document.all("6003C.IT_CIRCLE").disabled = false;
                        document.all("6003C.EMAIL_ID").disabled = false;

                        document.all("6003C.PAN").disabled = false;
                        document.all("6003C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6003C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6003C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6003C.OTHER_BANK_CODE").disabled = false;
                        document.all("6003C.OTHER_BANK_NAME").disabled = false;
                        document.all("6003C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6003C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6003C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6003C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }

                    try {
                        document.all("8003C.TITLE").disabled = false;
                        document.all("8003C.SUFFIX").disabled = false;
                        document.all("8003C.FIRSTNAME").disabled = false;
                        document.all("8003C.MIDDLENAME").disabled = false;
                        document.all("8003C.LASTNAME").disabled = false;
                        document.all("8003C.ADDRESS_1").disabled = false;
                        document.all("8003C.ADDRESS_2").disabled = false;
                        document.all("8003C.ADDRESS_3").disabled = false;
                        document.all("8003C.CITY").disabled = false;
                        document.all("8003C.STATE").disabled = false;
                        document.all("8003C.COUNTRY").disabled = false;
                        document.all("8003C.ZIP").disabled = false;
                        document.all("8003C.PHONE_INDICATOR").disabled = false;
                        document.all("8003C.PHONE").disabled = false;
                        document.all("8003C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8003C.ALT_PHONE_NO").disabled = false;
                        document.all("8003C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility
                    try {
                        document.all("DUMMY_6004N.IS_MINOR").disabled = false;
                        document.all("6004C.DATE_OF_BIRTH").disabled = false;
                        document.all("6004C.FIRSTNAME").disabled = false;
                        document.all("6004C.MIDDLENAME").disabled = false;
                        document.all("6004C.LASTNAME").disabled = false;
                        document.all("6004C.SUFFIX").disabled = false;
                        document.all("6004C.TITLE").disabled = false;
                        document.all("6004C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6004C.ADDRESS_1").disabled = false;
                        document.all("6004C.ADDRESS_2").disabled = false;
                        document.all("6004C.ADDRESS_3").disabled = false;
                        document.all("6004C.CITY").disabled = false;
                        document.all("6004C.STATE").disabled = false;
                        document.all("6004C.COUNTRY").disabled = false;
                        document.all("6004C.ZIP").disabled = false;
                        document.all("6004C.PHONE_INDICATOR").disabled = false;
                        document.all("6004C.PHONE").disabled = false;
                        document.all("6004C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6004C.ALT_PHONE_NO").disabled = false;
                        document.all("6004C.ADD_PHONE_NO").disabled = false;
                        document.all("6004C.FAX").disabled = false;
                        document.all("6004C.IT_CIRCLE").disabled = false;
                        document.all("6004C.EMAIL_ID").disabled = false;

                        document.all("6004C.PAN").disabled = false;
                        document.all("6004C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6004C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6004C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6004C.OTHER_BANK_CODE").disabled = false;
                        document.all("6004C.OTHER_BANK_NAME").disabled = false;
                        document.all("6004C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6004C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6004C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6004C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("8004C.TITLE").disabled = false;
                        document.all("8004C.SUFFIX").disabled = false;
                        document.all("8004C.FIRSTNAME").disabled = false;
                        document.all("8004C.MIDDLENAME").disabled = false;
                        document.all("8004C.LASTNAME").disabled = false;
                        document.all("8004C.ADDRESS_1").disabled = false;
                        document.all("8004C.ADDRESS_2").disabled = false;
                        document.all("8004C.ADDRESS_3").disabled = false;
                        document.all("8004C.CITY").disabled = false;
                        document.all("8004C.STATE").disabled = false;
                        document.all("8004C.COUNTRY").disabled = false;
                        document.all("8004C.ZIP").disabled = false;
                        document.all("8004C.PHONE_INDICATOR").disabled = false;
                        document.all("8004C.PHONE").disabled = false;
                        document.all("8004C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8004C.ALT_PHONE_NO").disabled = false;
                        document.all("8004C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("DUMMY_6005N.IS_MINOR").disabled = false;
                        document.all("6005C.DATE_OF_BIRTH").disabled = false;
                        document.all("6005C.FIRSTNAME").disabled = false;
                        document.all("6005C.MIDDLENAME").disabled = false;
                        document.all("6005C.LASTNAME").disabled = false;
                        document.all("6005C.SUFFIX").disabled = false;
                        document.all("6005C.TITLE").disabled = false;
                        document.all("6005C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6005C.ADDRESS_1").disabled = false;
                        document.all("6005C.ADDRESS_2").disabled = false;
                        document.all("6005C.ADDRESS_3").disabled = false;
                        document.all("6005C.CITY").disabled = false;
                        document.all("6005C.STATE").disabled = false;
                        document.all("6005C.COUNTRY").disabled = false;
                        document.all("6005C.ZIP").disabled = false;
                        document.all("6005C.PHONE_INDICATOR").disabled = false;
                        document.all("6005C.PHONE").disabled = false;
                        document.all("6005C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6005C.ALT_PHONE_NO").disabled = false;
                        document.all("6005C.ADD_PHONE_NO").disabled = false;
                        document.all("6005C.FAX").disabled = false;
                        document.all("6005C.IT_CIRCLE").disabled = false;
                        document.all("6005C.EMAIL_ID").disabled = false;
                        document.all("6005C.PAN").disabled = false;
                        document.all("6005C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6005C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6005C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6005C.OTHER_BANK_CODE").disabled = false;
                        document.all("6005C.OTHER_BANK_NAME").disabled = false;
                        document.all("6005C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6005C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6005C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6005C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("8005C.TITLE").disabled = false;
                        document.all("8005C.SUFFIX").disabled = false;
                        document.all("8005C.FIRSTNAME").disabled = false;
                        document.all("8005C.MIDDLENAME").disabled = false;
                        document.all("8005C.LASTNAME").disabled = false;
                        document.all("8005C.ADDRESS_1").disabled = false;
                        document.all("8005C.ADDRESS_2").disabled = false;
                        document.all("8005C.ADDRESS_3").disabled = false;
                        document.all("8005C.CITY").disabled = false;
                        document.all("8005C.STATE").disabled = false;
                        document.all("8005C.COUNTRY").disabled = false;
                        document.all("8005C.ZIP").disabled = false;
                        document.all("8005C.PHONE_INDICATOR").disabled = false;
                        document.all("8005C.PHONE").disabled = false;
                        document.all("8005C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8005C.ALT_PHONE_NO").disabled = false;
                        document.all("8005C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("DUMMY_6006N.IS_MINOR").disabled = false;
                        document.all("6006C.DATE_OF_BIRTH").disabled = false;
                        document.all("6006C.FIRSTNAME").disabled = false;
                        document.all("6006C.MIDDLENAME").disabled = false;
                        document.all("6006C.LASTNAME").disabled = false;
                        document.all("6006C.SUFFIX").disabled = false;
                        document.all("6006C.TITLE").disabled = false;
                        document.all("6006C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6006C.ADDRESS_1").disabled = false;
                        document.all("6006C.ADDRESS_2").disabled = false;
                        document.all("6006C.ADDRESS_3").disabled = false;
                        document.all("6006C.CITY").disabled = false;
                        document.all("6006C.STATE").disabled = false;
                        document.all("6006C.COUNTRY").disabled = false;
                        document.all("6006C.ZIP").disabled = false;
                        document.all("6006C.PHONE_INDICATOR").disabled = false;
                        document.all("6006C.PHONE").disabled = false;
                        document.all("6006C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6006C.ALT_PHONE_NO").disabled = false;
                        document.all("6006C.ADD_PHONE_NO").disabled = false;
                        document.all("6006C.FAX").disabled = false;
                        document.all("6006C.IT_CIRCLE").disabled = false;
                        document.all("6006C.EMAIL_ID").disabled = false;
                        document.all("6006C.PAN").disabled = false;
                        document.all("6006C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6006C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6006C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6006C.OTHER_BANK_CODE").disabled = false;
                        document.all("6006C.OTHER_BANK_NAME").disabled = false;
                        document.all("6006C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6006C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6006C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6006C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("8006C.TITLE").disabled = false;
                        document.all("8006C.SUFFIX").disabled = false;
                        document.all("8006C.FIRSTNAME").disabled = false;
                        document.all("8006C.MIDDLENAME").disabled = false;
                        document.all("8006C.LASTNAME").disabled = false;
                        document.all("8006C.ADDRESS_1").disabled = false;
                        document.all("8006C.ADDRESS_2").disabled = false;
                        document.all("8006C.ADDRESS_3").disabled = false;
                        document.all("8006C.CITY").disabled = false;
                        document.all("8006C.STATE").disabled = false;
                        document.all("8006C.COUNTRY").disabled = false;
                        document.all("8006C.ZIP").disabled = false;
                        document.all("8006C.PHONE_INDICATOR").disabled = false;
                        document.all("8006C.PHONE").disabled = false;
                        document.all("8006C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8006C.ALT_PHONE_NO").disabled = false;
                        document.all("8006C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("DUMMY_6007N.IS_MINOR").disabled = false;
                        document.all("6007C.DATE_OF_BIRTH").disabled = false;
                        document.all("6007C.FIRSTNAME").disabled = false;
                        document.all("6007C.MIDDLENAME").disabled = false;
                        document.all("6007C.LASTNAME").disabled = false;
                        document.all("6007C.SUFFIX").disabled = false;
                        document.all("6007C.TITLE").disabled = false;
                        document.all("6007C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6007C.ADDRESS_1").disabled = false;
                        document.all("6007C.ADDRESS_2").disabled = false;
                        document.all("6007C.ADDRESS_3").disabled = false;
                        document.all("6007C.CITY").disabled = false;
                        document.all("6007C.STATE").disabled = false;
                        document.all("6007C.COUNTRY").disabled = false;
                        document.all("6007C.ZIP").disabled = false;
                        document.all("6007C.PHONE_INDICATOR").disabled = false;
                        document.all("6007C.PHONE").disabled = false;
                        document.all("6007C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6007C.ALT_PHONE_NO").disabled = false;
                        document.all("6007C.ADD_PHONE_NO").disabled = false;
                        document.all("6007C.FAX").disabled = false;
                        document.all("6007C.IT_CIRCLE").disabled = false;
                        document.all("6007C.EMAIL_ID").disabled = false;
                        document.all("6007C.PAN").disabled = false;
                        document.all("6007C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6007C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6007C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6007C.OTHER_BANK_CODE").disabled = false;
                        document.all("6007C.OTHER_BANK_NAME").disabled = false;
                        document.all("6007C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6007C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6007C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6007C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("8007C.TITLE").disabled = false;
                        document.all("8007C.SUFFIX").disabled = false;
                        document.all("8007C.FIRSTNAME").disabled = false;
                        document.all("8007C.MIDDLENAME").disabled = false;
                        document.all("8007C.LASTNAME").disabled = false;
                        document.all("8007C.ADDRESS_1").disabled = false;
                        document.all("8007C.ADDRESS_2").disabled = false;
                        document.all("8007C.ADDRESS_3").disabled = false;
                        document.all("8007C.CITY").disabled = false;
                        document.all("8007C.STATE").disabled = false;
                        document.all("8007C.COUNTRY").disabled = false;
                        document.all("8007C.ZIP").disabled = false;
                        document.all("8007C.PHONE_INDICATOR").disabled = false;
                        document.all("8007C.PHONE").disabled = false;
                        document.all("8007C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8007C.ALT_PHONE_NO").disabled = false;
                        document.all("8007C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("DUMMY_6008N.IS_MINOR").disabled = false;
                        document.all("6008C.DATE_OF_BIRTH").disabled = false;
                        document.all("6008C.FIRSTNAME").disabled = false;
                        document.all("6008C.MIDDLENAME").disabled = false;
                        document.all("6008C.LASTNAME").disabled = false;
                        document.all("6008C.SUFFIX").disabled = false;
                        document.all("6008C.TITLE").disabled = false;
                        document.all("6008C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6008C.ADDRESS_1").disabled = false;
                        document.all("6008C.ADDRESS_2").disabled = false;
                        document.all("6008C.ADDRESS_3").disabled = false;
                        document.all("6008C.CITY").disabled = false;
                        document.all("6008C.STATE").disabled = false;
                        document.all("6008C.COUNTRY").disabled = false;
                        document.all("6008C.ZIP").disabled = false;
                        document.all("6008C.PHONE_INDICATOR").disabled = false;
                        document.all("6008C.PHONE").disabled = false;
                        document.all("6008C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6008C.ALT_PHONE_NO").disabled = false;
                        document.all("6008C.ADD_PHONE_NO").disabled = false;
                        document.all("6008C.FAX").disabled = false;
                        document.all("6008C.IT_CIRCLE").disabled = false;
                        document.all("6008C.EMAIL_ID").disabled = false;
                        document.all("6008C.PAN").disabled = false;
                        document.all("6008C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6008C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6008C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6008C.OTHER_BANK_CODE").disabled = false;
                        document.all("6008C.OTHER_BANK_NAME").disabled = false;
                        document.all("6008C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6008C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6008C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6008C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("8008C.TITLE").disabled = false;
                        document.all("8008C.SUFFIX").disabled = false;
                        document.all("8008C.FIRSTNAME").disabled = false;
                        document.all("8008C.MIDDLENAME").disabled = false;
                        document.all("8008C.LASTNAME").disabled = false;
                        document.all("8008C.ADDRESS_1").disabled = false;
                        document.all("8008C.ADDRESS_2").disabled = false;
                        document.all("8008C.ADDRESS_3").disabled = false;
                        document.all("8008C.CITY").disabled = false;
                        document.all("8008C.STATE").disabled = false;
                        document.all("8008C.COUNTRY").disabled = false;
                        document.all("8008C.ZIP").disabled = false;
                        document.all("8008C.PHONE_INDICATOR").disabled = false;
                        document.all("8008C.PHONE").disabled = false;
                        document.all("8008C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8008C.ALT_PHONE_NO").disabled = false;
                        document.all("8008C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("DUMMY_6009N.IS_MINOR").disabled = false;
                        document.all("6009C.DATE_OF_BIRTH").disabled = false;
                        document.all("6009C.FIRSTNAME").disabled = false;
                        document.all("6009C.MIDDLENAME").disabled = false;
                        document.all("6009C.LASTNAME").disabled = false;
                        document.all("6009C.SUFFIX").disabled = false;
                        document.all("6009C.TITLE").disabled = false;
                        document.all("6009C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6009C.ADDRESS_1").disabled = false;
                        document.all("6009C.ADDRESS_2").disabled = false;
                        document.all("6009C.ADDRESS_3").disabled = false;
                        document.all("6009C.CITY").disabled = false;
                        document.all("6009C.STATE").disabled = false;
                        document.all("6009C.COUNTRY").disabled = false;
                        document.all("6009C.ZIP").disabled = false;
                        document.all("6009C.PHONE_INDICATOR").disabled = false;
                        document.all("6009C.PHONE").disabled = false;
                        document.all("6009C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6009C.ALT_PHONE_NO").disabled = false;
                        document.all("6009C.ADD_PHONE_NO").disabled = false;
                        document.all("6009C.FAX").disabled = false;
                        document.all("6009C.IT_CIRCLE").disabled = false;
                        document.all("6009C.EMAIL_ID").disabled = false;
                        document.all("6009C.PAN").disabled = false;
                        document.all("6009C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6009C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6009C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6009C.OTHER_BANK_CODE").disabled = false;
                        document.all("6009C.OTHER_BANK_NAME").disabled = false;
                        document.all("6009C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6009C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6009C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6009C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("8009C.TITLE").disabled = false;
                        document.all("8009C.SUFFIX").disabled = false;
                        document.all("8009C.FIRSTNAME").disabled = false;
                        document.all("8009C.MIDDLENAME").disabled = false;
                        document.all("8009C.LASTNAME").disabled = false;
                        document.all("8009C.ADDRESS_1").disabled = false;
                        document.all("8009C.ADDRESS_2").disabled = false;
                        document.all("8009C.ADDRESS_3").disabled = false;
                        document.all("8009C.CITY").disabled = false;
                        document.all("8009C.STATE").disabled = false;
                        document.all("8009C.COUNTRY").disabled = false;
                        document.all("8009C.ZIP").disabled = false;
                        document.all("8009C.PHONE_INDICATOR").disabled = false;
                        document.all("8009C.PHONE").disabled = false;
                        document.all("8009C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8009C.ALT_PHONE_NO").disabled = false;
                        document.all("8009C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("DUMMY_6010N.IS_MINOR").disabled = false;
                        document.all("6010C.DATE_OF_BIRTH").disabled = false;
                        document.all("6010C.FIRSTNAME").disabled = false;
                        document.all("6010C.MIDDLENAME").disabled = false;
                        document.all("6010C.LASTNAME").disabled = false;
                        document.all("6010C.SUFFIX").disabled = false;
                        document.all("6010C.TITLE").disabled = false;
                        document.all("6010C.FATHER_HUSBANDS_NAME").disabled = false;
                        document.all("6010C.ADDRESS_1").disabled = false;
                        document.all("6010C.ADDRESS_2").disabled = false;
                        document.all("6010C.ADDRESS_3").disabled = false;
                        document.all("6010C.CITY").disabled = false;
                        document.all("6010C.STATE").disabled = false;
                        document.all("6010C.COUNTRY").disabled = false;
                        document.all("6010C.ZIP").disabled = false;
                        document.all("6010C.PHONE_INDICATOR").disabled = false;
                        document.all("6010C.PHONE").disabled = false;
                        document.all("6010C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("6010C.ALT_PHONE_NO").disabled = false;
                        document.all("6010C.ADD_PHONE_NO").disabled = false;
                        document.all("6010C.FAX").disabled = false;
                        document.all("6010C.IT_CIRCLE").disabled = false;
                        document.all("6010C.EMAIL_ID").disabled = false;
                        document.all("6010C.PAN").disabled = false;
                        document.all("6010C.UNIQUE_IDENTIFICATION_NUMBER").disabled = false;
                        document.all("6010C.OTHER_BANK_ACCT_TYPE").disabled = false;
                        document.all("6010C.OTHER_BANK_ACCT_NO").disabled = false;
                        document.all("6010C.OTHER_BANK_CODE").disabled = false;
                        document.all("6010C.OTHER_BANK_NAME").disabled = false;
                        document.all("6010C.OTHER_CLIENT_ID").disabled = false;
                        document.all("6010C.RELATIONSHIP_CODE").disabled = false;
                        document.all("6010C.SHARE_PERCENTAGE").disabled = false;
                        document.all("DUMMY_6010C.RESIDUAL_SECURITIES_FLAG").disabled = false;
                    } catch (e) { }
                    try {
                        document.all("8010C.TITLE").disabled = false;
                        document.all("8010C.SUFFIX").disabled = false;
                        document.all("8010C.FIRSTNAME").disabled = false;
                        document.all("8010C.MIDDLENAME").disabled = false;
                        document.all("8010C.LASTNAME").disabled = false;
                        document.all("8010C.ADDRESS_1").disabled = false;
                        document.all("8010C.ADDRESS_2").disabled = false;
                        document.all("8010C.ADDRESS_3").disabled = false;
                        document.all("8010C.CITY").disabled = false;
                        document.all("8010C.STATE").disabled = false;
                        document.all("8010C.COUNTRY").disabled = false;
                        document.all("8010C.ZIP").disabled = false;
                        document.all("8010C.PHONE_INDICATOR").disabled = false;
                        document.all("8010C.PHONE").disabled = false;
                        document.all("8010C.ALT_PHONE_INDICATOR").disabled = false;
                        document.all("8010C.ALT_PHONE_NO").disabled = false;
                        document.all("8010C.RELATIONSHIP_CODE").disabled = false;
                    } catch (e) { }
                    //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination FacilitY END
                    //End Chandni
                    try {
                        document.all("01O.NEGATIVE_NOMINATION_REMARKS").value = "";
                        document.all("01O.NEGATIVE_NOMINATION_REMARKS").disabled = true;
                    } catch (e) { }
                }
            } catch (e) { }
        }

        function fnOptNomineeGuardianIndicator_click(mMode) {
            var mNomineeGuardianIndicator = " ";
            if (document.all("O.NOMINEE_GUARDIAN_INDICATOR_0").checked)
                mNomineeGuardianIndicator = " ";
            if (document.all("O.NOMINEE_GUARDIAN_INDICATOR_1").checked)
                mNomineeGuardianIndicator = "N";
            if (document.all("O.NOMINEE_GUARDIAN_INDICATOR_2").checked)
                mNomineeGuardianIndicator = "G";

            if (mNomineeGuardianIndicator == " ") {
                var bConfirm = false;
                if (mMode != "Onload")
                    bConfirm = confirm("Selection of 'None' type for Nominee Guardian flag will remove Nominee/Guardian Details, Are you sure?");
                if (mMode == "Onload" || bConfirm == true) {
                    //document.all("O.NEGATIVE_NOMINATION_FLAG").disabled=false;
                    document.all("O.NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_1").readOnly = "readOnly";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_2").readOnly = "readOnly";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_3").readOnly = "readOnly";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_4").readOnly = "readOnly";
                    document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";

                    document.all("O.MINOR_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";
                    document.all("O.NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";

                    document.all("O.NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_1").value = "";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_2").value = "";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_3").value = "";
                    document.all("O.NOMINEE_GUARDIAN_ADDRESS_4").value = "";
                    document.all("O.MINOR_NOMINEE_DOB").value = "dd/mm/yyyy";
                    document.all("O.NOMINEE_MINOR_INDICATOR").checked = false;
                    document.all("O.NOMINEE_MINOR_INDICATOR").value = 'N';
                    document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").checked = false;
                    document.all("O.NOMINEE_GUARDIAN_PIN").value = "";

                    document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").value = "";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").value = "";

                    document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly = "readOnly";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly = "readOnly";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly = "readOnly";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly = "readOnly";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly = "readOnly";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = "readOnly";

                }
            }
            if (mNomineeGuardianIndicator == "N" || mNomineeGuardianIndicator == "G") {
                //document.all("O.NEGATIVE_NOMINATION_FLAG").disabled="disabled"; 
                document.all("O.NOMINEE_GUARDIAN_INDICATOR").readOnly = false;
                document.all("O.NOMINEE_GUARDIAN_NAME").readOnly = false;
                document.all("O.NOMINEE_GUARDIAN_ADDRESS_1").readOnly = false;
                document.all("O.NOMINEE_GUARDIAN_ADDRESS_2").readOnly = false;
                document.all("O.NOMINEE_GUARDIAN_ADDRESS_3").readOnly = false;
                document.all("O.NOMINEE_GUARDIAN_ADDRESS_4").readOnly = false;
                document.all("O.NOMINEE_GUARDIAN_PIN").readOnly = false;
                if (mNomineeGuardianIndicator == "N") {
                    document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled = false;
                    document.all("O.MINOR_NOMINEE_DOB").readOnly = false;
                    document.all("O.NOMINEE_MINOR_INDICATOR").disabled = false;
                    document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").readOnly = false;
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").readOnly = false;
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").readOnly = false;
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").readOnly = false;
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").readOnly = false;
                    document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").readOnly = false;

                    if (document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").checked == false) {
                        document.all("O.MINOR_NOMINEE_DOB").readOnly = "readOnly";
                        document.all("O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";
                        document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").disabled = "disabled";
                        document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").disabled = "disabled";
                        document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").disabled = "disabled";
                        document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").disabled = "disabled";
                        document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").disabled = "disabled";
                        document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").disabled = "disabled";
                    }
                }
                else {
                    document.all("DUMMY_O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";
                    document.all("O.MINOR_NOMINEE_DOB").readOnly = "readOnly";
                    document.all("O.NOMINEE_MINOR_INDICATOR").disabled = "disabled";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_NAME").disabled = "disabled";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR1").disabled = "disabled";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR2").disabled = "disabled";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR3").disabled = "disabled";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_ADDR4").disabled = "disabled";
                    document.all("O.MINOR_NOMINEE_GUARDIAN_PIN").disabled = "disabled";
                }
            }
        }

        function getGenericMask(sMaskingType) {
            var sGenericMask = "";
            switch (sMaskingType) {
                case "PHONE": sGenericMask = "\\\\!#$%^&*\\';:{}<>[]?+=|\""; break;
                case "EMAIL": sGenericMask = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\""; break;
                case "SHORT_NAME": sGenericMask = "STRING"; sGenericMask = "!@#$%^&*_\\'{}\\\<>[]?+=|\""; break;
                case "ADDRESS": sGenericMask = "STRING"; sGenericMask = "!#$%&;:~*\{}\\>="; break;
                case "ACCOUNT_NUMBER": sGenericMask = "STRING"; sGenericMask = "`!#$%&;:~*^()+_-[]/\{}\\<>,.=?@"; break;
                case "BUSINESS": sGenericMask = "STRING"; sGenericMask = "`\\'!#$%&:~*^()+_-[]/\{}\\<>|.=?@"; break;
                case "REFERENCE": sGenericMask = "NUMBER"; sGenericMask = "!*@{}.[]:-#$%^"; break;
                default: sGenericMask = "STRING"; sGenericMask = "!@#$%^&*_\\'{}<>[]-?+=|/\""; break;
            }
            return sGenericMask;
        }
        function populatelstAccntType() {
            if (document.getElementById('BENEFICIARY_TYPE_CODE') == null) return;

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
                    document.getElementById("BENEFICIARY_TYPE_CODE").add(newoption);
                }
                lstAccntType_onchange();
            }
        }
        function lstAccntType_onchange() {
            var lstElement = document.getElementById("BENEFICIARY_TYPE_CODE");
            var selectedItem = lstElement.value;
            var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
            var OptionSize = document.getElementById("BENEFICIARY_SUBTYPE_CODE").options.length - 1;

            // remove all items 
            for (var i = OptionSize; i >= 0; i--)
                document.getElementById("BENEFICIARY_SUBTYPE_CODE").remove(i);

            if (!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml)) {
                var Err = "XML string incorrect ";
                alert(Err);
            }
            else {
                var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");
                var listsize = document.getElementById("BENEFICIARY_SUBTYPE_CODE").options.length - 1

                for (var i = 0; i < nodes.length; i++) {
                    if (nodes.item(i).childNodes.item(0).text == selectedItem) {
                        newoption = document.createElement("OPTION");
                        newoption.text = nodes.item(i).childNodes.item(2).text;
                        newoption.value = nodes.item(i).childNodes.item(1).text;
                        document.getElementById("BENEFICIARY_SUBTYPE_CODE").add(newoption);
                    }
                }
            }
        }
        function ValidateShowDetails() {
            // Check if client id is present
            ele = document.getElementById("txtClientId");
            if (ele.value == "" || ele.value.length != 8) {
                alert("Please Enter Client Id");
                ele.focus();
                return false;
            }

            // Check if user has selected at least one modification type
            var iCnt = 0;
            var isSignatureSelected = false;
            var isAadharSelected = false;
            var chkBoxList = document.getElementsByName("chkModificationFor");
            for (var i = 0; i < chkBoxList.length; i++) {
                if (chkBoxList[i].checked == true) {
                    iCnt++;
                    if (chkBoxList[i].value == "64")
                        isSignatureSelected = true;
                    if (chkBoxList[i].value == "8388608")
                        isAadharSelected = true;
                }
            }

            if (iCnt == 0) {
                alert("Select atleast one modification type");
                return false;
            }
            if (isSignatureSelected && iCnt > 1) {
                alert("Signature details can only be selected independently. Please select Signature Details alone.");
                return false;
            }
            if (isAadharSelected && iCnt > 1) {
                alert("Aadhar details can only be selected independently. Please select Aadhar Details alone.");
                return false;
            }
            document.getElementById("pnlMain").disabled = false;
            document.getElementById("tblTabs").disabled = false;

            return true;
        }
        function SetChklstValueToChkbox(ctrlName) {
            var chkName = ctrlName.replace("DUMMY_", "");
            chkName = chkName.substring(0, chkName.indexOf('#'));
            var chkValue = parseInt(ctrlName.substring(ctrlName.indexOf('#') + 1));
            var chklstValue = parseInt(document.getElementById(chkName).value == "" ? "0" : document.getElementById(chkName).value);
            document.getElementById(ctrlName).checked = ((chklstValue & chkValue) > 0);
        }
        function fnCheckBoxSelection(ctrlName, CheckedFlag) {
            
            var flag = (CheckedFlag == true) ? "Y" : "N";
            document.all(ctrlName).value = flag;
            document.all(ctrlName).title = flag;
            document.all(ctrlName).style["display"] = "none";
        }
        function fnShowTab(ModificationTypeCode, sender) {
            if (sender == "checkbox" && !document.getElementById("btnEnableCriteria").disabled) {
                window.event.returnValue = 0;
                alert("Please select Enable criteria Option to change current selections");
                return;
            }

            if (sender == "checkbox" || sender == "tblTabs")
                return;

            var eleModContent = document.getElementsByTagName("TABLE");

            // hide all tables
            for (var i = 0; i < eleModContent.length; i++) {
                var ele = eleModContent(i);
                if (ele.id.substring(0, 10) == "tblModType") {
                    ele.style["display"] = "none";
                }
            }

            //set tab selection 
            var eleTrTabs = document.getElementById("tblTabs");
            var eleTabContent = eleTrTabs.getElementsByTagName("TD");
            for (var i = 1; i < eleTabContent.length; i++) {
                if (eleTabContent[i].innerHTML.indexOf("CHECKED") != -1)
                    eleTabContent[i].className = "clsTab";
                else
                    eleTabContent[i].className = "clsTabDisabled";

            }
            document.getElementById("tabs" + ModificationTypeCode).className = "clsTabSelected";
            // show table that is clicked
            try {
                document.getElementById("tblModType" + ModificationTypeCode).style["display"] = "inline";
            }
            catch (e) { }

            gModificationTypeCode = parseInt(ModificationTypeCode);
        }
        function cmdBranchSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("01B.BRANCH_NAME").value = retVal.BranchName;
                document.getElementById("01B.BRANCH_NAME").title = retVal.BranchName;
                document.getElementById("01B.BRANCH_CODE").value = retVal.BranchCode;
            }
        }
        function cmdBusinessNatureHelp_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = 'ACTIVE';
            retVal = window.showModalDialog("../NSDL/Frame_CLI_BusinessNature.htm", oArg);
            if (retVal != null) {
                document.getElementById("01O.NATURE_OF_BUSINESS").value = retVal.sInstReason;
            }
            return;
        }
        function cmdClientSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtIntroducerRefID").value = retVal.ClientId;
            }
        }
        function cmdGroupSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameGroupHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("01B.GROUP_CODE").value = retVal.GroupId;
                document.getElementById("01O.GROUP_NAME").value = retVal.GroupName;
            }
        }
        function cmdDivIFSCSearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("frameIFSCSearch.htm", oArg);
            if (retVal != null) {
                document.all("O.BANK_ACCT_TYPE").focus();
                document.getElementById("O.IFSC").value = retVal.IFSC;
                document.getElementById("O.BANK_NAME").value = retVal.BankName;
                document.getElementById("O.BANK_ADDRESS_1").value = retVal.BranchName;
                document.getElementById("O.BANK_ADDRESS_2").value = retVal.Add1;
                document.getElementById("O.BANK_ADDRESS_3").value = (retVal.Add2 + retVal.Add3).substring(0, 36);
                document.getElementById("O.BANK_ADDRESS_4").value = retVal.Add4;
                document.getElementById("O.BANK_MICR").value = retVal.MICR;
                document.getElementById("O.BANK_ADDRESS_PIN").value = retVal.Pin;
            }
        }
        //Added by chandni
        function cmdFirstHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("01C.COUNTRY").value = retVal.CountryName;
               // document.getElementById("txtISDCode").value = retVal.ISDCode;
                document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSecHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("02C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
               // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdThirdHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("03C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFirstHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("01C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdFirstHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("01C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        //2nd Holder
        function cmdSecHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("02C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdSecHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("02C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        //3 rd Holder
        function cmdThirdHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("03C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdThirdHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("03C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        //1 st Nominee
        function cmdFirstNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("06C.COUNTRY").value = retVal.CountryName;
                document.getElementById("06C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFirstNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("06C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //2 nd Nominee
        function cmdSecNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6002C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6002C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSecNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6002C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //3 rd Nominee
        function cmdThirdNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6003C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6003C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdThirdNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6003C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility end
        function cmdFourthHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("04C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdFourthHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("04C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdFourthHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("04C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFifthHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("25C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdFifthHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("25C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdFifthHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("25C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSixthHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("26C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdSixthHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("26C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdSixthHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("26C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSeventhHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("27C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdSeventhHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("27C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdSeventhHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("27C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdEighthHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("28C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdEighthHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("28C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdEighthHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("28C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdNinthHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("29C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdNinthHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("29C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdNinthHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("29C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdTenthHldPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("30C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdTenthHldSecISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("30C.SEC_ISDCODE").value = retVal.ISDCode;
            }
        }
        function cmdTenthHldCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("30C.COUNTRY").value = retVal.CountryName;
                // document.getElementById("txtISDCode").value = retVal.ISDCode;
                // document.getElementById("01C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }


        //4TH Nominee
        function cmdFourthNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6004C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6004C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFourthNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6004C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //5TH Nominee
        function cmdFifthNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6005C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6005C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFifthNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6005C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //6TH Nominee
        function cmdSixthNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6006C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6006C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSixthNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6006C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //7TH Nominee
        function cmdSeventhNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6007C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6007C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSeventhNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6007C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //8TH Nominee
        function cmdEighthNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6008C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6008C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdEighthNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6008C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //9TH Nominee
        function cmdNinthNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6009C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6009C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdNinthNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6009C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //10TH Nominee
        function cmdTenthNomineeCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6010C.COUNTRY").value = retVal.CountryName;
                document.getElementById("6010C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdTenthNomineePriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("6010C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //4 th Minor Nominee Guardian
        function cmdFourthMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8004C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8004C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFourthMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8004C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Fifth Minor Nominee Guardian
        function cmdFifthMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8005C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8005C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFifthMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8005C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Sixth Minor Nominee Guardian
        function cmdSixthMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8006C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8006C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSixthMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8006C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Seventh Minor Nominee Guardian
        function cmdSeventhMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8007C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8007C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSeventhMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8007C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Eighth Minor Nominee Guardian
        function cmdEighthMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8008C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8008C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdEighthMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8008C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Ninth Minor Nominee Guardian
        function cmdNinthMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8009C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8009C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdNinthMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8009C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Tenth Minor Nominee Guardian
        function cmdTenthMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8010C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8010C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdTenthMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8010C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility END

        //1 st Minor Nominee Guardian
        function cmdFstMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("08C.COUNTRY").value = retVal.CountryName;
                document.getElementById("08C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFstMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("08C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //2 nd Minor Nominee Guardian
        function cmdSecMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8002C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8002C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdSecMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8002C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //3 rd Minor Nominee Guardian
        function cmdTrhMinorNomGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8003C.COUNTRY").value = retVal.CountryName;
                document.getElementById("8003C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdTrhMinorNomGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("8003C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //1 st Holder Guardian
        function cmdFstHldGuarCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("07C.COUNTRY").value = retVal.CountryName;
                document.getElementById("07C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        function cmdFstHldGuarPriMobISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("07C.PRI_MOB_ISDCODE").value = retVal.ISDCode;
            }
        }
        //End
        // 1 st holder Local Address, Purpose Code 12
        function cmdFstHldLocalCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("12C.COUNTRY").value = retVal.CountryName;
                document.getElementById("12C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        // 1 st holder Foreign Address, Purpose Code 10
        function cmdFstHldForeignCountryISOCODESearch_onClick() {
            var oArg = null;
            var retVal = window.showModalDialog("FrameCountryHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("10C.COUNTRY").value = retVal.CountryName;
                document.getElementById("10C.COUNTRY_CODE").value = retVal.CountryCodeIso;
            }
        }
        //End
        function cmdDivBankSearch_onClick(Cntrol) {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/frameBankSearch.htm", oArg);
            if (retVal != null) {
                if (Cntrol === "IFSC") {

                    if (event.srcElement.name == 'cmdDivBankSearch') {
                        document.all("99O.DIV_BANK_CODE").value = retVal.BankCode;
                        document.all("99O.IFSC").value = retVal.IFSC;
                    }
                }
                if (Cntrol === "First") {

                    if (event.srcElement.name == 'cmdFirstNomineeBankSearch') {
                        document.all("06C.OTHER_BANK_CODE").value = retVal.BankCode;
                        document.all("06C.OTHER_BANK_NAME").value = retVal.BankName;
                    }
                }
                //if (Cntrol === "Second") {

                //    if (event.srcElement.name == 'cmdSecondNomineeBankSearch') {
                //        alert(1);
                //        alert(retVal.BankCode);
                //        alert(retVal.BankName);
                //         document.all("6002C.OTHER_BANK_CODE").value = retVal.BankCode;
                //         document.all("6002C.OTHER_BANK_NAME").value = retVal.BankName;
                //     }
                // }
                // if (Cntrol === "Third") {

                //     if (event.srcElement.name == 'cmdThirdNomineeBankSearch') {
                //         document.all("6003C.OTHER_BANK_CODE").value = retVal.BankCode;
                //         document.all("6003C.OTHER_BANK_NAME").value = retVal.BankName;
                //     }
                // }
            }
        }
        function cmdBillScheme_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../CDSL/frameBillSchemeHelpList.htm", oArg, "dialogHeight:400px");
            if (retVal != null) {
                document.getElementById("01B.BILL_RATE_CODE").value = retVal.SchemeCode;
            }
        }
        function cmdSearchFranchise_onclick() {
            var oArg = new Object();
            var retVal;
            retVal = window.showModalDialog("../CORE/FrameFranchiseHelpList.htm", oArg);
            if (retVal != null) {
                document.all("01O.FRANCHISE_CODE").value = retVal.FranchiseCode;
            }
        }
        function cmdChrgsBnkSearch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("../core/frameBankSearch.htm", oArg);
            if (retVal != null) {
                document.getElementById("01O.CHARGE_BANK_BRANCH_CODE").value = retVal.BranchCode
                document.getElementById("01O.CHARGE_BANK_MICR").value = retVal.MICR;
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
        function HideErrors() {
            if (document.all("divErrors").style.display == "block") {
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("s1").innerText = "Show Messages";
            }
            else {
                document.all("divErrors").style.display = "block";
                document.all("divErrors").style.visibility = "visible";
                document.all("s1").innerText = "Hide Messages";
            }
        }
        function Reload() {
            var reply = confirm('All modifications will lost. Are you sure to reload?');
            if (reply == false)
                return false;
        }
        function ValidateInputForm() {
            var eleSpan = document.getElementsByTagName("span");
            var ctrlname = "";
            var sErrors = "";
            if (document.getElementById("txtReceiptDate").value == "dd/mm/yyyy") {
                alert("Please Enter Receipt Date");
                return false;
            }
            else {
                if (isDate(document.getElementById("txtReceiptDate").value.trim()) != 1) {
                    alert("Receipt date is incorrect");
                    return false;
                }
                else {
                    var CurrentDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                    if (!compareDates(document.all("txtReceiptDate").value.trim(), CurrentDate)) {
                        alert("Receipt date must be less than future date.");
                        return false;
                    }
                }
            }


            for (var i = 0; i < eleSpan.length; i++) {
                ctrlname = eleSpan[i].id.substring(5, eleSpan[i].id.length);

                // this validation is added to check mandatory field
                if (eleSpan[i].innerText == "*") {
                    if (document.getElementById(ctrlname).value.trim() == "") {
                        sErrors = sErrors + "<LI>Invalid Field, " + document.getElementById("LBL_" + ctrlname).innerText + " field is mandatory, it can not be null";
                    }
                    try {
                        if (document.getElementById(ctrlname).MaskType.trim() == "DATE") {
                            if (document.getElementById(ctrlname).value.trim() == "dd/mm/yyyy") {
                                sErrors = sErrors + "<LI>Invalid Field, " + document.getElementById("LBL_" + ctrlname).innerText + " field is mandatory, it can not be null";
                            }
                        }
                    }
                    catch (e) { }
                }

                // this validation is added for validation dates and stopping the form from submit on shortcut key
                if (eleSpan[i].id.substring(0, 3) == "OLD") {
                    try {
                        ctrlname = eleSpan[i].id.substring(4, eleSpan[i].id.length);
                        if (document.getElementById(ctrlname).value != "dd/mm/yyyy" && document.getElementById(ctrlname).MaskType.trim() == "DATE") {
                            if (!isDate(document.getElementById(ctrlname).value.trim(), "dd/MM/yyyy"))
                                sErrors = sErrors + "<LI>Invalid Date, " + document.getElementById("LBL_" + ctrlname).innerText + " field is not in proper format";
                        }

                        if (document.getElementById(ctrlname).MaskType.trim() == "EMAIL") {
                            if (!ValidateEmailId(document.getElementById(ctrlname), document.getElementById(ctrlname).value.trim()))
                                sErrors = sErrors + "<LI>Invalid Email Id, " + document.getElementById("LBL_" + ctrlname).innerText + " field is not in proper format";
                        }
                    }
                    catch (e) { }
                }

            }

            //POA Details
            if (document.getElementsByName("lstPoaType").length != 0 && document.all("chkModificationFor256").checked) {
                var count = document.getElementsByName("lstPoaType").length;
                for (var i = 0; i < count; i++) {
                    var HolderIndicator = document.getElementsByName("lstHolderNo")[i].value;
                    var POAId = document.getElementsByName("txtPoaId")[i].value;
                    var POAType = document.getElementsByName("lstPoaType")[i].value;
                    var CreationDate = document.getElementsByName("txtEffectiveFrom")[i].value;
                    var DeactivationDate = document.getElementsByName("txtEffectiveTo")[i].value;

                    if (HolderIndicator == "0") {
                        sErrors = sErrors + "<LI>POA Details : Select Holder for Row No : " + (i + 1);
                    }
                    if (POAType == "0") {
                        sErrors = sErrors + "<LI>POA Details : Select POA Type for Row No : " + (i + 1);
                    }
                    if (POAId == "") {
                        sErrors = sErrors + "<LI>POA Details : POA Id not mentioned for Row No : " + (i + 1);
                    }
                    if (CreationDate != "dd/mm/yyyy") {
                        if (isDate(CreationDate) == 0) {
                            sErrors = sErrors + "<LI>POA Details : Invalid Effective From Date for Row No : " + (i + 1);
                        }
                        var POABusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                        var retValComparePOA = compareDates(POABusinessDate, CreationDate);
                    }

                    if (DeactivationDate != "dd/mm/yyyy") {
                        if (isDate(DeactivationDate) == 0) {
                            sErrors = sErrors + "<LI>POA Details : Invalid Effective To Date for Row No : " + (i + 1);
                        }
                    }

                    if (CreationDate == "dd/mm/yyyy") {
                        sErrors = sErrors + "<LI>POA Details : Effective From Date not mentioned for Row No : " + (i + 1);
                    }

                    if (CreationDate == "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy") {
                        sErrors = sErrors + "<LI>POA Details : Effective From date not mentioned for Row No : " + (i + 1);
                    }
                    if (CreationDate != "dd/mm/yyyy" && DeactivationDate != "dd/mm/yyyy") {
                        var retValCompare = getDateDiff(CreationDate, DeactivationDate);
                        if (retValCompare < 0) {
                            sErrors = sErrors + "<LI>POA Details : Effective From date cannot be greater than Effective To date for Row No : " + (i + 1);
                        }
                    }

                    if (DeactivationDate != "dd/mm/yyyy") {

                        var POABusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
                        var retValComparePOA = compareDates(POABusinessDate, DeactivationDate);
                        //commented below code to avoid validations for POA to date in case POA is expired and new POA is to be mapped
						/*
						if(!retValComparePOA)
						{
							sErrors = sErrors + "<LI>POA Details : Effective To date should be equal to or greater than business date for Row No : " + (i + 1);
						}
						*/
                    }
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
                            sErrors = sErrors + "<LI>POA Details : POA is mapped already mapped to the same Holder for Row No " + (j + 1);
                        }
                    }
                }
            }

            //signatory table 		 				 			
            if (document.getElementsByName("txtReference").length != 0 && document.all("chkModificationFor128").checked) {
                var mFirstHolderAuthFlag;
                var mSecondHolderAuthFlag;
                var mThirdHolderAuthFlag;

                try {
                    mFirstHolderAuthFlag = document.all("DUMMY_O.FIRST_HOLDER_AUTH_FLAG").checked;
                } catch (e)
                { mFirstHolderAuthFlag = false; }

                try {
                    mSecondHolderAuthFlag = document.all("DUMMY_O.SECOND_HOLDER_AUTH_FLAG").checked;
                } catch (e)
                { mSecondHolderAuthFlag = false; }

                try {
                    mThirdHolderAuthFlag = document.all("DUMMY_O.THIRD_HOLDER_AUTH_FLAG").checked;
                } catch (e)
                { mThirdHolderAuthFlag = false; }

                var Reference = document.getElementsByName("txtReference");
                var count = document.getElementsByName("txtReference").length;

                for (var i = 0; i < count; i++) {
                    if (Reference.item(i).value == "") {
                        sErrors = sErrors + "<LI>Signatory : Reference missing ";
                        break;
                    }
                }

                var RefNo = document.getElementsByName("txtReference");
                var count = document.getElementsByName("txtReference").length
                for (var i = 0; i < count; i++) {
                    if (RefNo.item(i).value != "") {
                        if ((RefNo.item(i).value) * 1 == "0") {
                            sErrors = sErrors + "<LI>Signatory :  Reference can not be zero. ";
                            break;
                        }
                    }
                }



                var SignatoryName;
                SignatoryName = document.getElementsByName("txtSignatoryName");
                var count = document.getElementsByName("txtReference").length
                for (var i = 0; i < count; i++) {
                    if (SignatoryName.item(i).value == "") {
                        sErrors = sErrors + "<LI>Signatory :  Name missing ";
                        break;
                    }
                }


                var CategoryText;
                CategoryText = document.getElementsByName("txtCategoryText");
                var count = document.getElementsByName("txtReference").length
                var iFirstHldrAuthSignCnt = 0;
                var iSecondHldrAuthSignCnt = 0;
                var iThirdHldrAuthSignCnt = 0;

                for (var i = 0; i < count; i++) {
                    if (CategoryText.item(i).value == "") {
                        sErrors = sErrors + "<LI>Signatory : Category not mentioned ";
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
                    mFirstHolderAuthFlag ||
                    mSecondHolderAuthFlag ||
                    mThirdHolderAuthFlag)) {
                    sErrors = sErrors + "<LI>Requires authorized signatory mapping details, if auth flag is selected.";
                }


                var CategoryText;
                CategoryText = document.getElementsByName("txtCategoryText");
                var count = document.getElementsByName("txtReference").length
                var iFirstHldrAuthSignCnt = 0;
                var iSecondAuthSignCnt = 0;
                var iThirdHldrAuthSignCnt = 0;

                for (var i = 0; i < count; i++) {
                    if (CategoryText.item(i).value != "") {
                        if (CategoryText.item(i).value == "1st Holder Authorised signaroty")
                            iFirstHldrAuthSignCnt++;
                        else if (CategoryText.item(i).value.trim() == "2nd Holder Authorised signaroty" || CategoryText.item(i).value.trim() == "2nd  Holder Authorised signaroty")
                            iSecondAuthSignCnt++;
                        else if (CategoryText.item(i).value == "3rd Holder Authorised signaroty")
                            iThirdHldrAuthSignCnt++;
                    }
                }
                /*	
                            if(iFirstHldrAuthSignCnt  > 0 && mFirstHolderAuthFlag==false)
                                sErrors = sErrors + "<LI>Signatory : If first holder auth siganotory details are provided then auth flag for first holder must be selected ";
                            if(iSecondAuthSignCnt  > 0 && mSecondHolderAuthFlag==false)
                                sErrors = sErrors + "<LI>Signatory : If second holder auth siganotory details are provided then auth flag for second holder must be selected ";
                            if(iThirdHldrAuthSignCnt  > 0 && mThirdHolderAuthFlag==false)
                                sErrors = sErrors + "<LI>Signatory : If third holder auth siganotory details are provided then auth flag for third holder must be selected ";
                */
                if (mFirstHolderAuthFlag ||
                    mSecondHolderAuthFlag ||
                    mThirdHolderAuthFlag) {
                    var sCategoryText = document.getElementsByName("txtCategoryText");
                    var icount = document.getElementsByName("txtReference").length
                    var iFirstCnt = 0;
                    var iSecondCnt = 0;
                    var iThirdCnt = 0;

                    for (var i = 0; i < icount; i++) {
                        if (sCategoryText.item(i).value != "") {
                            if (sCategoryText.item(i).value == "1st Holder Authorised signaroty")
                                iFirstCnt++;
                            else if (sCategoryText.item(i).value.trim() == "2nd Holder Authorised signaroty" || sCategoryText.item(i).value.trim() == "2nd  Holder Authorised signaroty")
                                iSecondCnt++;
                            else if (sCategoryText.item(i).value == "3rd Holder Authorised signaroty")
                                iThirdCnt++;
                        }
                    }
                    /*
                                    if(iFirstCnt < 1 && mFirstHolderAuthFlag==true)
                                        sErrors = sErrors + "<LI>Signatory : If auth flag for first holder is selected then Provide atleast one first holder first auth signatory ";
                                    if(iSecondCnt < 1 && mSecondHolderAuthFlag==true)
                                        sErrors = sErrors + "<LI>Signatory : If auth flag for second holder is selected then Provide atleast one second holder first auth signatory";
                                    if(iThirdCnt < 1 && mThirdHolderAuthFlag==true)
                                        sErrors = sErrors + "<LI>Signatory : If auth flag for third holder is selected then Provide atleast one third holder first auth signatory";
                    */
                }
            }

            if (sErrors == "") {
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("s1").innerText = "Show Messages";
                document.all("divErrors").innerHTML = "";
                document.getElementById('btnSave').style.display = "none";
                document.getElementById('DivToggleErros').style["display"] = "none";
            }
            else {
                document.all("divErrors").style.display = "block";
                document.all("divErrors").style.visibility = "visible";
                document.all("s1").innerText = "Hide Messages";
                document.all("divErrors").innerHTML = sErrors;
                document.getElementById('DivToggleErros').style["display"] = "block";
                return false;
            }

            SetChklstValueFromChkbox();
            return true;
        }
        function fnGetValueList() {
            var sColumnList = document.all("hdnColumnList").value;

            var arrColumns = sColumnList.split(',');
            alert(arrColumns.length);
            for (var i = 0; i < arrColumns.length; i++) {
                alert('[' + arrColumns[i] + ']')
                alert(document.all(arrColumns[i]).value.trim());
            }
        }
        function EnableCriteria() {
            document.getElementById("btnEnableCriteria").disabled = true;
            document.getElementById("btnShowDetails").disabled = false;
            document.getElementById("txtClientId").readonly = false;
            document.getElementById("btnPrev").disabled = true;
            document.getElementById("btnNext").disabled = true;
        }
        function SetPrevTab() {
            var ModificationTypeCode;
            var sModificationForCSV = document.all("hdnModificationForCSV").value;
            if (sModificationForCSV != "") {
                var arrModificationFor = sModificationForCSV.split(',');
                for (var i = arrModificationFor.length; i >= 0; i--) {
                    ModificationTypeCode = arrModificationFor[i];
                    if (ModificationTypeCode < gModificationTypeCode) {
                        if (i == 0)
                            document.getElementById("btnPrev").disabled = true;
                        break;
                    }
                }
                fnShowTab(ModificationTypeCode);
            }
            document.getElementById("btnNext").disabled = false;
        }
        function SetNextTab() {
            var ModificationTypeCode;
            var sModificationForCSV = document.all("hdnModificationForCSV").value;
            if (sModificationForCSV != "") {
                var arrModificationFor = sModificationForCSV.split(',');
                for (var i = 0; i < arrModificationFor.length; i++) {
                    ModificationTypeCode = arrModificationFor[i];
                    if (ModificationTypeCode > gModificationTypeCode) {
                        if (i + 1 == arrModificationFor.length)
                            document.getElementById("btnNext").disabled = true;
                        break;
                    }
                }

                fnShowTab(ModificationTypeCode);
            }
            document.getElementById("btnPrev").disabled = false;
        }
        function fnSelectAll(chkSelectAll) {
            if (!document.getElementById("btnEnableCriteria").disabled) {
                window.event.returnValue = 0;
                alert("Please select Enable criteria Option to change current selections");
                return;
            }

            var chkBoxList = document.getElementsByName("chkModificationFor");
            for (var i = 0; i < chkBoxList.length; i++) {
                if (!chkBoxList[i].disabled)
                    chkBoxList[i].checked = chkSelectAll.checked;
            }
        }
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
            document.all("imgPoaSign").src = "../CDSL/signature.aspx?reqId=GET&MODE=ACC_MODIFY&SIGTYPE=POA&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + POAID + "&IMAGE_NO= " + iImageNo;
        }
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
            document.all("imgPoaSign").src = "../CDSL/signature.aspx?reqId=GET&MODE=ACC_MODIFY&SIGTYPE=POA&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + POAID + "&IMAGE_NO= " + iImageNo;
        }
        function lstImageNoClient_OnClick() {
            document.all("hdnImageSrcNo").value = document.all("lstImageNoClient").value;

            var iImageNo = document.all("hdnImageSrcNo").value;
            var AcctId = document.all("hdnAcctId").value;
            var ClientId = ""
            if (document.all("hdnClientId").value.length != 16)
                ClientId = "";
            else
                ClientId = document.all("hdnClientId").value;
            var simgurl = "../CDSL/signature.aspx?reqId=GET&MODE=ACC_MODIFY&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + ClientId + "&IMAGE_NO= " + iImageNo;
            document.all("imgClientSign").src = simgurl;
        }
        function cmdDelete_OnClick() {
            document.all("hdnImageSrcNo").value = document.all("lstImageNoClient").value;

            var iImageNo = document.all("hdnImageSrcNo").value;
            var AcctId = document.all("hdnAcctId").value;
            var ClientId = "";
            if (document.all("hdnClientId").value.length != 16)
                ClientId = "";
            else
                ClientId = document.all("hdnClientId").value;

            var bConfirm;
            var sMessage;
            var sAcctIdLen = AcctId.length;
            if (sAcctIdLen == 0) {
                alert("Signature deletion is allowed only after registration of Account.\nAnd account has signature details. ");
                return;
            }
            sMessage = "Do you want to delete the signature number [" + iImageNo + "] for this client?";
            bConfirm = confirm(sMessage);
            if (bConfirm) {
                document.all("imgClientSign").src = "../CDSL/signature.aspx?reqId=DELETE&&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID=" + AcctId + "&ClientId=" + ClientId + "&IMAGE_NO= " + iImageNo;
            }
            else
            { return false; }
        }
        function Signature_onclick(sSigType) {
            var sAcctId = document.all("hdnAcctId").value;
            var sAcctIdLen = sAcctId.length;
            if (sAcctIdLen == 0) {
                alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
                return;
            }

            var oArg = new Object();
            oArg.AcctId = document.all("hdnAcctId").value;
            oArg.Command = document.all("hdnMode").value;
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
        function SignatureFile_onclick(sSigType) {
            lstImageNoClient_OnClick();
            lstPOANumber_OnClick();

            var sAcctId = document.all("hdnAcctId").value;
            var sAcctIdLen = sAcctId.length;
            if (sAcctIdLen == 0) {
                alert("Signature scanning is allowed only after registration of Account.\nPlease Register your account. ");
                return;
            }
            var oArg = new Object();
            oArg.AcctId = document.all("hdnAcctId").value;
            oArg.Command = document.all("hdnMode").value;
            oArg.SigType = sSigType;
            oArg.Command = "";
            oArg.ImageSrcNo = document.all("hdnImageSrcNo").value;

            var retVal = window.showModalDialog("frameSignFileUpload.htm", oArg);
            var sImgLink;

            if (sSigType == 'CLIENT') {
                sImgLink = document.all("imgClientSign").src;
                document.all("imgClientSign").src = sImgLink;

            }
            else if (sSigType == 'POA') {
                sImgLink = document.all("imgPoaSign").src;
                document.all("imgPoaSign").src = sImgLink;
            }
        }
        function SetChklstValueFromChkbox() {
            var eleTabContent = document.getElementsByTagName("input");

            for (var i = 0; i < eleTabContent.length; i++) {
                var ele = eleTabContent[i];

                if (ele.outerHTML.indexOf("type=checkbox") != -1)
                    if (ele.id.indexOf("DUMMY_") != -1)
                        if (ele.id.indexOf('#') != -1) {
                            var chkName = ele.id.substring(0, ele.id.indexOf('#')).replace('DUMMY_', '');
                            document.getElementById(chkName).value = 0;
                        }
            }

            for (var i = 0; i < eleTabContent.length; i++) {
                var ele = eleTabContent[i];

                if (ele.outerHTML.indexOf("type=checkbox") != -1)
                    if (ele.id.indexOf("DUMMY_") != -1)
                        if (ele.id.indexOf('#') != -1) {
                            var chkName = ele.id.substring(0, ele.id.indexOf('#')).replace('DUMMY_', '');
                            var chkValue = parseInt(ele.id.substring(ele.id.indexOf('#') + 1));

                            if (ele.checked)
                                document.getElementById(chkName).value = parseInt(document.getElementById(chkName).value) + chkValue;
                        }
            }
        }

        function btnCityHlist_onclick1(Controls) {
            debugger;
            var ControlsID = Controls.split(",");
            if (document.getElementById(ControlsID[0]).value != "") {

                var URL = "CityHelplist.aspx?Pincode=" + document.getElementById(ControlsID[0]).value;
                var retVal = window.showModalDialog(URL);
                if (retVal != null) {
                    if (ControlsID.length > 1 && ControlsID[1] != "null")
                        document.getElementById(ControlsID[1]).value = retVal.CityName;
                    if (ControlsID.length > 2 && ControlsID[2] != "null")
                        document.getElementById(ControlsID[2]).value = retVal.CitySeqNo;
                    if (ControlsID.length > 3 && ControlsID[3] != "null") {
                        document.getElementById(ControlsID[3]).value = retVal.StateIsoCode;
                    }
                }
            } else {
                alert("Please enter Pincode");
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

        function PIN_onBlur(sFieldName) {
            //1st holder
            try {
                if (sFieldName == "01C.ZIP") {
                    document.getElementById("01C.CITY").value = "";
                    document.getElementById("01C.STATE").value = "";
                    document.getElementById("01C.CITY_SEQNO").value = "";
                    document.getElementById("01C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCity").value = "";
                    if (document.getElementById("01C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("01C.ZIP").value, 'hdnHldrCity,01C.STATE,01C.CITY_SEQNO,01C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCity").value, document.getElementById("btnCityHlist"), document.getElementById("01C.CITY"));
                    } else {
                        document.getElementById("01C.CITY").value = "";
                        document.getElementById("01C.STATE").value = "";
                        document.getElementById("01C.CITY_SEQNO").value = "";
                        document.getElementById("01C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCity").value = "";
                        //return;
                    }
                }
                //2nd holder
                if (sFieldName == "02C.ZIP") {
                    document.getElementById("02C.CITY").value = "";
                    document.getElementById("02C.STATE").value = "";
                    /* document.getElementById("02C.CITY_SEQNO").value = "";
                    document.getElementById("02C.STATE_CODE").value = "";*/
                    document.getElementById("hdnHldrCitySecHold").value = "";
                    if (document.getElementById("02C.ZIP").value.length == 6) {
                        //GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("02C.ZIP").value, 'hdnHldrCitySecHold,02C.STATE,02C.CITY_SEQNO,02C.STATE_CODE');
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("02C.ZIP").value, 'hdnHldrCitySecHold,02C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySecHold").value, document.getElementById("btnCityHlistSecHold"), document.getElementById("02C.CITY"));
                    } else {
                        document.getElementById("02C.CITY").value = "";
                        document.getElementById("02C.STATE").value = "";
                        /* document.getElementById("02C.CITY_SEQNO").value = "";
                        document.getElementById("02C.STATE_CODE").value = "";*/
                        document.getElementById("hdnHldrCitySecHold").value = "";
                        //return;
                    }
                }
                //3rd holder
                if (sFieldName == "03C.ZIP") {
                    document.getElementById("03C.CITY").value = "";
                    document.getElementById("03C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("hdnHldrCityThrdHold").value = "";
                    if (document.getElementById("03C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("03C.ZIP").value, 'hdnHldrCityThrdHold,03C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityThrdHold").value, document.getElementById("btnCityHlistThrdHold"), document.getElementById("03C.CITY"));
                    } else {
                        document.getElementById("03C.CITY").value = "";
                        document.getElementById("03C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("hdnHldrCityThrdHold").value = "";
                        //return;
                    }
                }
                //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility
                //4TH holder
                if (sFieldName == "04C.ZIP") {
                    document.getElementById("04C.CITY").value = "";
                    document.getElementById("04C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("btnCityHlistFourthHold").value = "";
                    if (document.getElementById("04C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("04C.ZIP").value, 'btnCityHlistFourthHold,04C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityFourthHold").value, document.getElementById("btnCityHlistFourthHold"), document.getElementById("04C.CITY"));
                    } else {
                        document.getElementById("04C.CITY").value = "";
                        document.getElementById("04C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("btnCityHlistFourthHold").value = "";
                        //return;
                    }
                }
                //5TH holder
                if (sFieldName == "25C.ZIP") {
                    document.getElementById("25C.CITY").value = "";
                    document.getElementById("25C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("btnCityHlistFifthHold").value = "";
                    if (document.getElementById("25C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("25C.ZIP").value, 'btnCityHlistFifthHold,25C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityFifthHold").value, document.getElementById("btnCityHlistFifthHold"), document.getElementById("25C.CITY"));
                    } else {
                        document.getElementById("25C.CITY").value = "";
                        document.getElementById("25C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("btnCityHlistFifthHold").value = "";
                        //return;
                    }
                }
                //6TH holder
                if (sFieldName == "26C.ZIP") {
                    document.getElementById("26C.CITY").value = "";
                    document.getElementById("26C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("btnCityHlistSixthHold").value = "";
                    if (document.getElementById("26C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("26C.ZIP").value, 'btnCityHlistFifthHold,26C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySixthHold").value, document.getElementById("btnCityHlistSixthHold"), document.getElementById("26C.CITY"));
                    } else {
                        document.getElementById("26C.CITY").value = "";
                        document.getElementById("26C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("btnCityHlistSixthHold").value = "";
                        //return;
                    }
                }

                //7TH holder
                if (sFieldName == "27C.ZIP") {
                    document.getElementById("27C.CITY").value = "";
                    document.getElementById("27C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("btnCityHlistSeventhHold").value = "";
                    if (document.getElementById("27C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("27C.ZIP").value, 'btnCityHlistFifthHold,27C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySeventhHold").value, document.getElementById("btnCityHlistSeventhHold"), document.getElementById("27C.CITY"));
                    } else {
                        document.getElementById("27C.CITY").value = "";
                        document.getElementById("27C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("btnCityHlistSeventhHold").value = "";
                        //return;
                    }
                }
                //8TH holder
                if (sFieldName == "28C.ZIP") {
                    document.getElementById("28C.CITY").value = "";
                    document.getElementById("28C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("btnCityHlistEighthHold").value = "";
                    if (document.getElementById("28C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("28C.ZIP").value, 'btnCityHlistFifthHold,28C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityEighthHold").value, document.getElementById("btnCityHlistEighthHold"), document.getElementById("28C.CITY"));
                    } else {
                        document.getElementById("28C.CITY").value = "";
                        document.getElementById("28C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("btnCityHlistEighthHold").value = "";
                        //return;
                    }
                }
                //6TH holder
                if (sFieldName == "29C.ZIP") {
                    document.getElementById("29C.CITY").value = "";
                    document.getElementById("29C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("btnCityHlistNinthHold").value = "";
                    if (document.getElementById("29C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("29C.ZIP").value, 'btnCityHlistFifthHold,29C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityNinthHold").value, document.getElementById("btnCityHlistNinthHold"), document.getElementById("29C.CITY"));
                    } else {
                        document.getElementById("29C.CITY").value = "";
                        document.getElementById("29C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("btnCityHlistNinthHold").value = "";
                        //return;
                    }
                }
                //6TH holder
                if (sFieldName == "30C.ZIP") {
                    document.getElementById("30C.CITY").value = "";
                    document.getElementById("30C.STATE").value = "";
                    /*document.getElementById("03C.CITY_SEQNO").value = "";
                    document.getElementById("03C.STATE_CODE").value = "";*/
                    document.getElementById("btnCityHlistTenthHold").value = "";
                    if (document.getElementById("30C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("30C.ZIP").value, 'btnCityHlistFifthHold,30C.STATE,null,null');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityTenthHold").value, document.getElementById("btnCityHlistTenthHold"), document.getElementById("30C.CITY"));
                    } else {
                        document.getElementById("30C.CITY").value = "";
                        document.getElementById("30C.STATE").value = "";
                        /*document.getElementById("03C.CITY_SEQNO").value = "";
                        document.getElementById("03C.STATE_CODE").value = "";*/
                        document.getElementById("btnCityHlistTenthHold").value = "";
                        //return;
                    }
                }
                //Fourth Nominee
                if (sFieldName == "6004C.ZIP") {
                    document.getElementById("6004C.CITY").value = "";
                    document.getElementById("6004C.STATE").value = "";
                    document.getElementById("6004C.CITY_SEQNO").value = "";
                    document.getElementById("6004C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityFourthNom").value = "";
                    if (document.getElementById("6004C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6004C.ZIP").value, 'hdnHldrCityFourthNom,6004C.STATE,6004C.CITY_SEQNO,6004C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityFourthNom").value, document.getElementById("btnCityHlistFourthNom"), document.getElementById("6004C.CITY"));
                    } else {
                        document.getElementById("6004C.CITY").value = "";
                        document.getElementById("6004C.STATE").value = "";
                        document.getElementById("6004C.CITY_SEQNO").value = "";
                        document.getElementById("6004C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityFourthNom").value = "";
                        //return;
                    }
                }
                 //Fifth Nominee
                if (sFieldName == "6005C.ZIP") {
                    document.getElementById("6005C.CITY").value = "";
                    document.getElementById("6005C.STATE").value = "";
                    document.getElementById("6005C.CITY_SEQNO").value = "";
                    document.getElementById("6005C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityFifthNom").value = "";
                    if (document.getElementById("6005C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6005C.ZIP").value, 'hdnHldrCityFifthNom,6005C.STATE,6005C.CITY_SEQNO,6005C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityFifthNom").value, document.getElementById("btnCityHlistFifthNom"), document.getElementById("6005C.CITY"));
                    } else {
                        document.getElementById("6005C.CITY").value = "";
                        document.getElementById("6005C.STATE").value = "";
                        document.getElementById("6005C.CITY_SEQNO").value = "";
                        document.getElementById("6005C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityFifthNom").value = "";
                        //return;
                    }
                }
                //Sixth Nominee
                if (sFieldName == "6006C.ZIP") {
                    document.getElementById("6006C.CITY").value = "";
                    document.getElementById("6006C.STATE").value = "";
                    document.getElementById("6006C.CITY_SEQNO").value = "";
                    document.getElementById("6006C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCitySixthNom").value = "";
                    if (document.getElementById("6006C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6006C.ZIP").value, 'hdnHldrCitySixthNom,6006C.STATE,6006C.CITY_SEQNO,6006C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySixthNom").value, document.getElementById("btnCityHlistSixthNom"), document.getElementById("6006C.CITY"));
                    } else {
                        document.getElementById("6006C.CITY").value = "";
                        document.getElementById("6006C.STATE").value = "";
                        document.getElementById("6006C.CITY_SEQNO").value = "";
                        document.getElementById("6006C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCitySixthNom").value = "";
                        //return;
                    }
                }
                //Seventh Nominee
                if (sFieldName == "6007C.ZIP") {
                    document.getElementById("6007C.CITY").value = "";
                    document.getElementById("6007C.STATE").value = "";
                    document.getElementById("6007C.CITY_SEQNO").value = "";
                    document.getElementById("6007C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCitySeventhNom").value = "";
                    if (document.getElementById("6007C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6007C.ZIP").value, 'hdnHldrCitySeventhNom,6007C.STATE,6007C.CITY_SEQNO,6007C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySeventhNom").value, document.getElementById("btnCityHlistSeventhNom"), document.getElementById("6007C.CITY"));
                    } else {
                        document.getElementById("6007C.CITY").value = "";
                        document.getElementById("6007C.STATE").value = "";
                        document.getElementById("6007C.CITY_SEQNO").value = "";
                        document.getElementById("6007C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCitySeventhNom").value = "";
                        //return;
                    }
                }
                //Eighth Nominee
                if (sFieldName == "6008C.ZIP") {
                    document.getElementById("6008C.CITY").value = "";
                    document.getElementById("6008C.STATE").value = "";
                    document.getElementById("6008C.CITY_SEQNO").value = "";
                    document.getElementById("6008C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityEighthNom").value = "";
                    if (document.getElementById("6008C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6008C.ZIP").value, 'hdnHldrCityEighthNom,6008C.STATE,6008C.CITY_SEQNO,6008C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityEighthNom").value, document.getElementById("btnCityHlistEighthNom"), document.getElementById("6008C.CITY"));
                    } else {
                        document.getElementById("6008C.CITY").value = "";
                        document.getElementById("6008C.STATE").value = "";
                        document.getElementById("6008C.CITY_SEQNO").value = "";
                        document.getElementById("6008C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityEighthNom").value = "";
                        //return;
                    }
                }
                //Ninth Nominee
                if (sFieldName == "6009C.ZIP") {
                    document.getElementById("6009C.CITY").value = "";
                    document.getElementById("6009C.STATE").value = "";
                    document.getElementById("6009C.CITY_SEQNO").value = "";
                    document.getElementById("6009C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityNinthNom").value = "";
                    if (document.getElementById("6009C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6009C.ZIP").value, 'hdnHldrCityNinthNom,6009C.STATE,6009C.CITY_SEQNO,6009C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityNinthNom").value, document.getElementById("btnCityHlistNinthNom"), document.getElementById("6009C.CITY"));
                    } else {
                        document.getElementById("6009C.CITY").value = "";
                        document.getElementById("6009C.STATE").value = "";
                        document.getElementById("6009C.CITY_SEQNO").value = "";
                        document.getElementById("6009C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityNinthNom").value = "";
                        //return;
                    }
                }
                //Tenth Nominee
                if (sFieldName == "6010C.ZIP") {
                    document.getElementById("6010C.CITY").value = "";
                    document.getElementById("6010C.STATE").value = "";
                    document.getElementById("6010C.CITY_SEQNO").value = "";
                    document.getElementById("6010C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityTenthNom").value = "";
                    if (document.getElementById("6010C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6010C.ZIP").value, 'hdnHldrCityTenthNom,6010C.STATE,6010C.CITY_SEQNO,6010C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityTenthNom").value, document.getElementById("btnCityHlistTenthNom"), document.getElementById("6010C.CITY"));
                    } else {
                        document.getElementById("6010C.CITY").value = "";
                        document.getElementById("6010C.STATE").value = "";
                        document.getElementById("6010C.CITY_SEQNO").value = "";
                        document.getElementById("6010C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityTenthNom").value = "";
                        //return;
                    }
                }

                //Fourth Nominee Guardian
                if (sFieldName == "8004C.ZIP") {
                    document.getElementById("8004C.CITY").value = "";
                    document.getElementById("8004C.STATE").value = "";
                    document.getElementById("8004C.CITY_SEQNO").value = "";
                    document.getElementById("8004C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityFourthNomGuard").value = "";
                    if (document.getElementById("8004C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8004C.ZIP").value, 'hdnHldrCityFourthNomGuard,8004C.STATE,8004C.CITY_SEQNO,8004C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityFourthNomGuard").value, document.getElementById("btnCityHlistFourthNomGuard"), document.getElementById("8004C.CITY"));
                    } else {
                        document.getElementById("8004C.CITY").value = "";
                        document.getElementById("8004C.STATE").value = "";
                        document.getElementById("8004C.CITY_SEQNO").value = "";
                        document.getElementById("8004C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityFourthNomGuard").value = "";
                        //return;
                    }
                }
                //Fifth Nominee Guardian
                if (sFieldName == "8005C.ZIP") {
                    document.getElementById("8005C.CITY").value = "";
                    document.getElementById("8005C.STATE").value = "";
                    document.getElementById("8005C.CITY_SEQNO").value = "";
                    document.getElementById("8005C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityFifthNomGuard").value = "";
                    if (document.getElementById("8005C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8005C.ZIP").value, 'hdnHldrCityFifthNomGuard,8005C.STATE,8005C.CITY_SEQNO,8005C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityFifthNomGuard").value, document.getElementById("btnCityHlistFifthNomGuard"), document.getElementById("8005C.CITY"));
                    } else {
                        document.getElementById("8005C.CITY").value = "";
                        document.getElementById("8005C.STATE").value = "";
                        document.getElementById("8005C.CITY_SEQNO").value = "";
                        document.getElementById("8005C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityFifthNomGuard").value = "";
                        //return;
                    }
                }
                //Sixth Nominee Guardian
                if (sFieldName == "8006C.ZIP") {
                    document.getElementById("8006C.CITY").value = "";
                    document.getElementById("8006C.STATE").value = "";
                    document.getElementById("8006C.CITY_SEQNO").value = "";
                    document.getElementById("8006C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCitySixthNomGuard").value = "";
                    if (document.getElementById("8006C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8006C.ZIP").value, 'hdnHldrCitySixthNomGuard,8006C.STATE,8006C.CITY_SEQNO,8006C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySixthNomGuard").value, document.getElementById("btnCityHlistSixthNomGuard"), document.getElementById("8006C.CITY"));
                    } else {
                        document.getElementById("8006C.CITY").value = "";
                        document.getElementById("8006C.STATE").value = "";
                        document.getElementById("8006C.CITY_SEQNO").value = "";
                        document.getElementById("8006C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCitySixthNomGuard").value = "";
                        //return;
                    }
                }
                //Seventh Nominee Guardian
                if (sFieldName == "8007C.ZIP") {
                    document.getElementById("8007C.CITY").value = "";
                    document.getElementById("8007C.STATE").value = "";
                    document.getElementById("8007C.CITY_SEQNO").value = "";
                    document.getElementById("8007C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCitySeventhNomGuard").value = "";
                    if (document.getElementById("8007C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8007C.ZIP").value, 'hdnHldrCitySeventhNomGuard,8007C.STATE,8007C.CITY_SEQNO,8007C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySeventhNomGuard").value, document.getElementById("btnCityHlistSeventhNomGuard"), document.getElementById("8007C.CITY"));
                    } else {
                        document.getElementById("8007C.CITY").value = "";
                        document.getElementById("8007C.STATE").value = "";
                        document.getElementById("8007C.CITY_SEQNO").value = "";
                        document.getElementById("8007C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCitySeventhNomGuard").value = "";
                        //return;
                    }
                }
                //Eighth Nominee Guardian
                if (sFieldName == "8008C.ZIP") {
                    document.getElementById("8008C.CITY").value = "";
                    document.getElementById("8008C.STATE").value = "";
                    document.getElementById("8008C.CITY_SEQNO").value = "";
                    document.getElementById("8008C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityEighthNomGuard").value = "";
                    if (document.getElementById("8008C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8008C.ZIP").value, 'hdnHldrCityEighthNomGuard,8008C.STATE,8008C.CITY_SEQNO,8008C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityEighthNomGuard").value, document.getElementById("btnCityHlistEighthNomGuard"), document.getElementById("8008C.CITY"));
                    } else {
                        document.getElementById("8008C.CITY").value = "";
                        document.getElementById("8008C.STATE").value = "";
                        document.getElementById("8008C.CITY_SEQNO").value = "";
                        document.getElementById("8008C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityEighthNomGuard").value = "";
                        //return;
                    }
                }
                //Ninth Nominee Guardian
                if (sFieldName == "8009C.ZIP") {
                    document.getElementById("8009C.CITY").value = "";
                    document.getElementById("8009C.STATE").value = "";
                    document.getElementById("8009C.CITY_SEQNO").value = "";
                    document.getElementById("8009C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityNinthNomGuard").value = "";
                    if (document.getElementById("8009C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8009C.ZIP").value, 'hdnHldrCityNinthNomGuard,8009C.STATE,8009C.CITY_SEQNO,8009C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityNinthNomGuard").value, document.getElementById("btnCityHlistNinthNomGuard"), document.getElementById("8009C.CITY"));
                    } else {
                        document.getElementById("8009C.CITY").value = "";
                        document.getElementById("8009C.STATE").value = "";
                        document.getElementById("8009C.CITY_SEQNO").value = "";
                        document.getElementById("8009C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityNinthNomGuard").value = "";
                        //return;
                    }
                }
                //Tenth Nominee Guardian
                if (sFieldName == "8010C.ZIP") {
                    document.getElementById("8010C.CITY").value = "";
                    document.getElementById("8010C.STATE").value = "";
                    document.getElementById("8010C.CITY_SEQNO").value = "";
                    document.getElementById("8010C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityTenthNomGuard").value = "";
                    if (document.getElementById("8010C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8010C.ZIP").value, 'hdnHldrCityTenthNomGuard,8010C.STATE,8010C.CITY_SEQNO,8010C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityTenthNomGuard").value, document.getElementById("btnCityHlistTenthNomGuard"), document.getElementById("8010C.CITY"));
                    } else {
                        document.getElementById("8010C.CITY").value = "";
                        document.getElementById("8010C.STATE").value = "";
                        document.getElementById("8010C.CITY_SEQNO").value = "";
                        document.getElementById("8010C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityTenthNomGuard").value = "";
                        //return;
                    }
                }
                //Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility END

                //1st Nominee
                if (sFieldName == "06C.ZIP") {
                    document.getElementById("06C.CITY").value = "";
                    document.getElementById("06C.STATE").value = "";
                    document.getElementById("06C.CITY_SEQNO").value = "";
                    document.getElementById("06C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityNom").value = "";
                    if (document.getElementById("06C.ZIP").value.length == 6) {
                        //GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("06C.ZIP").value, '06C.CITY,06C.STATE,06C.CITY_SEQNO,06C.STATE_CODE');

                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("06C.ZIP").value, 'hdnHldrCityNom,06C.STATE,06C.CITY_SEQNO,06C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityNom").value, document.getElementById("btnCityHlistNom"), document.getElementById("06C.CITY"));
                    } else {
                        document.getElementById("06C.CITY").value = "";
                        document.getElementById("06C.STATE").value = "";
                        document.getElementById("06C.CITY_SEQNO").value = "";
                        document.getElementById("06C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityNom").value = "";
                        //return;
                    }
                }

                //2nd Nominee
                if (sFieldName == "6002C.ZIP") {
                    document.getElementById("6002C.CITY").value = "";
                    document.getElementById("6002C.STATE").value = "";
                    document.getElementById("6002C.CITY_SEQNO").value = "";
                    document.getElementById("6002C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCitySecNom").value = "";
                    if (document.getElementById("6002C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6002C.ZIP").value, 'hdnHldrCitySecNom,6002C.STATE,6002C.CITY_SEQNO,6002C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySecNom").value, document.getElementById("btnCityHlistSecNom"), document.getElementById("6002C.CITY"));
                    } else {
                        document.getElementById("6002C.CITY").value = "";
                        document.getElementById("6002C.STATE").value = "";
                        document.getElementById("6002C.CITY_SEQNO").value = "";
                        document.getElementById("6002C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCitySecNom").value = "";
                        //return;
                    }
                }

                //3rd Nominee
                if (sFieldName == "6003C.ZIP") {
                    document.getElementById("6003C.CITY").value = "";
                    document.getElementById("6003C.STATE").value = "";
                    document.getElementById("6003C.CITY_SEQNO").value = "";
                    document.getElementById("6003C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityThrdNom").value = "";
                    if (document.getElementById("6003C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("6003C.ZIP").value, 'hdnHldrCityThrdNom,6003C.STATE,6003C.CITY_SEQNO,6003C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityThrdNom").value, document.getElementById("btnCityHlistThrdNom"), document.getElementById("6003C.CITY"));
                    } else {
                        document.getElementById("6003C.CITY").value = "";
                        document.getElementById("6003C.STATE").value = "";
                        document.getElementById("6003C.CITY_SEQNO").value = "";
                        document.getElementById("6003C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityThrdNom").value = "";
                        //return;
                    }
                }
                //1st Nominee Guardian
                if (sFieldName == "08C.ZIP") {
                    document.getElementById("08C.CITY").value = "";
                    document.getElementById("08C.STATE").value = "";
                    document.getElementById("08C.CITY_SEQNO").value = "";
                    document.getElementById("08C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityNomGuard").value = "";
                    if (document.getElementById("08C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("08C.ZIP").value, 'hdnHldrCityNomGuard,08C.STATE,08C.CITY_SEQNO,08C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityNomGuard").value, document.getElementById("btnCityHlistNomGuard"), document.getElementById("08C.CITY"));
                    } else {
                        document.getElementById("08C.CITY").value = "";
                        document.getElementById("08C.STATE").value = "";
                        document.getElementById("08C.CITY_SEQNO").value = "";
                        document.getElementById("08C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityNomGuard").value = "";
                        //return;
                    }
                }
                //2nd Nominee Guardian
                if (sFieldName == "8002C.ZIP") {
                    document.getElementById("8002C.CITY").value = "";
                    document.getElementById("8002C.STATE").value = "";
                    document.getElementById("8002C.CITY_SEQNO").value = "";
                    document.getElementById("8002C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCitySecNomGuard").value = "";
                    if (document.getElementById("8002C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8002C.ZIP").value, 'hdnHldrCitySecNomGuard,8002C.STATE,8002C.CITY_SEQNO,8002C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCitySecNomGuard").value, document.getElementById("btnCityHlistSecNomGuard"), document.getElementById("8002C.CITY"));
                    } else {
                        document.getElementById("8002C.CITY").value = "";
                        document.getElementById("8002C.STATE").value = "";
                        document.getElementById("8002C.CITY_SEQNO").value = "";
                        document.getElementById("8002C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCitySecNomGuard").value = "";
                        //return;
                    }
                }
                //3rd Nominee Guardian
                if (sFieldName == "8003C.ZIP") 
                {
                    document.getElementById("8003C.CITY").value = "";
                    document.getElementById("8003C.STATE").value = "";
                    document.getElementById("8003C.CITY_SEQNO").value = "";
                    document.getElementById("8003C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityThrdNomGuard").value = "";
                    if (document.getElementById("8003C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("8003C.ZIP").value, 'hdnHldrCityThrdNomGuard,8003C.STATE,8003C.CITY_SEQNO,8003C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityThrdNomGuard").value, document.getElementById("btnCityHlistThrdNomGuard"), document.getElementById("8003C.CITY"));
                    } else {
                        document.getElementById("8003C.CITY").value = "";
                        document.getElementById("8003C.STATE").value = "";
                        document.getElementById("8003C.CITY_SEQNO").value = "";
                        document.getElementById("8003C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityThrdNomGuard").value = "";
                        //return;
                    }
                }
                //Holder Guardian
                if (sFieldName == "07C.ZIP") {
                    document.getElementById("07C.ZIP").value = "";
                    document.getElementById("07C.STATE").value = "";
                    document.getElementById("07C.CITY_SEQNO").value = "";
                    document.getElementById("07C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityGuard").value = "";
                    if (document.getElementById("07C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("07C.ZIP").value, 'hdnHldrCityGuard,07C.STATE,07C.CITY_SEQNO,07C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityGuard").value, document.getElementById("btnCityHlistGuard"), document.getElementById("07C.CITY"));
                    } else {
                        document.getElementById("07C.ZIP").value = "";
                        document.getElementById("07C.STATE").value = "";
                        document.getElementById("07C.CITY_SEQNO").value = "";
                        document.getElementById("07C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityGuard").value = "";
                        //return;
                    }
                }
                //Permanent Address
                if (sFieldName == "12C.ZIP") {
                    document.getElementById("12C.STATE").value = "";
                    document.getElementById("12C.CITY_SEQNO").value = "";
                    document.getElementById("12C.STATE_CODE").value = "";
                    document.getElementById("12C.CITY").value = "";
                    document.getElementById("12C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityPerAdd").value = "";
                    if (document.getElementById("12C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("12C.ZIP").value, 'hdnHldrCityPerAdd,12C.STATE,12C.CITY_SEQNO,12C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityPerAdd").value, document.getElementById("btnCityHlistPerAdd"), document.getElementById("12C.CITY"));
                    } else {
                        document.getElementById("12C.STATE").value = "";
                        document.getElementById("12C.CITY_SEQNO").value = "";
                        document.getElementById("12C.STATE_CODE").value = "";
                        document.getElementById("12C.CITY").value = "";
                        document.getElementById("12C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityPerAdd").value = "";
                        //return;
                    }
                }

                //Permanent Address
                if (sFieldName == "15C.ZIP") {
                    document.getElementById("15C.ZIP").value = "";
                    document.getElementById("15C.STATE").value = "";
                    document.getElementById("15C.CITY_SEQNO").value = "";
                    document.getElementById("15C.STATE_CODE").value = "";
                    document.getElementById("hdnHldrCityCorpAdd").value = "";
                    if (document.getElementById("15C.ZIP").value.length == 6) {
                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("15C.ZIP").value, '15C.CITY,15C.STATE,15C.CITY_SEQNO,15C.STATE_CODE');


                        GET_DECRIPTION_FOR_CODE('', 'PIN_CODE', document.all("15C.ZIP").value, 'hdnHldrCityCorpAdd,15C.STATE,15C.CITY_SEQNO,15C.STATE_CODE');
                        FillCitiDropdownForPin(document.getElementById("hdnHldrCityCorpAdd").value, document.getElementById("btnCityHlistCorpAdd"), document.getElementById("15C.CITY"));
                    } else {
                        document.getElementById("15C.ZIP").value = "";
                        document.getElementById("15C.STATE").value = "";
                        document.getElementById("15C.CITY_SEQNO").value = "";
                        document.getElementById("15C.STATE_CODE").value = "";
                        document.getElementById("hdnHldrCityCorpAdd").value = "";
                        //return;
                    }
                }
            }
            catch (e){ }
        }       

    </script>
</head>
<body onload="bodyOnLoad()">
    <div style="z-index: 1; position: absolute; width: 95%; height: 408px; visibility: visible; top: 10px; left: 50px">
        <asp:Label ID="lblTitle" runat="server" CssClass="PageTitle" Width="360px" Font-Size="Small"
            Font-Bold="True">Client Account Modification</asp:Label>
        <p></p>
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" EnableViewState="False"></asp:Label>
        <form id="Form1" method="post" runat="server">
            <table id="tblClientId" cellspacing="1" cellpadding="1" width="100%">
                <tr align="left">
                    <td style="height: 23px" width="7%">Client Id</td>
                    <td style="height: 23px" width="18%">
                        <asp:TextBox ID="txtDpId" onblur="txtClientId_onBlur();" runat="server" Width="66px" onchange="txtClientId_onChange();"
                            Height="20" MaxLength="8" ReadOnly="True"></asp:TextBox><asp:TextBox ID="txtClientId" onblur="txtClientId_onBlur();" runat="server" Width="66px" onchange="txtClientId_onChange();"
                                Height="20" MaxLength="8"></asp:TextBox>&nbsp;
                        <button class="InputButton" id="cmdSearchClients" style="width: 20px; height: 20px" onclick="cmdSearchSourceClient_Onclick();"
                                    tabindex="0">
                                    ...</button>
                    </td>
                    <td style="height: 23px" width="10%">First Holder</td>
                    <td id="tdHolder1" style="height: 23px; font-weight: bold" width="28%" runat="server"></td>
                    <td style="width: 70px; height: 23px" width="70">Type/Subtype</td>
                    <td id="tdTypeSubtype" style="height: 23px; font-weight: bold" runat="server"></td>
                </tr>
                <tr>
                    <td>Receipt Date</td>
                    <td>
                        <input class="InputText" id="txtReceiptDate" style="width: 88px; height: 19px" onkeydown="date_onkeydown()"
                            maxlength="10" size="8" name="txtReceiptDate" runat="server" value="dd/mm/yyyy">
                        <font color="red">*</font>&nbsp;</td>

                    <td>Second Holder</td>
                    <td id="tdHolder2" style="font-weight: bold" runat="server"></td>
                    <td style="width: 70px">Category</td>
                    <td id="tdCategory" style="font-weight: bold" runat="server"></td>
                </tr>
                <tr>
                    <td>Status</td>
                    <td id="tdStatus" style="font-weight: bold" runat="server"></td>
                    <td>Third Holder</td>
                    <td id="tdHolder3" style="font-weight: bold" runat="server"></td>
                    <td style="width: 72px">Ac Open Date</td>
                    <td id="tdACOpenDate" style="font-weight: bold" runat="server"></td>
                </tr>
                <tr>
                    <td colspan="6">
                        <input id="hdnModificationForCSV" style="width: 16px; height: 16px" type="hidden" size="1"
                            name="hdnModificationForCSV" runat="server"><input id="hdnColumnList" style="width: 32px; height: 16px" type="hidden" size="1" name="hdnColumnList"
                                runat="server"><input id="hdnValueList" style="width: 32px; height: 16px" type="hidden" size="1" name="hdnValueList"
                                    runat="server"><input id="hdnModificationId" style="width: 32px; height: 16px" type="hidden" size="1"
                                        name="hdnModificationId" runat="server"><input id="hdnClientId" style="width: 32px; height: 16px" type="hidden" size="1" name="hdnClientId"
                                            runat="server"><input id="hdnClientAcType" style="width: 16px; height: 16px" type="hidden" size="1" name="hdnModificationForCSV"
                                                runat="server">
                        <input id="hdnBENEFICIARY_TYPE_CODE" style="width: 16px; height: 16px" type="hidden" size="1"
                            name="hdnBENEFICIARY_TYPE_CODE" runat="server">
                        <input id="hdnBENEFICIARY_SUBTYPE_CODE" style="width: 16px; height: 16px" type="hidden"
                            size="1" name="hdnBENEFICIARY_SUBTYPE_CODE" runat="server">
                        <input id="hdnBENEFICIARY_CATEGORY_CODE" style="width: 16px; height: 16px" type="hidden"
                            size="1" name="hdnBENEFICIARY_CATEGORY_CODE" runat="server">
                        <input id="hdnBENEFICIARY_STATUS_CODE" style="width: 16px; height: 16px" type="hidden"
                            size="1" name="hdnBENEFICIARY_STATUS_CODE" runat="server">
                        <input id="hdnIS_ACHOLDER_MINOR" style="width: 16px; height: 16px" type="hidden" size="1"
                            name="hdnIS_ACHOLDER_MINOR" runat="server">
                        <input id="hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG" style="width: 16px; height: 16px"
                            type="hidden" size="1" name="hdnNOMINEE_GUARDIAN_APPLICABLE_COMBINATION_FLAG" runat="server">
                        <input id="hdnMode" style="width: 16px; height: 16px" type="hidden" size="1" name="hdnMode"
                            runat="server"><input id="hdnFormAction" style="width: 16px; height: 16px" type="hidden" size="1" name="hdnFormAction"
                                runat="server">
                        <input id="hdnRejectionCode" style="width: 24px; height: 19px" type="hidden" size="1" value="0"
                            name="hdnRejectionCode" runat="server">
                        <input id="hdnRefNoPOA" style="width: 24px; height: 19px" type="hidden" name="hdnRefNoPOA"
                            runat="server">
                        <input id="hdnAcctId" style="width: 24px; height: 19px" type="hidden" name="hdnAcctId"
                            runat="server">
                        <input id="hdnMappedPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                            name="hdnMappedPOAId" runat="server">&nbsp;<input id="hdnRefPOAId" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                name="hdnRefPOAId" runat="server">&nbsp;<input id="hdnStatusCode" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                                    name="hdnStatusCode" runat="server"><input id="hdnStatus" style="width: 24px; height: 19px" type="hidden" name="hdnStatus"
                                        runat="server"><input id="hdnCurrenttab" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnCurrenttab" runat="server">
                        <input id="hdnHldrCity" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCity" runat="server">
                        <input id="hdnHldrCitySecHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySecHold" runat="server">
                        <input id="hdnHldrCityThrdHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityThrdHold" runat="server">
                        <%--Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility--%>
                        <input id="hdnHldrCityFourthHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityFourthHold" runat="server">
                        <input id="hdnHldrCityFifthHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityFifthHold" runat="server">
                        <input id="hdnHldrCitySixthHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySixthHold" runat="server">
                        <input id="hdnHldrCitySeventhHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySeventhHold" runat="server">
                        <input id="hdnHldrCityEighthHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityEighthHold" runat="server">
                        <input id="hdnHldrCityNinthHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityNinthHold" runat="server">
                        <input id="hdnHldrCityTenthHold" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityTenthHold" runat="server">
                        <input id="hdnHldrCityFourthNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityFourthNom" runat="server">
                        <input id="hdnHldrCityFifthNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityFifthNom" runat="server">
                        <input id="hdnHldrCitySixthNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySixthNom" runat="server">
                        <input id="hdnHldrCitySeventhNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySeventhNom" runat="server">
                        <input id="hdnHldrCityEighthNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityEighthNom" runat="server">
                        <input id="hdnHldrCityNinthNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityNinthNom" runat="server">
                        <input id="hdnHldrCityTenthNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityTenthNom" runat="server">
                        <input id="hdnHldrCityFourthNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityFourthNomGuard" runat="server">
                        <input id="hdnHldrCityFifthNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityFifthNomGuard" runat="server">
                        <input id="hdnHldrCitySixthNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySixthNomGuard" runat="server">
                        <input id="hdnHldrCitySeventhNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySeventhNomGuard" runat="server">
                        <input id="hdnHldrCityEighthNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityEighthNomGuard" runat="server">
                        <input id="hdnHldrCityNinthNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityNinthNomGuard" runat="server">
                        <input id="hdnHldrCityTenthNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityTenthNomGuard" runat="server">
                        <%--Name -: Nauman shaikh| 24/11/2025|CIRCULAR Phase III of Revised and Revamped Nomination Facility END--%>
                        <input id="hdnHldrCityPerAdd" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityPerAdd" runat="server">
                        <input id="hdnHldrCityNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityNom" runat="server">
                        <input id="hdnHldrCitySecNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySecNom" runat="server">
                        <input id="hdnHldrCityThrdNom" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityThrdNom" runat="server">
                        <input id="hdnHldrCityNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityNomGuard" runat="server">
                        <input id="hdnHldrCitySecNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCitySecNomGuard" runat="server">
                        <input id="hdnHldrCityThrdNomGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityThrdNomGuard" runat="server">
                        <input id="hdnHldrCityGuard" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityGuard" runat="server">                       
                        <input id="hdnHldrCityCorpAdd" style="width: 8px; height: 22px" type="hidden" size="1" name="hdnHldrCityCorpAdd" runat="server">
                    </td>
                </tr>
            </table>
            <table>
                <tr valign="top">
                    <td width="15%">
                        <table>
                            <tr>
                                <td>
                                    <table id="tblTabs" cellspacing="0" cellpadding="0" width="100%" runat="server">
                                        <tr>
                                            <td class="clsTabSelected" style="font-weight: bold">
                                                <input id="chkSelectAll" onclick="fnSelectAll(this)" type="checkbox" checked name="chkSelectAll">
                                                Modification For</td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <input class="inputButton" id="btnEnableCriteria" style="width: 90px; height: 20px" onclick="EnableCriteria()"
                                        type="button" value="Enable Criteria" name="btnEnableCriteria" runat="server">&nbsp;
										<input class="inputButton" id="btnShowDetails" style="width: 90px; height: 20px" onclick="return ValidateShowDetails()"
                                            type="submit" value="Show Details" name="btnShowDetails" runat="server">
                                </td>
                            </tr>
                        </table>
                    </td>
                    <td style="height: 350px; weight: 100%" align="left">
                        <asp:Panel ID="pnlMain" runat="server" EnableViewState="False"></asp:Panel>
                        <table id="tblModType256" style="border-bottom: black 1px solid; border-left: black 1px solid; margin: 1px; display: none; border-top: black 1px solid; border-right: black 1px solid"
                            width="99%" border="1">
                            <tr>
                                <td valign="top" colspan="3">
                                    <table id="tblPOADetails" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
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
                                    <input class="inputButton" id="cmdAddPOADetails" onclick="cmdAddPOADetails_onClick('', '')"
                                        type="button" value="+" name="cmdAddPOADetails" runat="server">&nbsp;<input id="hdnPOARefNo" type="hidden" name="hdnRefNo" runat="server">
                                </td>
                                <td>&nbsp;</td>
                                <td></td>
                            </tr>
                            <%--added by kajal for UCC--%>
                                <tr>
                                <td valign="top" colspan="3">
                                    <table id="tblUCCDetails" cellspacing="1" cellpadding="1" width="90%" bgcolor="whitesmoke"
                                        border="0" runat="server">
                                        <tr>
                                            <th>Consent Flag</th>
                                            <th>Exchange ID</th>
                                            <th>Unique Client Code</th>
                                            <th>Segment Code</th>
                                            <th>CM ID</th>
                                            <th>TM Code</th>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top">&nbsp;
                                    <input class="inputButton" id="cmdAddUCCDetails" onclick="cmdAddUCCDetails_onClick()"
                                        type="button" value="+" name="cmdAddUCCDetails" runat="server">&nbsp;<input id="hdnUCCRefNo" type="hidden" name="hdnUCCRefNo" runat="server">
                                </td>
                                <td>&nbsp;</td>
                                <td></td>
                            </tr>
                            <%--end UCC--%>
                        </table>
                        <table id="tblModType128" style="border-bottom: black 1px solid; border-left: black 1px solid; margin: 1px; display: none; border-top: black 1px solid; border-right: black 1px solid"
                            width="99%" border="1">
                            <tr>
                                <td>
                                    <asp:Panel ID="pnlHolderAuthFlag" runat="server" EnableViewState="False"></asp:Panel>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top" colspan="3">
                                    <table id="tblSignatories" cellspacing="1" cellpadding="1" width="80%" bgcolor="whitesmoke"
                                        border="0" runat="server">
                                        <tr>
                                            <th>Reference</th>
                                            <th>Signatory Name</th>
                                            <th>Middle Name</th>
                                            <th>Surname</th>
                                            <th>Category</th>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top">&nbsp;
                                    <input class="inputButton" id="cmdAddSignatory" onclick="cmdAddSignatory_onClick('', '')"
                                        type="button" value="+" name="cmdAddSignatory" runat="server">&nbsp;<input id="hdnRefNo" style="width: 24px; height: 19px" type="hidden" name="hdnRefNo" runat="server">
                                    <input id="hdnSigRefNo" style="width: 24px; height: 19px" type="hidden" size="1" name="hdnSigRefNo"
                                        runat="server">
                                </td>
                                <td></td>
                                <td></td>
                            </tr>
                        </table>
                        <table id="tblModType64" style="border-bottom: black 1px solid; border-left: black 1px solid; margin: 1px; display: none; border-top: black 1px solid; border-right: black 1px solid"
                            width="99%" border="1">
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
                                    <img id="imgClientSign" height="200" alt="Scan Signature " width="200" border="1" runat="server"></td>
                                <td>
                                    <img id="imgPoaSign" height="200" alt="Scan Signature " width="200" border="1" runat="server"></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td style="width: 252px" width="252">
                                    <input class="inputbutton" id="btnScanClientImage" onclick="Signature_onclick('CLIENT');"
                                        type="button" value="Scan " name="btnScanClientImage">
                                    <input class="inputbutton" id="btnAttachClientImage" onclick="SignatureFile_onclick('CLIENT');"
                                        type="button" value="Attach" name="btnAttachClientImage">
                                    <input class="inputbutton" id="cmdDelete" onclick="cmdDelete_OnClick();" type="button"
                                        value="Delete " name="cmdDelete" style="display: none">
                                    <asp:Label ID="lblSigFilePath" runat="server" Width="416px" Font-Size="XX-Small" Font-Bold="True"
                                        ForeColor="Black"></asp:Label></td>
                                <td style="display: none" valign="top">
                                    <input class="inputbutton" id="btnScanPOAImage" onclick="Signature_onclick('POA');" type="button"
                                        value="Scan " name="btnScanPOAImage">
                                    <input class="inputbutton" id="btnAttachPOAImage" onclick="SignatureFile_onclick('POA');"
                                        type="button" value="Attach " name="btnAttachPOAImage">
                                </td>
                            </tr>
                        </table>
                        <div id="div4194304">
                            <table id="tblModType4194304" style="display: none">
                                <tr>
                                    <td>
                                        <table id="tbloldCMIDs" tabindex="2" cellspacing="0" cellpadding="0" width="894" border="0">
                                            <tr>
                                                <td colspan="6">
                                                    <input id="chkoldTrustSupport" type="checkbox" name="chkTrusrSupport" onclick="chkTrustSupport_click('')"
                                                        runat="server" disabled>
                                                    Support Transactions Using Secure Texting(TRUST)
                                                </td>
                                            </tr>
                                            <tr>
                                                <td valign="top" colspan="6">
                                                    <table id="tblOCMIDs" cellspacing="1" cellpadding="1" width="90%" bgcolor="whitesmoke"
                                                        border="0" runat="server" disabled>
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
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <table id="tblnewCMIDs" tabindex="2" cellspacing="0" cellpadding="0" width="894" border="0">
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
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </td>
                </tr>
            </table>

            <table id="tblButtons" cellspacing="0" cellpadding="0" width="100%" runat="server">
                <tr class="clsTabSelected" valign="top">
                    <td id="tdStatusBar" runat="server"></td>
                    <td id="tdButtons" align="right">
                        <input class="InputButton" id="btnPrev" style="width: 80px; height: 20px" accesskey="<"
                            onclick="SetPrevTab()" type="button" value="< Prev">&nbsp;<input class="InputButton" id="btnNext" style="width: 80px; height: 20px" accesskey=">"
                                onclick="SetNextTab()" type="button" value="Next >">&nbsp;<input class="InputButton" id="btnNew" style="width: 80px; height: 20px" accesskey="N"
                                    onclick="return Reload()" type="submit" value="New" name="btnSave" runat="server">&nbsp;<input class="InputButton" id="btnGetToken" style="width: 80px; height: 20px; display: none;" accesskey="T"
                                        type="submit" value="Get Token" name="btnGetToken" runat="server">&nbsp;<input class="InputButton" id="btnGetAadhar" style="width: 80px; height: 20px; display: none;" accesskey="T"
                                            type="submit" value="Get Aadhar" name="btnGetAadhar" runat="server">&nbsp;<input class="InputButton" id="btnSave" style="width: 80px; height: 20px" accesskey="S"
                                                onclick="return ValidateInputForm()" type="submit" value="Save" name="btnSave" runat="server">
                        <input class="InputButton" id="btnAuthorize" style="width: 80px; height: 20px" accesskey="L"
                            onclick="return ValidateInputForm()" type="submit" value="Release" name="btnAuthorize"
                            runat="server">&nbsp;<input class="inputButton" id="cmdSetRejectionReason" style="width: 80px; height: 20px"
                                accesskey="o" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Reason" name="cmdSetRejectionReason"
                                runat="server">
                        <input class="InputButton" id="btnReject" style="width: 80px; height: 20px" accesskey="R"
                            onclick="return btnReject_click()" type="submit" value="Reject" name="btnReject" runat="server">
                        <input class="InputButton" id="btnCancel" style="width: 80px; height: 20px" accesskey="C"
                            onclick="return btnCancel_click()" type="submit" value="Cancel" name="btnCancel" runat="server">
                        <input class="InputButton" id="btnBack" style="width: 80px; display: none; height: 20px"
                            accesskey="B" onclick="return true" type="submit" value="Back" name="btnBack" runat="server">
                    </td>
                </tr>
            </table>
            <div id="DivToggleErros" style="z-index: 102; position: absolute; background-color: gainsboro; display: none; color: #ff0033; top: 5px; left: 550px"
                runat="server">
                <span id="s1" style="cursor: hand" onclick="HideErrors();" runat="server"><u>Hide 
							Messages</u></span>
            </div>
            <div id="divErrors" style="z-index: 102; position: absolute; background-color: gainsboro; display: none; color: #ff0033; top: 18px; left: 550px"
                runat="server">
                </SPAN>
            </div>
        </form>
    </div>
    <div id="categoryDialog" onmouseleave="categoryDialog_onmouseleave();" style="z-index: 100; position: absolute; background-color: gainsboro; visibility: hidden; top: 10px; left: 200px">
        <table id="tblCategory">
            <tr>
                <th>
                    <font color="#00000">Select Category </font>
                </th>
            </tr>
        </table>
    </div>
</body>
</html>
