<%@ Page Language="c#" CodeBehind="frm_ExportOMTDataForRiskManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frm_ExportOMTDataForRiskManagement" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>INST_Activity</title>
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <link href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="css/menu.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <script language="Javascript" src="../core/scripts/util.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script>

        var selectedCC;
        var selectedMarket;

        function getSignatureClientId() {
            return document.all("hdnClientId").value;
        }
        function getInstId() {
            return document.all("hdnInstId").value;
        }
        function getInstCode() {
            return document.all("lstInstructionCode").value;
        }
        function cmdViewWarning_click() {
            //return false;
            if (document.all("hdnHasWarnings").value == "Y") {
                var InstId = document.all("hdnInstId").value;
                var sURL = "InstructionWarnings.aspx?InstId=" + InstId.trim() + "&Token=" + new Date().toUTCString();
                var retVal = window.showModalDialog(sURL);
                if (retVal == null)
                    return false;
            }
        }

        function cmdStatistics_onclick() {
            window.open("../NSDL/frmInstructionStatistics.aspx", "InstructionStatistics", "resizable=yes,scrollbars=yes,titlebar=yes,height=450,width=700,left=0");
        }
        function cmdSearchBranch_onclick() {
            var oArg = null;
            var retVal = window.showModalDialog("./FrameBranchHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtBranchCode").value = retVal.BranchCode;
            }
        }
        function cmdViewSlip_onClick() {

        }
        function getScannedSlipInputs() {
            var tdisp = document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value + '~' + document.all("hdnSlipNo").value;
            return document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value + '~' + document.all("hdnSlipNo").value + '~' + document.all("hdnExecDate").value + '~' + "NSDL";

        }
        function getScannedSlip(InstCode, SlipSeries, SlipNo) {

            document.all("frmScanSign").style.display = "inline";
            document.all("frmScanSign").src = "../NSDL/ViewScannedSlip.aspx?reqId=VIEW_SLIP&INST_CODE=" + InstCode + "&SLIP_SERIES=" + SlipSeries + "&SLIP_NO=" + SlipNo;
        }
        function DisplayOperationResult(sTableContent) {
            sContent = "Operation completed successfully, Following are the details<BR>";
            sTableContent = "<Table border=1>" + sTableContent + "</Table>";
            sContent = sContent + sTableContent;

            var oMsgData = new Object();
            oMsgData.MsgHeader = "";
            oMsgData.MsgDetails = sContent;
            var retVal = window.showModalDialog("frmMessage.htm", oMsgData, "dialogWidth:450px;dialogHeight:200px");
        }

        function DisplayOperationResult1() {
            alert('qqq');
            //var win=window.open("bsb");
            //document.getElementById("trReleaseAllInstXML").style.display="none";
            alert(document.getElementById("hdnLastPage").style.display);
            //  document.getElementById("divResult").style.display="none";
            //alert(document.getElementById("divResultForReleaseAllInst").innerText);
            //alert(document.all("divResultForReleaseAllInst").innerHTML);
            //win.document.write("<FONT size="+'"'+"1"+'"' +">"+ document.all("trReleaseAllInstXML").innerHTML + "</FONT>");
            alert(2);
        }

        function hideShowErrors() {
            document.getElementById("divResultForReleaseAllInst").style.display = "none";
        }

        var bItemModifiable;

        function lstInstructionCode_onchange() {
            if (document.getElementById("lstStatus") != null) {
                document.getElementById("lstStatus").disabled = false;
                document.all("lstDPMStatus").disabled = false;
            }
            var lstElement = document.getElementById("lstInstructionCode")
            var selectedItem = lstElement.value;
            if (document.getElementById("lstDPMStatus") != null) {
                // get dpm status for instruction slected

                if (selectedItem == 'H')
                    selectedItem = 'E'
                var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
                var OptionSize = document.getElementById("lstDPMStatus").options.length - 1;

                var DPId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
                //alert("DPId: "+DPId);

                if ((selectedItem == 'A') || (selectedItem == 'B') || (selectedItem == 'W')) {

                    if (document.all("hdnSetDefaultDates").value == "TRUE") {
                        var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                        document.all("txtEntryOnFrm").value = businessdate;
                        document.all("txtEntryOnTo").value = businessdate;

                        document.all("txtExecDtFrom").value = "dd/mm/yyyy";
                        document.all("txtExecDtTo").value = "dd/mm/yyyy";
                    }
                }
                else {
                    if (document.all("hdnSetDefaultDates").value == "TRUE") {
                        var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                        if (DPId == "IN300214") // kotak-- IN300159
                        {
                            document.all("txtEntryOnFrm").value = "dd/mm/yyyy";
                            document.all("txtEntryOnTo").value = "dd/mm/yyyy";
                            if (document.all("txtExecDtFrom").value == "dd/mm/yyyy") {
                                document.all("txtExecDtFrom").value = businessdate;
                                document.all("txtExecDtTo").value = businessdate;
                            }
                        }
                        else {
                            document.all("txtEntryOnFrm").value = businessdate;
                            document.all("txtEntryOnTo").value = businessdate;
                            document.all("txtExecDtFrom").value = "dd/mm/yyyy";
                            document.all("txtExecDtTo").value = "dd/mm/yyyy";

                        }

                    }
                }

                //alert(document.all("txtEntryOnFrm").value);
                // remove all items 
                for (var i = OptionSize; i > 0; i--)
                    document.getElementById("lstDPMStatus").remove(i);

                if (!objTypesXMLDOM.loadXML(XMLDPM.xml)) {
                    var Err = "XML string incorrect ";
                    alert(Err);
                }
                else {
                    var nodes = objTypesXMLDOM.getElementsByTagName("DPM_STATUS/STATUS");
                    var listsize = document.getElementById("lstDPMStatus").options.length - 1

                    for (var i = 0; i < nodes.length; i++) {
                        if (nodes.item(i).attributes.item(0).text == selectedItem) {
                            if (selectedItem == 'B') {
                                if (nodes.item(i).attributes.item(1).text == '902') {
                                    newoption = document.createElement("OPTION");
                                    newoption.value = nodes.item(i).attributes(2).text;
                                    newoption.text = nodes.item(i).text + " (" + newoption.value + ")";
                                    document.getElementById("lstDPMStatus").add(newoption);
                                }
                            }
                            else {
                                newoption = document.createElement("OPTION");
                                newoption.value = nodes.item(i).attributes(2).text;
                                newoption.text = nodes.item(i).text + " (" + newoption.value + ")";
                                document.getElementById("lstDPMStatus").add(newoption);
                            }

                        }
                        else if ((selectedItem == 'W') && (nodes.item(i).attributes.item(1).text == '900')) {
                            newoption = document.createElement("OPTION");
                            newoption.value = nodes.item(i).attributes(2).text;
                            newoption.text = nodes.item(i).text + " (" + newoption.value + ")";
                            document.getElementById("lstDPMStatus").add(newoption);
                        }

                    }
                }
                if (document.getElementById("lstStatus") != null) {
                    if (document.getElementById("lstStatus").value != '') {
                        document.getElementById("lstDPMStatus").disabled = true;
                    }
                    if (document.getElementById("lstDPMStatus").value != '0') {
                        document.getElementById("lstStatus").disabled = true;
                    }

                }
            }// if not DPM status				

            if ((selectedItem == 'A') || (selectedItem == 'B') || (selectedItem == 'W')) {

                if (document.all("hdnSetDefaultDates").value == "TRUE") {
                    var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    document.all("txtEntryOnFrm").value = businessdate;
                    document.all("txtEntryOnTo").value = businessdate;

                    document.all("txtExecDtFrom").value = "dd/mm/yyyy";
                    document.all("txtExecDtTo").value = "dd/mm/yyyy";
                }
            }

        }


        function cmdReject_onClientClick() {
            var numOfElements;
            var count;
            var bRetValue;

            // get colloection of checked instructions 
            chkCollection = document.getElementsByName("chkRejectInst");
            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked)
                    bRetValue = true;
            }

            // If at least one of the instruction is selected 
            //for the rejection 
            //then 		
            // check for hidden rejection code to check if its set 
            // if not set display required message !
            if (!bRetValue) {


                alert("Please select record(s) to Reject");
                return false;

            }
            else {
                if (document.all("hdnRejectionCode").value == "0") {

                    alert("Please select rejection reason ");
                    return false;
                }
                return true;
            }
        }
        function setStatusCombo() {
            if (document.getElementById("lstStatus") != null) {

                if (document.getElementById("lstStatus").value != "") {

                    document.all("lstDPMStatus").disabled = true;
                    document.all("lstDPMStatus").value = "0";
                }
                else {

                    document.all("lstDPMStatus").disabled = false;
                }
                if (document.all("lstDPMStatus").value != "0") {
                    document.getElementById("lstStatus").disabled = true;
                    document.getElementById("lstStatus").value = "";
                }
                else {
                    document.getElementById("lstStatus").disabled = false;
                }
                if (document.all("lstDPMStatus").value == "0" && document.all("lstStatus").value == "") {
                    document.all("lstDPMStatus").disabled = false;
                    document.getElementById("lstStatus").disabled = false;
                }
                document.all("txthdnInstCode").value = document.all("lstInstructionCode").value;
                document.all("txthdnDpmStatus").value = document.all("lstDPMStatus").value;
            }

        }
        function SelectAllReleaseCheckBoxes(Status) {

            for (var i = 0; i < document.all.length; i++) {
                var ele = document.all(i);
                if (ele.name == "chkStatus") {
                    ele.checked = Status;
                }
            }
        }

        function cmdSearchLocations_onclick() {
            var retVal;
            retVal = window.showModalDialog("../Core/frameLocationHelpList.htm");
            if (retVal != null) {
                document.all("txtLocation").value = retVal.LocationId;
            }
        }
        function SelectAllPendingReleaseCheckBoxes(Status) {
            for (var i = 0; i < document.all.length; i++) {
                var ele = document.all(i);
                if (ele.name == "chkPendingRelease") {
                    ele.checked = Status;
                }
            }
        }

        function SelectAllCancelCheckBoxes(Status) {
            for (var i = 0; i < document.all.length; i++) {
                var ele = document.all(i);
                if (ele.name == "chkCancelInst") {
                    //chkCancelInst_Onclick(ele.title,Status);
                    ele.checked = Status;
                }
            }
        }
        function SelectAllRejectCheckBoxes(Status) {
            for (var i = 0; i < document.all.length; i++) {
                var ele = document.all(i);
                if (ele.name == "chkRejectInst") {
                    ele.checked = Status;
                }
            }
        }


        function GetReasons(inst_code, REJ_REASON_CODE, inst_id) {

            URL = "../nsdl/INST_RejectionReasons.aspx?MODE=Show&InstCode=" + inst_code + "&REASON_CODE=" + REJ_REASON_CODE + "&REJECTION_REASON_SUBTYPE=" + document.all("chk_Rejections" + inst_id).value;
            window.showModalDialog(URL);
        }

        function cmdSetRejectionReason_onclick() {
            var rejectionReasonCode;
            var retVal;
            rejReasonCode = document.all("hdnRejectionCode").value;

            var oArg = new Object();
            oArg.rejReasonCode = rejReasonCode;
            oArg.InstructionCode = document.all("hdnInstructionCode").value;
            var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm", oArg, "dialogWidth:450px;dialogHeight:400px");
            if (retVal == null) {
                if (document.all("hdnRejectionCode").length != 0)
                    document.all("hdnRejectionCode").value = "0";
                return;
            }
            else {
                document.all("hdnRejectionCode").value = retVal;
                return;
            }
        }
        function cmdRelease_OnClick() {
            var numOfElements;
            var count;

            chkCollection = document.getElementsByName("chkStatus");

            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked) {

                    if (document.all("hdnHasWarnings").value == "Y") {
                        var InstId = document.all("hdnInstId").value;
                        var sURL = "InstructionWarnings.aspx?InstId=" + InstId.trim() + "&Token=" + new Date().toUTCString();
                        var retVal = window.showModalDialog(sURL);
                        if (retVal == null)
                            return false;
                    }
                    return true;
                }

            }
            if (document.all("chkReleaseAll").checked == false) {
                alert("Please select record(s) to release ");
                return false;
            }

        }
        function cmdCancel_OnClick() {
            var numOfElements;
            var count;

            chkCollection = document.getElementsByName("chkCancelInst");
            count = chkCollection.length;
            if (count < 0) {
                /*if(document.all("hdnRejectionCode").value == "0")
                {
                    alert ("Please select rejection reason ");		 
                    return false ;
                }*/
            }

            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked)
                    return true;
            }
            alert("Please select record(s) to Cancel");
            return false;
        }

        function cmdCancelReenter_OnClick() {
            if (typeof iCanCount === "undefined") {
                alert("Please select record(s) to Cancel and Reenter");
                return false;
            }

            if (iCanCount != null && iCanCount > 0) {
                alert("Cancel & Reenter option is allowed only for records of type \n[Pending for Double Authorization], \nCurrent selection contains some other type records too. \nPlease de-select them and try again.");
                return false;
            }

            var numOfElements;
            var count;

            chkCollection = document.getElementsByName("chkCancelInst");
            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked)
                    return true;
            }
            alert("Please select record(s) to Cancel and Reenter");
            return false;
        }
        function cmdReleasePending_OnClick() {
            var numOfElements;
            var count;
            chkCollection = document.getElementsByName("chkPendingRelease");
            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked) {
                    if (document.all("hdnHasWarnings").value == "Y") {
                        var InstId = document.all("hdnInstId").value;
                        var sURL = "InstructionWarnings.aspx?InstId=" + InstId.trim() + "&Token=" + new Date().toUTCString();
                        var retVal = window.showModalDialog(sURL);
                        if (retVal == null)
                            return false;
                    }
                    return true;
                }

            }
            alert("Please select record(s) to release ");
            return false;
        }

        function cmdShowFltrPanel_onclick() {
            var oPanel = document.all("pnlFilter");
            if (oPanel.style.display == "none") {
                oPanel.style.display = "inline";
                document.all("hdnPanelDisplay").value = "inline";
                document.all("divResult").style.height = 200;
                document.all("cmdShowFltrPanel").value = "-";
            }
            else {
                oPanel.style.display = "none";
                document.all("hdnPanelDisplay").value = "none";
                document.all("divResult").style.height = 280;
                document.all("cmdShowFltrPanel").value = "+";
            }
        }
        function cmdToggleFilter_Onclick(flag) {
            document.all("hdnFilterFlag").value = flag;
            if (flag == "-") {
                document.all("pnlFilter").style.display = "none"
                document.all("cmdToggleFilter").value = "+";
                document.all("divResult").style.height = "280"
            }
            else {
                document.all("pnlFilter").style.display = "inline"
                document.all("cmdToggleFilter").value = "-";
                document.all("divResult").style.height = "200"
            }
        }
        function cmdSearchUsers_onclick() {
            var sUserId;

            var retVal;
            retVal = window.showModalDialog("../Core/frameUserList.htm");

            if (retVal == null)
                return;

            document.all("txtEntryBy").value = retVal.UserId;
        }
        //function cmdSearchInst_onClick()
        //{
        //var sRetValue = true 
        //var fromDate = document.all("txtEntryOnFrm").value ;
        //var toDate  = document.all("txtEntryOnTo").value ;
        //var FromExecDate = document.all("txtExecDtFrom").value ;
        //var ToExecDate  = document.all("txtExecDtTo").value ;
        //var bBizDateFilters=true; 
        //var bExecDateFilters=true; 

        //var FromInstNo = document.all("txtINstructionIdFrm").value ;
        //var ToInstNo = document.all("txtINstructionIdTo").value ;
        //var bInstNo = true;
        //var FromInstId = document.all("txtInstructionNoFrm").value ;
        //var ToInstId   = document.all("txtInstructionNoTo").value ;
        //var bInstId = true;
        //var SlipSeries = document.all("txtSlipSeris").value ;
        //var FromSlipNo = document.all("txtSlipNoFrm").value ;
        //var ToSlipNo= document.all("txtSlipNoTo").value ;
        //var bSlip = true;
        //var FromClientId = document.all("txtFromClientId").value ;
        //var ToClientId = document.all("txtToClientId").value ;
        //var bClientId = true;

        //if(document.all("lstInstructionCode").value=="")
        //{
        //	alert("Can't Perform Operation,User Don't Have Access To Instructions");
        //	return false;
        //}

        //var errMessage ;	
        //	if (FromInstNo.toString()!= "" )
        //	{		
        //		bInstNo=true;
        //	}
        //	else
        //	{
        //		bInstNo=false;
        //	}
        //	if (ToInstNo.toString()!= "" )
        //	{		
        //		bInstNo=true;
        //	}
        //	else
        //	{
        //		bInstNo=false;
        //	}

        //	if (FromInstId.toString()!= "" )
        //	{		
        //		bInstId=true;
        //	}
        //	else
        //	{
        //		bInstId=false;
        //	}
        //	if (ToInstId.toString()!= "" )
        //	{		
        //		bInstId=true;
        //	}
        //	else
        //	{
        //		bInstId=false;
        //	}

        //	if (FromClientId.toString()!= "" )
        //	{		
        //		bClientId=true;
        //	}
        //	else
        //	{
        //		bClientId=false;
        //	}
        //	if (ToClientId.toString()!= "" )
        //	{		
        //		bClientId=true;
        //	}
        //	else
        //	{
        //		bClientId=false;
        //	}

        //	if (SlipSeries.toString()!= "" )
        //	{		
        //		bSlip=true;
        //	}
        //	else
        //	{
        //		bSlip=false;
        //	}
        //	if (FromSlipNo.toString()!= "" )
        //	{		
        //		bSlip=true;
        //	}
        //	else
        //	{
        //		bSlip=false;
        //	}
        //	if (ToSlipNo.toString()!= "" )
        //	{		
        //		bSlip=true;
        //	}
        //	else
        //	{
        //		bSlip=false;
        //	}
        //	if (fromDate.toString()!= "dd/mm/yyyy" )
        //	{		
        //		if (isDate(fromDate)!=1 )		
        //		{
        //		alert("Incorrect Entry from date ");
        //		return (false);
        //		}
        //	}
        //	else
        //	{
        //		bBizDateFilters=false;
        //	}

        //	if (toDate.toString()!= "dd/mm/yyyy" )
        //	{		
        //		if (isDate(toDate)!=1)		
        //		{
        //		alert("Incorrect Entry to date");
        //		return (false);	
        //		}
        //   }
        //   else
        //   {
        //    bBizDateFilters=false;
        //   }


        //   	if (FromExecDate.toString()!= "dd/mm/yyyy" )
        //	{		
        //		if (isDate(FromExecDate)!=1 )		
        //		{
        //		alert("Incorrect Entry from execution date ");
        //		return (false);
        //		}
        //	}
        //	else
        //	{
        //		bExecDateFilters=false;
        //	}

        //	if (ToExecDate.toString()!= "dd/mm/yyyy" )
        //	{		
        //		if (isDate(ToExecDate)!=1)		
        //		{
        //		alert("Incorrect Entry to execution date");
        //		return (false);	
        //		}
        //   }
        //   else
        //   {
        //    bExecDateFilters=false;
        //   }

        //   if(bBizDateFilters==false && bExecDateFilters==false && bInstNo==false && bInstId==false && bSlip==false && bClientId==false)
        //   {
        //	alert("Please Select Atleast One Search Filter : Inst Id, Inst No, Slip, ClientId, Entry on , Exec Date.");
        //	return (false);
        //   }
        //   var InstCode = document.all("lstInstructionCode").value;
        //   if(bBizDateFilters==false && bExecDateFilters!=false  && (InstCode == 'A' || InstCode == 'B' || InstCode == 'W'))
        //   {
        //	alert("Please enter Entry On Date instead of Execution Date Range");
        //	return (false);
        //   }
        //   if(bBizDateFilters!=false && bExecDateFilters!=false  && (InstCode == 'A' || InstCode == 'B' || InstCode == 'W'))
        //   {
        //	alert("Please enter Only Entry On Date instead of Execution Date Range");
        //	return (false);
        //   }

        //	if(bBizDateFilters)
        //	{		
        //		if(!compareDates(fromDate,toDate))
        //		{
        //		alert("To date must be greater than from date");
        //		return(false);
        //		}

        //		var DateDiff;
        //		DateDiff=getDateDiff(fromDate,toDate);  
        //		if(DateDiff > 7)
        //		{
        //		alert("Date difference can not be greater than 7 days");
        //		return(false);
        //		}
        //	}

        //	if(bExecDateFilters)
        //	{		
        //		if(!compareDates(FromExecDate,ToExecDate))
        //		{
        //		alert("To Execution Date must be greater than From Execution Date");
        //		return(false);
        //		}

        //		var DateDiff;
        //		DateDiff=getDateDiff(FromExecDate,ToExecDate);  
        //		if(DateDiff > 7)
        //		{
        //		alert("Execuction Date difference can not be greater than 7 days");
        //		return(false);
        //		}
        //	}

        //	if(document.all("txtINstructionIdFrm").value =="" && document.all("txtINstructionIdTo").value !="")
        //	{
        //		alert("Missing From Instruction Id.");
        //		return(false);
        //	}

        //	if(document.all("txtINstructionIdFrm").value !="" && document.all("txtINstructionIdTo").value =="")
        //	{
        //		alert("Missing To Instruction Id.");
        //		return(false);
        //	}

        //	if(document.all("txtINstructionIdFrm").value !="" && document.all("txtINstructionIdTo").value !="")
        //	{
        //		if(document.all("txtINstructionIdFrm").value > document.all("txtINstructionIdTo").value !="")
        //		{
        //			alert("From Instruction Id can not be greater than To Instruction Id.");
        //			return(false);
        //		}
        //	}

        //	if(document.all("txtInstructionNoFrm").value =="" && document.all("txtInstructionNoTo").value !="")
        //	{
        //		alert("Missing From Instruction No.");
        //		return(false);
        //	}

        //	if(document.all("txtInstructionNoFrm").value !="" && document.all("txtInstructionNoTo").value =="")
        //	{
        //		alert("Missing To Instruction No.");
        //		return(false);
        //	}

        //	if(document.all("txtInstructionNoFrm").value !="" && document.all("txtInstructionNoTo").value !="")
        //	{
        //		if(document.all("txtInstructionNoFrm").value > document.all("txtInstructionNoTo").value !="")
        //		{
        //			alert("From Instruction No. can not be greater than To Instruction No.");
        //			return(false);
        //		}
        //	}
        //	if(document.all("txtEntryOnFrm").value =="dd/mm/yyyy" && document.all("txtEntryOnTo").value !="dd/mm/yyyy")
        //	{
        //		alert("Enter valid Entry On date.");
        //		return(false);
        //	}
        //	if(document.all("txtEntryOnFrm").value !="dd/mm/yyyy" && document.all("txtEntryOnTo").value =="dd/mm/yyyy")
        //	{
        //		alert("Enter valid Entry On date.");
        //		return(false);
        //	}

        //	if(document.all("txtExecDtFrom").value =="dd/mm/yyyy" && document.all("txtExecDtTo").value !="dd/mm/yyyy")
        //	{
        //		alert("Enter valid Execution date.");
        //		return(false);
        //	}
        //	if(document.all("txtExecDtFrom").value !="dd/mm/yyyy" && document.all("txtExecDtTo").value =="dd/mm/yyyy")
        //	{
        //		alert("Enter valid Execution date.");
        //		return(false);
        //	}

        //	return(true);
        //}
        function cmdClear_onclick() {
            var txtEntryOnFrm = document.all("txtEntryOnFrm");
            var txtEntryOnTo = document.all("txtEntryOnTo");
            var txtSlipSeris = document.all("txtSlipSeris");
            var txtSlipNoFrm = document.all("txtSlipNoFrm");
            var txtSlipNoTo = document.all("txtSlipNoTo");
            var txtFromClientId = document.all("txtFromClientId");
            var txtToClientId = document.all("txtToClientId");
            var txtEntryBy = document.all("txtEntryBy");
            var txtINstructionIdFrm = document.all("txtINstructionIdFrm");
            var txtINstructionIdTo = document.all("txtINstructionIdTo");
            var txtInstructionNoFrm = document.all("txtInstructionNoFrm");
            var txtInstructionNoTo = document.all("txtInstructionNoTo");

            document.all("txtExecDtFrom").value = "dd/mm/yyyy";
            document.all("txtExecDtTo").value = "dd/mm/yyyy";

            txtEntryOnFrm.value = "dd/mm/yyyy";
            txtEntryOnTo.value = "dd/mm/yyyy";
            txtSlipSeris.value = "";
            txtSlipNoFrm.value = "";
            txtSlipNoTo.value = "";
            txtFromClientId.value = "";
            txtToClientId.value = "";
            txtEntryBy.value = "";
            txtINstructionIdFrm.value = "";
            txtINstructionIdTo.value = "";
            txtInstructionNoFrm.value = "";
            txtInstructionNoTo.value = "";
            document.all("lstCcInfo").value = "0";
            document.all("lstMarketType").value = "0";
            document.all("hdnMktType").value = "0";
            document.all("hdnCcid").value = "0";
            document.all("txtSettlementNo").value = "";
            document.all("txtLocation").value = "";
            document.all("txtBranchCode").value = "";
            document.all("lstInstructionCode").value = "E";
        }

        function lstCcInfo_onchange(lstCcInfo, lstMarketType) {
            selectedCC = document.all("lstCcInfo").value;
            document.all("hdnCcid").value = selectedCC;
            CcInfo_onchange(lstCcInfo, lstMarketType);
            lstMarketType_onchange();
        }
        function lstMarketType_onchange() {
            selectedMarket = document.all("lstMarketType").value;
            document.all("hdnMktType").value = selectedMarket;
        }
        function loadCcMarketDetails() {
            CacheCmBpCcDetails();
            populateCcInfo('lstCcInfo', 'lstMarketType');

            if (selectedCC != null) {
                document.all("lstCcInfo").value = selectedCC;
                CcInfo_onchange('lstCcInfo', 'lstMarketType');
            }

            if (selectedMarket != null)
                document.all("lstMarketType").value = selectedMarket;
        }
        function onbodyload() {

            //selectedCC = document.all("hdnCcid").value;
            //selectedMarket = document.all("hdnMktType").value;
            //document.all("lstCcInfo").value = selectedCC;
            document.all("cmdViewSlip").style.visibility = "hidden";
            document.all("cmdToggleFilter").style.visibility = "hidden";
            //document.all("kspoastatus").style.visibility = "hidden";
            //document.all("txtOperation").style.visibility = "hidden";
            document.getElementById("cmdView").style.visibility = "hidden";
            document.getElementById("cmdView1").style.visibility = "hidden";
            document.getElementById("cmdModify").style.visibility = "hidden";
            document.getElementById("cmdRelease").style.visibility = "hidden"; 
            document.getElementById("cmdReleasePending").style.visibility = "hidden";
          
            document.getElementById("cmdSetRejectionReason").style.visibility = "hidden";
            //document.getElementById("cmdViewSlip").style.visibility = "hidden";
            //document.all("trReleaseAllInstXML").style.display="none";
            //try
            //{
            //loadCcMarketDetails();
            //document.all("lstMarketType").value = selectedMarket;
            //}
            //catch(e)
            //{}
            //try
            //{
            //	var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
            //}
            //catch(e)
            //{}

            //try
            //{
            //	if(document.all("hdnSetDefaultDates").value == "TRUE")
            //	{
            //		document.all("txtEntryOnFrm").value = businessdate ;
            //		document.all("txtEntryOnTo").value =businessdate ;

            //		document.all("txtExecDtFrom").value = businessdate ;
            //		document.all("txtExecDtTo").value =businessdate ;
            //	}
            //}
            //catch(e)
            //{ }

               try
            {
            	InitializeMenuArea();
            }
            catch(e)
            {}

            try
            {
            	addhandlers(document.all);
            }
            catch(e)
            {}

            //if(document.all("txthdnDpmStatus").value!="0" && document.all("txthdnDpmStatus").value!="" )
            //	document.all("lstDPMStatus").value=document.all("txthdnDpmStatus").value;

            //try
            //{
            //setStatusCombo();
            //cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
            //lstInstructionCode_onchange();

            //} catch(e)	{}
            //try	{
            //	//CacheInstrSearchResult();
            //} catch()	{}

            //var op_id = "";
            //op_id = document.all("hdnSlipOpMode").value;

            //if(op_id == "Slip")
            //{


            //	document.all("frmScanSign").style.display="inline";
            //	document.all("pnlFilter").style.display="none"
            //	document.all("cmdToggleFilter").value = "+";
            //	document.all("divResult").style.height="280";
            //}
            //else
            //{
            //	document.all("frmScanSign").style.display="none";
            //	cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
            //}
            //if(document.all("hdnSlipOpMode").value == "Slip")
            //{
            //	// getScannedSlip(InstCode,SLIP_SERIES,SLIP_No);
            //}
            //if(op_id == "SlipReconciliation")
            //{
            //	document.all("Table1").style.display="none";
            //	document.all("pnlFilter").style.display="none";
            //	document.all("cmdToggleFilter").style.display="none";
            //	document.all("cmdModify").style.display="none";
            //	document.all("cmdView").style.display="none";
            //	document.all("cmdReleasePending").style.display="none";
            //}
        }

        function HideErrors() {
            var oMsgData = new Object();
            oMsgData.MsgHeader = "";
            oMsgData.MsgDetails = document.all("trReleaseAllInstXML").innerHTML;
            window.showModalDialog("frmMessage.htm", oMsgData, "dialogWidth:500px;dialogHeight:200px");


            	if(document.all("divErrors").style.display=="block")
                {
                document.all("trReleaseAllInstXML").style.display="none";
                document.all("divErrors").style.display="none";
                document.all("divErrors").style.visibility="hidden";
                document.all("s1").innerText="Show Errors";
            	
                }
                else
                {
            	
                document.all("trReleaseAllInstXML").style.display="inline";
            	
                document.all("divErrors").style.display="block";
                document.all("divErrors").style.visibility="visible";
                document.all("s1").innerText="Hide Errors,See Errors Below";
                }
                
        }

        function CancelInst() {
            if (document.all("hdnRejectionCode").value == "0") {
                alert("Please select reason for cancellation.");
                return false;
            }
            chkCollection = document.getElementsByName("chkCancelInst");
            count = chkCollection.length;
            for (i = 0; i < count; i++) {
                if (chkCollection.item(i).checked)
                    return true;
            }
            alert("Please select record(s) to Cancel");
            return false;
        }

        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];


                // numbers  
                if (e.name == "txtSlipNoFrm" ||
                    e.name == "txtSlipNoTo" ||
                    e.name == "txtFromClientId" ||
                    e.name == "txtToClientId") {
                    e.onkeypress = new Function("eventHandler('NUMBER')");
                }

                else if (e.name == "txtLocation" ||
                    e.name == "txtSlipSeris" ||
                    e.name == "txtEntryBy") {
                    e.onkeypress = new Function("eventHandler('FILTER')");
                }

                else if (e.name == "txtInstructionNoFrm" ||
                    e.name == "txtInstructionNoTo") {
                    e.onkeypress = new Function("eventHandler('NUMBER_FILTER')");
                }
                else if (e.name == "txtINstructionIdFrm" ||
                    e.name == "txtINstructionIdTo") {
                    e.onkeypress = new Function("eventHandler('SLIP')");
                }
                else if (e.name == "txtEntryOnFrm" ||
                    e.name == "txtEntryOnTo") {
                    e.onkeydown = new Function("date_onkeydown();");
                }

            }
            return true;
        }
            


    </script>
    <style type="text/css">
        .auto-style1 {
            height: 27px;
        }

        .auto-style2 {
            width: 67px;
            height: 27px;
        }

        .auto-style3 {
            width: 19%;
        }

        .auto-style4 {
            height: 19px;
            width: 19%;
            text-align: left;
        }

        .auto-style5 {
            height: 27px;
            width: 19%;
        }

        .auto-style6 {
            width: 67px;
        }

        .auto-style7 {
            height: 19px;
            width: 67px;
        }

        .auto-style8 {
            width: 19%;
            text-align: left;
        }

        .auto-style9 {
            width: 67px;
            text-align: left;
        }

        .auto-style11 {
            width: 81px;
        }

        .auto-style12 {
            height: 27px;
            text-align: left;
        }
        .auto-style13 {
            height: 29px;
        }
        .auto-style14 {
            width: 19%;
            height: 29px;
        }
        .auto-style15 {
            width: 67px;
            height: 29px;
        }
        .auto-style16 {
            width: 118px;
            height: 29px;
        }
        .auto-style17 {
            margin-bottom: 0px;
        }
    </style>
</head>
<body onload="addhandlers(document.all);onbodyload();">
    <div style="z-index: 101; position: absolute; width: 95%; visibility: visible; top: 10px; left: 50px">
        <form id="INST_Activity" method="post" runat="server">
            <table id="Table1" style="width: 100%" cellspacing="0" cellpadding="0" border="0">
                <tr>
                    <td align="center" colspan="2">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Label ID="lblTitle" runat="server" Width="318px" ForeColor="Blue" Font-Size="X-Small"
                            Font-Bold="True">Risk Management Approval</asp:Label>
                        <asp:Label ID="lblMsg" runat="server" Width="232px" ForeColor="Red" CssClass="auto-style17"></asp:Label></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <input id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server"><input id="hdn" style="width: 16px; height: 19px" type="hidden" size="1" name="hdn" runat="server"><input id="hdnBoStatus" style="width: 16px; height: 19px" type="hidden" size="1" name="hdnBoStatus"
                            runat="server"></td>
                </tr>
            </table>
            <table id="pnlFilter" style="border-bottom: black 1px solid; border-left: black 1px solid; border-top: black 1px solid; border-right: black 1px solid"
                cellspacing="0" cellpadding="0" border="0" runat="server">
                <!-- Table Tunning row -->
                <tr height="1">
                    <td width="9%"></td>
                    <td class="auto-style3">
                        <input id="hdnSlipSeries" style="width: 10px; display: none; height: 19px" size="1" name="hdnSlipSeries"
                            runat="server"><input id="hdnSlipNo" style="width: 10px; display: none; height: 19px" size="1" name="hdnSlipNo"
                                runat="server"><input id="hdnBoStatusForSlip" style="width: 10px; display: none; height: 19px" size="1"
                                    name="hdnSlipNo" runat="server"><input id="hdnSlipOpMode" style="width: 10px; display: none; height: 19px" size="1" name="hdnSlipOpMode"
                                        runat="server"><input id="hdnInstCodeForSlip" style="width: 10px; display: none; height: 19px" size="1"
                                            name="hdnInstCodeForSlip" runat="server"><input id="Text1" style="width: 10px; display: none; height: 19px" size="1" name="hdnInstCodeForSlip"
                                                runat="server"><input id="hdnExecDate" style="width: 10px; display: none; height: 19px" size="1" name="hdnExecDate"
                                                    runat="server"><input id="hdnSlipMode1ForQ" style="width: 10px; display: none; height: 19px" size="1"
                                                        name="hdnSlipMode1ForQ" runat="server">&nbsp;<input id="hdnClientId" style="width: 10px; display: none; height: 19px" size="1" name="hdnClientId"
                                                            runat="server"></td>
                    <td class="auto-style6"></td>
                    <td width="13%"></td>
                    <td style="width: 118px" width="118"></td>
                    <td width="4%"></td>
                    <td width="12%"></td>
                    <td width="12%"></td>
                </tr>
                <!--Tunning row ends  -->
                <tr>
                    <td style="width: 480px; height: 13px" colspan="8">
                        &nbsp;</td>
                </tr>
                <tr>
                    <%--<TD>Location</TD>--%>
                    <td><%--<INPUT class="inputtext" id="txtLocation" style="WIDTH: 112px; HEIGHT: 20px" maxLength="15"
								size="13" name="txtLocation" runat="server">--%>&nbsp;<%--<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server">--%>Operation:</td>
                    <td align="right" class="auto-style8">
                        <input class="inputText" id="txtOperation" style="width: 80px; height: 20px" maxlength="1"
                            size="4" name="txtOperation" runat="server"></td>
                    <td class="auto-style6">Instr Id&nbsp;From&nbsp;</td>
                    <td style="width: 118px">
                        <input class="inputText" id="txtINstructionIdFrm" style="width: 104px; height: 20px" maxlength="14"
                            onchange="CopyTo(this.value,'txtINstructionIdTo')" size="12" name="txtINstructionIdFrm" runat="server">
                    </td>
                    <td>To&nbsp;</td>
                    <td colspan="2">
                        <input class="inputText" id="txtINstructionIdTo" style="width: 104px; height: 20px" maxlength="14"
                            size="12" name="txtINstructionIdTo" runat="server">
                    </td>
                </tr>
                <tr>
                    <%--<TD style="HEIGHT: 19px">Branch</TD>--%>
                    <td style="height: 19px"><%--<INPUT class="inputText" id="txtBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 112px; HEIGHT: 20px"
								maxLength="6" size="13" name="Text1" runat="server">--%>&nbsp;<%--<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server">--%>BO Status:</td>
                    <td align="right" class="auto-style4">
                        <select id="kspoastatus" runat="server" name="kspoastatus" class="auto-style11">
                            <option value="2001">2001</option>
                            <option value="2002">2002</option>
                            <option value="2003">2003</option>
                            <option value="2004">2004</option>

                        </select>&nbsp;&nbsp;</td>
                    <td class="auto-style7">&nbsp;&nbsp;</td>
                    <td style="width: 118px; height: 19px">&nbsp;</td>
                    <td style="height: 19px">&nbsp;</td>
                    <td style="height: 19px" colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <%--<TD>Instruction Code</TD>--%>
                    <td class="auto-style13"><%--<SELECT id="lstInstructionCode" style="WIDTH: 200px" onclick="lstInstructionCode_onchange();"
								name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT>--%></td>
                    <td align="right" class="auto-style14"></td>
                    <td class="auto-style15">Slip No&nbsp;Series</td>
                    <td class="auto-style16">
                        <input class="inputText" id="txtSlipSeris" style="width: 80px; height: 20px" maxlength="8"
                            size="4" name="txtSlipSeris" runat="server"></td>
                    <td class="auto-style13">From&nbsp;
                    </td>
                    <td colspan="2" class="auto-style13">
                        <input class="inputText" id="txtSlipNoFrm" style="width: 72px; height: 20px" maxlength="16"
                            onchange="CopyTo(this.value,'txtSlipNoTo')" size="6" name="txtSlipNoFrm" runat="server"> To&nbsp;
							<input class="inputText" id="txtSlipNoTo" style="width: 74px; height: 20px" maxlength="16"
                                size="7" name="txtSlipNoTo" runat="server"></td>
                </tr>
                <tr>
                    <%--<TD>CC Id</TD>--%><%--<TD colSpan="3"><SELECT id="lstCcInfo" style="WIDTH: 272px" onchange="lstCcInfo_onchange(this.id,'lstMarketType')"
								name="lstCcInfo" runat="server">
								<OPTION value="0" selected>- Select CC Details -</OPTION>
							</SELECT></TD>--%><%--	<TD style="WIDTH: 118px">Market Type</TD>--%>
                    <td colspan="3"><%--<SELECT id="lstMarketType" style="WIDTH: 192px" onchange=" lstMarketType_onchange()" name="lstMarketType"
								runat="server">
								<OPTION value="0" selected>--Select Market Type---</OPTION>
							</SELECT>--%></td>
                </tr>
                <tr>
                    <%--<TD>Settl No</TD>--%><%--<TD><INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="7"
								size="8" name="txtSettlementNo" runat="server" WIDTH="133" Height="20"><INPUT id="hdnBoStatusForModifyView" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnBoStatusForModifyView" runat="server">&nbsp;<INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 12px; DISPLAY: none; HEIGHT: 12px"
								maxLength="2" size="1" name="txtSchemeCode" runat="server"></TD>--%>
                    <td valign="top" class="auto-style12">&nbsp;</td>
                    <td valign="top" align="left" class="auto-style5">&nbsp;&nbsp;&nbsp;</td>
                    <td valign="top" class="auto-style2">&nbsp;Client Id From</td>
                    <td valign="top" align="left" class="auto-style1">
                        <input class="inputText" id="txtFromClientId" style="width: 80px; height: 20px" maxlength="8"
                            onchange="CopyTo(this.value,'txtToClientId')" name="txtFromClientId" runat="server"></td>
                    <td valign="top" align="left" class="auto-style1">To</td>
                    <td valign="top" align="right" class="auto-style1">
                        <input class="inputText" id="txtToClientId" style="width: 80px; height: 20px" maxlength="8"
                            name="txtToClientId" runat="server"></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style3">&nbsp;<%--<INPUT class="InputButton" id="cmdSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								type="button" size="50" value="...">--%></td>
                    <td valign="top" class="auto-style9">Entry On&nbsp;From</td>
                    <td valign="top" align="left">
                        <input class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="width: 80px; height: 20px"
                            maxlength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm" runat="server"></td>
                    <td style="width: 118px" valign="top">To</td>
                    <td valign="top" align="left">
                        <input class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="width: 80px; height: 20px"
                            maxlength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server"></td>
                    <td valign="top" align="left">&nbsp;
                    </td>
                    <td valign="top" align="right">&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td class="auto-style3"><%--<asp:dropdownlist id=lstStatus runat="server" Width="200px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
							</asp:dropdownlist>--%></td>
                    <td valign="top" class="auto-style9">Exec Date From</td>
                    <td valign="top" align="left"><font color="red">
                        <input class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="width: 80px; height: 20px"
                            maxlength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtExecDtFrom" runat="server"></font></td>
                    <td style="width: 118px" valign="top" align="left">To</td>
                    <td valign="top" align="left"><font color="red">
                        <input class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="width: 80px; height: 20px"
                            maxlength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server"></font></td>
                    <td valign="top" align="left">&nbsp;</td>
                    <td valign="top" align="right"></td>
                </tr>
                <tr>
                    <%--<TD><asp:label id="lblDpmStatus" runat="server">DPM Status</asp:label></TD>--%>
                    <td class="auto-style3"><%--<SELECT id="lstDPMStatus" style="WIDTH: 200px" onchange="setStatusCombo();" name="lstDPMStatus"
								runat="server">
								<OPTION value="0" selected>--Select DPM Status--</OPTION>
							</SELECT>--%></td>
                    <%--<TD vAlign="top" align="right" class="auto-style6"></TD>
						<TD vAlign="top" align="left">&nbsp;</TD>--%>
                    <%--<TD vAlign="top" align="left" colSpan="4">--%><%--<INPUT id="optFormat1" type="radio" value="Radio1" name="RadioGroup" runat="server">
							Wrapped&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="optFormat2" type="radio" value="Radio2" name="RadioGroup" runat="server">
							Single 
							Line&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp; <INPUT id="optFormat3" type="radio" value="Radio3" name="RadioGroup" runat="server">Slipwise 
							</SPAN></TD>--%>
                    <td valign="top" align="right"></td>
                </tr>
                <tr>
                    <td>
                        <%--<asp:Label ID="lblInstSource" Runat="server">Instruction Source</asp:Label>--%>
                    </td>
                    <td valign="top" align="left" class="auto-style3">
                        <%--<select id="ddlInstSource" runat="server">
								<option value="All" selected>All</option>
								<option value="NonDigi">Dematrix Web</option>
								<option value="Digisign">Digisign Electronic Import</option>
							</select>--%>
                    </td>
                    <td valign="top" class="auto-style9">Entry By</td>
                    <td valign="top" align="left">
                        <input class="inputText" id="txtEntryBy" style="width: 112px; height: 20px" size="13" name="txtEntryBy"
                            runat="server"></td>
                    <td valign="top" align="left">
                        <%--<select id="ddlReason" runat="server" name="ddlReason">
								<option value="All" selected>All</option>
								<option value="83">High Value Intructions</option>
								<option value="77">Dormant Client Instructions</option>
								<option value="80">Outstanding Balance warning</option>
                                <option value="307">Rejected by DigiSign</option>
                                <option value="85">5 or More ISIN transferred</option>
							</select>--%>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td class="auto-style3"></td>
                    <td valign="top" colspan="2">
                        &nbsp;</td>
                    <td valign="top" align="right" colspan="4">
                        <input class="inputbutton" id="cmdExport" style="width: 80px; height: 20px" onclick="cmdViewSlip_onClick();"
                            type="button" value="Export" name="cmdExport" runat="server">
                        <%--<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onclick();" type="button" value="Clear" name="cmdClear">--%><%--<INPUT class="inputButton" id="cmdStatistics" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdStatistics_onclick();"
								type="button" value="Statistics" name="cmdStatistics">--%>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td class="auto-style3"></td>
                    <td style="width: 432px" colspan="3">
                        <input id="hdnLastPage" style="width: 16px; height: 19px" type="hidden" size="1" name="Hidden1"
                            runat="server">
                        <input id="hdnRejectionCode" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                            name="hdnRejectionCode" runat="server">
                        <input id="hdnCommand" style="width: 8px; height: 19px" type="hidden" size="1" name="hdnCommand"
                            runat="server">
                        <input id="hdnInstructionCode" style="width: 16px; height: 19px" type="hidden" size="1"
                            name="hdnInstructionCode" runat="server">
                        <input id="hdnCcid" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                            name="hdnCcid" runat="server">
                        <input id="hdnMktType" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                            name="hdnMktType" runat="server"><input id="hdnInstId" style="width: 8px; height: 19px" type="hidden" size="1" name="hdnInstId"
                                runat="server">
                        <input id="hdnLastModifiedOn" style="width: 8px; height: 19px" type="hidden" size="1" name="Hidden1"
                            runat="server">
                        <input id="txthdnDpmStatus" style="width: 10px; display: none; height: 19px" size="1" name="txthdnDpmStatus"
                            runat="server">
                        <input id="hdnSelectedItem" style="width: 8px; height: 19px" type="hidden" size="1" name="Hidden1"
                            runat="server">
                        <input id="txthdnInstCode" style="width: 10px; display: none; height: 19px" size="1" name="txthdnInstCode"
                            runat="server">
                        <input id="hdnCurrentPage" style="width: 8px; height: 19px" type="hidden" size="1" name="Hidden1"
                            runat="server">
                        <input id="hdnNumberOfRecords" style="width: 8px; height: 19px" type="hidden" size="1"
                            name="hdnNumberOfRecords" runat="server"><input id="hdnSetDefaultDates" style="width: 8px; height: 19px" type="hidden" size="1"
                                name="hdnSetDefaultDates" runat="server"><input id="Hidden1" style="width: 8px; height: 19px" type="hidden" size="1" name="Hidden1"
                                    runat="server"><input id="hdnHasWarnings" style="width: 8px; height: 19px" type="hidden" size="1" name="hdnHasWarnings"
                                        runat="server"></td>
                    <td valign="top" align="right" colspan="3"></td>
                </tr>
            </table>
            <table id="pnlResultDisplay" width="100%">
                <tr>
                    <td valign="top" nowrap align="left">
                        <input class="InputButton" id="cmdToggleFilter" style="width: 20px; height: 20px" accesskey="-"
                            onclick="cmdToggleFilter_Onclick(this.value)" type="button" value="-" name="cmdSchemeSearch"><asp:Button ID="cmdModify" AccessKey="M" runat="server" Width="80px" Height="20px" Enabled="true"
                                Text="Modify" CssClass="inputButton"></asp:Button><asp:Button ID="cmdView1" AccessKey="V" runat="server" Width="80px" Height="20px" Enabled="true"
                                    Text="View" CssClass="inputButton" OnClick="cmdView1_Click"></asp:Button><asp:Button ID="cmdRelease" runat="server" Width="80px" Height="20px" Text="Release" CssClass="inputButton"></asp:Button><asp:Button ID="cmdReleaseAll11" runat="server" Width="80px" Height="20px" Text="Release All"
                                        CssClass="inputButton" Visible="False"></asp:Button><asp:Button ID="cmdReleasePending" runat="server" Width="80px" Height="20px" Text="Second Release "
                                            CssClass="inputButton"></asp:Button><%--<asp:button id="cmdReject" runat="server" Width="80px" Height="20px" Text="Reject" CssClass="inputButton"></asp:button>--%><%--<asp:button id="cmdCancelInst" runat="server" Width="80px" Height="20px" Text="Cancel" CssClass="inputButton">--%>
                        <%--</asp:button>--%><input class="inputButton" id="cmdSetRejectionReason" style="width: 80px; height: 20px"
                            onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><input class="inputbutton" id="cmdViewSlip" style="width: 80px; height: 20px" onclick="cmdViewSlip_onClick();"
                                type="button" value="View Slip" name="cmdViewSlip" runat="server"><input class="inputButton" id="CmdViewWarnings" style="width: 80px; display: none; height: 20px"
                                    onclick="cmdViewWarning_click();" type="button" value="Warning" name="CmdViewWarnings" runat="server"><input class="inputButton" id="cmdView" style="width: 80px; height: 20px" accesskey="E"
                                        onclick="return cmdSearchInst_onClick()" type="submit" value="Search" name="cmdSearchInst" runat="server"></td>
                    <td align="left">
                        <asp:Label ID="lblReleaseAll" Style="display: none" runat="server">ReleaseAll</asp:Label><input id="chkReleaseAll" style="display: none" tabindex="25" type="checkbox" name="chkReleaseAll"
                            runat="server" width="68"></td>
                    <td valign="top" align="right" width="50%">&nbsp;</td>
                </tr>
                <tr>
                    <td valign="top" nowrap align="left">
                        <table>
                            <tr>
                                <td>
                                    <input class="inputButton" id="cmdFirst" style="width: 20px; display: none; height: 20px"
                                        disabled type="button" value="<<" name="cmdFirst" runat="server"><input class="inputButton" id="cmdPrev" style="width: 20px; display: none; height: 20px"
                                            disabled type="button" value="<" name="cmdFirst" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>
                                    <asp:Label ID="lblPageDetails" runat="server" Width="130px"></asp:Label></td>
                                <td>
                                    <input class="inputButton" id="cmdNext" style="width: 20px; display: none; height: 20px"
                                        disabled type="button" value=">" name="cmdNext" runat="server"><input class="inputButton" id="cmdLast" style="width: 20px; display: none; height: 20px"
                                            disabled type="button" value=">>" name="cmdLast" runat="server">
                                </td>
                                <td>
                                    <asp:Label ID="lblTotalRecords" runat="server" Width="144px"></asp:Label></td>
                                <td></td>
                            </tr>
                        </table>
                    </td>
                    <td></td>
                    <td valign="top" align="right" width="50%"></td>
                </tr>
                <tr id="trInstSearchXML">
                    <td colspan="3">
                        <!--style="OVERFLOW: auto; WIDTH: 720px; HEIGHT: 210px"-->
                        <div id="divResult" style="width: 100%; height: 510px">
                            <asp:Xml ID="XmlInstructionLookup" runat="server"></asp:Xml></div>
                    </td>
                </tr>
                <tr id="trReleaseAllInstXML">
                    <td colspan="3">
                        <div id="divResultForReleaseAllInst" style="height: 210px">
                            <asp:Xml ID="XmlReleaseAllInst" runat="server" TransformSource="css/ReleaseAllInstruction.xslt"></asp:Xml></div>
                    </td>
                </tr>
            </table>
            <div id="DivToggleErros" style="z-index: 102; position: absolute; background-color: gainsboro; display: none; color: #ff0033; top: 5px; left: 550px"
                runat="server">
                <span id="s1" style="cursor: hand" onclick="HideErrors();" runat="server"><u>Show 
							Errors</u></span>
            </div>
            <div id="divErrors" style="z-index: 102; position: absolute; background-color: gainsboro; display: none; color: #ff0033; top: 18px; left: 550px"
                runat="server">
                </SPAN>
            </div>
            <table>
                <tr>
                    <td colspan="3">
                        <iframe id="frmScanSign" style="width: 105.4%; height: 291px"></iframe>
                    </td>
                </tr>
            </table>
        </form>
    </div>
    <input id="hdnHelpFileName" style="z-index: 102; position: absolute; width: 105px; height: 19px; top: 8px; left: 8px"
        type="hidden" size="12" value="../NSDL/Help/1033/help_InstructionSearch.htm" name="hdnHelpFileName">
</body>
</html>
