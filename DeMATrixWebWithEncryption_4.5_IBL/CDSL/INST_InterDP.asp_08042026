<%@ Page Language="c#" CodeBehind="INST_InterDP.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_InterDP" %>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<html>
<head>
    <title>Inter Depository</title>
    <meta content="False" name="vs_showGrid">
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
    <meta content="C#" name="CODE_LANGUAGE">
    <meta content="JavaScript" name="vs_defaultClientScript">
    <meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
    <link href="../cdsl/css/eDPBOSS.css" type="text/css" rel="stylesheet">
    <link href="../cdsl/css/menu.css" type="text/css" rel="stylesheet">
    <script language="Javascript" src="../core/scripts/menu.js"></script>
    <%--<script language="Javascript" src="../core/scripts/util.js"></script>--%>
    <script language="javascript" src="../Core/Scripts/util.js"></script>
    <script language="Javascript" src="../core/scripts/maskcontrols.js"></script>
    <script language="Javascript" src="scripts/util.js"></script>
    <script language="Javascript" src="scripts/tabsheet.js"></script>
    <script>
        var SettlemenPocketFlag = "FALSE";
        var selectedExchange;
        var selectedMarket;
        var selectedSourceExchange;
        var selectedSourceMarket;

        function getScannedSlipInputs() {
            var instCode;
            instCode = "D";

            var retStr = instCode + '~' + document.all("txtSlipSeries").value + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
            return retStr;

        }
        function lstTradeReason_onchange() {
            var lstElement = document.getElementById("lstTradeReason").value;
           
            if (lstElement == 31) {

                document.all("cmdOffMarketTransfer").style.display = "inline";
                document.all("txtRemarks").readOnly = true;
                if (document.all("hdnOPMode").value == "ADD" || document.all("hdnOPMode").value == "")
                    document.all("txtRemarks").value = "";
                if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_UPDATE" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_COPY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_NEW") {
                    document.all("txtRemarks").value = "";
                }

            }
            else {
                document.all("cmdOffMarketTransfer").style.display = "none";
                document.all("txtRemarks").readOnly = false;
                //document.all("txtRemarks").value = "";
                if (document.all("hdnOPMode").value == "ADD" || document.all("hdnOPMode").value == "")
                    document.all("txtRemarks").value = "";
                if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY") {
                    document.all("txtRemarks").value = "";
                }
                if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_UPDATE" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_COPY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_NEW") {
                    document.all("txtRemarks").value = "";
                }
            }
            document.all("hdnlstTradeReasonold").value = document.getElementById("lstTradeReason").value;

        }
        function txtTargetCMBPID_onchange() {
            if (document.all("txtTargetCMBPID").value == "") {
                document.all("lstExchangeInfo").value = "-1";
                document.all("lstTargetMarketType").value = "-1";
                document.all("txtTargetSettlementNo").value = "";
                document.all("trTargetExchange").style.display = "none";
                if (document.getElementById("trSourceExchange").style.display != "inline") {
                    ShowPaymentDetails();
                }
            }
            else {
                document.all("trTargetExchange").style.display = "inline";
                HidePaymentDetails();
            }
        }

        function cmdSearchSettlement_onClick() {
            var retVal;
            var oArg = new Object();
            var sExchangeId = document.all("lstExchangeInfo").value;

            if (document.all("lstTargetMarketType").value == -1) {
                alert("Please Select Market Type");
                return;
            }

            oArg.ExchangeId = sExchangeId;
            oArg.MarketType = document.all("lstTargetMarketType").value;
            retVal = window.showModalDialog("FrameSettlementHelpList.htm", oArg);
			/*
			if(sExchangeId.length!=0)
			{				
				oArg.ExchangeId=sExchangeId;
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 				
			}
			else			
			
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 
			*/
            if (retVal != null) {
                var SettlementNo = retVal.SettlementID;
				/*var len = SettlementNo.length;
				var end1 = len - 7;
				var SettlementNoPart1 = "";
				SettlementNoPart1 = SettlementNo.substring(0,end1);
				
				var end2 = SettlementNo.length;
				var start2 = end2 - 7;
				var SettlementNoPart2 = "";
				SettlementNoPart2 = SettlementNo.substring(start2,end2);
				
				document.all("txtSettlementNo").value=SettlementNoPart1;*/
                document.all("txtTargetSettlementNo").value = SettlementNo;


                //document.all("txtSettlementNo").value=retVal.SettlementID;
                //document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
            }
            return;
        }
        function cmdSourceSettlementHelplist_onClick() {
            var retVal;
            var oArg = new Object();
            var sExchangeId = document.all("lstSourceExchangeId").value;

            if (document.all("lstSourceMarketType").value == -1) {
                alert("Please Select Market Type");
                return;
            }

            oArg.ExchangeId = sExchangeId;
            oArg.MarketType = document.all("lstSourceMarketType").value;
            retVal = window.showModalDialog("FrameSettlementHelpList.htm", oArg);
			/*
			if(sExchangeId.length!=0)
			{				
				oArg.ExchangeId=sExchangeId;
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 				
			}
			else			
			
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 
			*/
            if (retVal != null) {
                var SettlementNo = retVal.SettlementID;
				/*var len = SettlementNo.length;
				var end1 = len - 7;
				var SettlementNoPart1 = "";
				SettlementNoPart1 = SettlementNo.substring(0,end1);
				
				var end2 = SettlementNo.length;
				var start2 = end2 - 7;
				var SettlementNoPart2 = "";
				SettlementNoPart2 = SettlementNo.substring(start2,end2);
				
				document.all("txtSettlementNo").value=SettlementNoPart1;*/
                document.all("txtSourceSettlementNo").value = SettlementNo;


                //document.all("txtSettlementNo").value=retVal.SettlementID;
                //document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
            }
            return;
        }


        function cmdSearchInstPurpose_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = 'ACTIVE';
            retVal = window.showModalDialog("../CDSL/FrameInstPurposeHelpList.htm", oArg);
            if (retVal != null) {
                document.getElementById("txtInstPurpose").value = retVal.sInstReason;
            }
            return;
        }
        function cmdNext_Click() {
            try {

				/*var currInstId =  document.all("txtInstId").value;
				InstrNode = NavigateCachedInstructions(currInstId,'N',null);
				//PopulateDetailsFromCache(InstrNode);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
				//alert(document.all("hdnNextInstId").value);
				return true;
				*/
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
                    //alert("inside else");
                    var currInstId = document.all("txtInstId").value;
                    //alert("cuurent Is is " + currInstId);
                    var InstrNode = NavigateCachedInstructions(currInstId, 'N', null);
                    document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text;
                    //alert("Next Id is " + document.all("hdnNextInstId").value);
                }
                return true;

            }
            catch (e) {
                var ShowNextInstCriteria = getKeyValueSetting('ShowNextInstCriteria', 'CDSL');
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

                //document.all("hdnNextInstId").value = currInstId;
                //alert("No records to display");		
                return true;

                //document.all("hdnNextInstId").value = "-1";
                //alert("No records to display");
                //return false;
            }
        }
        function ShowErrorForNoNextRecord() {
        }
        function cmdPrev_Click() {
            try {
                var currInstId = document.all("txtInstId").value;
                InstrNode = NavigateCachedInstructions(currInstId, 'P', null);
                //PopulateDetailsFromCache(InstrNode);
                document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text;
                // alert("Next Id:"+document.all("hdnNextInstId").value);
                return true;
            }
            catch (e) {
                document.all("hdnNextInstId").value = "-1";
                alert("No records to display");
                return false;
            }
        }
        function cmdSetRejectionReason_onclick() {
            var rejectionReasonCode;
            var retVal;
            var currInstId = document.all("txtInstId").value;
            //var instCode = currInstId.substring(0,1);
            //alert("Inst Code Is:"+instCode);
            var instCode = "D";
            rejReasonCode = document.all("hdnRejectionCode").value;

            var oArg = new Object();
            oArg.rejReasonCode = rejReasonCode;
            oArg.InstructionCode = instCode;
            var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm", oArg, "dialogWidth:450px;dialogHeight:400px");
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
                var InstCode = "D";

                var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");

                var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode=" + InstCode.trim() + "&InstId=" + InstId.trim() + "&ClientTime=" + ClientTimeStamp + "&RejReasonCode=" + RejReasonCode;
                objHTTP.Open('POST', sURL, false)
                objHTTP.Send()
                var szReply = objHTTP.ResponseText;
                //alert("HTTP Reply is: "+objHTTP.ResponseText);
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
                if (document.all("hdnRejectionCode").value == "0" || document.all("hdnRejectionCode").value == "") {
                    alert("Please select rejection reason ");
                    return false;
                }
                var RejReasonCode = document.all("hdnRejectionCode").value;
                var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
                var InstCode = "D";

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


        function ReleaseInst() {
            if (document.all("hdnHasWarnings").value == "Y") {
                var InstId1 = document.all("txtInstId").value;
                var sURL = "InstructionWarnings.aspx?InstId=" + InstId1.trim();
                var retVal = window.showModalDialog(sURL);
                if (retVal == null)
                    return false;
            }

            try {
                //var instid =  document.all("txtInstId").value;
                //var last_mod = document.all("hdnLastModifiedOn").value;
                //ReleaseInstruction(instcode,instid,last_mod);
                // document.all("cmdRelease").disabled=true;
                //return false; commented

                var InstId = document.all("txtInstId").value;
                var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
                var InstCode = "D";
                var sInstId;
                sInstId = InstId + '$' + ClientTimeStamp;
                var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")
                //var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+InstId+"&ClientTime="+ClientTimeStamp;  
                var sURL = "INST_Search.aspx?OP_ID=Release&InstCode=" + InstCode.trim() + "&sInstId=" + sInstId.trim();
                //alert("sURL :"+sURL );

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
                //alert("code Is :"+code);
                if (code == 0 || code == 1) {
                    cmdNext_Click();
                    return true;
                }
                else {
                    return false;
                }

            }
            catch (e) {

                return false;
            }

        }


        function function1(type, maskChars) {
            if (type == "QUANTITY") {
                if ((event.keyCode >= 48 && event.keyCode <= 57)
                    || event.keyCode == 46) {// valid input char
                    //alert('a');

                }
                else {
                    //	alert('b');
                    event.keyCode = 0;  //Invalid Character.
                }
            }

        }



        var remarkRequiredFlag;

        function HideErrors() {
            if (document.all("divErrors").style.display == "block") {
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("s1").innerText = "Show Errors";

            }
            else {
                document.all("divErrors").style.display = "block";
                document.all("divErrors").style.visibility = "visible";
                document.all("s1").innerText = "Hide Errors";
            }
        }

        function getClientSignature(AcctId, ClientId) {
            gAcctId = AcctId;
            gClientId = ClientId;

            if (AcctId == '' && ClientId == '') {
                alert('Either account id or client id is missing');
                return;
            }
            var SignatureNo = 1;

            document.all("frmClientSignature").src = "../CDSL/SignatureMPOA.aspx?SIGTYPE=CLIENT&ACCT_ID=" + AcctId + "&ClientId=" + ClientId + "&IMAGE_NO= " + SignatureNo;
            document.all("frmPOASignature").src = "../CDSL/SignatureMPOA.aspx?SIGTYPE=POA&ACCT_ID=" + AcctId + "&ClientId=" + ClientId + "&IMAGE_NO= " + SignatureNo;
            /*		
            document.all("frmClientSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
            document.all("frmPOASignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
            */
        }

        function cmdHoldings_Click() {
            var sClient;
            var sISIN;
            var sDate;
            if (document.all("txtClientId").value.length == 0) {
                alert("Please enter Client ID");
                return;
            }
            else
            { sClient = document.all("txtClientDPId").value + document.all("txtClientId").value; }

            sISIN = document.all("txtISINNo").value;


            sDate = document.all("txtBusinessDate").value;
            var retVal;
            var oArg = new Object();
            oArg.clientid = sClient;
            oArg.isin = sISIN;
            oArg.date = sDate;
            retVal = window.showModalDialog("../CDSL/FrameClientHolding.htm", oArg);
            if (retVal != null) {
                document.all("txtISINNo").value = retVal.Isin;
                document.all("txtISINShortName").value = retVal.CompanyName + " [" + retVal.IsinShortName + "]";
            }

        }

        /*	function ReleaseInst()
            {
            var instcode = "D";	
            var instid =  document.all("txtInstId").value;
            var last_mod = document.all("hdnLastModifiedOn").value;		
            ReleaseInstruction("D",instid,last_mod);
            return false;
            }	
        */
        function cmdValuation_onclick() {
            var IsinNo = document.all("txtISINNo").value;
            var Quantity = document.all("txtQuantity").value;

            var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;

            if ((Quantity == 0) || (Quantity.length == 0)) {
                alert("Invalid Quantity");
                return;
            }
            if ((IsinNo == 0) || (IsinNo.length != 12)) {
                alert("Invalid Isin");
                return;
            }
            var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
            var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
            var szURL = "ISINHelpList.aspx?reqId=VALUE&ISIN=" + IsinNo + "&DATE=" + BusinessDate;
            var szHttpMethod = "POST";
            var szRequest = "";

            objHTTP.Open(szHttpMethod, szURL, false);
            objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            objHTTP.Send(szRequest);

            var szReply = objHTTP.ResponseText;
            if (objHTTP.status != 200) {
                //failure
                szReply = "";
                //alert("status " + objHTTP.status);
                return;
            }
            if (!objXmlDom.loadXML(szReply)) {
                var sErr = "Response XML String is messed up or valuation not available \n";
                alert(sErr);
                document.write(szReply);
                return;
            }
            var nodeResType = objXmlDom.getElementsByTagName("RES/VALUE_RATE");
            var ValuationRate = nodeResType.item(0).text;

            price = nodeResType.item(0).text;

            var nodeResType2 = objXmlDom.getElementsByTagName("RES/VALUE_DATE");
            var ValuationDate = nodeResType2.item(0).text;

            var valuation = ValuationRate * Quantity;
            valuation *= 100;
            valuation = Math.round(valuation);
            valuation /= 100;

            var sValuation = "Valuation Details \n";
            sValuation += "--------------------\n";
            sValuation += "Date \t:" + ValuationDate + "\n";
            sValuation += "Rate \t:Rs. " + FormatCurrency(ValuationRate) + "\n";
            sValuation += "Quantity  :" + Quantity + "\n\n";
            sValuation += "Valuation :Rs. " + FormatCurrency(valuation);
            alert(sValuation);
            //document.all("txtValuation").value=valuation ;
            return;
        }
        function FormatCurrency(num) {
            //alert(num);
            num = num.toString().replace(/\$|\,/g, '');
            if (isNaN(num))
                num = "0";
            sign = (num == (num = Math.abs(num)));
            num = Math.floor(num * 100 + 0.50000000001);
            cents = num % 100;
            num = Math.floor(num / 100).toString();
            if (cents < 10)
                cents = "0" + cents;
            //alert(num + '.' + cents);
            return (num + '.' + cents);
        }
        function addhandlers(f) {//alert(1);
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                switch (e.name) {
                    case "txtClientId":
                    case "txtSlipSrlNo":
                    case "txtTargetClientID":
                    case "txtSlipNo":

                        e.onkeypress = new Function("eventHandler('NUMBER')");
                        break;

                    case "txtBusinessDate":
                    case "txtExecutionDate":
                        {
                            e.onkeydown = new Function("date_onkeydown();");
                            break;
                        }
                    case "txtDateofIssue":
                        {
                            e.onkeydown = new Function("date_onkeydown();");
                            break;
                        }
                    case "txtSlipSeries":
                        {
                            e.onkeypress = new Function("eventHandler('SLIP')"); break;
                        }
                    //case "txtTargetDPID":
                    case "txtTargetCMBPID":
                        {
                            e.onkeypress = new Function("eventHandler('CMBPID')");
                            break;
                        }
                    case "txtTargetSettlementNo":
                        {
                            e.onkeypress = new Function("eventHandler('NUMBER')");
                            break;
                        }
                    case "txtSourceSettlementNo":
                        {
                            e.onkeypress = new Function("eventHandler('NUMBER')");
                            break;
                        }
                    case "txtISINNo":
                        {
                            e.onkeypress = new Function("eventHandler('ISIN')");
                            break;
                        }
                    case "txtTargetDPID":
                        {
                            e.onkeypress = new Function("eventHandler('CMBPID')");
                            break;
                        }

                    case "txtQuantity":
                        {
                            e.onkeypress = new Function("eventHandler('QUANTITY')");
                            e.onkeyup = new Function("NumberstoWords('txtQuantity','NumerWords');");
                            break;
                        }

                    case "txtRemarks":
                    case "txtBankName":
                    case "txtBranchName":
                    case "txtTransfereeName":
                    case "txtBankAcctNo":
                        {
                            e.onkeypress = new Function("eventHandler('STRING')");
                            break;
                        }
                    case "txtInstConsideration":
                        {
                            e.onkeypress = new Function("eventHandler('STRING')");
                        }
                    case "txtInstPurpose":
                        {
                            e.onkeypress = new Function("eventHandler('STRING')");
                        }

                }// end switch
            }
            NumberstoWords('txtQuantity', 'NumerWords');
            return true;
        }

        function cmdSearchSlipNo_Onclick() {
            if (document.all("txtSlipNo").disabled == true) {
                document.all("cmdSearchSlipNo").blur();
                return;
            }

            var retVal;
            var oArg = new Object();
            oArg.InstType = 'D';
            retVal = window.showModalDialog("FrameInwardSlipsHelpList.htm", oArg);
            if (retVal != null) {
                oRemark = document.all("txtRemarks");
                if (remarkRequiredFlag == "Y" && oRemark.value == "")
                    oRemark.value = retVal.SlipSeries + retVal.SlipNo;
                document.all("txtSlipSeries").value = retVal.SlipSeries;
                document.all("txtSlipNo").value = retVal.SlipNo;
                document.all("txtExecutionDate").value = retVal.ExecutionDate;
                if (retVal.InstCount != retVal.ActualInst)
                    document.all("txtSlipSrlNo").value = (retVal.ActualInst * 1) + 1;
                document.all("txtClientId").value = retVal.ClientId.substring(8, 16);
                document.all("txtClientName").value = retVal.FirstHolderName;
                if (retVal.FaxIndemnity == "N")
                    document.all("chkFAX").checked = false;
                else
                    document.all("chkFAX").checked = true;

                txtSlipNo_OnChange();
            }
        }

        function cmdSearchClient_OnClick() {
            var retVal;
            retVal = window.showModalDialog("FrameBOClientHelpList.htm");
            if (retVal != null) {
                document.all("txtClientId").value = retVal.ClientId.substring(8, 16);
                document.all("txtClientName").value = retVal.FirstHolderName;
                if (retVal.FaxIndemnity == "N")
                    document.all("chkFAX").checked = false;
                else
                    document.all("chkFAX").checked = true;
                if (document.all("txtClientId").value != "")
                    txtClientId_onChange();
            }
            return;
        }
        function cmdSearchISIN_Onclick() {
            var retVal;
            var oArg = new Object();
            oArg.AcctType = 'ACTIVE';
            retVal = window.showModalDialog("FrameISINHelpList.htm", oArg);
            if (retVal != null) {
                document.all("txtISINNo").value = retVal.Isin;
                document.all("txtISINShortName").value = retVal.IsinShortName;
            }
            return;
        }

        function ValidateClientIDFormat(TargetClientLen) {
            var sErrors = "";
            var mClientID = TargetClientLen;
            var res = "";
            res = TargetClientLen * 1;
            if (res.toString().length < 8) {
                return false;
            }


            return true;
        }

        function validateForm() {
            try {

                var retval = false;
                var sErrors = "";
                //Slip SERIES 
                var sSlipSeries = document.all("txtSlipSeries").value.toString();
                //if(sSlipSeries.length == 0)
                //	sErrors = sErrors  +"<LI>" + "Slip Series not specified";
                //Slip No
                var sSlipNo = document.all("txtSlipNo").value.toString();
                if (sSlipNo.length == 0)
                    sErrors = sErrors + "<LI>" + "Slip No not specified";
                //Slip Srl No
                var sSlipSrlNo = document.all("txtSlipSrlNo").value.toString();
                if (sSlipSrlNo.length == 0)
                    sErrors = sErrors + "<LI>" + "Slip Sr No not specified";
                //Client ID
                var sClientId = document.all("txtClientId").value.toString();
                if (sClientId.length == 0)
                    sErrors = sErrors + "<LI>" + "Client ID not specified";
                // Target DP ID and Client ID
                var sTgtDPId = document.all("txtTargetDPID").value.toString();
                var sTgtClientId = document.all("txtTargetClientID").value.toString();
                var sTgtCmBpId = document.all("txtTargetCMBPID").value.toString();
                if (document.all("trSourceExchange").style.display == "inline") {
                    /*
                    document.all("lstSourceExchangeId").value = -1;
                    document.all("lstSourceMarketType").value = -1;
                    document.all("txtSourceSettlementNo").value ="";
                    */
                    var SourceMarketType = document.all("lstSourceMarketType").value;
                    var SourceSettlNo = document.all("txtSourceSettlementNo").value;

                    if (trim(SourceMarketType) == "-1") {
                        sErrors = sErrors + "<LI>" + "Select Source market type";
                    }
                    if (SourceSettlNo.length != 7) {
                        sErrors = sErrors + "<LI>" + "Source Settlement No must be 7 digit";
                    }

                }
                if (trim(sTgtCmBpId) != "") {
                    //var sTgtMktType=document.all("lstMarketType").value.toString();
                    var lstTargetMarketType = document.all("lstTargetMarketType");
                    var sTgtMktType = lstTargetMarketType.value.toString();
                    var sTgtSettlementNo = document.all("txtTargetSettlementNo").value.toString();
                    if (trim(sTgtMktType) == "-1") {
                        sErrors = sErrors + "<LI>" + "Select market type";
                    }
                    if (sTgtSettlementNo.length != 7) {
                        sErrors = sErrors + "<LI>" + "Settlement No must be 7 digit";
                    }
                }
                var sTradeReason = document.all("lstTradeReason").value.toString();
                //Old Trade Reason Code Validation
                //if (document.all("lstTradeReason").value == "0" && (document.all("txtSourceSettlementNo").value.trim() == "" || document.all("txtTargetSettlementNo").value.trim() == "")) {
                //    if (sTradeReason == "0")
                //    sErrors = sErrors + "<LI>" + "Trade reason code is mandetory for client to client transaction.";
                //}

                //if (document.all("lstTradeReason").value != "0" && (document.all("txtSourceSettlementNo").value.trim() != "" || document.all("txtTargetSettlementNo").value.trim() != "")) {
                //    if (sTradeReason == "0")
                //    sErrors = sErrors + "<LI>" + "Trade reason code is not applicable for CM client transaction";
                //}

                //Change As Per Client Requirement (IBL Subhu Sir)
                if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtTargetSettlementNo").value.trim() == "")) {
                    if (sTradeReason == "0")
                    sErrors = sErrors + "<LI>" + "Trade reason code is mandetory";
                }

                if (sTradeReason == "31" && document.all("txtRemarks").value.trim() == "")
                    sErrors = sErrors + "<LI>" + "Remark is mandatory for Trade Reason(31)";

                if (sTgtDPId.length == 0 && sTgtClientId.length == 0 && sTgtCmBpId.length == 0) {
                    sErrors = sErrors + "<LI>" + "Target Details not specified";
                }
                else {
                    if (sTgtDPId.length == 0 && sTgtClientId.length != 0)
                        sErrors = sErrors + "<LI>" + "Target DP ID not specified";
                    if (sTgtDPId.length != 0 && sTgtClientId.length == 0)
                        sErrors = sErrors + "<LI>" + "Target Client ID not specified";
                    if (sTgtDPId.length == 0 && sTgtClientId.length == 0 && sTgtCmBpId.length == 0)
                        sErrors = sErrors + "<LI>" + "Incomplete Target Details";
                }
                if (sTgtDPId.length > 0 && sTgtDPId.length < 8)
                    sErrors = sErrors + "<LI>" + "Target Dp Id is less than 8 digits";
                if (sTgtClientId.length > 0 && sTgtClientId.length < 8) {
                    sErrors = sErrors + "<LI>" + "Target Client Id is less than 8 digits";
                }

                if (sTgtClientId.length == 8) {
                    if (!ValidateClientIDFormat(sTgtClientId))
                        sErrors = sErrors + "<LI>" + "Target Client Id is less than 8 digits";
                }

                if (sTgtCmBpId.length > 0 && sTgtCmBpId.length < 8)
                    sErrors = sErrors + "<LI>" + "Target CM BP Id is less than 8 digits";
                //ISIN
                var sISIN = document.all("txtISINNo").value.toString();
                if (sISIN.length == 0)
                    sErrors = sErrors + "<LI>" + "ISIN not specified";

                if (document.all("txtQuantity").value.length == 0) {
                    sErrors = sErrors + "<LI>" + "Quantity not specified";
                }
                else {
                    if ((document.all("txtQuantity").value * 1) == 0)
                        sErrors = sErrors + "<LI>" + "Quantity should not be 0";

                    if (!ValidateQuantity(document.all("txtQuantity").value)) {
                        return false;
                    }
                }
                if (document.all("ChkCuspaTra").checked == true && document.all("txtCuspaAccNSDL").value.trim() == "") {
                    sErrors = sErrors + "<LI>" + "CUSPA Account NSDL client ID is mandatory.";

                }
                if (document.all("ChkCuspaTra").checked == true && document.all("txtCuspaAccNSDLCMBP").value.trim() == "") {
                    sErrors = sErrors + "<LI>" + "CUSPA Account NSDL CMBP ID/DP ID is mandatory.";

                }
                if (document.all("ChkCuspaTra").checked == true && document.all("txtUCC").value.trim() == "") {
                    sErrors = sErrors + "<LI>" + "UCC is mandatory.";

                }
                GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType');


                var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS', 'CDSL');
                if (sMANDATORY_FIU_FIELDS == 'Y' && document.all("txtTargetCMBPID").value == "" && document.all("hdnAcctType").value != "02") {
                    if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtTargetSettlementNo").value.trim() == "")) {
                        if (document.all("txtInstPurpose").value.trim().length == 0)
                            sErrors = sErrors + "<LI>" + "Invalid Instruction Reason.";
                    }
                    

                    var sReason = document.all("txtInstPurpose").value.trim().toUpperCase();

                    //if (IsConsiderationRequired(sReason)) {
                    //    if (document.all("txtInstConsideration").value.trim().length == 0)
                    //        sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
                    //}
                }

                if (document.all("txtInstPurpose").value.length > 255)
                    sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Reason.";

                if (document.all("txtInstConsideration").value.length > 255)
                    sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Consideration.";

                if (document.all("txtExecutionDate").value == "" || document.all("txtExecutionDate").value == "dd/mm/yyyy" || document.all("txtExecutionDate").value == "mm/dd/yyyy") {
                    sErrors = sErrors + "<LI>" + "Execution Date not specified";
                }

                //SiddheshG|07102025|CDSL 543,552
                if (document.all("txtReceiptDateActInt").value == "" || document.all("txtReceiptDateActInt").value == "dd/mm/yyyy" || document.all("txtReceiptDateActInt").value == "mm/dd/yyyy") {
                    sErrors = sErrors + "<LI>" + "Receipt Date not specified";
                }
          
                //Added by chandni
                var lstElement = document.getElementById("lstTradeReason").value;
                if (lstElement == 2) {
                    if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtTargetSettlementNo").value.trim() == "")) {
                        if (document.all("txtInstConsideration").value.trim().length == 0 || document.all("txtInstConsideration").value.trim() == "0") {
                        sErrors = sErrors + "<LI>" + "Consideration Amount is mandatory, if Trade Reason is off market sale/purchase";
                        }
                    }
                    
                }

                if (document.all("txtInstConsideration").value.trim().length != 0 && document.all("txtInstConsideration").value.trim() > "0") {
                    if (document.all("trDeatils1").style.display == "inline") {
                        if ((document.all("ddlPaymentMode").value == "1") && (document.all("txtTransfereeName").value == "")) {
                            sErrors = sErrors + "<LI>" + "Transferee Name is mandatory, if PaymentMode is Cheque Payment";
                        }
                        if (document.all("ddlPaymentMode").value == "0") {
                            sErrors = sErrors + "<LI>" + "Payment Mode is mandatory, Consideration Amount is present";
                        }
                        if ((document.all("ddlPaymentMode").value == "1" || document.all("ddlPaymentMode").value == "2") && (document.all("txtDateofIssue").value == "dd/mm/yyyy")) {
                            sErrors = sErrors + "<LI>" + "Date of Issue is mandatory, if Payment mode is Cheque or Electronic Payment ";
                        }
                        if ((document.all("ddlPaymentMode").value != "3")) {

                            if (document.all("txtBankAcctNo").value.trim().length == 0) {
                                sErrors = sErrors + "<LI>" + "Bank Account no is mandatory, if Payment mode is not cash";
                            }
                            if (document.all("txtBankName").value.trim().length == 0) {
                                sErrors = sErrors + "<LI>" + "Bank Name is mandatory, if Payment mode is not cash";
                            }
                            if (document.all("txtBranchName").value.trim().length == 0) {
                                sErrors = sErrors + "<LI>" + "Branch Name is mandatory, if Payment mode is not cash";
                            }
                            if (document.all("txtChequeRefNo").value.trim().length == 0) {
                                sErrors = sErrors + "<LI>" + "cheque Reference No is mandatory, if Payment mode is not cash";
                            }
                        }
                    }
                }
                else
                {    
                    if (document.all("txtSourceSettlementNo").value.trim().length != 0 || document.all("txtTargetSettlementNo").value.trim().length != 0)
                    {    
                    }
                    else
                    {
                        if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtTargetSettlementNo").value.trim() == "")) {
                            if (document.all("txtInstConsideration").value.trim().length == 0)
                            {
                                sErrors = sErrors + "<LI>" + "Consideration Amount is mandatory";
                            }
                        }                        
                    }
                }
                //End
                if ((document.all("txtRemarks").value != document.all("txtSlipSeries").value + document.all("txtSlipNo").value) && document.all("txtRemarks").value != "") {

                    var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
                    if (RetVal == false)
                        return false;
                }
                if (remarkRequiredFlag == "Y" && document.all("txtRemarks").value == "") {
                    document.all("txtRemarks").value = document.all("txtSlipSeries").value + document.all("txtSlipNo").value;
                }

                 <%--UCC Details Circular 22/08/2022--%>
                if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtTargetSettlementNo").value.trim() != "")) {
                    if(document.all("lstEntityIdentifier").value == "")
                        sErrors = sErrors + "<LI>" + "Entity Identifier not specified";	

                    if(document.all("txtUCC").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "UCC not specified";	

                    if(document.all("txtSegmentId").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "Segment Id not specified";	

                    if(document.all("txtUCCCMId").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "UCC CM Id not specified";	

                    if(document.all("txtUCCTMorCPCode").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "UCC TM Code or CP Code not specified";	

                    if(document.all("txtUCCEXId").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "UCC EX Id not specified";	
                }
                
                <%--End--%>

                if (sErrors == "") {
                    document.all("divErrors").innerHTML = sErrors;
                    document.all("divErrors").style.display = "none";
                    document.all("divErrors").style.visibility = "hidden";
                    document.all("DivToggleErros").style.display = "none";
                    document.all("DivToggleErros").style.visibility = "hidden";
                    retval = true;
                    return retval;
                }
                else {
                    document.all("divErrors").innerHTML = sErrors;
                    document.all("divErrors").style.display = "block";
                    document.all("divErrors").style.visibility = "visible";
                    document.all("DivToggleErros").style.display = "block";
                    document.all("DivToggleErros").style.visibility = "visible";
                    retval = false;
                    return retval;
                }

                retval = false;
                return retval;

            }
            catch (ex) {
                alert(ex.description);
                retval = false;
                return retval;
            }

        }
        function setTargetControls() {

            var sTgtDPId = document.all("txtTargetDPID");
            var sTgtClientId = document.all("txtTargetClientID");
            var sTgtCmBpId = document.all("txtTargetCMBPID");
            var sTgtSettlementNo = document.all("txtTargetSettlementNo");
            var sTgtMktType = document.all("lstTargetMarketType");

            if (sTgtDPId.value.length != 0 || sTgtClientId.value.length != 0) {

                sTgtCmBpId.value = "";
                sTgtCmBpId.readOnly = true;
                //sTgtCmBpId.disabled=true;
                //document.all("txtTargetCMBPID").value="";
                //document.all("txtTargetCMBPID").readOnly=true;
                //document.all("txtTargetCMBPID").disabled=true;				
                sTgtMktType.value = "-1";
                sTgtMktType.readOnly = true;
                sTgtSettlementNo.value = "";
                sTgtSettlementNo.readOnly = true;
                sTgtSettlementNo.disabled = true;
            }
            if (sTgtCmBpId.value.length != 0 || sTgtSettlementNo.value.length != 0 || (sTgtMktType.value != "-1" && sTgtMktType.value != "" && sTgtMktType.value != "0")) {


                sTgtDPId.value = "";
                sTgtDPId.readOnly = true;
                sTgtDPId.disabled = true;
                sTgtClientId.value = "";
                sTgtClientId.readOnly = true;
                sTgtClientId.disabled = true;
            }
            if (sTgtCmBpId.value.length == 0 && sTgtSettlementNo.value.length == 0 && sTgtDPId.value.length == 0 && sTgtClientId.value.length == 0 && (sTgtMktType.value == "-1" || sTgtMktType.value == "" || sTgtMktType.value == "0")) {

                sTgtCmBpId.readOnly = false;
                //sTgtCmBpId.disabled=false;
                //document.all("txtTargetCMBPID").readOnly=false;
                //document.all("txtTargetCMBPID").disabled=false;				
                sTgtMktType.readOnly = false;
                sTgtSettlementNo.disabled = false;
                //sTgtSettlementNo.disabled=false;
                sTgtDPId.readOnly = false;
                sTgtDPId.disabled = false;
                sTgtClientId.readOnly = false;
                sTgtClientId.disabled = false;

                //document.all("txtTargetDPID").onkeypress = new Function ("eventHandler('SLIP')");	
                //document.all("txtTargetCMBPID").onkeypress = new Function ("eventHandler('CMBPID')");
                //addhandlers(document.all);

                //document.all("txtTargetDPID").readOnly=false;

            }
            //alert(document.all("txtTargetCMBPID").onkeypress);
        }
        function body_onload() {


            addhandlers(document.all);

            InitializeMenuArea();

            setTargetControls();
            lstTradeReason_onchange();
            txtInstConsideration_Change();
            SettlemenPocketFlag = getKeyValueSetting('SETTLEMENT_POCKET_SUPPORT', 'NSDL');
            ChkCuspaTra_onchange();
            //alert(SettlemenPocketFlag);

            //change for assigning code value to remark control
            GET_DECRIPTION_FOR_CODE('DEMAT', 'OFFMARKETTRANSFER', document.all("txtRemarks").value, 'txtRemarks');
            //document.all("txtRemarks").value

            CacheCmBpCcDetails();

            if (SettlemenPocketFlag == "FALSE") {
                document.getElementById("trTargetExchange").style.display = "inline";
                document.getElementById("trExchangeId").style.display = "None";
                document.getElementById("trSourceExchange").style.display = "None";
                document.getElementById("cmdSearchSettlement").style.display = "None";
                document.getElementById("tblTargetSettlDetails").attributes.item("rules").value = "rows";
                HidePaymentDetails();

            }
            else {
                GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType');
                if (document.all("hdnAcctType").value == "02" && document.all("txtClientId").value != "") {
                    document.getElementById("trSourceExchange").style.display = "inline";
                    HidePaymentDetails();
                }
                else {
                    document.getElementById("trSourceExchange").style.display = "none";
                    if (document.getElementById("trTargetExchange").style.display != "inline") {
                        ShowPaymentDetails();
                    }
                }
                populateCcInfo('lstSourceExchangeId', 'lstSourceMarketType');

                //if(document.all("lstSourceExchangeId").value == "-1" || document.all("lstSourceExchangeId").value == "0")
                //		document.all("lstSourceMarketType").value = "-1";
                lstExchangeInfo_onchange('lstSourceExchangeId', 'lstSourceMarketType');

                if (document.all("txtTargetCMBPID").value != "") {
                    document.getElementById("trTargetExchange").style.display = "inline";
                    HidePaymentDetails();
                }
                else {
                    document.getElementById("trTargetExchange").style.display = "none";
                    if (document.getElementById("trSourceExchange").style.display != "inline") {
                        ShowPaymentDetails();
                    }
                }
                populateCcInfo('lstExchangeInfo', 'lstTargetMarketType');

                lstExchangeInfo_onchange('lstExchangeInfo', 'lstTargetMarketType');

                //if(document.all("lstExchangeInfo").value == "-1" || document.all("lstExchangeInfo").value == "0")
                //		document.all("lstTargetMarketType").value = "-1";

                if (document.all("txtSourceSettlementNo").value.length > 7) {
                    var srcSettlementNo;
                    var iSrcLen;
                    var iSrcStart;
                    srcSettlementNo = document.all("txtSourceSettlementNo").value;
                    iSrcLen = document.all("txtSourceSettlementNo").value.length;
                    iSrcStart = iSrcLen - 7;
                    document.all("txtSourceSettlementNo").value = srcSettlementNo.substring(iSrcStart, iSrcLen);
                }
                if (document.all("txtTargetSettlementNo").value.length > 7) {
                    var trgSettlementNo;
                    var iTrgLen;
                    var iTrgStart;
                    trgSettlementNo = document.all("txtTargetSettlementNo").value;
                    iTrgLen = document.all("txtTargetSettlementNo").value.length;
                    iTrgStart = iTrgLen - 7;
                    document.all("txtTargetSettlementNo").value = trgSettlementNo.substring(iTrgStart, iTrgLen);
                }
            }
            if (selectedExchange != null)
                document.all("lstExchangeInfo").value = selectedExchange;

            if (SettlemenPocketFlag != "FALSE")
                lstExchangeInfo_onchange('lstExchangeInfo', 'lstTargetMarketType');

            if (selectedMarket != null && document.all("lstTargetMarketType").value == "-1") {
                document.all("lstTargetMarketType").value = selectedMarket;

            }
            if (selectedSourceExchange != null)
                document.all("lstSourceExchangeId").value = selectedSourceExchange;

            if (SettlemenPocketFlag != "FALSE")
                lstExchangeInfo_onchange('lstSourceExchangeId', 'lstSourceMarketType');

            if (selectedSourceMarket != null)
                document.all("lstSourceMarketType").value = selectedSourceMarket;


            if (document.all("txtSlipSeries").value == "" && document.all("txtClientId").value == "" && document.all("txtSlipNo").value == "" && document.all("txtSlipSrlNo").value == "") {

                document.all("txtInstPurpose").value = "";
                document.all("txtInstConsideration").value = "";

            }
            if (document.all("txtSlipSeries").value == "" && document.all("txtClientId").value == "" && document.all("txtSlipNo").value == "" && document.all("txtSlipSrlNo").value == "") {

                document.all("txtInstPurpose").value = "";
                document.all("txtInstConsideration").value = "";

            }
            if (document.all("cmdSaveCopy") != null) {
                if (document.all("cmdSaveCopy").value != "Update") {
                    document.all("cmdSaveCopy").accessKey = "p";
                }
            }
            try {
                document.all("hdnRejectionCode").value == "0"
            } catch (e) { }

            try {
                document.all("cmdPrev").style.display = document.all("cmdNext").style.display;
            }
            catch (e) {
                document.all("cmdPrev").style.display = "none";
            }

            try { document.all("txtSlipSeries").focus(); } catch (e) { }
            var mSlipNo = trim(document.all("txtSlipNo").value);
            var mIsin = trim(document.all("txtISINNo").value);
            if ((mSlipNo != "") && (mIsin == "")) {
                document.all("txtISINNo").focus();
            }

            var BranchCode = "";
            BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
            if (BranchCode == "000000") {
                if (document.all("txtClientId").value.length == 0) {
                    document.all("SignatureFrame").style.display = "none";
                    document.all("SignatureHead").style.display = "none";
                }
                else {
                    var clid = document.all("txtClientDPID").value + document.all("txtClientId").value;
                    if (document.all("divErrors").style.display == "none")
                        getClientSignature('', clid);
                }
            }
            else {
                document.all("SignatureFrame").style.display = "none";
                document.all("SignatureHead").style.display = "none";
            }
            try {
                document.all("tblSearchFilter").style.display = document.all("cmdNext").style.display;
                try {
                    var instid = document.all("txtInstId").value;
                    //alert(instid.substring(4,7));
                    document.all("txtSearchBranchCode").value = instid.substring(4, 7);
                }
                catch (e)
                { }
            }
            catch (e) {
                document.all("tblSearchFilter").style.display = "none";
            }

        }

        function getSignatureClientId() {
            return document.all("txtClientDpId").value + document.all("txtClientId").value;
        }

        function ClearDetails() {
            document.all("txtSlipNo").value = "";
            document.all("txtSlipSrlNo").value = "";
            document.all("txtClientId").value = "";
            document.all("txtClientName").value = "";
            document.all("txtTargetDPID").value = "";
            document.all("txtTargetClientID").value = "";
            document.all("txtTargetCMBPID").value = "";
            document.all("lstTargetMarketType").value = "-1";
            document.all("txtTargetSettlementNo").value = "";
            document.all("txtISINNo").value = "";
            document.all("txtISINShortName").value = "";
            document.all("txtQuantity").value = "";
            var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
            document.all("txtExecutionDate").value = BusinessDate;
            document.all("txtRemarks").value = "";
            document.all("divErrors").innerHTML = "";
            document.all("divErrors").style.display = "none";
            document.all("divErrors").style.visibility = "hidden";
            document.all("DivToggleErros").style.display = "none";
            document.all("DivToggleErros").style.visibility = "hidden";
            document.all("lblMessage").text = "";
            document.all("txtEntryBy").value = "";
            document.all("txtAuthoBy").value = "";
            document.all("txtAuthoBy2").value = "";
            document.all("txtLastModifiedBy").value = "";
            document.all("divErrors").innerHTML = "";
            document.all("divErrors").style.display = "none";
            document.all("divErrors").style.visibility = "hidden";
            document.all("DivToggleErros").style.display = "none";
            document.all("DivToggleErros").style.visibility = "hidden";
            document.all("txtInstPurpose").value = "";
            document.all("txtInstConsideration").value = "";

        }
        function ClearNewDetails() {
            document.all("txtISINNo").value = "";
            document.all("txtISINShortName").value = "";
            document.all("txtQuantity").value = "";
            document.all("divErrors").innerHTML = "";
            document.all("divErrors").style.display = "none";
            document.all("divErrors").style.visibility = "hidden";
            document.all("DivToggleErros").style.display = "none";
            document.all("DivToggleErros").style.visibility = "hidden";
            return false;
        }
        function txtClientId_onChange() {
            document.all("txtClientName").value = "";
            document.all("txtSecondHolderName").value = "";
            document.all("txtThirdHolderName").value = "";
            if (SettlemenPocketFlag == 'TRUE') {
                GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType,lstSourceExchangeId');
                if (document.all("hdnAcctType").value == "02" && document.getElementById("trSourceExchange") != null) {
                    HidePaymentDetails();
                }
                else {
                    if (document.getElementById("trTargetExchange").style.display != "inline") {
                        ShowPaymentDetails();
                    }
                }
            }
            else
                GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName');
                        
        }
        function txtISINNo_onChange() {
            document.all("txtISINShortName").value = "";
            GET_DECRIPTION_FOR_CODE('DEMAT', 'ISIN', document.all("txtISINNo").value, 'txtISINShortName');
        }
        //Kiran 17/09/2019
        function cmdSearchOffMarketTransfer_Onclick() {
            var retVal;
            retVal = window.showModalDialog("frmoffMarketTransferHelplist.aspx");
            if (retVal != null) {
                document.all("txtRemarks").value = retVal.sRelationshipDescription   //Relationship Description need to assign
                document.all("hdnRelationshipCode").value = retVal.sRelationshipCode  //Relationship code need to assign
            }
            return;
        }
        //

        function txtSlipNo_OnChange() {
            //document.all("txtClientId").value="";
            //txtClientId_onChange();
            document.all('txtClientId').value = '';
            document.all('txtClientName').value = '';
            document.all('txtSecondHolderName').value = '';
            document.all('txtThirdHolderName').value = '';

            if (document.all('txtSlipNo').value != '') {
                var ValueCSV = 'D' + ',' + document.all('txtSlipSeries').value + ',' + document.all('txtSlipNo').value;

                GET_DECRIPTION_FOR_CODE('DEMAT', 'INWARDSLIPS', ValueCSV, 'txtClientId,txtClientName,txtSecondHolderName,txtThirdHolderName,txtExecutionDate,txtSlipSrlNo');

                if (SettlemenPocketFlag == 'TRUE') {
                    GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType,lstSourceExchangeId');

                    if (document.all("hdnAcctType").value == "02" && document.getElementById("trSourceExchange") != null) {
                        HidePaymentDetails();
                    }
                    else {
                        if (document.getElementById("trTargetExchange").style.display != "inline") {
                            ShowPaymentDetails();
                        }
                    }
                }
                else
                    GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName');
            }
        }

        function cmdStampDuty_onclick() {
            GET_DECRIPTION_FOR_CODE('STAMPDUTY', 'STAMPDUTYRATE', document.all("txtISINNo").value, 'hdnStampDutyRate');
            var considerationAmount = document.all("txtInstConsideration").value;
            var StampDutyRate = document.all("hdnStampDutyRate").value;
            if (document.all("txtISINNo").value.trim().length != 0)
            {
                getEstimatedStampDuty(considerationAmount, StampDutyRate);
            }
            else
            {
                alert("Please Enter ISIN");
            }
            return;
        }
        //Added by kajal gohil to hde show payment details based on On market/Off market transaction
        function HidePaymentDetails() {
            document.all("ddlPaymentMode").value = "0";
            document.all("txtBankAcctNo").value = "";
            document.all("txtBankName").value = "";
            document.all("txtTransfereeName").value = "";
            document.all("txtDateofIssue").value = "dd/mm/yyyy";
            document.all("txtChequeRefNo").value = "";
            document.all("txtBranchName").value = "";

            document.all("trDeatils1").style.display = "None";
            document.all("trDeatils2").style.display = "None";
            document.all("trDeatils3").style.display = "None";
            document.all("trDeatils4").style.display = "None";
        }
        function ShowPaymentDetails() {
            document.all("trDeatils1").style.display = "inline";
            document.all("trDeatils2").style.display = "inline";
            document.all("trDeatils3").style.display = "inline";
            document.all("trDeatils4").style.display = "inline";

        }
        function txtInstConsideration_Change() {
           
            if (document.all("txtInstConsideration").value == "" || document.all("txtInstConsideration").value == 0) {
                document.all("ddlPaymentMode").value = "0";
                document.all("txtBankAcctNo").value = "";
                document.all("txtBankName").value = "";
                document.all("txtTransfereeName").value = "";
                document.all("txtDateofIssue").value = "dd/mm/yyyy";
                document.all("txtChequeRefNo").value = "";
                document.all("txtBranchName").value = "";

                document.all("ddlPaymentMode").disabled = true;
                document.all("txtBankAcctNo").disabled = true;
                document.all("txtBankName").disabled = true;
                document.all("txtTransfereeName").disabled = true;
                document.all("txtDateofIssue").disabled = true;
                document.all("txtChequeRefNo").disabled = true;
                document.all("txtBranchName").disabled = true;
            }
            else {
                document.all("ddlPaymentMode").disabled = false;
                document.all("txtBankAcctNo").disabled = false;
                document.all("txtBankName").disabled = false;
                document.all("txtTransfereeName").disabled = false;
                document.all("txtDateofIssue").disabled = false;
                document.all("txtChequeRefNo").disabled = false;
                document.all("txtBranchName").disabled = false;
            }
        }
        function ChkCuspaTra_onchange() {
         
            if (document.all("ChkCuspaTra").checked == false) {
                document.getElementById("txtCuspaAccNSDL").value = "";
                document.getElementById("txtCuspaAccNSDL").disabled = true;
                document.getElementById("txtCuspaAccNSDLCMBP").value = "";
                document.getElementById("txtCuspaAccNSDLCMBP").disabled = true;

            }
            if (document.all("ChkCuspaTra").checked == true) {
                document.getElementById("txtCuspaAccNSDL").disabled = false;
                document.getElementById("txtCuspaAccNSDLCMBP").disabled = false;

            }
        }
    //End
    </script>
</head>
<body tabindex="-1" onload="body_onload();">
    <div style="z-index: 1; position: absolute; width: 95%; visibility: visible; top: 10px; left: 50px">
        <input id="hdnHelpFileName" type="hidden" value="..\cdsl\help\1033\INST_InterDPEntry.htm"
            name="hdnHelpFileName">
        <table>
            <tr>
                <td>
                    <div id="lblTitle" style="width: 344px; display: inline" align="left" runat="server"
                        ms_positioning="FlowLayout">
                        <strong>Inter Depository Instruction</strong>
                    </div>
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="lblMessage" runat="server" Width="480px" ForeColor="#C00000"></asp:Label></td>
            </tr>
        </table>
        <table width="95%" align="center">
            <tr>
                <td>
                    <form id="OnMarketInstruction" method="post" runat="server">
                        <table style="border-bottom: 1px solid; border-left: 1px solid; border-top: 1px solid; border-right: 1px solid"
                            width="100%">
                            <tbody>
                                <tr>
                                    <td width="20%"></td>
                                    <td width="30%">
                                        <input id="hdnSuppressWarnings" style="width: 13px; height: 19px" type="hidden" size="1"
                                            name="hdnSuppressWarnings" runat="server"><input id="hdnWarnings" style="width: 13px; height: 19px" type="hidden" size="1" value="FALSE"
                                                name="hdnWarnings" runat="server"><input id="hdnHasWarnings" style="width: 8px; height: 19px" type="hidden" size="1" name="hdnHasWarnings"
                                                    runat="server"><input id="hdnAcctType" style="width: 24px; height: 19px" type="hidden" size="1" runat="server"></td>
                                    <td width="20%"><span id="pnlInstId" runat="server">Inst Id
                                        <input class="InputText" id="txtInstId" style="width: 105px; height: 20px" tabindex="0"
                                            readonly maxlength="14" size="5" name="txtInstId" runat="server"></span></td>
                                    <td width="32%">Business Date
                                        <input class="InputText" id="txtBusinessDate" style="width: 78px; height: 20px" tabindex="0"
                                            readonly maxlength="10" size="7" value="dd/mm/yyyy" name="txtBusinessDate" runat="server" disabled></td>
                                </tr>
                                <tr>
                                    <td>
                                        <p>Slip Number</p>
                                    </td>
                                    <td>
                                        <input class="InputText" id="txtSlipSeries" style="width: 63px; height: 20px" tabindex="0"
                                            maxlength="8" onchange="txtSlipNo_OnChange();" size="5" name="txtSlipSeries" runat="server"><input class="InputText" id="txtSlipNo" style="width: 121px; height: 20px" tabindex="0"
                                                maxlength="16" onchange="txtSlipNo_OnChange();" size="17" name="txtSlipNo" runat="server">&nbsp;
                                        <button class="InputButton" id="cmdSearchSlipNo" style="width: 20px; height: 20px" onclick="cmdSearchSlipNo_Onclick();"
                                            tabindex="1" runat="server" value="Save">
                                            ...</button>
                                    </td>
                                    <td>Inst Sr No</td>
                                    <td>
                                        <input class="InputText" id="txtSlipSrlNo" style="width: 88px; height: 20px" tabindex="0"
                                            maxlength="8" size="9" value="1" name="txtSlipSrlNo" runat="server" readonly></td>
                                </tr>
                                <tr id="InstrDtls" runat="server">
                                    <td>Instruction No</td>
                                    <td>
                                        <input class="InputText" id="txtInstructionNo" style="width: 137px; height: 20px" tabindex="0"
                                            readonly maxlength="7" name="txtInstructionNo" runat="server"></td>
                                    <td>Inst Status</td>
                                    <td>
                                        <input class="InputText" id="txtInstStatus" style="width: 157px; height: 20px" tabindex="0"
                                            readonly name="txtInstStatus" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Client Id</td>
                                    <td>
                                        <input class="InputText" id="txtClientDPID" style="width: 62px; height: 20px" tabindex="0"
                                            readonly maxlength="8" onchange="txtClientId_onChange()" size="5" name="txtClientDPID"
                                            runat="server" width="137" height="20"><input class="InputText" id="txtClientId" onblur="addZerosToLeft(this)" style="width: 74px; height: 20px"
                                                tabindex="0" maxlength="8" onchange="txtClientId_onChange()" size="7" name="txtClientId" runat="server" width="137" height="20">&nbsp;
                                        <button class="InputButton" id="cmdSearchClientId" style="width: 20px; height: 20px" accesskey="S"
                                            onclick="cmdSearchClient_OnClick();" tabindex="0" name="cmdSearchClientId" runat="server" value="Save">
                                            ...</button></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtClientName" style="width: 292px; height: 20px" tabindex="-1"
                                            readonly maxlength="0" size="43" name="txtClientName" runat="server" width="271" height="20"></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtSecondHolderName" style="width: 292px; height: 20px" tabindex="-1"
                                            readonly maxlength="0" size="43" name="txtSecondHolderName" runat="server" width="271" height="20"></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtThirdHolderName" style="width: 292px; height: 20px" tabindex="-1"
                                            readonly maxlength="0" size="43" name="txtThirdHolderName" runat="server" width="271" height="20"></td>
                                </tr>
                                <tr id="trSourceExchange">
                                    <td colspan="4"><b>Source Settlement Details </b>
                                        <table bordercolor="black" rules="none" width="100%" border="1">
                                            <tr>
                                                <td style="width: 154px">Exchange ID</td>
                                                <td colspan="3">
                                                    <select id="lstSourceExchangeId" style="width: 416px" onchange="lstExchangeInfo_onchange('lstSourceExchangeId','lstSourceMarketType')"
                                                        name="lstSourceExchangeId" runat="server">
                                                        <option value="-1" selected>--Select Exchange Details--</option>
                                                    </select>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="width: 154px">Market Type</td>
                                                <td style="width: 254px">
                                                    <select id="lstSourceMarketType" style="width: 216px" name="lstSourceMarketType" runat="server">
                                                        <option value="-1" selected>--Select Market Type--</option>
                                                    </select></td>
                                                <td colspan="2">Settlement No&nbsp;
                                                    <input class="InputText" id="txtSourceSettlementNo" style="width: 136px; height: 20px"
                                                        tabindex="0" maxlength="7" size="17" name="txtSourceSettlementNo" runat="server">&nbsp;
														<input class="InputButton" id="cmdSourceSettlementHelplist" style="width: 20px; height: 20px"
                                                            onclick="cmdSourceSettlementHelplist_onClick();" tabindex="0" type="button" value="..."
                                                            name="cmdSourceSettlementHelplist" runat="server"></td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="4"><strong>Target Details</strong></td>
                                </tr>
                                <tr>
                                    <td>Depository&nbsp;ID</td>
                                    <td>
                                        <input class="InputText" id="txtTargetDepositoryID" style="width: 92px; height: 19px" tabindex="0"
                                            readonly size="10" name="txtTargetDepositoryID" runat="server"></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtDepositoryName" style="width: 293px; height: 20px" tabindex="-1"
                                            readonly size="43" name="txtDepositoryName" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Client ID</td>
                                    <td>
                                        <input class="InputText" id="txtTargetClientID" style="width: 91px; height: 20px" tabindex="0"
                                            maxlength="8" onchange="setTargetControls();" size="9" name="txtTargetClientID" runat="server"></td>
                                    <td>DP ID</td>
                                    <td>
                                        <input class="InputText" id="txtTargetDPID" style="width: 91px; height: 20px" tabindex="0"
                                            maxlength="8" onchange="setTargetControls();" size="9" name="txtTargetDPID" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>CM BP ID</td>
                                    <td colspan="3">
                                        <input class="InputText" id="txtTargetCMBPID" style="height: 20px" tabindex="0" maxlength="8"
                                            onchange="setTargetControls();txtTargetCMBPID_onchange();" name="txtTargetCMBPID" runat="server"></td>
                                </tr>
                                <tr id="trTargetExchange">
                                    <td colspan="4"><b>Target Settlement Details </b>
                                        <table id="tblTargetSettlDetails" bordercolor="black" rules="none" width="100%" border="1">
                                            <tr id="trExchangeId">
                                                <td style="width: 165px">Exchange ID</td>
                                                <td colspan="3">
                                                    <select id="lstExchangeInfo" style="width: 416px" onchange="lstExchangeInfo_onchange('lstExchangeInfo','lstTargetMarketType')"
                                                        name="lstExchangeInfo" runat="server" tabindex="0">
                                                        <option value="-1" selected>--Select Exchange Details--</option>
                                                    </select></td>
                                            </tr>
                                            <tr>
                                                <td style="width: 165px">Market Type</td>
                                                <td style="width: 242px">
                                                    <select id="lstTargetMarketType" style="width: 216px" name="lstTargetMarketType" runat="server"
                                                        tabindex="0">
                                                        <option value="-1" selected>--Select Market Type--</option>
                                                    </select></td>
                                                <td colspan="2">Settlement No&nbsp;
                                                    <input class="InputText" id="txtTargetSettlementNo" style="width: 127px; height: 20px"
                                                        tabindex="0" maxlength="7" onchange="setTargetControls();" size="15" name="txtTargetSettlementNo" runat="server">&nbsp;<input class="InputButton" id="cmdSearchSettlement" style="width: 20px; height: 20px" onclick="cmdSearchSettlement_onClick();"
                                                            tabindex="0" type="button" value="..." name="cmdSearchSettlement" runat="server"></td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Trade Reason</td>
                                    <td>
                                        <select id="lstTradeReason" style="width: 211px" tabindex="0" name="lstTradeReason" onchange="lstTradeReason_onchange()" runat="server"></select></td>
                                    <td></td>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <td>Instr Type</td>
                                    <td>
                                        <input id="optSell" style="width: 20px; height: 20px" type="radio" checked value="S" name="optSell"
                                            runat="server">&nbsp;Sell&nbsp;&nbsp;
                                        <input id="optBuy" style="width: 20px; height: 20px" disabled tabindex="0" type="radio"
                                            value="B" name="optSell" runat="server">Buy</td>
                                    <td></td>
                                    <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                                </tr>
                                <tr style="display: none">
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                    <td>
                                        <input id="optYes" disabled type="radio" value="optYes" name="optYes" runat="server">
                                        <input id="optNotReq" disabled type="radio" checked value="optNotReq" name="optNotReq"
                                            runat="server">
                                        <input id="OptNo" disabled type="radio" value="OptNo" name="OptNo" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>ISIN</td>
                                    <td>
                                        <input class="InputText" id="txtISINNo" style="width: 137px; height: 20px" tabindex="0"
                                            maxlength="12" onchange="txtISINNo_onChange()" name="txtISINNo" runat="server" width="134"
                                            height="20">&nbsp;
                                        <button class="InputButton" id="cmdSearchISIN" style="width: 20px; height: 20px" onclick="cmdSearchISIN_Onclick();"
                                            tabindex="0" name="cmd" runat="server" value="...">
                                            ...</button></td>
                                    <td colspan="2">
                                        <input class="InputText" id="txtISINShortName" style="width: 292px; height: 20px" tabindex="-1"
                                            readonly size="43" name="txtISINShortName" runat="server" width="271" height="20"></td>
                                </tr>
                                <tr>
                                    <td>Quantity</td>
                                    <td>
                                        <input class="InputText" id="txtQuantity" dir="rtl" style="width: 113px; height: 20px"
                                            tabindex="0" maxlength="15" size="13" name="txtQuantity" runat="server">
                                        <input class="InputButton" id="cmdHolding" style="width: 20px; height: 20px; font-weight: bold"
                                            onclick="cmdHoldings_Click();" tabindex="0" type="button" value="H" name="cmdHolding">
                                        <input class="InputButton" id="cmdValuation" style="width: 20px; height: 20px; font-weight: bold"
                                            onclick="cmdValuation_onclick();" tabindex="0" type="button" value="V" name="cmdValuation">
                                        </BUTTON></td>
                </td>
                <td colspan="2"><span id="NumerWords"></span></td>
            </tr>
            <tr>
                <td>Execution Date&nbsp;
                </td>
                <td>&nbsp;
                    <input class="InputText" id="txtExecutionDate" style="height: 20px" tabindex="0" maxlength="10"
                        size="11" value="dd/mm/yyyy" name="txtExecutionDate" runat="server">
                </td>
            </tr>
            <tr id="BORej" style="display: none" runat="server">
                <td>Rejected Reason
                </td>
                <td colspan="3">
                    <textarea id="txtBORejReason" style="width: 404px; height: 32px" tabindex="0" name="txtBORejReason"
                        cols="48" runat="server"></textarea></td>
            </tr>
            <tr id="CDASRej1" style="display: none" runat="server">
                <td>Rejected Reason 1
                </td>
                <td colspan="3">
                    <input class="InputText" id="txtCDASRejReason1" style="width: 402px; height: 20px" disabled tabindex="-1" name="txtCDASRejReason1" runat="server"></td>
            </tr>
            <tr id="CDASRej2" style="display: none" runat="server">
                <td>Rejected Reason 2</td>
                <td colspan="3">
                    <input class="InputText" id="txtCDASRejReason2" style="width: 402px; height: 20px" disabled tabindex="-1" name="txtCDASRejReason2" runat="server"></td>
            </tr>
            <tr id="CDASRej3" style="display: none" runat="server">
                <td>Rejected Reason 3</td>
                <td colspan="3">
                    <input class="InputText" id="txtCDASRejReason3" style="width: 402px; height: 20px" disabled tabindex="-1" name="txtCDASRejReason3" runat="server"></td>
            </tr>
            <tr id="CDASRej4" style="display: none" runat="server">
                <td>Rejected Reason 4</td>
                <td colspan="3">
                    <input class="InputText" id="txtCDASRejReason4" style="width: 402px; height: 20px" disabled tabindex="-1" name="txtCDASRejReason4" runat="server"></td>
            </tr>
            <tr>
                <td>Remarks</td>
                <td colspan="3">
                    <input class="InputText" id="txtRemarks" style="width: 498px; height: 20px" tabindex="0"
                        maxlength="40" size="77" name="txtRemarks" runat="server" width="202" height="20">&nbsp;
                    <button id="cmdOffMarketTransfer"
                            onclick="cmdSearchOffMarketTransfer_Onclick();" name="cmdOffMarketTransfer" style="width: 20px; height: 20px"
                            runat="server" value="...">
                            ...</button><input
                                style="width: 13px; height: 19px" id="hdnRelationshipCode" size="1"
                                type="hidden" name="hdnSuppressWarnings"
                                runat="server"><input type="hidden" style="width: 24px; height: 19px"
                                    id="hdnlstTradeReasonold" value="1" name="hdnlstTradeReasonold" runat="server"></td>
            </tr>
            <tr>
                <td>Reason/Purpose</td>
                <td colspan="3">
                    <input class="InputText" id="txtInstPurpose" style="width: 205px; height: 20px" tabindex="0"
                        maxlength="255" size="28" name="txtInstPurpose" runat="server" height="20" width="202">&nbsp;
                    <button class="InputButton" id="cmdInstPurposeHelp" style="width: 20px; height: 20px" onclick="cmdSearchInstPurpose_Onclick();"
                        tabindex="0" name="cmd" runat="server" value="...">
                        ...</button></td>
            </tr>
            <tr>
                <td>Consideration</td>
                <td>
                    <input class="InputText" id="txtInstConsideration" style="width: 205px; height: 20px" tabindex="0"
                        maxlength="255" size="28" name="txtInstConsideration" runat="server" height="20" width="202" onchange="txtInstConsideration_Change()"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnStampDutyRate" size="1" type="hidden" name="hdnStampDutyRate" runat="server">&nbsp;
                                            <BUTTON accessKey="s" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdStampDuty"
												class="InputButton"  name="cmdStmpDuty" onclick="cmdStampDuty_onclick();" runat="server" value="...">S</BUTTON></td>
                <td>Stamp Duty Paid by</td>
                <td>
                        <INPUT id="optDP" value="0" type="radio" name="RadioGroupStpInd" runat="server">Depository Participant&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="optClient" value="1" type="radio" name="RadioGroupStpInd" runat="server">&nbsp;Client&nbsp;
                    </td>
            </tr>
            <!--Added by chandni  -->
            <tr id="trDeatils1">
                <td>Payment Mode
                </td>
                <td>
                    <select id="ddlPaymentMode" style="width: 144px" tabindex="1" name="ddlPaymentMode" runat="server">
						<option value="0">--Select--</option>
                        <option value="1">Cheque Payment</option>
                        <option value="2">Electronic Payment</option>
                        <option value="3">Cash Payment</option>
                    </select>
                </td>
                <td>Bank Account No
                </td>
                <td>
                    <input class="InputText" id="txtBankAcctNo" style="width: 150px; height: 20px" size="43" name="txtBankAcctNo" runat="server" width="150" height="20">
                </td>
            </tr>
            <tr id="trDeatils2">
                <td>Bank Name
                </td>
                <td>
                    <input class="InputText" id="txtBankName" style="width: 150px; height: 20px" size="43" name="txtBankName" runat="server" width="150" height="20">
                </td>
                <td>Branch Name
                </td>
                <td>
                    <input class="InputText" id="txtBranchName" style="width: 150px; height: 20px" size="43" name="txtBranchName" runat="server" width="150" height="20">
                </td>
            </tr>
            <tr id="trDeatils3">
                <td>Transferee Name
                </td>
                <td>
                    <input class="InputText" id="txtTransfereeName" style="width: 150px; height: 20px" size="43" name="txtTransfereeName" runat="server" width="150" height="20">
                </td>
                <td>Date of Issue
                </td>
                <td>
                    <input class="InputText" value="dd/mm/yyyy" id="txtDateofIssue" name="txtDateofIssue" runat="server" style="height: 20px" tabindex="0" maxlength="10"
                        size="11">
                </td>
            </tr>
            <tr id="trDeatils4">
                <td>cheque Reference No
                </td>
                <td>
                    <input class="InputText" id="txtChequeRefNo" style="width: 150px; height: 20px" size="43" name="txtChequeRefNo" runat="server" width="150" height="20">
                </td>
            </tr>
            <!-- End -->
            <%--UCC Details Circular 22/08/2022--%>
            <TR>
                <TD>Entity Identifier</TD>
                <TD><SELECT id="lstEntityIdentifier" style="WIDTH: 220px"  name="lstEntityIdentifier" runat="server" >
										    <OPTION value="" selected>--Select--</OPTION>	
                                            <OPTION value="CP" >Custodian Transaction</OPTION>
										    <OPTION value="TM">Other Than Custodian Transaction</OPTION>
										</SELECT></TD>
                <TD>UCC</TD>
                <TD><INPUT class="InputText" id="txtUCC" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="-1" maxLength="11" name="txtUCC" runat="server"></TD>
            </TR>
            <TR>
                <TD>Segment ID</TD>
                <TD><INPUT class="InputText" id="txtSegmentId" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="-1" maxLength="2" name="txtSegmentId" runat="server"></TD>
                <TD>UCC CM ID</TD>
                <TD><INPUT class="InputText" id="txtUCCCMId" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="-1" maxLength="16" name="txtUCCCMId" runat="server"></TD>
            </TR>           
            <TR>                
                <TD>UCC TM Code / CP Code</TD>
                <TD><INPUT class="InputText" id="txtUCCTMorCPCode" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="-1" maxLength="12" name="txtUCCTMorCPCode" runat="server"></TD>
                <TD>UCC EX ID</TD>
                <TD><INPUT class="InputText" id="txtUCCEXId" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="-1" maxLength="2" name="txtUCCEXId" runat="server"></TD>
            </TR>    
            <tr id="TrCuspaTra"  runat="server">
                <td style="height: 21px" colspan="3">
                    <asp:CheckBox Style="z-index: 0" ID="ChkCuspaTra" runat="server" Width="508px" Text="CUSPA Transaction Flag" onclick="ChkCuspaTra_onchange()"></asp:CheckBox>
                </td>
            </tr>
            <tr id="TrCuspaAccount"  runat="server">
               <td>CUSPA Account NSDL client ID
                </td>
                <td>
                    <input class="InputText" id="txtCuspaAccNSDL" maxlength="8" style="width: 150px; height: 20px" size="43" name="txtCuspaAccNSDL" runat="server" width="150" height="20">
                </td>

                <td>CUSPA Account NSDL CMBP ID/DP ID
                </td>
                <td>
                    <input class="InputText" id="txtCuspaAccNSDLCMBP" maxlength="8" style="width: 150px; height: 20px" size="43" name="txtCuspaAccNSDLCMBP" runat="server" width="150" height="20">
                </td>
            </tr>

                                       <!-- SiddheshG. | 09092025 | CDSL Nominee Circular start-->
                                                           <tr>
																<td >Receipt Date</td>
																	<td colspan=3><input class="InputText" id="txtReceiptDateActInt" style="WIDTH: 99px; HEIGHT: 19px" onkeydown="date_onkeydown()" 
																		maxLength="10" size="8" name="txtReceiptDateActInt" runat="server" Value="dd/mm/yyyy"><FONT color="red">*</FONT></td>
																</tr>

                                                              <tr>
																	<td width="15%">
																		Reason For Delay
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtDelayReasonActInt" style="WIDTH: 408px; HEIGHT: 20px" maxlength="100"
																			size="62" name="txtDelayReasonActInt" runat="server">
																	</td>
																</tr>


                                                            <!-- SiddheshG. | 09092025 | CDSL Nominee Circular End-->


            <%--UCC Details Circular End--%>

            <tr id="TrConfirm" style="display: none" runat="server">
                <td style="height: 21px" colspan="3">
                    <asp:CheckBox Style="z-index: 0" ID="ChkConfirm" runat="server" Width="508px" Text="Please confirm it if followup done with client,regarding receipt of instruction."></asp:CheckBox>
                </td>
            </tr>
            <tr>
                <td style="height: 22px">
                    <input id="hdnNextInstId" style="width: 14px; height: 19px" type="hidden" size="1" name="hdnNextInstId"
                        runat="server"><input id="hdnRejectionCode" style="width: 16px; height: 19px" type="hidden" size="1" value="0"
                            name="hdnRejectionCode" runat="server"></td>
                <td style="height: 22px">&nbsp;
                    <input id="hdnLastModifiedOn" style="width: 14px; height: 19px" type="hidden" size="1"
                        name="Hidden1" runat="server"><input id="hdnOPMode" style="width: 14px; height: 19px" type="hidden" size="1" name="hdnOPMode"
                            runat="server"><input
                                style="z-index: 0; width: 16px; height: 19px" id="hdnConfirm" size="1"
                                type="hidden" name="HdnIsMandetory" runat="server"></td>
                <td colspan="2" style="height: 22px">&nbsp;
                    <input id="chkBillable" disabled tabindex="0" type="checkbox" checked name="chkBillable"
                        runat="server" width="68">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<input id="chkFAX" disabled tabindex="0" type="checkbox" name="chkFAX" runat="server" width="108">&nbsp;FAX 
						Indemnity</td>
            </tr>
            <tr>
                <td align="right" colspan="4">
                    <table id="tblSearchFilter" style="display: inline" cellspacing="1" cellpadding="1" width="332"
                        border="1">
                        <tr>
                            <td align="right">Search Filter<input class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="width: 20px; height: 20px"
                                maxlength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" height="20" width="137"><input class="InputText" id="txtSearchInstType" style="width: 31px; height: 20px" readonly maxlength="3" size="1" value="00D" name="txtSearchInstType" runat="server" height="20" width="137"><input class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="width: 46px; height: 20px"
                                    maxlength="3" name="txtSearchInstType" runat="server" height="20" width="137"><input class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="width: 60px; height: 20px"
                                        maxlength="7" name="Text2" runat="server"></td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="right" colspan="4">
                    <input class="inputButton" id="cmdSetRejectionReason" style="width: 80px; height: 20px"
                        onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason"
                        runat="server"><input class="inputButton" id="cmdReject" style="width: 80px; height: 20px" onclick=" return RejectInst();"
                            type="submit" value="Reject" name="cmdReject" runat="server"><input class="inputButton" id="cmdCancel" style="width: 80px; height: 20px" onclick=" return CancelInst();"
                                type="submit" value="Cancel" name="cmdCancel" runat="server">
                    <input class="inputbutton" id="cmdRelease" style="width: 80px; height: 20px" accesskey="L"
                        onclick="return ReleaseInst();" type="submit" value="Release" runat="server">&nbsp;<input class="inputbutton" id="cmdPrev" style="width: 80px; height: 20px" accesskey="e"
                            onclick="cmdPrev_Click();" type="submit" value="Prev" name="cmdPrev" runat="server">
                    <input class="inputbutton" id="cmdNext" style="width: 80px; height: 20px" accesskey=">"
                        onclick="return cmdNext_Click();" type="submit" value="Next" runat="server">&nbsp;<asp:Button ID="cmdReloadValues" AccessKey="R" runat="server" Width="80px" Height="20px" CssClass="inputButton"
                            Text="Reset" BorderStyle="Groove" Visible="False"></asp:Button><input class="InputButton" id="cmdNew" style="width: 80px; height: 20px" accesskey="P"
                                onclick="ClearNewDetails();" tabindex="0" type="submit" value="Copy" name="cmdNew" runat="server"><input class="InputButton" id="cmdOnlySave" style="width: 80px; height: 20px" accesskey="S"
                                    onclick="return (validateForm());" tabindex="0" type="submit" value="Save" name="cmdOnlySave" runat="server"><input class="InputButton" id="cmdSaveNew" style="width: 80px; height: 20px" accesskey="W"
                                        onclick="return (validateForm());" tabindex="0" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><input class="InputButton" id="cmdSaveCopy" style="width: 80px; height: 20px" accesskey="P"
                                            onclick="return (validateForm());" tabindex="0" type="submit" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><input class="InputButton" id="cmdConfirm" style="width: 80px; height: 20px" accesskey="f"
                                                onclick="return validateForm()" type="submit" value="Confirm" name="cmdConfirm" runat="server"><input class="InputButton" id="cmdClear" style="width: 80px; height: 20px" accesskey="C"
                                                    onclick="return ClearDetails();" tabindex="0" type="submit" value="Clear" name="cmdClear" runat="server"><asp:Button ID="cmdBack" AccessKey="B" runat="server" Width="80px" Height="20px" CssClass="inputButton"
                                                        Text="Back" BorderStyle="Groove" Visible="False"></asp:Button></td>
            </tr>
            <tr id="SignatureHead">
                <td class="pagetitle" align="left" colspan="2">Client Signature</td>
                <td class="pagetitle" align="left" colspan="2">POA Signature</td>
                <td class="pagetitle" align="left"></td>
            </tr>
            <tr id="SignatureFrame">
                <td align="left" colspan="2">
                    <iframe id="frmClientSignature" style="background-color: transparent; width: 100%; height: 244px"></iframe>
                </td>
                <td align="left" colspan="2">
                    <iframe id="frmPOASignature" style="background-color: transparent; width: 100%; height: 244px"></iframe>
                </td>
                <td align="left"></td>
            </tr>
        </table>
        </FORM></TD></TR></TBODY></TABLE>
			<table width="100%">
                <tr>
                    <td>
                        <table width="100%">
                            <tr>
                                <td width="20%">Entry By</td>
                                <td>
                                    <input class="InputText" id="txtEntryBy" style="width: 350px; height: 20px" readonly size="50"
                                        name="txtEntryBy" runat="server" height="20" width="137"></td>
                            </tr>
                            <tr>
                                <td width="20%">Authorized By</td>
                                <td>
                                    <input class="InputText" id="txtAuthoBy" style="width: 350px; height: 20px" readonly size="35"
                                        name="txtAuthoBy" runat="server" height="20" width="137"></td>
                            </tr>
                            <tr>
                                <td width="20%">Authorized By2</td>
                                <td>
                                    <input class="InputText" id="txtAuthoBy2" style="width: 350px; height: 20px" readonly size="35"
                                        name="txtAuthoBy2" runat="server" height="20" width="137"></td>
                            </tr>
                            <tr>
                                <td width="20%">Last Modified On</td>
                                <td>
                                    <input class="InputText" id="txtLastModifiedBy" style="width: 350px; height: 20px" readonly size="35" name="txtLastModifiedBy" runat="server" height="20" width="137"></td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </TBODY></TABLE>
    </div>
    <div id="DivToggleErros" style="z-index: 102; position: absolute; background-color: #ffffcc; display: none; color: #ff0033; top: 5px; left: 550px"
        runat="server">
        <span id="s1" style="cursor: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
    </div>
    <div id="divErrors" style="z-index: 102; position: absolute; background-color: #ffffcc; display: none; color: #ff0033; top: 18px; left: 550px"
        runat="server">
        </SPAN>
    </div>
</body>
</html>

