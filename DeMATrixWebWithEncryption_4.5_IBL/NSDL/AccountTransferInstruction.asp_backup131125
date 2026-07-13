<%@ Page language="c#" Codebehind="AccountTransferInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.AccountTransferInstruction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>AccountTransferInstruction</title>
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
  </HEAD>
	<BODY onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		&nbsp;
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<%--<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>--%>
        <script language="javascript" src="../Core/Scripts/util.js"></script>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT> 

            var InstrNode;
            var selectedCC;
            var selectedMarket;
            var price;
            var MarketFlag;
            var AcctTypeFlag = "All";
            var remarkRequiredFlag = "";
            function cmdViewSlip_onClick() {

            }
            function getScannedSlipInputs() {

                //alert("inside account transfer form.");
                //var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
                //alert("values returning is: "+tdisp);
                //return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
                //alert("txtSlipSeries"+document.all("txtSlipSeries").value);
                //alert("txtSlipNo"+document.all("txtSlipNo").value);
                var instCode;
                if (document.all("optDelivery").checked == true)
                    instCode = "E";
                else
                    instCode = "P";


                var retStr = instCode + '~' + document.all("txtSlipSeries").value + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";

                return retStr;

            }

            /*function getScannedSlip(InstCode,SlipSeries,SlipNo)
            {
                alert("Jigar");
                //alert("INST_Search\getScannedSlip()");
                //alert("InstCode"+InstCode);
                //alert("SlipSeries"+SlipSeries);
                //alert("SlipNo"+SlipNo);
                document.all("frmScanSign").src="../NSDL/ViewScannedSlip.aspx?reqId=VIEW_SLIP&INST_CODE="+InstCode +"&SLIP_SERIES="+SlipSeries +"&SLIP_NO=" + SlipNo;
    
            }
            */
            function ReleaseInst() {
                //alert(121212);
                //Added on 10-May
                //alert("hdnHasWarnings:"+document.all("hdnHasWarnings").value );
                if (document.all("hdnHasWarnings").value == "Y") {

                    //var oArg = new Object();
                    //oArg.InstId = document.all("hdnInstId").value;

                    var InstId = document.all("txtInstId").value;

                    //alert("inside Inst Search hdnInstId: "+document.all("hdnInstId").value);

                    //var retVal = window.showModalDialog("./InstructionWarnings.aspx",oArg);			
                    var sURL = "InstructionWarnings.aspx?InstId=" + InstId.trim() + "&Token=" + new Date().toUTCString();
                    //window.showModalDialog("./InstructionWarnings.aspx",oArg);
                    //alert("sURL"+sURL);
                    //window.showModalDialog(sURL);
                    var retVal = window.showModalDialog(sURL);
                    //alert("retVal :"+retVal );
                    if (retVal != null) {

                        try {
                            var InstId = document.all("txtInstId").value;
                            var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
                            var sInstId = "";
                            sInstId = InstId + '$' + ClientTimeStamp;

                            var InstCode;

                            if (document.all("optDelivery").checked == true)
                                InstCode = "E";
                            else
                                InstCode = "P";

                            //alert("sInstId: "+sInstId);
                            //alert("InstCode:"+InstCode);


                            var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")
                            var sURL = "INST_Search.aspx?OP_ID=Release&InstCode=" + InstCode.trim() + "&sInstId=" + sInstId.trim();
                            //alert("sURL: "+sURL)
                            objHTTP.Open('POST', sURL, false)
                            objHTTP.Send()
                            var szReply = objHTTP.ResponseText;
                            if (objHTTP.status != 200) {
                                //failure
                                szReply = "";
                                alert("Error in Processing Request. Status Code " + objHTTP.status);
                                return null;
                            }
                            var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                            if (!objXmlDom.loadXML(szReply)) {
                                var sErr = "Response String is not valid";
                                alert(sErr);
                                return null;
                            }

                            var nodeResType = objXmlDom.getElementsByTagName("RES/RELEASE");
                            var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
                            var msg = nodeResType.item(0).text;
                            var code = nodeResCode.item(0).text;
                            alert(msg);
                            if (code == 0 || code == 1) {

                                return cmdNext_Click();

                                //return true;
                            }
                            else {
                                return false;
                            }

                        }
                        catch (e) {
                            return false;
                        }
                    } // RetVal not null end
                    else {
                        return false;
                    }
                }	// End of IF(document.all("hdnHasWarnings").value == "Y") 
                else {
                    try {
                        var InstId = document.all("txtInstId").value;
                        var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
                        var sInstId = "";
                        sInstId = InstId + '$' + ClientTimeStamp;

                        var InstCode;

                        if (document.all("optDelivery").checked == true)
                            InstCode = "E";
                        else
                            InstCode = "P";

                        //alert("sInstId: "+sInstId);
                        //alert("InstCode:"+InstCode);


                        var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")
                        var sURL = "INST_Search.aspx?OP_ID=Release&InstCode=" + InstCode.trim() + "&sInstId=" + sInstId.trim();
                        //alert("sURL: "+sURL)
                        objHTTP.Open('POST', sURL, false)
                        objHTTP.Send()
                        var szReply = objHTTP.ResponseText;
                        //alert(szReply);
                        if (objHTTP.status != 200) {
                            //failure
                            szReply = "";
                            alert("Error in Processing Request. Status Code " + objHTTP.status);
                            return null;
                        }
                        var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                        if (!objXmlDom.loadXML(szReply)) {
                            var sErr = "Response String is not valid";
                            alert(sErr);
                            return null;
                        }

                        var nodeResType = objXmlDom.getElementsByTagName("RES/RELEASE");
                        var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
                        var msg = nodeResType.item(0).text;
                        var code = nodeResCode.item(0).text;
                        alert(msg);
                        if (code == 0 || code == 1) {

                            return cmdNext_Click();

                            //return true;
                        }
                        else {
                            return false;
                        }

                    }
                    catch (e) {
                        return false;
                    }
                }
            }
            /* commnted on 08-05
            function ReleaseInst()
            {
              try
              {
                var InstId =  document.all("txtInstId").value;
                var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
                var InstCode;
        	
                if(document.all("optDelivery").checked==true)
                    InstCode="E";
                else
                    InstCode="P";
                    var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
                    var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
                    objHTTP.Open('POST',sURL,false)
                    objHTTP.Send()
                    var szReply = objHTTP.ResponseText;			
                    if (objHTTP.status != 200)
                    {
                        //failure
                        szReply = "";
                        alert("Error in Processing Request. Status Code " + objHTTP.status);
                        return null;
                    }
                    var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                    if (!objXmlDom.loadXML(szReply))
                    {
                        var sErr = "Response String is not valid" ;
                        alert(sErr);		
                        return null;
                    }
        
                    var nodeResType = objXmlDom.getElementsByTagName("RES/RELEASE");
                    var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
                    var msg = nodeResType.item(0).text;
                    var code = nodeResCode.item(0).text;
                    alert(msg);
                    if(code==0||code==1)
                    {
                    	
                        return cmdNext_Click();
                    	
                        //return true;
                    }
                    else
                    {
                        return false;
                    }
                    	
             }
             catch(e)
             {
                return false;
             }
           }*/
            /* function cmdReject_onClientClick()	
              {	
                  if(document.all("hdnRejectionCode").value == "0")
                  {
                      alert ("Please select rejection reason ");		 
                      return false ;
                  }				
                  return true ;
              }	
              */
            function cmdSetRejectionReason_onclick() {
                var rejectionReasonCode;
                var retVal;
                var currInstId = document.all("txtInstId").value;
                //var instCode = currInstId.substring(0,1);
                //alert("Inst Code Is:"+instCode);
                var instCode;
                if (document.all("optDelivery").checked == true)
                    instCode = "E";
                else
                    instCode = "P";

                rejReasonCode = document.all("hdnRejectionCode").value;


                var oArg = new Object();
                oArg.rejReasonCode = rejReasonCode;
                oArg.InstructionCode = instCode;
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
            function CancelInst() {

                try {


                    var InstId = document.all("txtInstId").value;
                    //var RejReasonCode= document.all("hdnRejectionCode").value;
                    //var RejReasonCode=16;
                    if (document.all("hdnRejectionCode").value == "0") {
                        alert("Please select rejection reason ");
                        return false;
                    }
                    var RejReasonCode = document.all("hdnRejectionCode").value;

                    var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
                    var InstCode;

                    if (document.all("optDelivery").checked == true)
                        InstCode = "E";
                    else
                        InstCode = "P";
                    var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");

                    var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode=" + InstCode.trim() + "&InstId=" + InstId.trim() + "&ClientTime=" + ClientTimeStamp + "&RejReasonCode=" + RejReasonCode;
                    objHTTP.Open('POST', sURL, false);
                    objHTTP.Send();
                    var szReply = objHTTP.ResponseText;

                    if (objHTTP.status != 200) {
                        //failure
                        szReply = "";
                        alert("Error in Processing Request. Status Code " + objHTTP.status);
                        return null;
                    }
                    var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                    if (!objXmlDom.loadXML(szReply)) {
                        var sErr = "Response String is not valid";
                        alert(sErr);
                        return null;
                    }

                    var nodeResType = objXmlDom.getElementsByTagName("RES/CANCEL");
                    var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
                    var msg = nodeResType.item(0).text;
                    var code = nodeResCode.item(0).text;
                    alert(msg);
                    if (code == 0 || code == 1) {
                        return cmdNext_Click();
                        //return true;
                    }
                    else {

                        return false;
                    }

                }
                catch (e) {

                    return false;
                }
            }

            function RejectInst() {

                try {

                    var InstId = document.all("txtInstId").value;
                    //var RejReasonCode= document.all("hdnRejectionCode").value;
                    //var RejReasonCode=16;
                    if (document.all("hdnRejectionCode").value == "0") {
                        alert("Please select rejection reason ");
                        return false;
                    }
                    var RejReasonCode = document.all("hdnRejectionCode").value;

                    var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
                    var InstCode;

                    if (document.all("optDelivery").checked == true)
                        InstCode = "E";
                    else
                        InstCode = "P";
                    var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");

                    var sURL = "INST_Search.aspx?OP_ID=Reject&InstCode=" + InstCode.trim() + "&InstId=" + InstId.trim() + "&ClientTime=" + ClientTimeStamp + "&RejReasonCode=" + RejReasonCode;
                    objHTTP.Open('POST', sURL, false)
                    objHTTP.Send()
                    var szReply = objHTTP.ResponseText;
                    if (objHTTP.status != 200) {
                        //failure
                        szReply = "";
                        alert("Error in Processing Request. Status Code " + objHTTP.status);
                        return null;
                    }
                    var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                    if (!objXmlDom.loadXML(szReply)) {
                        var sErr = "Response String is not valid";
                        alert(sErr);
                        return null;
                    }

                    var nodeResType = objXmlDom.getElementsByTagName("RES/REJECT");
                    var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
                    var msg = nodeResType.item(0).text;
                    var code = nodeResCode.item(0).text;
                    alert(msg);
                    if (code == 0 || code == 1) {

                        return cmdNext_Click();

                        //return true;
                    }
                    else {

                        return false;
                    }

                }
                catch (e) {

                    return false;
                }
            }

            function ShowErrorForNoNextRecord() {
            }
            function cmdNext_Click() {
                try {
                    var IncrementalId = "";
                    var BranchCode = "";
                    var InstCategory = "";
                    IncrementalId = document.all("txtSearchInstIdNumeric").value;
                    BranchCode = document.all("txtSearchBranchCode").value;
                    InstCategory = document.all("txtSearchInstCategory").value;

                    if ((InstCategory != "") && (IncrementalId != "") && (BranchCode != "")) {

                        document.all("hdnNextInstId").value = InstCategory + "" + document.all("txtSearchInstType").value + "" + BranchCode + "" + IncrementalId;
                    }
                    else {

                        var currInstId = document.all("txtInstId").value;

                        try {
                            InstrNode = NavigateCachedInstructions(currInstId, 'N', null);
                            document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text;

                        }
                        catch (e) {
                            var ShowNextInstCriteria = getKeyValueSetting('ShowNextInstCriteria', 'NSDL');
                            if (ShowNextInstCriteria == "cache" || ShowNextInstCriteria == "Cache" || ShowNextInstCriteria == "CACHE") {
                                document.all("hdnNextInstId").value = currInstId;
                                alert("No records to display");
                                return true;
                            }

                            var newInstId = currInstId.substring(0, 7);
                            var newIncrementalNo = currInstId.substring(7, 14);
                            newIncrementalNo = (newIncrementalNo * 1) + (1 * 1);
                            //alert(newIncrementalNo);
                            //alert(newInstId);

                            newIncrementalNo = newIncrementalNo + '';
                            var len1 = newIncrementalNo.length;
                            var zeros = '0000000';
                            newIncrementalNo = zeros.substring(0, 7 - len1) + '' + newIncrementalNo;
                            newInstId = newInstId + '' + newIncrementalNo;

                            document.all("hdnNextInstId").value = newInstId;
                        }
                        //PopulateDtlsFromCache(InstrNode);
                    }

                    return true;

                }
                catch (e) {
                    document.all("hdnNextInstId").value = "-1";
                    alert("No records to display");
                    return false;
                }

            }
            function cmdPrev_Click() {
                try {
                    var currInstId = document.all("txtInstId").value;
                    try {
                        InstrNode = NavigateCachedInstructions(currInstId, 'P', null);
                        document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text;
                    }

                    catch (e) {
                        /*var newInstId = currInstId.substring(0,7);
                        var newIncrementalNo = currInstId.substring(7,14);
                        newIncrementalNo = (newIncrementalNo * 1) - (1* 1) ;
                        //alert(newIncrementalNo);
                        //alert(newInstId);
                        newIncrementalNo = newIncrementalNo + '';
                        var len1 = newIncrementalNo.length;
                        var zeros = '0000000';
                        newIncrementalNo =zeros.substring(0,7-len1) + ''+ newIncrementalNo ;
                        newInstId = newInstId + '' +newIncrementalNo ; 
                        document.all("hdnNextInstId").value =newInstId;*/
                        document.all("hdnNextInstId").value = "-1";
                        alert("No records to display");
                        return false;

                    }

                    return true;
                }
                catch (e) {
                    document.all("hdnNextInstId").value = "-1";
                    alert("No records to display");
                    return false;
                }
            }

            function PopulateDetailsFromCache(InstrNode) {
                if (InstrNode != null) {

                    //alert(InstrNode.xml);
                    try {
                        document.all("txtBusinessDate").value = changeDateFormat(InstrNode.selectSingleNode("BUSINESS_DATE").text, 'DD/MM/YYYY');
                    } catch (e) { }
                    try {
                        document.all("txtInstId").value = InstrNode.selectSingleNode("INST_ID").text;
                    } catch (e) { }
                    try {
                        document.all("txtSlipSeries").value = InstrNode.selectSingleNode("SLIP_SERIES").text;
                    } catch (e) { }
                    try {
                        document.all("txtSlipNo").value = InstrNode.selectSingleNode("SLIP_NO").text;
                    } catch (e) { }
                    try {
                        document.all("txtSlipSerialNo").value = InstrNode.selectSingleNode("SLIP_SR_NO").text;
                    } catch (e) { }
                    try {
                        document.all("txtSourceClientId").value = InstrNode.selectSingleNode("CLIENT_ID").text;
                    } catch (e) { }
                    try {
                        document.all("txtSourceClientName").value = InstrNode.selectSingleNode("FIRST_HOLDER_NAME").text;
                    } catch (e) { }
                    try {
                        document.all("txtISINNo").value = InstrNode.selectSingleNode("ISIN").text;
                    } catch (e) { }
                    try {
                        document.all("txtISINShortName").value = InstrNode.selectSingleNode("ISIN_NAME").text;
                    } catch (e) { }
                    try {
                        document.all("txtQuantity").value = InstrNode.selectSingleNode("QUANTITY").text;
                    } catch (e) { }
                    try {
                        document.all("txtInstrStatus").value = InstrNode.selectSingleNode("BO_STATUS_DESCRIPTION").text;
                    } catch (e) { }
                    try {
                        document.all("txtExecutionDate").value = changeDateFormat(InstrNode.selectSingleNode("EXECUTION_DATE").text, 'DD/MM/YYYY');
                    } catch (e) { }
                    try {
                        document.all("txtRemarks").value = InstrNode.selectSingleNode("REMARKS").text;
                    } catch (e) { }
                    try {
                        document.all("lblDeadLineDate").innerText = InstrNode.selectSingleNode("CC_NSDL_DEADLINE_TIME").text;
                    } catch (e) { }
                    //alert(1);
                    try {
                        if (InstrNode.selectSingleNode("CAN_RELEASE").text == "Y")
                            document.all("cmdRelease").disabled = false;
                        else
                            document.all("cmdRelease").disabled = "disabled";
                    } catch (e) { }

                    try {
                        if (InstrNode.selectSingleNode("CAN_MODIFY").text == "Y")
                            document.all("cmdSaveAcTransferDetails").disabled = false;
                        else
                            document.all("cmdSaveAcTransferDetails").disabled = "disabled";
                    } catch (e) { }

                    try {
                        if (InstrNode.selectSingleNode("IS_BILLABLE").text == "Y")
                            document.all("chkBillable").checked = true;
                        else
                            document.all("chkBillable").checked = false;
                    }
                    catch (e) { }

                    var Mkt = InstrNode.selectSingleNode("OTHER_DETAILS_1/Mkt").text;

                    if (Mkt == 'ON') {
                        ShowMktTab();
                        document.all("optMkt").checked = true;
                        var ToCmBPId = "";
                        var ToClientId = "";
                        try {
                            ToCmBPId = InstrNode.selectSingleNode("OTHER_DETAILS_1/ToCmBPId").text;
                            ToClientId = "";
                            ClearDescription('txtTargetClientName');
                        }
                        catch (e) {
                            ToCmBPId = "";
                            ClearDescription('txtCMBPName');
                            ToClientId = InstrNode.selectSingleNode("OTHER_DETAILS_1/ToClientId").text;
                        }
                        try {
                            if (ToCmBPId != "" && ToCmBPId != "IN") {
                                document.all("txtCMBPId").value = ToCmBPId;
                                document.all("txtTargetClientId").value = "";
                                txtCMBPId_onchange();
                                ClearDescription('txtCMBPName');
                                setCmBpCcId(ToCmBPId);
                            }
                            else {
                                document.all("txtTargetClientId").value = ToClientId;
                                document.all("txtCMBPId").value = "IN";
                            }
                            document.all("txtSettlementNo").value = InstrNode.selectSingleNode("OTHER_DETAILS_1/SettlNo").text;
                            document.all("lstMarketType").value = InstrNode.selectSingleNode("OTHER_DETAILS_1/MktType").text;
                        }
                        catch (e) {
                        }
                    }
                    else {
                        try {
                            ShowOffMktTab();
                        } catch (e) { }
                        try {
                            document.all("txtCMBPId").value = "IN";
                        } catch (e) { }
                        try {
                            document.all("txtTargetClientId").value = "";
                        } catch (e) { }
                        try {
                            document.all("txtDpIdOffMkt").value = InstrNode.selectSingleNode("OTHER_DETAILS_1/ToDpId").text;
                        } catch (e) { }
                        try {
                            document.all("txtTargetClientIdOffMkt").value = InstrNode.selectSingleNode("OTHER_DETAILS_1/ToClientId").text;
                        } catch (e) { }
                        try {
                            document.all("optOffMkt").checked = true;
                        } catch (e) { }
                    }

                    //alert(3);
                    try {
                        getClientSignature('', document.all("txtSourceClientId").value);
                    }
                    catch (e) {
                        //alert("Error");
                    }
                    //alert(4);
                    document.all("hdnLastModifiedOn").value = InstrNode.selectSingleNode("LAST_MODIFIED_ON").text.substring(0, 23).replace('T', ' ');


                    //operation details
                    var strOprDtls = "";
                    var EntryBy = "";
                    var EntryOn = "";
                    var AuthoBy = "";
                    var AuthoOn = "";
                    var AuthoBy2 = "";
                    var AuthoOn2 = "";
                    EntryBy = InstrNode.selectSingleNode("ENTRY_BY").text;
                    EntryOn = InstrNode.selectSingleNode("ENTRY_ON").text;//.substring(0,23).replace('T',' '); 
                    try {
                        AuthoBy = InstrNode.selectSingleNode("AUTHORISED_BY").text;
                        AuthoOn = InstrNode.selectSingleNode("AUTHORISED_ON").text.substring(0, 23).replace('T', ' ');
                    }
                    catch (e) {
                        AuthoBy = "";
                        AuthoOn = "";
                    }
                    try {
                        AuthoBy2 = InstrNode.selectSingleNode("AUTHORISED_BY2").text;
                        AuthoOn2 = InstrNode.selectSingleNode("AUTHORISED_ON2").text.substring(0, 23).replace('T', ' ');
                    }
                    catch (e) {
                        AuthoBy = "";
                        AuthoOn = "";
                    }

                    strOprDtls += "<table border='0'>";
                    strOprDtls += "<tr><td colspan='4'><b>Operation Details</b></td></tr>"
                    strOprDtls += "<tr><td width='30%'>Entry By </td><td width='15%'>" + EntryBy + "</td><td width='10%'>On</td><td width='45%'>" + EntryOn + "</td></tr>";

                    if (AuthoBy != "")
                        strOprDtls += "<tr><td width='30%'>Autho. By </td><td width='15%'>" + AuthoBy + "</td><td width='10%'>On</td><td width='45%'>" + AuthoOn + "</td></tr>";
                    if (AuthoBy2 != "")
                        strOprDtls += "<tr><td width='30%'>Autho. By 2 </td><td width='15%'>" + AuthoBy2 + "</td><td width='10%'>On</td><td width='45%'>" + AuthoOn2 + "</td></tr>";

                    strOprDtls += "</table>";

                    document.all("spnOprDtls").innerHTML = strOprDtls;

                }
                else {
                    ShowMessage("No Records to Display");
                }
            }
            /*	function populateDtlsFromCache(InstrNode)
                {
                    //operation details
                        var strOprDtls="";
                        var EntryBy="";
                        var EntryOn="";
                        var AuthoBy="";
                        var AuthoOn="";
                        var AuthoBy2="";
                        var AuthoOn2="";
                        EntryBy = InstrNode.selectSingleNode("ENTRY_BY").text; 
                        EntryOn = InstrNode.selectSingleNode("ENTRY_ON").text;//.substring(0,23).replace('T',' '); 
                        try
                        {
                            AuthoBy = InstrNode.selectSingleNode("AUTHORISED_BY").text; 
                            AuthoOn = InstrNode.selectSingleNode("AUTHORISED_ON").text.substring(0,23).replace('T',' '); 
                        }
                        catch(e)
                        {
                            AuthoBy="";
                            AuthoOn="";
                        }		
                        try
                        {
                            AuthoBy2 = InstrNode.selectSingleNode("AUTHORISED_BY2").text; 
                            AuthoOn2 = InstrNode.selectSingleNode("AUTHORISED_ON2").text.substring(0,23).replace('T',' '); 
                        }
                        catch(e)
                        {
                            AuthoBy="";
                            AuthoOn="";
                        }
                	
                        strOprDtls+="<table border='0'>";
                        strOprDtls+="<tr><td colspan='4'><b>Operation Details</b></td></tr>"
                        strOprDtls+="<tr><td width='30%'>Entry By </td><td width='15%'>" + EntryBy + "</td><td width='10%'>On</td><td width='45%'>" + EntryOn + "</td></tr>";
                	
                        if(AuthoBy != "")
                            strOprDtls+="<tr><td width='30%'>Autho. By </td><td width='15%'>" + AuthoBy + "</td><td width='10%'>On</td><td width='45%'>" + AuthoOn + "</td></tr>";
                        if(AuthoBy2 != "")
                        strOprDtls+="<tr><td width='30%'>Autho. By 2 </td><td width='15%'>" + AuthoBy2 + "</td><td width='10%'>On</td><td width='45%'>" + AuthoOn2 + "</td></tr>";
                	
                        strOprDtls+="</table>";
                	
                        document.all("spnOprDtls").innerHTML= strOprDtls;
                	
                }	
                */
            function cmdSearchInwardSlips_onclick() {


                if (document.all("txtSlipNo").disabled == true) {
                    document.all("cmdSlipSearch").blur();
                    return;
                }
                var retVal;
                var oArg = new Object();
                if (document.all("optDelivery").checked == true)
                    oArg.InstType = 'E';
                else
                    oArg.InstType = 'P';

                retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm", oArg);
                if (retVal != null) {
                    oRemark = document.all("txtRemarks");
                    if (remarkRequiredFlag == "Y")
                        oRemark.value = retVal.SlipSeries + retVal.SlipNo;
                    document.all("txtExecutionDate").value = retVal.ExecutionDate;
                    document.all("txtSlipSeries").value = retVal.SlipSeries;
                    document.all("txtSlipNo").value = retVal.SlipNo;
                    if (retVal.InstCount != retVal.ActualInst)
                        document.all("txtSlipSerialNo").value = (retVal.ActualInst * 1) + 1;
                    document.all("txtSourceClientId").value = retVal.ClientId;
                    document.all("txtSourceClientName").value = retVal.FirstHolderName;
                    document.all("txtSecondHolderName").value = retVal.SecondHolderName;
                    document.all("txtThirdHolderName").value = retVal.ThirdHolderName;
                    document.all("hdnInstCount").value = retVal.InstCount;
                    document.all("hdnInstPunched").value = retVal.ActualInst;
                    document.all("txtSlipSerialNo").value = retVal.InstSrNo;
                    if (retVal.FaxIndemnity == "Y" || retVal.FaxIndemnity == "y")
                        document.all("chkFax").checked = true;
                    else
                        document.all("chkFax").checked = false;

                    if (retVal.BeneficiaryCategoryCode == 3) {
                        AcctTypeFlag = "CM";
                        toggleOptMarketState('CM');
                        HideCMRow(true);
                        document.all("txtTargetClientId").value = "";
                        document.all("txtTargetClientName").value = "";
                        document.all("lstCcInfo").value = retVal.CCId;
                        CcInfo_onchange('lstCcInfo', 'lstMarketType');
                        document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                    }
                    else {
                        AcctTypeFlag = "NonCM";
                        HideCMRow(false);
                        toggleOptMarketState('NonCM');
                        document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                    }
                    if (document.all("txtSourceClientId").value != "") {
                        setCmCcId(document.all("txtSourceClientId").value);
                    }
                    txtSlipNo_onChange();
                }
            }
            function cmdValuation_onclick() {
                var IsinNo = document.all("txtISINNo").value;
                var Quantity = document.all("txtQuantity").value;
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                getValuation(IsinNo, Quantity, BusinessDate);
                return;
            }
            function cmdHoldings_Click() {
                var sClient;
                var sISIN;
                var sDate;
                if (document.all("txtSourceClientId").value.length == 0) {
                    alert("Please enter Source Client ID");
                    return;
                }
                else
                { sClient = document.all("txtSourceClientId").value; }

                if (document.all("txtIsinNo").value.length == 0)
                    sISIN = 'INE';
                else
                    sISIN = document.all("txtIsinNo").value;

                sDate = document.all("txtBusinessDate").value;
                var retVal;
                var oArg = new Object();
                oArg.clientid = sClient;
                oArg.isin = sISIN;
                oArg.date = sDate;
                retVal = window.showModalDialog("../NSDL/FrameClientHolding.htm", oArg);
                if (retVal != null) {
                    document.all("txtISINNo").value = retVal.Isin;
                    document.all("txtISINShortName").value = retVal.CompanyName + " [" + retVal.IsinShortName + "]";
                }
                return;
            }

            function CheckDpId() {
            }

            function ShowMktTab() {
                MarketFlag = "on";
               document.all("trEarilyPayIn").style.display = "none";
           

                var tbl = document.all("tblMkt");
                tbl.style.display = "inline";
                tbl = document.all("tblCCDetails");
                tbl.style.display = "inline";
                tbl = document.all("tblDeadLinedate");
                tbl.style.display = "inline";
                tbl = document.all("tblOffMkt");
                tbl.style.display = "none";
                //tbl = document.all("tblOffMktInst");
                //tbl.style.display = "none";
                document.all("trMktCM").style.display = "block";
                document.all("txtDpIdOffMkt").value = "IN";
                document.all("txtInstPurpose").value = "";
                document.all("txtInstConsideration").value = "";
                document.all("txtTargetClientIdOffMkt").value = "";
                document.all("txtDpNameOffMkt").value = "";
                document.all("txtTargetClientNameOffMkt").value = "";

                document.all("trInstReason").style.display = "none";
                document.all("trInstConsideration").style.display = "none";
            //    document.all("txtInstPurpose").value = "";
                document.all("txtInstConsideration").value = "";
                if (document.all("optDelivery").checked == true)
                    document.all("trTransferReasonCode").style.display = "none";
                //document.all("txtSettlementNo").value="";

                //Added by Abhilash
                document.all("trDetails1").style.display = "none";
                document.all("trDetails2").style.display = "none";
                document.all("trDetails3").style.display = "none";
                document.all("trDetails4").style.display = "none";
                //end
                //Block Mechanism Circular 05/08/2022
                document.all("TRClientUCC").style.display = "inline";
                document.all("TRTradingMemberId").style.display = "inline";
                document.all("TRExchangeId").style.display = "inline";
                document.all("TRSegmentId").style.display = "inline";
                //End
//byp

                if (document.all("txtDPId").value != "IN") {
                    if (document.all("txtCMBPId").value.length > 2)
                   
                    {
                        document.all("trEarilyPayIn").style.display = "inline";
                        document.all("optEarlyPayNo").checked = true;

                    } else {
                        document.all("trEarilyPayIn").style.display = "none";
                        document.all("optEarlyPayNo").checked = false;
                        document.all("optEarlyPayYes").checked = false;
                        document.all("trEarilyPayIn").value = null;
                  
                    }
                }
                else {
                    document.all("trEarilyPayIn").style.display = "none";
                    document.all("optEarlyPayNo").checked = false;
                    document.all("optEarlyPayYes").checked = false;
                    document.all("trEarilyPayIn").value = null;

               
                }
               
                return;
            }
            function ShowOffMktTab() {
                MarketFlag = "off";
                var tbl = document.all("tblMkt");
                tbl.style.display = "none";
                tbl = document.all("tblCCDetails");
                tbl.style.display = "none";
                tbl = document.all("tblDeadLinedate");
                tbl.style.display = "none";
                tbl = document.all("tblOffMkt");
                tbl.style.display = "inline";
                //tbl = document.all("tblOffMktInst");
                //tbl.style.display = "inline"; 

                //document.all("lstCcInfo").value=0;
                document.all("txtCMBPId").value = "IN";
                document.all("txtDPId").value = "IN";
                document.all("txtTargetClientId").value = "";
                document.all("txtDPName").value = "";
                document.all("txtCMBPName").value = "";
                document.all("txtTargetClientName").value = "";
                document.all("txtSettlementNo").value = "";
                document.all("trInstReason").style.display = "inline";
                document.all("trInstConsideration").style.display = "inline";
                if (document.all("optDelivery").checked == true)
                    document.all("trTransferReasonCode").style.display = "inline";


                ddlTransferReasonCode_Onchange();
                //document.all("trDetails1").style.display = "inline";
                //document.all("trDetails2").style.display = "inline";
                //document.all("trDetails3").style.display = "inline";
                //document.all("trDetails4").style.display = "inline";

                //Block Mechanism Circular 05/08/2022
                document.all("TRClientUCC").style.display = "none";
                document.all("TRTradingMemberId").style.display = "none";
                document.all("TRExchangeId").style.display = "none";
                document.all("TRSegmentId").style.display = "none";

                //Set Values
                document.all("txtClientUCC").value == "";
                document.all("txtTradingMemberId").value == "";
                document.all("lstExchnageId").value == "00";
                document.all("lstSegmentId").value == "00";
                document.all("lstBlockIndicator").value == "0";
                document.all("ChkCustTranFlag").checked = false;
                document.all("txtCPCode").value == "";
                //End
            
                //by p
                if (document.all("optOffMkt").checked == true)
                {
                    document.all("trEarilyPayIn").style.display = "none";
                  document.all("optEarlyPayNo").checked = false;
                    document.all("optEarlyPayYes").checked = false;
                    document.all("trEarilyPayIn").value = null;
                }
                return;
				}
            function HideCMRow(flag) {
                var tr = document.all("trMktCM");
                if (flag == true) {
                    //tr.style.display = "none";	
                    document.all("txtCMBPId").readOnly = "readOnly";
                    document.all("cmdSearchCMBPId").disabled = true;
                    document.all("cmdSearchTargetClient").disabled = false;
                    document.all("txtCMBPId").value = "";
                    document.all("txtCMBPName").value = "";
                    document.all("txtDPId").value = "IN";
                    document.all("txtDPName").value = "";
                    document.all("txtTargetClientId").readOnly = false;
                }
                else {
                    document.all("txtCMBPId").readOnly = false;
                    document.all("cmdSearchCMBPId").disabled = false;
                    document.all("cmdSearchTargetClient").disabled = true;
                    document.all("txtTargetClientId").readOnly = "readOnly";
                    document.all("txtTargetClientName").value = "";
                }
            }



            function toggleOptMarketState(clienttype) {
                var tr = document.all("trMktCM");
                if (clienttype == 'CM') {
                    document.all("optMkt").checked = "checked";
                    document.all("optOffMkt").disabled = "disabled";
                    ShowMktTab();
                    document.all("txtSettlementNo").value = "";
                }
                else {
                    //document.all("optMkt").checked="checked"
                    document.all("optMkt").disabled = false;
                    document.all("optOffMkt").disabled = false;
                    //document.all("lstCcInfo").value=0;
                }
            }

            function EnableCCDetails() {
                document.all("cmdSearchSettlementNo").disabled = false;
            }
            function cmdSaveNew_Onclick() {

            }

            function ClearDetails() {
                try {
                    document.all("txtSlipSeries").focus();
                } catch (e) { }
                document.all("lstCcInfo").value = 0;
                document.all("txtCMBPId").value = "IN";
                document.all("txtCMBPName").value = "";
                document.all("txtDPId").value = "IN";
                document.all("txtDPName").value = "";
                document.all("txtExecutionDate").value = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                document.all("txtISINNo").value = "INE";
                document.all("txtISINShortName").value = "";
                document.all("lstMarketType").value = "0";
                document.all("txtQuantity").value = "";
                document.all("txtRemarks").value = "";
                document.all("txtSettlementNo").value = "";
                document.all("txtSlipSeries").value = "";
                document.all("txtSlipNo").value = "";
                document.all("txtSlipSerialNo").value = "1";
                document.all("txtSourceClientId").value = "";
                document.all("txtSourceClientName").value = "";
                document.all("txtSecondHolderName").value = "";
                document.all("txtTargetClientId").value = "";
                document.all("txtTargetClientName").value = "";

                document.all("txtTargetClientIdOffMkt").value = "";
                document.all("txtTargetClientNameOffMkt").value = "";
                document.all("txtDpIdOffMkt").value = "IN";
                document.all("txtInstPurpose").value = "";
                document.all("txtInstConsideration").value = "";
                document.all("optOffMkt").disabled = false;
                ShowMktTab();
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";


                document.all("txtEntryBy").value = "";
                document.all("txtAuthoBy").value = "";
                document.all("txtAuthoBy2").value = "";
                document.all("txtLastModifiedBy").value = "";
                document.all("optMkt").checked = "checked";
                document.all("divErrors").innerHTML = "";
                document.all("DivToggleErros").style.display = "none";
                document.all("DivToggleErros").style.visibility = "hidden";
                document.all("lblDeadLineDate").innerText = "";
                document.all("txtTargetClientIdOffMkt").value = "";
                document.all("txtTargetClientNameOffMkt").value = "";
                document.all("txtDpIdOffMkt").value = "IN";
                document.all("txtInstPurpose").value = "";
                document.all("txtInstConsideration").value = "";
                document.all("ddlTransferReasonCode").value = 0;
                document.all("NumerWords").innerText = "";
                document.all("ChekAutoPleFlagUnSecurities").checked = false;
                document.all("txtPledgeeDPID").innerText = "";
                document.all("txtPledgeeClientID").innerText = "";
            }
            function ClearNewDetails() {
                document.all("txtISINNo").value = "INE";
                document.all("txtISINShortName").value = "";
                document.all("txtQuantity").value = "";
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("DivToggleErros").style.display = "none";
                document.all("DivToggleErros").style.visibility = "hidden";
            }

            function ValidateClientIDFormat(TargetClientLen) {
                var sErrors = "";
                var mClientID = TargetClientLen;

                for (var i = 0; i < mClientID.length; i++) {
                    if (isNaN(mClientID.substr(i, 1))) {
                        return false;
                    }
                }
                var res = "";
                res = TargetClientLen * 1;
                if (res.toString().length < 8) {
                    return false;
                }


                return true;
            }

            //176 polices
            function AutoPleFlagUnSecurities_onchange() {
                debugger;
                if (document.all("ChekAutoPleFlagUnSecurities").checked == false) {
                    document.getElementById("txtPledgeeDPID").value = "";
                    document.getElementById("txtPledgeeDPID").disabled = true;
                    document.getElementById("txtPledgeeClientID").value = "";
                    document.getElementById("txtPledgeeClientID").disabled = true;
                }
                if (document.all("ChekAutoPleFlagUnSecurities").checked == true)
                {
                    document.getElementById("txtPledgeeDPID").disabled = false;
                    document.getElementById("txtPledgeeClientID").disabled = false;}
            }
           


            function ValidateInputForm() {
                var sErrors = "";
                var DpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;

                if (document.all("ddlTransferReasonCode").value == "1" && document.all("txtInstConsideration").value == "")
                    sErrors = sErrors + "<LI>" + "Consideration is mandatory when Off Market Reason Code is Off-market Sale.";

                 if ( document.all("ddlTransferReasonCode").value == "22" && document.all("txtInstConsideration").value == "")
                    sErrors = sErrors + "<LI>" + "Consideration is mandatory when Off Market Reason Code is Commercial Paper Insurance.";

                if (document.all("ddlTransferReasonCode").value == "99" && document.all("txtInstPurpose").value == "")
                    sErrors = sErrors + "<LI>" + "Reason/Purpose is mandatory when Off Market Reason Code is Other.";

                if (document.all("txtSlipNo").value.length == 0)
                    sErrors = sErrors + "<LI>" + "Invalid SlipNo";

                if ((document.all("txtSlipSerialNo").value.length == 0) || (document.all("txtSlipSerialNo").value == 0))
                    sErrors = sErrors + "<LI>" + "Invalid Slip Serial No";

                if (document.all("txtSourceClientId").value.length != 8)
                    sErrors = sErrors + "<LI>" + "Invalid Source Client Id";



                if (document.all("optMkt").checked == true) {

                    var TargetClientLen = document.all("txtTargetClientId").value.length;
                    var CMBPLen = document.all("txtCMBPId").value.length;

                    if ((document.all("txtDPId").value.length != 8) && (CMBPLen == 0 || CMBPLen == 2))
                        sErrors = sErrors + "<LI>" + "Invalid DP ID";

                    if ((TargetClientLen == 0 && CMBPLen >= 0 && CMBPLen != 8)) {
                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                    }

                    if ((TargetClientLen > 0 && (CMBPLen == 0 || CMBPLen == 2) && TargetClientLen != 8)) {
                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                    }


                    if ((TargetClientLen > 0 && (CMBPLen == 0 || CMBPLen == 2) && TargetClientLen == 8)) {
                        if (!ValidateClientIDFormat(document.all("txtTargetClientId").value)) {
                            sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                        }
                    }

                    if ((TargetClientLen == 0 && (CMBPLen == 0 || CMBPLen == 2)) || (TargetClientLen != 0 && (CMBPLen != 0 && CMBPLen != 2))) {
                        sErrors = sErrors + "<LI>" + "Invalid entry, either select Target client id or CM BP Id";
                    }

                    if (document.all("lstMarketType").value == 0)
                        sErrors = sErrors + "<LI>" + "Invalid Market Type";

                    if (document.all("txtSettlementNo").value.length != 7)
                        sErrors = sErrors + "<LI>" + "Invalid Settlement";
                }
                else {
                    if (document.all("txtDpIdOffMkt").value.length != 8)
                        sErrors = sErrors + "<LI>" + "Invalid DP ID";

                    if (document.all("txtTargetClientIdOffMkt").value.length != 8)
                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id";

                    if (document.all("txtTargetClientIdOffMkt").value.length == 8) {
                        if (!ValidateClientIDFormat(document.all("txtTargetClientIdOffMkt").value)) {
                            sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                        }
                    }

                    var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS', 'NSDL');
                    if ((sMANDATORY_FIU_FIELDS == 'Y') && (document.all("optDelivery").checked == true)) {
                        //if(document.all("txtInstPurpose").value.trim().length ==0)
                        //sErrors = sErrors + "<LI>" + "Invalid Instruction Reason.";

                        var sReason = document.all("txtInstPurpose").value.trim().toUpperCase();
                        if (document.all("HdnIsMandetory").value == "Y") {
                            if (document.all("txtInstConsideration").value.trim().length == 0)
                                sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
                        }
                        /*if(IsConsiderationRequired(sReason))
                        {alert(2)
                            if(document.all("txtInstConsideration").value.trim().length ==0)
                                sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
                        }	*/
                    }

                    if (document.all("txtInstPurpose").value.length > 255)
                        sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Reason.";

                    if (document.all("txtInstConsideration").value.length > 255)
                        sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Consideration.";

                    if (document.all("txtDpIdOffMkt").value == DpId) {
                        SourceClient = document.all("txtSourceClientId").value.trim();
                        TargetClient = document.all("txtTargetClientIdOffMkt").value.trim();
                        if (SourceClient == TargetClient) {
                            sErrors = sErrors + "<LI>" + "Source & Target Client Id can't be same";
                        }
                    }

                }

                if (document.all("txtISINNo").value.length != 12)
                    sErrors = sErrors + "<LI>" + "Invalid ISIN";

                if (!document.all("optAllUnits").checked && document.all("txtQuantity").value.length == 0) {
                    sErrors = sErrors + "<LI>" + "Invalid Quantity";
                }
                else {
                    if (!document.all("optAllUnits").checked) {
                        var qty = 0;
                        qty = document.all("txtQuantity").value;
                        qty = qty * 1;
                        if (qty == 0) {
                            sErrors = sErrors + "<LI>" + "Quantity cannot be zero";
                        }

                        if (!ValidateQuantity(document.all("txtQuantity").value)) {
                            return false;
                        }
                    }
                }
                if (document.all("txtExecutionDate").value.length == 0) {
                    sErrors = sErrors + "<LI>" + "Invalid Execution Date";
                }
                else {
                    var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    var ExecutionDate = document.all("txtExecutionDate").value;

                    if ((isDate(ExecutionDate, "dd-MM-yyyy")) || (isDate(ExecutionDate, "dd/MM/yyyy"))) {
                        var retValCompare = compareDates(BusinessDate, ExecutionDate);
                        if (!retValCompare) {
                            sErrors = sErrors + "<LI>" + "Error, Execution Date must be greater or equal to Business Date.";
                        }
                    }
                    else {
                        sErrors = sErrors + "<LI>" + "Invalid Execution Date Format";
                    }

                    if ((document.all("txtRemarks").value != document.all("txtSlipSeries").value + document.all("txtSlipNo").value) && document.all("txtRemarks").value != "") {

                        var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
                        if (RetVal == false)
                            return false;
                    }

                    if (remarkRequiredFlag == "Y" && document.all("txtRemarks").value == "") {
                        document.all("txtRemarks").value = document.all("txtSlipSeries").value + document.all("txtSlipNo").value;
                    }
                }

                if (document.all("ddlTransferReasonCode").value == "89")
                {
                    if (document.all("txtInstPurpose").value == "")
                        sErrors = sErrors + "<LI>" + "Reason/purpose is mandatory for reason code 89";
                }

                //Block Mechanism Circular
                if (document.all("optMkt").checked == true) {
                    //if (document.all("txtClientUCC").value.trim() == "")
                    //sErrors = sErrors + "<LI>" + "Client UCC is mandatory";

                    //if (document.all("txtTradingMemberId").value.trim() == "")
                        //sErrors = sErrors + "<LI>" + "Trading Member Id is mandatory";

                    //if (document.all("lstExchnageId").value == "00")
                        //sErrors = sErrors + "<LI>" + "Exchnage Id is mandatory";

                    //if (document.all("lstSegmentId").value == "00")
                        //sErrors = sErrors + "<LI>" + "Segment Id is mandatory";

                    //if (document.all("lstBlockIndicator").value == "0")
                        //sErrors = sErrors + "<LI>" + "Block Indicator is mandatory";

                    if (document.all("ChkCustTranFlag").checked == true) {
                        if (document.all("txtCPCode").value.trim() == "")
                            sErrors = sErrors + "<LI>" + "CP Code is mandatory";
                    }
                }                                 
					//Name -: Nauman shaikh| 25 / 09 / 2025 | CIRCULAR - 123 
					 if (document.all("optOffMkt").checked == true) {
                    if (document.all("txtDocumentRecivedDate").value.trim() == "dd/mm/yyyy" || document.all("txtDocumentRecivedDate").value.trim() == "dd/MM/yyyy") {
                        sErrors = sErrors + "<LI>" + "Date of Receipt is mandatory";
                    }
					}
                     //Name -: Nauman shaikh| 25 / 09 / 2025 | CIRCULAR - 123 end
                //End
                //176 polices
                if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtPledgeeDPID").value.trim() == "") {
                    sErrors = sErrors + "<LI>" + "Pledgee DP ID  is mandatory.";

                }
                if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtPledgeeClientID").value.trim() == "") {
                    sErrors = sErrors + "<LI>" + "Pledgee Client ID  is mandatory.";

                }


                //Added by Abhilash
                var lstElement = document.getElementById("ddlTransferReasonCode").value;

                if (lstElement == 1) {
                    if (document.all("txtInstConsideration").value.trim().length == 0) {
                        sErrors = sErrors + "<LI>" + "Consideration Amount is mandatory, if Trade Reason is off market sale/purchase";
                    }
                    if (document.all("txtTransfereeName").value == "") {
                        sErrors = sErrors + "<LI>" + "Buyer's Name is mandatory, if Trade Reason is off market sale/purchase";
                    }

                    if (document.all("txtDateofIssue").value == "dd/mm/yyyy") {
                        sErrors = sErrors + "<LI>" + "Payment Date is mandatory, if Trade Reason is off market sale/purchase";
                    }
                    if (document.all("ddlPaymentMode").value != "1") {
                        if (document.all("txtBankAcctNo").value.trim().length == 0) {
                            sErrors = sErrors + "<LI>" + "Buyer's Bank Account no is mandatory, if Trade Reason is off market sale/purchase";
                        }
                        if (document.all("txtBankName").value.trim().length == 0) {
                            sErrors = sErrors + "<LI>" + "Buyer's Bank Name is mandatory, if Trade Reason is off market sale/purchase";
                        }
                        //if (document.all("txtBranchName").value.trim().length == 0) {
                        //    sErrors = sErrors + "<LI>" + "Branch Name is mandatory, if Trade Reason is off market sale/purchase";
                        //}
                        if (document.all("txtChequeRefNo").value.trim().length == 0) {
                            sErrors = sErrors + "<LI>" + "Transaction Reference No is mandatory, if Trade Reason is off market sale/purchase";
                        }
                    }
                    
                }
                //End

                if (sErrors == "") {
                    document.all("divErrors").innerHTML = sErrors;
                    document.all("divErrors").style.display = "none";
                    document.all("divErrors").style.visibility = "hidden";

                    document.all("DivToggleErros").style.display = "none";
                    document.all("DivToggleErros").style.visibility = "hidden";
                    return true;
                }
                else {
                    document.all("divErrors").innerHTML = sErrors;
                    document.all("divErrors").style.display = "block";
                    document.all("divErrors").style.visibility = "visible";

                    document.all("DivToggleErros").style.display = "block";
                    document.all("DivToggleErros").style.visibility = "visible";
                    return false;
                }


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

            function cmdSearchSourceClient_Onclick() {
                var retVal;

                retVal = window.showModalDialog("FrameBOClientHelpList.htm");
                if (retVal == null) {
                    return;
                }
                document.all("txtSourceClientId").value = retVal.ClientId;
                document.all("txtSourceClientName").value = retVal.FirstHolderName;
                document.all("txtSecondHolderName").value = retVal.SecondHolderName;
                document.all("txtThirdHolderName").value = retVal.ThirdHolderName;
                //document.all("optMkt").focus();


                if (retVal.FaxIndemnity == "Y" || retVal.FaxIndemnity == "y")
                    document.all("chkFax").checked = true;
                else
                    document.all("chkFax").checked = false;


                if (retVal.BeneficiaryCategoryCode == 3) {
                    AcctTypeFlag = "CM";
                    toggleOptMarketState('CM');
                    HideCMRow(true);
                    EnableCCDetails();
                    document.all("txtTargetClientId").value = "";
                    document.all("txtTargetClientName").value = "";
                    document.all("lstCcInfo").value = retVal.CcId;
                    CcInfo_onchange('lstCcInfo', 'lstMarketType');
                   document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                }
                else {
                    AcctTypeFlag = "NonCM";
                    HideCMRow(false);
                    toggleOptMarketState('NonCM');
                    document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                }
            }


            function cmdSearchTargetClient_Onclick() {

                var HouseDPID = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;

                if (document.all("txtDPId").value != HouseDPID) {
                    alert("Client Search is Allowed  only for House Dp ID");
                    return;
                }

                var retVal;
                var oArg = new Object();
                oArg.AcctType = "NonCM";

                retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);
                if (retVal != null) {
                    document.all("txtTargetClientId").value = retVal.ClientId;
                    document.all("txtTargetClientName").value = retVal.FirstHolderName;
                    //document.all("cmdSearchCMBPId").disabled=true;
                if (retVal.BeneficiaryCategoryCode==3)
                {
                    document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                }
                else {
                    document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                }
                }
              
            }
            function cmdSearchTargetClientOffMkt_Onclick() {
                var mNsdlDpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
                var mReqDpID = document.all("txtDpIdOffMkt").value;
                if (mReqDpID != mNsdlDpId) {
                    alert("Client Search is allowd only for house DP");
                    return;
                }

                var retVal;
                var oArg = new Object();
                oArg.AcctType = "NonCM";
                retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);

                if (retVal != null) {
                    document.all("txtTargetClientIdOffMkt").value = retVal.ClientId;
                    document.all("txtTargetClientNameOffMkt").value = retVal.FirstHolderName;
                    txtTargetClientIdOffMkt_onChange();
                }
            }

            function cmdSearchISIN_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameISINHelpList.htm", oArg);
                if (retVal != null) {
                    document.all("txtISINNo").value = retVal.Isin;
                    document.all("txtISINShortName").value = retVal.CompanyName + " [" + retVal.IsinShortName + "]";
                    CheckQuantityFlag();
                }
            }

            // function To open Instruction Purpose Help List
            function cmdSearchInstPurpose_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameInstPurposeHelpList.htm", oArg);
                if (retVal != null) {
                    document.all("txtInstPurpose").value = retVal.sInstReason;
                    document.all("HdnIsMandetory").value = retVal.IsConsidearionMandetory;
                }
                return;
            }

            function cmdSearchCMBPId_Onclick() {

                EnableCCDetails();
                var retVal;
                retVal = window.showModalDialog("CMBPIdHelpList.htm");
                if (retVal != null) {
                    document.all("txtCMBPId").value = retVal.CMBPId;
                    document.all("txtCMBPName").value = retVal.CMName;
                    document.all("txtTargetClientId").value = "";
                    document.all("txtTargetClientName").value = "";
                    document.all("txtDPId").value = retVal.DPId;
                    document.all("txtDPName").value = retVal.DPName;
                    document.all("lstCcInfo").value = retVal.CCId;
                    CcInfo_onchange('lstCcInfo', 'lstMarketType');
//by p
                    if (document.all("txtDPId").value != "IN") {
                        if (document.all("txtCMBPId").value.length > 2) {
                            document.all("trEarilyPayIn").style.display = "inline";
                            document.all("optEarlyPayNo").checked = true;


                        } else {
                            document.all("trEarilyPayIn").style.display = "none";
                            document.all("optEarlyPayNo").checked = false;
                            document.all("optEarlyPayYes").checked = false;
                            document.all("trEarilyPayIn").value = null;
                       
                        }
                    }
                    else {
                        document.all("trEarilyPayIn").style.display = "none";
                            document.all("optEarlyPayNo").checked = false;
                            document.all("optEarlyPayYes").checked = false;
                            document.all("trEarilyPayIn").value = null;
                       

                    }
                 
                }
            }

            function cmdSearchDPId_Onclick() {
                var retVal;
                retVal = window.showModalDialog("FrameDPIdHelpList.htm");
                if (retVal != null) {
                    document.all("txtDPId").value = retVal.DPId;
                    document.all("txtDPName").value = retVal.DPName;
                }
            }

            function cmdSearchDPIdOffMkt_Onclick() {
                var retVal;
                retVal = window.showModalDialog("FrameDPIdHelpList.htm");
                document.all("txtDpIdOffMkt").value = retVal.DPId;
                document.all("txtDPNameOffMkt").value = retVal.DPName;
            }


            function EnableMarketType() {
                document.all("cmdSearchMarketType").disabled = false;
                document.all("cmdSearchSettlementNo").disabled = false;
            }

            //byp
            function txtSettlementNo_Onchange() {
               
                  optEntryRadioBtnOnOff1();

                
                

            }

            function cmdSearchSettlementNo_Onclick() {
                var CCId;
                var MarketType;
                var DeadLineDate;
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                CCId = document.all("lstCcInfo").value;
                MarketType = document.all("lstMarketType").value;

                if (document.all("optDelivery").checked == true) {
                    if (document.all("txtCMBPId").value.length != 0 && document.all("txtCMBPId").value.length != 2) {
                        DeadLineDate = "GE" + BusinessDate; //non pay in
                        //alert('non pay in');
                    }
                }
                else {
                    if (document.all("txtCMBPId").value.length == 0 || document.all("txtCMBPId").value.length == 2) {
                        DeadLineDate = "GE" + BusinessDate; //non pay in
                        //alert('non pay in');
                    }
                }

                if (MarketType == "") {
                    alert("Please Select Market Type ");
                }
                else {
                    var retVal;

                    retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid=" + CCId + "&markettype=" + MarketType + "&deadlinedate=" + DeadLineDate);

                    if (retVal == null)
                        return;
                    document.all("txtSettlementNo").value = retVal.SettlementNo;
                    document.all("lblDeadLineDate").innerHTML = "[" + retVal.DeadLineDate + "]";

                }
                debugger;
                   optEntryRadioBtnOnOff();

                // byp chckbox
                //ChkEarlyPayDisableEnable();
            }

            function setCmBpCcId(CmBpId) {
                if (CmBpId != "" && CmBpId != "IN") {
                    var oldCcId = document.getElementById("lstCcInfo").value;
                    var sCcId = getCcId(CmBpId);
                    if ((sCcId != null) && (oldCcId != sCcId)) {
                        document.getElementById("lstCcInfo").value = sCcId;
                        CcInfo_onchange('lstCcInfo', 'lstMarketType');
                    }
                }
            }

            function setCmCcId(ClientId) {
                var oldCcId = document.getElementById("lstCcInfo").value;
                var sCcId = getCmCcId(ClientId);
                if (sCcId != null) {
                    ShowMktTab();
                    toggleOptMarketState('CM');
                    HideCMRow(true);
                    EnableCCDetails();
                    document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                    document.getElementById("lstCcInfo").value = sCcId;
                    //if(oldCcId != sCcId)
                    CcInfo_onchange('lstCcInfo', 'lstMarketType');
                }
                else {
                    AcctTypeFlag = "NonCM";
                    HideCMRow(false);
                    toggleOptMarketState('NonCM');
                    document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                }
            }

            function getSignatureClientId() {
                return document.all("txtSourceClientId").value;
            }


            function loadCcMarketDetails() {

                //alert(selectedCC);

                CacheCmBpCcDetails();

                populateCcInfo('lstCcInfo', 'lstMarketType');

                if (selectedCC != null) {
                    document.all("lstCcInfo").value = selectedCC;
                    CcInfo_onchange('lstCcInfo', 'lstMarketType');
                }

                if (selectedMarket != null)
                    document.all("lstMarketType").value = selectedMarket;
            }
//byp
            function optEntryRadioBtnOnOff()
            {
                
                if (document.all("txtDPId").value != "IN") {
                
                if (document.all("txtCMBPId").value.length > 2) {
                    document.all("trEarilyPayIn").style.display = "inline";
                 //if (document.all("optEarlyPayNo").checked != true) {
                 //       document.all("optEarlyPayYes").checked = true;
                 //   }
                    if (document.all("optEarlyPayYes").checked != true) {
                        document.all("optEarlyPayNo").checked = true;         //6 aug
                    }
                    
                }
                else {
                    document.all("trEarilyPayIn").style.display = "none";
                    document.all("optEarlyPayNo").checked = false;
                    document.all("optEarlyPayYes").checked = false;
                    document.all("trEarilyPayIn").value = null;
             
                }
               }
               else {
                    document.all("trEarilyPayIn").style.display = "none";
                    document.all("optEarlyPayNo").checked = false;
                    document.all("optEarlyPayYes").checked = false;
                    document.all("trEarilyPayIn").value = null;

                }
                //return true;

            }

            //byp add new
            function optEntryRadioBtnOnOff1() {

                if (document.all("txtDPId").value != "IN") {

                    if (document.all("txtCMBPId").value.length > 2) {
                        document.all("trEarilyPayIn").style.display = "inline";
                        //if (document.all("optEarlyPayNo").checked != true) {
                        //       document.all("optEarlyPayYes").checked = true;
                        //   }
                        if (document.all("optEarlyPayYes").checked != true) {
                            document.all("optEarlyPayNo").checked = true;         //6 aug
                        }

                    }
                    else {
                        document.all("trEarilyPayIn").style.display = "none";
                        document.all("optEarlyPayNo").checked = false;
                        document.all("optEarlyPayYes").checked = false;
                        document.all("trEarilyPayIn").value = null;

                    }
                }
                else {
                    document.all("trEarilyPayIn").style.display = "inline";
                    document.all("optEarlyPayNo").checked = true;
                    document.all("optEarlyPayYes").checked = false;
                   // document.all("trEarilyPayIn").value = null;

                }
                //return true;

            }




            function body_onload() {
                ddlTransferReasonCode_Onchange();
              //byp
                optEntryRadioBtnOnOff();
               //Block Mechanism
                chkShowCPCode_onclick();
                AutoPleFlagUnSecurities_onchange();
                if (document.getElementById("txtPledgeeDPID").value.trim() == '')
                {
                    document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                }

                try {
                   // document.all("txtInstPurpose").readOnly = true;
                  
                    if (document.all("txtCMBPId").readOnly)
                        document.all("txtDPId").readOnly = true;

                    if (document.all("txtSlipSeries").value == "" && document.all("txtSlipNo").value == "" && document.all("txtSlipSerialNo").value == "1") {
                        document.all("txtInstPurpose").value = "";
                        document.all("txtInstConsideration").value = "";

                    }
                    if (document.all("optDelivery").checked == true) {
                        document.all("txtSearchInstType").value = "904";
                        document.all("AutoPleFlagUnSecurities").style.display = "inline";
                        document.all("PledgeeID").style.display = "inline";
                       // document.all("PledgeeClientID").style.display = "inline";
                    }

                    if (document.all("optReceipt").checked == true) {
                        document.all("txtSearchInstType").value = "905";
                        document.all("AutoPleFlagUnSecurities").style.display = "none";
                        document.all("PledgeeID").style.display = "none";
                       // document.all("PledgeeClientID").style.display = "none";
                    }

                    if (document.all("txtSourceClientId").value != "") {
                        var sCcId = getCmCcId(document.all("txtSourceClientId").value);
                        if (sCcId != null) {
                            document.all("optOffMkt").disabled = "disabled";
                        }
                    }
                    var categoryCode;
                    categoryCode = document.all("hdnCategoryCode").value;
                    if (categoryCode == "3") {

                       
                        document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                    }
                    else {
                       
                        document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                    }
                    if (document.all("optMkt").checked == true) {
                        var tbl = document.all("tblMkt");
                        tbl.style.display = "inline";
                        tbl = document.all("tblCCDetails");
                        tbl.style.display = "inline";
                        tbl = document.all("tblDeadLinedate");
                        tbl.style.display = "inline";
                        tbl = document.all("tblOffMkt");
                        tbl.style.display = "none";
                        document.all("trInstReason").style.display = "none";
                        document.all("trInstConsideration").style.display = "none";
                        document.all("trTransferReasonCode").style.display = "none";
                    }
                    else {
                        var tbl = document.all("tblOffMkt");
                        tbl.style.display = "inline";
                        tbl = document.all("tblMkt");
                        tbl.style.display = "none";
                        var DPId = document.all('hdnDPId').value;
                        var DpIdOffMkt = document.all('txtDpIdOffMkt').value;
                        var tbl = document.all("tblCCDetails");
                        if (document.all('hdnRGESSFLAG').value == 'Y' && DPId == DpIdOffMkt) {
                            tbl.style.display = "inline";
                        }
                        else {
                            tbl.style.display = "none";
                        }
                        tbl = document.all("tblDeadLinedate");
                        tbl.style.display = "none";
                        document.all("trInstReason").style.display = "inline";
                        document.all("trInstConsideration").style.display = "inline";
                        if (document.all("optDelivery").checked == true) {
                            document.all("trTransferReasonCode").style.display = "inline";
                        }
                        if (document.all("ddlTransferReasonCode").value == "99")
                            document.all("txtInstPurpose").readOnly = false;
                        else
                            document.all("txtInstPurpose").readOnly = "readOnly";

                    }
                    if (document.all("cmdSaveAcTransferDetails") != null) {
                        if (document.all("cmdSaveAcTransferDetails").value != "Update") {
                            document.all("cmdSaveAcTransferDetails").accessKey = "P";
                        }
                    }
                    document.all("tblSearchFilter").style.display = document.all("cmdNext").style.display;
                    document.all("frmScanSign").style.display = "none";
                    try {
                        var instid = document.all("txtInstId").value;
                        document.all("txtSearchBranchCode").value = instid.substring(4, 7);
                    }
                    catch (e) {
                    }

                    if (document.all("optDelivery").checked == true && document.all("optMkt").checked == true) {
                        document.all("TRClientUCC").style.display = "inline";
                        document.all("TRTradingMemberId").style.display = "inline";
                        document.all("TRExchangeId").style.display = "inline";
                        document.all("TRSegmentId").style.display = "inline";
                    }
                    else {
                        document.all("TRClientUCC").style.display = "none";
                        document.all("TRTradingMemberId").style.display = "none";
                        document.all("TRExchangeId").style.display = "none";
                        document.all("TRSegmentId").style.display = "none";

                        //Set Values
                        document.all("txtClientUCC").value == "";
                        document.all("txtTradingMemberId").value == "";
                        document.all("lstExchnageId").value == "00";
                        document.all("lstSegmentId").value == "00";
                        document.all("lstBlockIndicator").value == "0";
                        document.all("ChkCustTranFlag").checked = false;
                        document.all("txtCPCode").value == "";
                        //End
                    }
                }
                catch (e) {
                    document.all("tblSearchFilter").style.display = "none";
                }


                try {
                    document.all("hdnRejectionCode").value == "0"
                } catch (e) { }

                loadCcMarketDetails();

                var optDelivery = document.all("optDelivery");
                try { document.all("txtSlipSeries").focus(); } catch (e) { }
                var mSlipNo = trim(document.all("txtSlipNo").value);
                var mIsin = trim(document.all("txtISINNo").value);
                if ((mSlipNo != "") && (mIsin == "")) {
                    try { document.all("txtISINNo").focus(); } catch (e) { }
                    document.all("txtRemarks").value = "";
                }

                //change for assigning code value to remark control
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'OFFMARKETTRANSFER', document.all("txtInstPurpose").value, 'txtInstPurpose');
                //document.all("txtRemarks").value
                var BranchCode = "";
                BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText


                if (showSignatureToBranch(BranchCode)) {
                    if (document.all("txtSourceClientId").value.length == 0) {
                        document.all("SignatureFrame").style.display = "none";
                        document.all("SignatureHead").style.display = "none";
                    }
                    else {

                        //if(document.all("divErrors").style.display == "none")

                        getClientSignature('', document.all("txtSourceClientId").value);
                    }
                }
                else {
                    document.all("SignatureFrame").style.display = "none";
                    document.all("SignatureHead").style.display = "none";
                }


                try { document.all("txtSlipSeries").focus(); } catch (e) { }
                var mSlipNo = trim(document.all("txtSlipNo").value);
                var mIsin = trim(document.all("txtISINNo").value);
                if ((mSlipNo != "") && (mIsin == "" || mIsin == "IN" || mIsin == "INE")) {
                    try { document.all("txtISINNo").focus(); } catch (e) { }
                }

                CheckQuantityFlag();

            }

            function addhandlers(f) {
                for (var i = 0; i < f.length; i++) {
                    var e = f[i];

                    // Dates        
                    if (e.name == "txtExecutionDate") {
                        //old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
                        e.onkeydown = new Function("date_onkeydown();");
                    }
                    //Added by Abhilash
                    if (e.name == "txtDateofIssue") {
                        e.onkeydown = new Function("date_onkeydown();");
                    }
                    //end
                    //Name -: Nauman shaikh| 25 / 09 / 2025 | CIRCULAR - 123 
                    if (e.name == "txtDocumentRecivedDate") {
                        e.onkeydown = new Function("date_onkeydown();");
                    }
                    //Name -: Nauman shaikh| 25 / 09 / 2025 | CIRCULAR - 123  end
                    // numbers  


                    else if (e.name == "txtSlipNo" ||
                        e.name == "txtSlipSerialNo" ||
                        e.name == "txtSourceClientId" ||
                        e.name == "txtTargetClientId" ||
                        e.name == "txtTargetClientIdOffMkt" /*||
				 e.name == "txtMarketType" */ ||
                        e.name == "txtInstConsideration"
                    ) {
                        e.onkeypress = new Function("eventHandler('NUMBER')");
                    }
                    /*
                    else if (e.name == "txtDPId"
                             || e.name == "txtDpIdOffMkt"
                             )
                        {        
                            e.onkeypress = new Function ("eventHandler('DPID')") ;	
                        } 
                    */
                    else if (
                        e.name == "txtDPId" ||
                        e.name == "txtSlipSerialNo" ||
                        e.name == "txtCMBPId" ||
                        /*e.name == "txtCCId" ||*/
                        e.name == "txtSettlementNo"
                        || e.name == "txtDpIdOffMkt"
                    ) {
                        e.onkeypress = new Function("eventHandler('STRING1')");
                    }
                    else if (e.name == "txtSlipSeries") {
                        e.onkeypress = new Function("eventHandler('SLIP')");
                    }
                    else if (e.name == "txtISINNo") {
                        e.onkeypress = new Function("eventHandler('ISIN')");
                    }
                    else if (e.name == "txtQuantity") {
                        e.onkeypress = new Function("eventHandler('QUANTITY')");
                        e.onkeyup = new Function("NumberstoWords('txtQuantity','NumerWords');");
                    }
                    else if (e.name == "txtRemarks") {
                        e.onkeypress = new Function("eventHandler('STRING')");
                    }
                    else if (e.name == "txtInstConsideration") {
                        e.onkeypress = new Function("eventHandler('STRING')");
                    }
                    else if (e.name == "txtInstPurpose") {
                        e.onkeypress = new Function("eventHandler('STRING')");
                    }
                }
                NumberstoWords('txtQuantity', 'NumerWords');
                return true;
            }

            function txtFromSettlementNo_Onchange() {
                document.all("lblDeadLineDate").innerHTML = "";
            }
            function txtCMBPId_onchange() {
                //Remove target client details 
                var retValue;
                if (document.all("txtTargetClientId").value != 0) {
                    retValue = confirm('Remove Target client details ?');
                    if (retValue) {
                        document.all("txtTargetClientId").value = "";
                        document.all("txtTargetClientName").value = "";
                    }
                    else {
                        document.all("txtCMBPId").value = "IN";
                        document.all("txtCMBPName").value = "";
                    }
                }
//byp

               if (document.all("txtDPId").value != "IN") 
               {
                    if (document.all("txtCMBPId").value.length > 2) 
                    {
                        document.all("trEarilyPayIn").style.display = "inline";  

                        document.all("optEarlyPayNo").checked = true;
                    } 
                    else 
                    {
                        document.all("trEarilyPayIn").style.display = "none";
                       document.all("optEarlyPayNo").checked = false;
                        document.all("optEarlyPayYes").checked = false;
                        document.all("trEarilyPayIn").value = null;
                    
                    }
                }
                else 
                {
                    document.all("trEarilyPayIn").style.display = "none";
                      document.all("optEarlyPayNo").checked = false;
                    document.all("optEarlyPayYes").checked = false;
                    document.all("trEarilyPayIn").value = null;
                }

              //}
            }
            function txtTargetClientId_onchange() {
                //Remove target CM id details   
                var retValue
                if (document.all("txtCMBpId").value != 0 && document.all("txtCMBpId").value.length != 2) {
                    retValue = confirm('Remove CMBP details ?');
                    if (retValue) {
                        document.all("txtCMBPId").value = "IN";
                        document.all("txtCMBPName").value = "";
                    }
                    else {
                        document.all("txtTargetClientId").value = "";
                        document.all("txtTargetClientName").value = "";
                    }
                }
//byp
                if (document.all("txtDPId").value != "IN") {
                    //if (document.all("txtCMBPId").value != "IN")
                        if (document.all("txtCMBPId").value.length > 2)
                    {                     
                            document.all("trEarilyPayIn").style.display = "inline";     
                            document.all("optEarlyPayNo").checked = true;
                    }
                    else {
                        document.all("trEarilyPayIn").style.display = "none";
                        document.all("optEarlyPayNo").checked = false;
                          document.all("optEarlyPayYes").checked = false;
                        document.all("trEarilyPayIn").value = null;
                    }
                }
                else {
                    document.all("trEarilyPayIn").style.display = "none";
                       document.all("optEarlyPayNo").checked = false;
                    document.all("optEarlyPayYes").checked = false;
                    document.all("trEarilyPayIn").value = null;


                }


            }
            function txtTargetClientIdOffMkt_onChange() {

                var DPId = document.all('hdnDPId').value;
                var DpIdOffMkt = document.all('txtDpIdOffMkt').value;

                if (DPId == DpIdOffMkt) {
                    GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'HOLDER', document.all('txtTargetClientIdOffMkt').value, 'txtTargetClientNameOffMkt,null,null,null,hdnRGESSFLAG');

                    if (document.all('hdnRGESSFLAG').value == 'Y' && DPId == DpIdOffMkt) {
                        var tbl = document.all("tblCCDetails");
                        tbl.style.display = "inline";
                    }
                }
            }
            function txtSlipNo_onChange() {
                document.all("txtSourceClientId").value = "";
                document.all("txtSourceClientName").value = "";
                document.all("txtSecondHolderName").value = "";
                document.all("txtThirdHolderName").value = "";
                if (document.all("txtSlipNo").value != "") {
                    GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'INWARDSLIPS', document.all('txtSlipSeries').value + ',' + document.all('txtSlipNo').value, 'optDelivery,txtSlipSeries,txtSlipNo,txtSlipSerialNo,txtSourceClientId,txtSourceClientName,chkFax,lstCcInfo,txtExecutionDate');
                    GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'HOLDER', document.all('txtSourceClientId').value, 'txtSourceClientName,txtSecondHolderName,txtThirdHolderName');
                    setCmCcId(document.all('txtSourceClientId').value);
                }
            }

            function EnableDisable() {
                if (document.all("optQuantity").checked) {
                    document.all("txtQuantity").readOnly = false;
                    document.all("lblQuantity").innerText = "Quantity";
                }
                if (document.all("optAllUnits").checked) {
                    document.all("txtQuantity").value = "";
                    document.all("txtQuantity").readOnly = true;
                    document.all("lblQuantity").innerText = "Quantity";
                }
                if (document.all("optAmount").checked) {
                    document.all("txtQuantity").readOnly = false;
                    document.all("lblQuantity").innerText = "Amount";
                }
            }

            function CheckQuantityFlag() {
                if (document.all("lstCcInfo").selectedIndex != -1 && document.all("txtISINShortName").value.trim() != "") {
                    if (document.all("lstCcInfo").options[document.all("lstCcInfo").selectedIndex].text.indexOf("BOI SHAREHOLDING LIMITED") != -1
                        && document.all("txtCMBPId").value == "IN640016"
                        && document.all("txtISINNo").value.substring(2, 3) == "F") {
                        document.all("tdQtyFlg").disabled = false;
                    }
                    else {
                        document.all("tdQtyFlg").disabled = true;
                        document.all("optQuantity").checked = true;
                    }
                }
                EnableDisable();
            }
            function ddlTransferReasonCode_Onchange() {
                var lstElement = document.getElementById("ddlTransferReasonCode").value;
                if (document.all("ddlTransferReasonCode").value == "99") {
                    document.all("txtInstPurpose").readOnly = false;
                }
                //else {
                //    document.all("txtInstPurpose").value = "";
                //    document.all("txtInstPurpose").readOnly = "readOnly";
                //}

                //Added by Abhilash
                if (document.all("ddlTransferReasonCode").value == "1") {
                    document.all("trDetails1").style.display = "inline";
                    document.all("trDetails2").style.display = "inline";
                    document.all("trDetails3").style.display = "inline";
                    document.all("trDetails4").style.display = "inline";
                }
                else {
                    document.all("trDetails1").style.display = "none";
                    document.all("trDetails2").style.display = "none";
                    document.all("trDetails3").style.display = "none";
                    document.all("trDetails4").style.display = "none";
                }
                ////End
                if (document.all("ddlTransferReasonCode").value == "89") {
                    document.all("cmdOffMarketTransfer").style.display = "inline";
                    document.all("txtInstPurpose").readOnly = true;
                    if (document.all("hdnOPMode").value == "ADD" || document.all("hdnOPMode").value == "")
                        document.all("txtInstPurpose").value = "";
                    if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_UPDATE" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_COPY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_NEW") {
                        document.all("txtInstPurpose").value = "";
                    }

                }
                else {
                    document.all("cmdOffMarketTransfer").style.display = "none";
                    document.all("txtInstPurpose").readOnly = false;
                    //document.all("txtRemarks").value = "";
                    if (document.all("hdnOPMode").value == "ADD" || document.all("hdnOPMode").value == "")
                        document.all("txtInstPurpose").value = "";
                    if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY") {
                        document.all("txtInstPurpose").value = "";
                    }
                    if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_UPDATE" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_COPY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_NEW") {
                        document.all("txtInstPurpose").value = "";
                    }
                }
                document.all("hdnlstTradeReasonold").value = document.getElementById("ddlTransferReasonCode").value;
            }
            //added by kiran for off market relation transfer
            function cmdSearchOffMarketTransfer_Onclick() {
                var retVal;
                retVal = window.showModalDialog("frmoffMarketTransferHelplist.aspx");
                if (retVal != null) {
                    document.all("txtInstPurpose").value = retVal.sRelationshipDescription   //Relationship Description need to assign
                    document.all("hdnRelationshipCode").value = retVal.sRelationshipCode  //Relationship code need to assign
                }
                return;
            }
 			function cmdStampDuty_onclick() {
                    GET_DECRIPTION_FOR_CODE('STAMPDUTY', 'STAMPDUTYRATE', document.all("txtISINNo").value, 'hdnStampDutyRate');
                    var considerationAmount = document.all("txtInstConsideration").value;
                    var StampDutyRate = document.all("hdnStampDutyRate").value;
                    if (document.all("txtISINNo").value.trim().length != 0 && document.all("txtISINNo").value.trim() != "INE") {
                        getEstimatedStampDuty(considerationAmount, StampDutyRate);
                    }
                    else {
                        alert("Please Enter ISIN");
                    }
                    return;
            }

            //Block Meachanism Circular
            function chkShowCPCode_onclick() {
                if (document.all("ChkCustTranFlag").checked) {
                    document.getElementById("TRCPCode").style.display = "block";
                }
                else {
                    document.getElementById("TRCPCode").style.display = "none";
                    document.all("txtCPCode").value="";
                }
            }

		</SCRIPT>
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><input id="hdnHelpFileName" value="..\nsdl\help\1033\help_AccountTransfer.htm" type="hidden"
				name="hdnHelpFileName">
			<TABLE id="Table2" border="0" width="100%" align="center">
				<TR>
					<TD><asp:label id="lblTitle" Font-Bold="True" Width="413px" Font-Size="X-Small" runat="server"
							CssClass="pageTitle">Account Transfer Request</asp:label></TD>
				</TR>
				<TR>
					<TD>
						<FORM id="AccountTransferInstruction" method="post" runat="server">
							<TABLE style="BORDER-BOTTOM-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-TOP-STYLE: none; BORDER-LEFT-STYLE: none"
								id="Table3" cellSpacing="0" cellPadding="0" width="100%">
								<TR>
									<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
											ForeColor="#C00000"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								id="Table1" class="clsErrMsg" cellPadding="0" width="100%">
								<TBODY>
									<TR>
										<TD width="20%">Instruction Type</TD>
										<TD width="30%"><INPUT id="optDelivery" value="delivery" type="radio" name="RadioGroup" runat="server">Delivery&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT id="optReceipt" value="receipt" type="radio" name="RadioGroup" runat="server">&nbsp;Receipt&nbsp;</TD>
										<TD width="50%">
											<TABLE id="Table4" border="0" cellSpacing="1" cellPadding="1" width="100%">
												<TR>
													<TD width="30%">
														<div id="lblinstid" runat="server">Inst Id</div>
													</TD>
													<TD width="20%"><INPUT style="WIDTH: 127px; HEIGHT: 20px" id="txtInstId" class="InputText" tabIndex="-1"
															readOnly maxLength="8" width="137" size="15" height="20" name="txtInstId" runat="server"></TD>
													<TD width="25%">Business Date</TD>
													<TD width="25%"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtBusinessDate" class="InputText" tabIndex="-1"
															readOnly size="8" name="txtBusinessDate" runat="server"></TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR>
										<TD>
											<P>Slip Number</P>
										</TD>
										<TD><INPUT style="WIDTH: 46px; HEIGHT: 20px" id="txtSlipSeries" class="InputText" tabIndex="0"
												maxLength="8" size="4" name="txtSlipNo" runat="server"><INPUT style="WIDTH: 91px; HEIGHT: 20px" id="txtSlipNo" class="InputText" tabIndex="0"
												onchange="txtSlipNo_onChange();" maxLength="16" size="11" name="Text1" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSlipSearch" class="InputButton" onclick="cmdSearchInwardSlips_onclick();"
												runat="server" value="Save">...</BUTTON></TD>
										<TD>Inst Serial No.&nbsp;&nbsp;&nbsp;&nbsp; <INPUT style="WIDTH: 65px; HEIGHT: 20px" id="txtSlipSerialNo" class="InputText" tabIndex="0"
												value="1" maxLength="5" width="58" size="4" height="20" name="txtSlipSerialNo" runat="server" readOnly>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										</TD>
									</TR>
									<TR style="DISPLAY: none" id="InstrDtls" runat="server">
										<TD>Instruction No</TD>
										<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtInstrNo" class="InputText" tabIndex="-1"
												readOnly name="Text1" runat="server">&nbsp;</TD>
										<TD>Inst Status&nbsp; <INPUT style="WIDTH: 242px; HEIGHT: 20px" id="txtInstrStatus" class="InputText" tabIndex="0"
												readOnly size="35" name="Text1" runat="server"> <INPUT id="hdnCategoryCode" style="WIDTH: 66px; HEIGHT: 19px" type="hidden" size="5" name="hdnCategoryCode"
								runat="server"></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 23px">Client Id<STRONG>&nbsp;</STRONG></TD>
										<TD style="HEIGHT: 23px"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtSourceClientId" class="InputText" onchange="setCmCcId(this.value);ClearDescription('txtSourceClientName');ClearDescription('txtSecondHolderName');ClearDescription('txtThirdHolderName'); GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',this.value,'txtSourceClientName,txtSecondHolderName,txtThirdHolderName');"
												maxLength="8" width="137" height="20" name="txtSourceClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSourceClient" class="InputButton"
												onclick="cmdSearchSourceClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
										<TD><INPUT style="WIDTH: 260px; HEIGHT: 20px" id="txtSourceClientName" class="InputText" tabIndex="-1"
												readOnly width="271" size="34" height="20" name="txtSourceClientName" runat="server">&nbsp;</TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 23px"></TD>
										<TD style="HEIGHT: 23px"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRejectionCode" value="0" size="1" type="hidden"
												name="hdnRejectionCode" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnBoStatus" size="1" type="hidden" name="hdnBoStatus"
												runat="server"></TD>
										<TD><INPUT style="WIDTH: 260px; HEIGHT: 20px" id="txtSecondHolderName" class="InputText" tabIndex="-1"
												readOnly width="271" size="34" height="20" name="txtThirdHolderName" runat="server"
												Enabled="False"></TD>
									</TR>
									<TR>
										<TD><B>Target Details</B></TD>
										<TD><INPUT onblur="try{document.all('txtCMBPId').focus();}catch(e){}" id="optMkt" onclick="ShowMktTab(); try { document.all('txtCMBPId').focus(); } catch (e) { }"
												value="Market" CHECKED type="radio" name="optMktGroup" runat="server">&nbsp;Market
											<INPUT id="optOffMkt" onclick="ShowOffMktTab();" value="OffMarket" type="radio" name="optMktGroup"
												runat="server">&nbsp;Off Market<INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnLastModifiedOn" size="1" type="hidden"
												name="Hidden1" runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnClientId" size="1" type="hidden" name="Hidden1"
												runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnHideCcDetails" size="1" type="hidden" name="Hidden1"
												runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnInstCount" size="1" type="hidden" name="hdnInstCount"
												runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnInstPunched" size="1" type="hidden" name="hdnInstPunched"
												runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnSuppressWarnings" size="1" type="hidden"
												name="hdnSuppressWarnings" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnRequestMode" size="1" type="hidden" name="hdnRequestMode"
												runat="server"><INPUT style="WIDTH: 7px; HEIGHT: 19px" id="hdnWarnings" size="1" type="hidden" name="hdnWarnings"
												runat="server"><INPUT style="WIDTH: 7px; HEIGHT: 19px" id="hdnNextInstId" size="1" type="hidden" name="hdnNextInstId"
												runat="server"><INPUT style="WIDTH: 7px; HEIGHT: 19px" id="hdnRejCode" size="1" type="hidden" name="hdnRejCode"
												runat="server"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnHasWarnings" size="1" type="hidden" name="hdnHasWarnings"
												runat="server"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnRGESSFLAG" size="1" type="hidden" name="hdnRGESSFLAG"
												runat="server"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnDPId" size="1" type="hidden" name="hdnDPId"
												runat="server"><INPUT type=hidden style="WIDTH: 24px; HEIGHT: 19px" 
                                                 id="hdnlstTradeReasonold" value="1" name="hdnlstTradeReasonold" runat="server" >
												 <INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnStampDutyRate" size="1" type="hidden" name="hdnStampDutyRate"
												runat="server"></TD>
										<TD><INPUT style="WIDTH: 260px; HEIGHT: 20px" id="txtThirdHolderName" class="InputText" tabIndex="-1"
												readOnly width="271" size="37" height="20" name="txtISINShortName" runat="server"></TD>
									</TR>
									<TR id="RowMarket" runat="server">
										<TD colSpan="4">
											<TABLE id="tblMkt" border="0" cellSpacing="0" cellPadding="0" width="100%" runat="server">
												<TR>
													<TD colSpan="4"><STRONG>Market Transfer</STRONG></TD>
												</TR>
												<TR>
													<TD width="20%">DP Id
													</TD>
													<TD width="30%"><INPUT onblur="CheckDpId()" style="WIDTH: 137px; HEIGHT: 20px" id="txtDPId" class="InputText"
															onchange="ClearDescription('txtDPName');GET_DECRIPTION_FOR_CODE('ACCTTRAN','DPNAME',this.value,'txtDPName,');"
															value="IN" maxLength="8" width="137" height="20" name="txtDPId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchDPId" class="InputButton" onclick="cmdSearchDPId_Onclick();"
															runat="server">...</BUTTON></TD>
													<TD width="50%"><INPUT style="WIDTH: 263px; HEIGHT: 20px" id="txtDPName" class="InputText" tabIndex="-1"
															readOnly width="273" size="35" height="20" name="txtDPName" runat="server">&nbsp;</TD>
												</TR>
												<TR id="trMktCM" runat="server">
													<TD>To CM BP ID</TD>
													<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtCMBPId" class="InputText" onkeypress="ValidateCMBPId()"
															onchange="txtCMBPId_onchange();ClearDescription('txtCMBPName');setCmBpCcId(this.value);GET_DECRIPTION_FOR_CODE('ACCTTRAN','CMBPID',this.value,'txtCMBPName,txtDPId,txtDPName,lstCcInfo');CheckQuantityFlag();"
															value="IN" maxLength="8" width="137" height="20" name="txtCMBPId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchCMBPId" class="InputButton" onclick="cmdSearchCMBPId_Onclick();"
															runat="server" value="Save">...</BUTTON></TD>
													<TD><INPUT style="WIDTH: 263px; HEIGHT: 20px" id="txtCMBPName" class="InputText" tabIndex="-1"
															readOnly width="273" size="35" height="20" name="txtCMBPName" runat="server">&nbsp;</TD>
												</TR>
												<TR>
													<TD>Client Id (Indv/Corp)</TD>
													<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientId" class="InputText" onchange="txtTargetClientId_onchange();ClearDescription('txtTargetClientName')"
															maxLength="8" width="137" height="20" name="txtTargetClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchTargetClient" class="InputButton"
															onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
													<TD><INPUT style="WIDTH: 263px; HEIGHT: 20px" id="txtTargetClientName" class="InputText" tabIndex="-1"
															readOnly width="273" size="35" height="20" name="txtTargetClientName" runat="server">&nbsp;</TD>
												</TR>
											</TABLE>
											<TABLE id="tblCCDetails" border="0" cellSpacing="0" cellPadding="0" width="100%" runat="server">
												<TR>
													<TD style="HEIGHT: 14px"><STRONG><B>CC Details</B></STRONG></TD>
													<TD style="HEIGHT: 14px"></TD>
													<TD style="HEIGHT: 14px"></TD>
												</TR>
												<TR id="CC_Id">
													<TD width="20%">CC Id</TD>
													<TD colSpan="2"><SELECT style="WIDTH: 292px" id="lstCcInfo" tabIndex="0" onchange="CcInfo_onchange(this.id,'lstMarketType');CheckQuantityFlag();"
															name="lstCcInfo" runat="server">
															<option selected value="0">- Select CC Details -</option>
														</SELECT>
														<!-- <INPUT class="InputText" id="txtCCId" onblur="EnableMarketType();" style="WIDTH: 137px; HEIGHT: 20px" type="text" maxLength="8" runat="server" WIDTH="136px" Height="20px">
												</TD>
												<TD><INPUT class="InputText" id="txtCCName" style="WIDTH: 236px; HEIGHT: 20px" readOnly type="text" size="34" runat="server" WIDTH="273px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchCCId" style="WIDTH: 20px; HEIGHT: 20px" name="cmdSaveBtn" type="button" runat="server" value="Save">...</BUTTON>
												--></TD>
												</TR>
												<TR id="Market_Type">
													<TD>Market Type</TD>
													<TD><SELECT style="WIDTH: 166px" id="lstMarketType" name="lstMarketType" runat="server">
															<option selected value="0">--Select Market Type---</option>
														</SELECT>
														<!--<INPUT class="InputText" id="txtMarketType" style="WIDTH: 23px; HEIGHT: 20px" type="text" size="1" runat="server" WIDTH="24px" Height="20px">
													<INPUT class="InputText" id="txtMarketDesc" style="WIDTH: 118px; HEIGHT: 20px" readOnly type="text" size="14" runat="server" WIDTH="101px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchMarketType" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchMarketType_Onclick();" type="button" runat="server">...</BUTTON>
													--></TD>
                                                   <%-- //byp--%>
													<TD>Settlement No&nbsp;&nbsp; <INPUT style="WIDTH: 147px; HEIGHT: 20px" id="txtSettlementNo" class="InputText" maxLength="7"
															width="133" size="19" height="20" name="txtSettlementNo" runat="server" onchange="txtSettlementNo_Onchange();">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSettlementNo" class="InputButton"
															onclick="cmdSearchSettlementNo_Onclick();" runat="server">...</BUTTON></TD>
												</TR>
											</TABLE>
											<TABLE id="tblDeadLinedate" border="0" cellSpacing="0" cellPadding="0" width="100%" runat="server">
												<TR>
													<TD width="20%">&nbsp;</TD>
													<TD width="30%"></TD>
													<TD width="50%">Dead Line date&nbsp;
														<DIV style="WIDTH: 212px; DISPLAY: inline; HEIGHT: 15px" id="lblDeadLineDate" runat="server"
															ms_positioning="FlowLayout"></DIV>
													</TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR id="RowOffMarket" runat="server">
										<TD width="100%" colSpan="4">
											<TABLE id="tblOffMkt" border="0" cellSpacing="0" cellPadding="0" width="100%" runat="server">
												<TR>
													<TD><STRONG>Off Market Transfer</STRONG></TD>
												</TR>
												<TR>
													<TD width="20%">DP Id</TD>
													<TD width="30%"><INPUT onblur="CheckDpId()" style="WIDTH: 137px; HEIGHT: 20px" id="txtDpIdOffMkt" class="InputText"
															onchange="ClearDescription('txtDpNameOffMkt');GET_DECRIPTION_FOR_CODE('ACCTTRAN','DPNAME',this.value,'txtDpNameOffMkt,');"
															value="IN" maxLength="8" width="137" height="20" name="txtDpIdOffMkt" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchDPIdOffMkt" class="InputButton" onclick="cmdSearchDPIdOffMkt_Onclick();"
															runat="server">...</BUTTON></TD>
													<TD width="50%"><INPUT style="WIDTH: 261px; HEIGHT: 20px" id="txtDpNameOffMkt" class="InputText" tabIndex="-1"
															readOnly width="273" size="35" height="20" name="txtDpNameOffMkt" runat="server">&nbsp;</TD>
												</TR>
												<TR>
													<TD>Client Id (Simple/Corp)</TD>
													<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdOffMkt" class="InputText"
															onchange="ClearDescription('txtTargetClientNameOffMkt');txtTargetClientIdOffMkt_onChange()"
															maxLength="8" width="137" height="20" name="txtTargetClientIdOffMkt" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchTargetClientOffMkt" class="InputButton"
															onclick="cmdSearchTargetClientOffMkt_Onclick();" runat="server" value="Save">...</BUTTON></TD>
													<TD><INPUT style="WIDTH: 261px; HEIGHT: 20px" id="txtTargetClientNameOffMkt" class="InputText"
															tabIndex="-1" readOnly width="273" size="35" height="20" name="txtTargetClientNameOffMkt"
															runat="server">&nbsp;</TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR>
										<TD>ISIN</TD>
										<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtISINNo" class="InputText" onchange="ClearDescription('txtISINShortName');GET_DECRIPTION_FOR_CODE('ACCTTRAN','ISIN',this.value,'txtISINShortName,');CheckQuantityFlag();"
												value="INE" maxLength="12" width="134" height="20" name="txtISINNo" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchISIN" class="InputButton" onclick="cmdSearchISIN_Onclick();"
												name="cmd" runat="server" value="...">...</BUTTON></TD>
										<TD><INPUT style="WIDTH: 261px; HEIGHT: 20px" id="txtISINShortName" class="InputText" tabIndex="-1"
												readOnly width="273" size="35" height="20" name="txtISINShortName" runat="server">&nbsp;</TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 21px"></TD>
										<TD style="HEIGHT: 21px" id="tdQtyFlg" disabled runat="server"><INPUT id="optQuantity" tabIndex="0" onclick="EnableDisable();" value="Q" CHECKED type="radio"
												name="Quantity" runat="server">Quantity<INPUT id="optAllUnits" tabIndex="0" onclick="EnableDisable();" value="A" type="radio"
												name="Quantity" runat="server">All Units<INPUT id="optAmount" disabled tabIndex="0" onclick="EnableDisable();" value="N" type="radio"
												name="Quantity" runat="server">Amount</TD>
										<TD style="HEIGHT: 21px" align="left"></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 21px"><asp:label id="lblQuantity" Width="160px" runat="server">Quantity</asp:label></TD>
										<TD style="HEIGHT: 21px"><INPUT style="HEIGHT: 20px" dir="rtl" id="txtQuantity" class="InputText" maxLength="15"
												size="18" name="Text1" runat="server">&nbsp;<BUTTON accessKey="h" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdHolding"
												class="InputButton" onclick="cmdHoldings_Click();" name="cmd" runat="server" value="...">H</BUTTON>&nbsp;<BUTTON accessKey="v" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdValuation"
												class="InputButton" onclick="cmdValuation_onclick();" name="cmd" runat="server" value="...">V</BUTTON></TD colspan="3">
										 <td>  <span id="NumerWords"></span></td> 
	
									</TR>
                                    <tr>
                                        <TD style="HEIGHT: 21px" align="left">Execution Date</td>
                                            <td>
                                             <INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtExecutionDate" class="InputText" value="dd/mm/yyyy"
												maxLength="10" width="96" height="20" name="txtExecutionDate" runat="server"></TD>
                                    </tr>
									<TR id="trOrderQuantity" runat="server">
										<TD style="HEIGHT: 21px">Quantity Ordered</TD>
										<TD style="HEIGHT: 21px"><INPUT style="WIDTH: 137px; HEIGHT: 20px" dir="rtl" id="txtOrdereQty" class="InputText"
												maxLength="16" size="17" name="txtOrdereQty" runat="server"></TD>
										<TD style="HEIGHT: 21px" align="left"></TD>
									</TR>
									<TR>
										<TD>Remarks</TD>
										<TD><INPUT style="WIDTH: 205px; HEIGHT: 20px" id="txtRemarks" class="InputText" maxLength="20"
												width="202" size="28" height="20" name="txtRemarks" runat="server">
										</TD>
										<TD>&nbsp;
											<asp:checkbox id="chkFAX" runat="server" WIDTH="108px" Enabled="False" Text="FAX Indemnity"></asp:checkbox><asp:checkbox id="chkBillable" Font-Size="X-Small" runat="server" WIDTH="68px" Enabled="False"
												Text="Billable" Checked="True"></asp:checkbox></TD>
									</TR>
									<TR id="trTransferReasonCode" style="DISPLAY: none"  runat="server">
										<TD style="HEIGHT: 21px">Off Market Reason Code</TD>
										<TD style="HEIGHT: 21px">
											<SELECT id="ddlTransferReasonCode" runat="server" NAME="ddlTransferReasonCode" style="WIDTH: 206px" onchange="ddlTransferReasonCode_Onchange();" >
												<option selected value="0">--Select--</option>
											</SELECT>
										</TD>
                                        <td>Stamp Duty Paid By&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optStpDP" value="0" type="radio" name="RadioGroupStpInd" runat="server">Depository Participant&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT id="optStpClient" value="1" type="radio" name="RadioGroupStpInd" runat="server">&nbsp;Client&nbsp;</TD>
									</TR>
									<TR id="trInstReason">
										<TD>Reason/Purpose</TD>
										<TD><INPUT style="WIDTH: 205px; HEIGHT: 20px" id="txtInstPurpose" class="InputText" maxLength="22"
												width="202" size="28" height="20" name="txtInstPurpose" runat="server" >&nbsp;<BUTTON id="cmdOffMarketTransfer" 
                                                class="InputButton" onclick=cmdSearchOffMarketTransfer_Onclick(); name="cmdOffMarketTransfer" 
                                                 runat="server" value="...">...</BUTTON> 
                                                <INPUT  style="WIDTH: 13px; HEIGHT: 19px" id="hdnRelationshipCode" size=1 
                                                type=hidden name="hdnSuppressWarnings" runat="server">
                                                <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="HdnIsMandetory" size="1" type="hidden" name="HdnIsMandetory"
												runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 16px; HEIGHT: 19px" id="hdnConfirm" size="1" type="hidden"
												name="HdnIsMandetory" runat="server"></TD>
									    <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
                                        <td id="tddateofreceipt"  runat="server">Date of Receipt
									<INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtDocumentRecivedDate" class="InputText" value="dd/mm/yyyy"
											maxLength="10" width="96" size="8" height="20" name="txtDocumentRecivedDate" runat="server"></td>
										<%--<TD><INPUT id="optWithoutConFlag" value="Without Consideration Flag" type="radio" runat="server">&nbsp;Without Consideration Flag</TD>--%>
                                         <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
									</TR>
									<TR id="trInstConsideration">
										<TD>Consideration</TD>
										<TD><INPUT style="WIDTH: 205px; HEIGHT: 20px" id="txtInstConsideration" class="InputText" maxLength="15"
												width="202" size="28" height="20" name="txtInstConsideration" runat="server">
												&nbsp;
                                            <BUTTON accessKey="s" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdStampDuty"
												class="InputButton"  name="cmdStmpDuty" onclick="cmdStampDuty_onclick();" runat="server" value="...">S</BUTTON>
												</TD>
									<%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
                                    <TD id="tddelayReason"  runat="server">Reason for Delay Processing
                                        <INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtDelayReforTraProces" class="InputText" tabIndex="-1"
											 width="271" size="100" height="20" name="txtDelayReforTraProces" runat="server">
                                    </TD>
									  <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
									</TR>

                    <TR id="trEarilyPayIn"; style="display:none;">
                                    
                                    <TD>block Early Pay-In</TD>  
                                      <TD><INPUT  id="optEarlyPayYes" type="radio" name="optEarlyPayGroup" runat="server">&nbsp;YES
                                          <INPUT id="optEarlyPayNo"   type="radio" name="optEarlyPayGroup" runat="server">&nbsp;NO


                                         <%--&nbsp;YES<INPUT id="chkEarlyPayYes"  tabIndex="0" type="checkbox" name="chkEarlyPayYes" runat="server" Width="108" onchange="chkchangedonoff();">
                                          &nbsp;NO<INPUT id="chkEarlyPayNo" tabIndex="0" type="checkbox" name="chkEarlyPayNo" runat="server" Width="108" onchange="chkchangedonoff1();">--%>

                                        </TD>



                                        </TR>
       
                <!--Added by Abhilash  -->
                <tr id="trDetails1">
                <td>
                    Mode of Payment
                </td>
                    <td>
                        <select id="ddlPaymentMode" style="width: 144px" tabindex="1" name="ddlPaymentMode" runat="server">
                            <option value="1">Cash</option>
                            <option value="2">Cheque/DD/PO</option>
                            <option value="3">Electronic Payment</option>                            
                        </select>
                    </td>

                    <td>Buyer's Bank Account Number&nbsp; <INPUT class="InputText" id="txtBankAcctNo" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtBankAcctNo" runat="server" Width="150" Height="20">
                    </td>
                </tr>
                <tr id="trDetails2">
                    <td>
                        Buyer's Bank Name
                    </td>
                      <td>
                           <INPUT class="InputText" id="txtBankName" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtBankName" runat="server" Width="150" Height="20">
                    </td>
                      <%--<td>
                         Buyer's Branch Name
                    </td>
                      <td>
                          <INPUT class="InputText" id="txtBranchName" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtBranchName" runat="server" Width="150" Height="20">
                    </td>--%>
                </tr>
                <tr id="trDetails3">
                    <td>
                        Buyer's Name(s)
                    </td>
                    <td>
                        <INPUT class="InputText" id="txtTransfereeName" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtTransfereeName" runat="server" Width="150" Height="20">
                    </td>
                    <%-- <td>
                         Payment Date
                    </td>
                    <td>
                        <INPUT class="InputText" value="dd/mm/yyyy" id="txtDateofIssue" name="txtDateofIssue" runat="server"  style="width:96px; HEIGHT: 20px" tabIndex="0" maxLength="10"
							size="11">
                    </td>--%>
                    <td>Payment Date&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;  
                        <INPUT class="InputText" value="dd/mm/yyyy" id="txtDateofIssue" name="txtDateofIssue" runat="server"  style="width:96px; HEIGHT: 20px" tabIndex="0" maxLength="10"
							size="11"></td>
                </tr>
                <tr id="trDetails4">
                    <td>
                        Trasanction Ref Number
                    </td>
                    <td>
                         <INPUT class="InputText" id="txtChequeRefNo" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtChequeRefNo" runat="server" Width="150" Height="20">
                    </td>
                </tr>
                <!-- End -->

									<TR style="DISPLAY: none" id="BORej" runat="server">
										<TD>Rejected Reason
										</TD>
										<TD colSpan="2"><TEXTAREA style="WIDTH: 404px; HEIGHT: 32px" id="txtBORejReason" tabIndex="7" cols="48" readOnly name="txtBORejReason" runat="server">										</TEXTAREA></TD>
									</TR>
									<TR style="DISPLAY: none" id="DPMRej1" runat="server">
										<TD style="HEIGHT: 21px">Rejected Reason 1</TD>
										<TD style="HEIGHT: 21px" colSpan="2"><INPUT style="WIDTH: 402px; HEIGHT: 20px" id="txtDPMRejReason1" class="InputText" disabled tabIndex="-1" name="txtDPMRejReason1" runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnOPMode" size="1" type="hidden" name="hdnOPMode"
												runat="server"></TD>
									</TR>
                                    <%--Block Mechanism Circular  103 & 143 Policy-Annexure Start 05/08/2022--%>
                                    <TR style="DISPLAY: inline" id="TRClientUCC" runat="server">
										<TD style="HEIGHT: 21px">Client UCC</TD>
										<TD style="HEIGHT: 21px" colSpan="2"><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientUCC" class="InputText" tabIndex="-1" name="txtClientUCC" MaxLength="11" runat="server"></TD>
									</TR>
                                    <TR style="DISPLAY: inline" id="TRTradingMemberId" runat="server">
										<TD style="HEIGHT: 21px">Trading Member Id</TD>
										<TD style="HEIGHT: 21px"><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtTradingMemberId" class="InputText" tabIndex="-1" name="txtTradingMemberId" MaxLength="16" runat="server"></TD>
                                        <td>Block Indicator&nbsp;&nbsp;
                                            <SELECT id="lstBlockIndicator" runat="server" NAME="lstBlockIndicator" style="WIDTH: 200px">
												<option selected value="0">--Select--</option>
                                                <option value="1">Block with Early Pay-in</option>
                                                <option value="2">Block with No Early Pay-in</option>
											</SELECT>
                                        </td>
									</TR>
                                    <TR style="DISPLAY: inline" id="TRExchangeId" runat="server">
										<TD style="HEIGHT: 21px">Exchange Id</TD>
										<TD style="HEIGHT: 21px"><SELECT id="lstExchnageId" runat="server" NAME="lstExchnageId" style="WIDTH: 150px">
												<option selected value="00">--Select--</option>
                                                <option value="01">NSE</option>
                                                <option value="02">BSE</option>
                                                <option value="03">MSEI</option>
                                                <option value="04">NCDEX</option>
                                                <option value="05">MCX</option>
                                                <option value="06">ICEX</option>
											</SELECT></TD>
                                        <td><asp:checkbox style="Z-INDEX: 0" id="ChkCustTranFlag" runat="server" WIDTH="508px" Text="Custodial Transaction Flag" onclick="chkShowCPCode_onclick()"></asp:checkbox></td>
									</TR>
                                     <TR style="DISPLAY: inline" id="TRSegmentId" runat="server">
										<TD style="HEIGHT: 21px">Segment Id</TD>
										<TD style="HEIGHT: 21px"><SELECT id="lstSegmentId" runat="server" NAME="lstSegmentId" style="WIDTH: 200px">
												<option selected value="00">--Select--</option>
                                                <option value="01">Cash Market</option>
                                                <option value="02">Future and Options Physical</option>
                                                <option value="03">SLB</option>
                                                <option value="04">OFC</option>
                                                <option value="05">Debt</option>
                                                <option value="06">Auction Cash,SLB,FO</option>
                                                <option value="07">SME</option>
											</SELECT></TD>
                                         <td></td>
									</TR>
                                    <tr id="TRCPCode" style="DISPLAY: none" runat="server">
                                        <td>CP Code</td>
                                        <td>
                                            <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtCPCode" class="InputText" name="txtCPCode" MaxLength="12" runat="server">
                                        </td>
                                    </TR>
                                    <TR id="AutoPleFlagUnSecurities" style="DISPLAY: inline" runat="server">

                                        <td><asp:checkbox style="Z-INDEX: 0" id="ChekAutoPleFlagUnSecurities" runat="server" WIDTH="240px" Text="Auto Pledge Flag for Unpaid Securities" onclick="AutoPleFlagUnSecurities_onchange()"></asp:checkbox>
									</td>
                                         </TR>
                                    <TR id="PledgeeID" style="DISPLAY: inline" runat="server">
                                        <td style="HEIGHT: 21px">
                                            Pledgee DP ID 
                                          </td>
                                         <td style="HEIGHT: 21px">
                                             <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtPledgeeDPID" class="InputText" tabIndex="-1" name="txtPledgeeDPID " MaxLength="8" runat="server">
                                       
                                             </td>
                                       <%--  </TR>
                                         <TR id="PledgeeClientID" style="DISPLAY: inline" runat="server">--%>
                                        <td style="HEIGHT: 21px">
                                            Pledgee Client ID &nbsp;&nbsp;
                                          <%--</td>
                                         <td>--%>
                                             <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtPledgeeClientID" class="InputText" tabIndex="-1" name="txtPledgeeClientID" MaxLength="8" runat="server">
                                       
                                             </td>
                                    </TR>
									<%--Block Mechanism Circular 103 & 143 Policy-Annexure End--%>                                    
                                    
									<TR id="TrConfirm" style="DISPLAY: none" runat="server">
										<TD style="HEIGHT: 21px" colspan="3">
											<asp:checkbox style="Z-INDEX: 0" id="ChkConfirm" runat="server" WIDTH="508px" Text="Please confirm it if followup done with client,regarding receipt of instruction."></asp:checkbox>
										</TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 21px">&nbsp;&nbsp;&nbsp;</TD>
										<TD style="HEIGHT: 21px" colSpan="2" align="right">
											<TABLE id="tblSearchFilter" border="1" cellSpacing="1" cellPadding="1" width="332">
												<TR>
													<TD align="right">Search Filter<INPUT onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px" id="txtSearchInstCategory"
															class="InputText" value="A" maxLength="1" width="137" size="1" height="20" name="txtSearchInstCategory" runat="server"><INPUT style="WIDTH: 31px; HEIGHT: 20px" id="txtSearchInstType" class="InputText" value="904"
															maxLength="3" width="137" size="1" height="20" name="txtSearchInstType" runat="server"><INPUT onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px" id="txtSearchBranchCode"
															class="inputtext" maxLength="3" width="137" height="20" name="txtSearchInstType" runat="server"><INPUT onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px" id="txtSearchInstIdNumeric"
															class="inputtext" maxLength="7" name="Text2" runat="server">
													</TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR>
										<TD colSpan="4" align="right">
											<TABLE id="Table5" border="0" cellSpacing="0" cellPadding="0">
												<TR>
													<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdSetRejectionReason" class="inputButton"
															onclick="return cmdSetRejectionReason_onclick();" value="Set Reason" type="button"
															name="cmdSetRejectionReason" runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdCancel" class="inputButton" onclick=" return CancelInst();"
															value="Cancel" type="submit" name="cmdCancel" runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdReject" class="inputButton" onclick=" return RejectInst();"
															value="Reject" type="submit" name="cmdReject" runat="server"><INPUT accessKey="x" style="WIDTH: 80px; HEIGHT: 20px" id="cmdRelease" class="inputbutton"
															onclick="return ReleaseInst();" value="Release" type="submit" name="cmdRelease" runat="server"><INPUT accessKey="e" style="WIDTH: 80px; HEIGHT: 20px" id="cmdPrev" class="inputbutton"
															onclick="return cmdPrev_Click();" value="Prev" type="submit" name="cmdPrev" runat="server"><INPUT accessKey="x" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNext" class="inputbutton"
															onclick="cmdNext_Click();" value="Next" type="submit" name="cmdNext" runat="server"></TD>
													<TD><asp:button accessKey="R" id="cmdReloadValues" Width="80px" runat="server" CssClass="inputButton"
															Text="Reset" BorderStyle="Groove" Visible="False" Height="20px"></asp:button></TD>
													<TD><INPUT accessKey="P" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNew" class="InputButton"
															onclick="ClearNewDetails();" value="Copy" type="button" name="cmdNew" runat="server"></TD>
													<TD><INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdOnlySave" class="InputButton"
															tabIndex="0" onclick="return ValidateInputForm();" value="Save" type="submit" name="cmdOnlySave"
															runat="server"></TD>
													<TD><INPUT accessKey="W" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveNew" class="InputButton"
															onclick="return ValidateInputForm();" value="Save &amp; New" type="submit" name="cmdSaveNew"
															runat="server"></TD>
													<TD><INPUT accessKey="P" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveAcTransferDetails" class="InputButton"
															onclick="return ValidateInputForm()" value="Save &amp; Copy " type="submit" name="cmdSaveAcTransferDetails"
															runat="server"><INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
															onclick="return ValidateInputForm()" value="Confirm" type="submit" name="cmdConfirm" runat="server"></TD>
													<TD><BUTTON accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
															onclick="ClearDetails();" runat="server">Clear</BUTTON></TD>
													<TD><asp:button accessKey="B" id="cmdBack" Width="80px" runat="server" CssClass="inputButton" Text="Back"
															BorderStyle="Groove" Visible="False" Height="20px"></asp:button></TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
								</TBODY>
							</TABLE>
							<table width="100%">
								<TR id="SignatureHead">
									<TD width="50%" colSpan="2" align="left"><b>Client Signature</b></TD>
									<TD width="50%" colSpan="2" align="left"><b>POA Signature</b></TD>
								</TR>
								<TR id="SignatureFrame">
									<TD width="50%" colSpan="2" align="left"><IFRAME style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 220px" id="frmClientSignature"></IFRAME>
									</TD>
									<TD width="50%" colSpan="2" align="left"><IFRAME style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 220px" id="frmPOASignature"></IFRAME>
									</TD>
								</TR>
								<tr>
									<TD vAlign="top" colSpan="4" align="left"><span id="spnOprDtls"></span></TD>
								</tr>
								<tr>
									<td vAlign="top" colSpan="4">
										<table border="0" width="100%">
											<tr>
												<td width="20%">Entry By</td>
												<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtEntryBy" class="InputText" tabIndex="-1"
														readOnly width="137" size="50" height="20" name="txtEntryBy" runat="server"></td>
											</tr>
											<tr>
												<td>Authorized By</td>
												<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtAuthoBy" class="InputText" tabIndex="-1"
														readOnly width="137" size="35" height="20" name="txtAuthoBy" runat="server"></td>
											</tr>
											<tr>
												<td>Authorized By2</td>
												<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtAuthoBy2" class="InputText" tabIndex="-1"
														readOnly width="137" size="35" height="20" name="txtAuthoBy2" runat="server">&nbsp;
												</td>
											</tr>
											<tr>
												<td>Last Modified On</td>
												<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtLastModifiedBy" class="InputText" tabIndex="-1"
														readOnly width="137" size="35" height="20" name="txtLastModifiedBy" runat="server">&nbsp;
												</td>
											</tr>
										</table>
									</td>
								</tr>
							</table>
							<table>
								<tr>
									<td colSpan="3"><IFRAME style="WIDTH: 105.4%; DISPLAY: none; HEIGHT: 291px" id="frmScanSign"></IFRAME>
									</td>
								</tr>
							</table>
							&nbsp;</FORM>
					</TD>
				</TR>
			</TABLE>
		</DIV>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Messages</u></span>
		</div>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			id="divErrors" runat="server"></SPAN></div>
	</BODY>
</HTML>
