<%@ Page language="c#" Codebehind="INST_InterDPTransfer.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_InterDPTransfer"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DematInstruction</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<!--SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT-->
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<%--<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>--%>
        <script language="javascript" src="../Core/Scripts/util.js"></script>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>	
            var selectedCC;
            var selectedMarket;
            var remarkRequiredFlag;
            var bLoadDefaults;
            function getScannedSlipInputs() {

                //alert("inside account transfer form.");
                //var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
                //alert("values returning is: "+tdisp);
                //return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
                //alert("txtSlipSeries"+document.all("txtSlipSeries").value);
                //alert("txtSlipNo"+document.all("txtSlipNo").value);
                var InstCode = "";
                if (document.all("optDelivery").checked == true)
                    InstCode = "D";
                else
                    InstCode = "Q";
                var retStr = InstCode + '~' + document.all("txtSlipSeries").value + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";
                return retStr;

            }
            function loadListBox() {
                /*ListItem i2 = new ListItem();
                string MktType = oInstruction.CCId.ToString().Trim();
                i2 = this.lstMarketType.Items.FindByValue(MktType);
                int ind1 = this.lstMarketType.Items.IndexOf(i2);
                this.lstMarketType.SelectedIndex =ind1;*/
            }

            function chkShowCCDetails_onclick() {
                if (document.all("chkShowCCDetails").checked) {
                    document.getElementById("pnlCCdetails").style.display = "block";
                    document.getElementById("hdnCategoryCode").value = "3";
                    document.getElementById("lstCcInfo").focus();
                    document.getElementById("trTransferReasonCode").style.display = "none";
                    document.getElementById("trReasonPurpose").style.display = "none";
                    document.getElementById("trConsideration").style.display = "none";
                }
                else {
                    document.getElementById("pnlCCdetails").style.display = "none";
                    document.getElementById("hdnCategoryCode").value = "-1";
                    document.getElementById("trTransferReasonCode").style.display = "block";
                    document.getElementById("trReasonPurpose").style.display = "block";
                    document.getElementById("trConsideration").style.display = "block";
                }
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

            function ReleaseInst() {
                //Added on 10-May
                //alert("hdnHasWarnings:"+document.all("hdnHasWarnings").value );
                if (document.all("hdnHasWarnings").value == "Y") {
                    //alert(1);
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
                            var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
                            var InstCode;
                            var sInstId = "";
                            sInstId = InstId + '$' + ClientTimeStamp;

                            /*	if(document.all("optDelivery").checked==true)
                                    ReleaseInstruction("D",instid,last_mod);
                                else
                                    ReleaseInstruction("Q",instid,last_mod);
                            */
                            if (document.all("optDelivery").checked == true)
                                InstCode = "D";
                            else
                                InstCode = "Q";

                            var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")
                            //var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
                            var sURL = "INST_Search.aspx?OP_ID=Release&InstCode=" + InstCode.trim() + "&sInstId=" + sInstId.trim();
                            //alert(sURL);
                            objHTTP.Open('POST', sURL, false)
                            objHTTP.Send()
                            var szReply = objHTTP.ResponseText;

                            if (objHTTP.status != 200) {
                                //failure
                                szReply = "";
                                alert("Error in Processing Request. Status Code " + objHTTP.status);
                                return null;
                            }
                            //alert("szReply:"+szReply);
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
                    } // RetVal not null end
                    else {

                        return false;
                    }
                }
                else {
                    try {
                        var InstId = document.all("txtInstId").value;
                        var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
                        var InstCode;
                        var sInstId = "";
                        sInstId = InstId + '$' + ClientTimeStamp;

                        /*	if(document.all("optDelivery").checked==true)
                                ReleaseInstruction("D",instid,last_mod);
                            else
                                ReleaseInstruction("Q",instid,last_mod);
                        */
                        if (document.all("optDelivery").checked == true)
                            InstCode = "D";
                        else
                            InstCode = "Q";

                        var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")
                        //var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
                        var sURL = "INST_Search.aspx?OP_ID=Release&InstCode=" + InstCode.trim() + "&sInstId=" + sInstId.trim();
                        //alert(sURL);
                        objHTTP.Open('POST', sURL, false)
                        objHTTP.Send()
                        var szReply = objHTTP.ResponseText;

                        if (objHTTP.status != 200) {
                            //failure
                            szReply = "";
                            alert("Error in Processing Request. Status Code " + objHTTP.status);
                            return null;
                        }
                        //alert("szReply:"+szReply);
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

                    var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
                    var InstCode;

                    if (document.all("optDelivery").checked == true)
                        InstCode = "D";
                    else
                        InstCode = "Q";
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
            function cmdSetRejectionReason_onclick() {
                var rejectionReasonCode;
                var retVal;
                var currInstId = document.all("txtInstId").value;
                //var instCode = currInstId.substring(0,1);
                //alert("Inst Code Is:"+instCode);
                var instCode;
                if (document.all("optDelivery").checked == true)
                    instCode = "D";
                else
                    instCode = "Q";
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

                    var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
                    var InstCode;

                    if (document.all("optDelivery").checked == true)
                        InstCode = "D";
                    else
                        InstCode = "Q";
                    var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");

                    var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode=" + InstCode.trim() + "&InstId=" + InstId.trim() + "&ClientTime=" + ClientTimeStamp + "&RejReasonCode=" + RejReasonCode;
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

            function ShowErrorForNoNextRecord() {
            }
            function cmdValuation_onclick() {
                var IsinNo = document.all("txtISINNo").value;
                var Quantity = document.all("txtQuantity").value;

                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                getValuation(IsinNo, Quantity, BusinessDate);
                /*	
                if((Quantity == 0 ) || (Quantity.length == 0))
                {
                alert("Invalid Quantity");
                return;
                }
                if((IsinNo == 0) || (IsinNo.length != 12))
                {
                    alert("Invalid Isin");
                    return;
                }
                var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
                var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
                var szURL = "ISINHelpList.aspx?reqId=VALUE&ISIN="+IsinNo+"&DATE="+BusinessDate;
                var szHttpMethod = "POST";
                var szRequest = "";
            	
                objHTTP.Open(szHttpMethod, szURL, false);
                objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                objHTTP.Send(szRequest);
            	
                var szReply = objHTTP.ResponseText;			
                if (objHTTP.status != 200)
                {
                    //failure
                    szReply = "";
                    alert("status " + objHTTP.status);
                    return;
                }	
                if (!objXmlDom.loadXML(szReply))
                {
                    var sErr = "Response XML String is messed up or valuation not available \n" ;
                    //alert(sErr);
                    document.write(szReply); 
                    return;
                }
            	
                var nodeResType = objXmlDom.getElementsByTagName("RES/VALUE_RATE");
                var ValuationRate = nodeResType.item(0).text;
            	
                price=nodeResType.item(0).text;
            
                var nodeResType2 = objXmlDom.getElementsByTagName("RES/VALUE_DATE");
                var ValuationDate = nodeResType2.item(0).text;
            	
                var valuation = ValuationRate * Quantity;
                var sValuation = "Valuation Details \n";
                sValuation += "--------------------\n";
                sValuation += "Date \t:" + ValuationDate +"\n" ;
                sValuation += "Rate \t:Rs. " + ValuationRate +"\n" ;
                sValuation += "Quantity  :" + Quantity +"\n\n" ;
                sValuation += "Valuation :Rs. " + valuation ;
                alert(sValuation);
                */
                return;
            }


            function cmdHoldings_Click() {
                var sClient;
                var sISIN;
                var sDate;
                if (document.all("txtClientId").value.length == 0) {
                    alert("Please enter Source Client ID");
                    return;
                }
                else
                { sClient = document.all("txtClientId").value; }

                if (document.all("txtISINNo").value.length == 0)
                    sISIN = 'INE';
                else
                    sISIN = document.all("txtISINNo").value;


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

            function txtClientId_onBlur() {
                document.all("hdnCategoryCode").value = "";
            }
            function cmdSearchMarketType_Onclick() {
                var CCId;
                var oSrcBtn = event.srcElement;
                //CCId = document.all("txtFromCCId").value;			
                retVal = window.showModalDialog("MarketTypeHelpList.aspx?ccid=" + CCId);
                if (retVal != null) {
                    //document.all("txtFromMarketType").value=retVal.MarketType;
                    //document.all("txtFromMarketDesc").value=retVal.Description;								
                }
            }
            function cmdSearchSettlementNo_Onclick() {
                var CCId;
                var MarketType;
                var retVal;
                CCId = document.all("lstCcInfo").value;
                var oSrcBtn = event.srcElement;
                //working 		
                MarketType = document.all("lstMarketType").value;
                if (MarketType == 0) {
                    alert("Please Select From Market Type");
                }
                else {
                    var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
                    if (document.all("optDelivery").checked == false)
                        DeadLineDate = ""
                    else
                        DeadLineDate = "GE" + BusinessDate; //non pay in					
                    retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid=" + CCId + "&markettype=" + MarketType + "&deadlinedate=" + DeadLineDate);
                    if (retVal != null) {
                        document.all("txtFromSettlementNo").value = retVal.SettlementNo;
                        document.all("lblDeadLineDate").innerHTML = "[" + retVal.DeadLineDate + "]";
                    }
                }

            }
            function getSignatureClientId() {
                return document.all("txtClientId").value;
            }
            //byp add new
            function optEntryRadioBtnOnOff1() {
               
                    document.all("trEarilyPayIn").style.display = "inline";
                    document.all("optEarlyPayNo").checked = true;
                    document.all("optEarlyPayYes").checked = false;                 
            }






            //byp
            function txtSettlementNo_Onchange() {
                
                optEntryRadioBtnOnOff1();
            }





            function cmdSearchClient_OnClick() {
                var oArg = null;
                var retVal = window.showModalDialog("FrameBOClientHelpList.htm", oArg);

                if (retVal != null) {
                    if (retVal.FaxIndemnity == "Y" || retVal.FaxIndemnity == "y")
                        document.all("chkFax").checked = true;
                    else
                        document.all("chkFax").checked = false;

                    if (retVal.BeneficiaryCategoryCode == "3") {
                        document.getElementById("pnlCCdetails").style.display = "block";
                        document.getElementById("hdnCategoryCode").value = "3";
                        document.getElementById("txtClientId").value = retVal.ClientId;
                        document.getElementById("txtClientName").value = retVal.ShortName
                        document.all("chkShowCCDetails").checked = true;
                        document.getElementById("trTransferReasonCode").style.display = "none";
                        document.getElementById("trReasonPurpose").style.display = "none";
                        document.getElementById("trConsideration").style.display = "none";
                        document.all("lstCcInfo").value = retVal.CcId;
                        CcInfo_onchange('lstCcInfo', 'lstMarketType');
                        document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                    }
                    else {
                        document.getElementById("pnlCCdetails").style.display = "none";
                        document.getElementById("hdnCategoryCode").value = "-1";
                        document.getElementById("txtClientId").value = retVal.ClientId;
                        document.getElementById("txtClientName").value = retVal.ShortName
                        document.getElementById("txtFromSettlementNo").value = "";
                        document.all("chkShowCCDetails").checked = false;
                        document.getElementById("trTransferReasonCode").style.display = "block";
                        document.getElementById("trReasonPurpose").style.display = "block";
                        document.getElementById("trConsideration").style.display = "block";
                        document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                    }

                }
            }
            //----------------------------------------		
            function setCmCcId(ClientId) {
                if (ClientId.length < 8)
                    return;

                var oldCcId = document.getElementById("lstCcInfo").value;
                var sCcId = getCmCcId(ClientId);
                if (sCcId != null) {
                    document.getElementById("pnlCCdetails").style.display = "inline";
                    document.getElementById("hdnCategoryCode").value = "3";
                    document.all("chkShowCCDetails").checked = true;
                    document.getElementById("trTransferReasonCode").style.display = "none";
                    document.getElementById("trReasonPurpose").style.display = "none";
                    document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                    document.getElementById("trConsideration").style.display = "none";
                    document.getElementById("lstCcInfo").value = sCcId;
                    //if(oldCcId != sCcId)
                    CcInfo_onchange('lstCcInfo', 'lstMarketType');
                }
                else {
                    document.getElementById("pnlCCdetails").style.display = "none";
                    document.getElementById("hdnCategoryCode").value = "-1";
                    document.getElementById("txtFromSettlementNo").value = "";
                    document.all("chkShowCCDetails").checked = false;
                    document.getElementById("trTransferReasonCode").style.display = "block";
                    document.getElementById("trReasonPurpose").style.display = "block";
                    document.getElementById("trConsideration").style.display = "block";
                    document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                }
            }

            function cmdSearchSlipNo_Onclick() {

                if (document.all("txtSlipNo").disabled == true) {
                    document.all("cmdSearchSlipNo").blur();
                    return;
                }

                var retVal;
                var oArg = new Object();
                if (document.all("optDelivery").checked == true)
                    oArg.InstType = 'D';
                else
                    oArg.InstType = 'Q';

                retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm", oArg);
                if (retVal != null) {
                    document.getElementById("txtSlipNo").value = retVal.SlipNo;
                    document.getElementById("txtClientId").value = retVal.ClientId;
                    document.all("txtClientName").value = retVal.FirstHolderName;
                    document.all("txtExecutionDate").value = retVal.ExecutionDate;
                    document.all("txtSlipSeries").value = retVal.SlipSeries;
                    if (retVal.InstCount != retVal.ActualInst)
                        document.all("txtSlipSrNo").value = (retVal.ActualInst * 1) + 1;
                    document.all("hdnInstCount").value = retVal.InstCount;
                    document.all("hdnInstPunched").value = retVal.ActualInst;
                    document.all("txtSlipSrNo").value = retVal.InstSrNo;
                    oRemark = document.all("txtRemarks");
                    if (remarkRequiredFlag == "Y" && oRemark.value == "")
                        oRemark.value = retVal.SlipSeries + retVal.SlipNo;
                    if (retVal.FaxIndemnity == "Y" || retVal.FaxIndemnity == "y")
                        document.all("chkFax").checked = true;
                    else
                        document.all("chkFax").checked = false;
                    if (retVal.BeneficiaryCategoryCode == 3) {
                        AcctTypeFlag = "CM";
                        document.getElementById("pnlCCdetails").style.display = "block";
                        document.getElementById("hdnCategoryCode").value = "3";
                        document.all("lstCcInfo").value = retVal.CCId;
                        document.all("chkShowCCDetails").checked = true;
                        document.getElementById("trTransferReasonCode").style.display = "none";
                        document.getElementById("trReasonPurpose").style.display = "none";
                        document.getElementById("trConsideration").style.display = "none";
                        if (document.all("txtClientId").value != "") {
                            setCmCcId(document.all("txtClientId").value);
                        }
                        CcInfo_onchange('lstCcInfo', 'lstMarketType');
                        document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                    }
                    else {
                        document.getElementById("pnlCCdetails").style.display = "none";
                        document.getElementById("hdnCategoryCode").value = "-1";
                        document.getElementById("txtFromSettlementNo").value = "";
                        document.all("chkShowCCDetails").checked = false;
                        document.getElementById("trTransferReasonCode").style.display = "block";
                        document.getElementById("trReasonPurpose").style.display = "block";
                        document.getElementById("trConsideration").style.display = "block";
                        document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                    }
                    txtSlipNo_onChange();
                }
            }

            //-------------------------------------------		
            function cmdSearchISIN_onclick() {
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                var retVal = window.showModalDialog("FrameISINHelpList.htm", oArg);
                if (retVal != null) {
                    document.getElementById("txtISINNo").value = retVal.Isin;
                    document.getElementById("txtISINShortName").value
                        = retVal.CompanyName + "[" + retVal.IsinShortName + "]";
                }
            }

            //------------------------------------------
            function mask(maskArray) {
                var i;
                for (i = 0; i < maskArray.length; ++i) {
                    if (maskArray.charCodeAt(i) == event.keyCode) {
                        event.keyCode = 0;
                    }
                }
            }
            //-------------------------------------
            function addhandlers(f) {
                for (var i = 0; i < f.length; i++) {
                    var e = f[i];
                    // check for input control 
                    if (e.tagName.toUpperCase() != "INPUT") {
                        continue;
                    }

                    // Dates        
                    if (e.name == "txtBusinessDate" ||
                        e.name == "txtExecutionDate" ||
                        e.name == "txtDateofIssue" ||
                        e.name == "txtDocumentRecivedDate"//Name -: Nauman shaikh| 25 / 09 / 2025 | CIRCULAR - 123 
                    ) {
                        //e.onkeypress = new Function ("eventHandler('DATE','')") ;		
                        e.onkeydown = new Function("date_onkeydown();");
                        continue;
                    }
                    // numbers         
                    else if (e.name == "txtSlipSrNo" ||
                        //e.name == "txtFromMarketType"  ||
                        e.name == "txtClientId" ||
                        e.name == "txtSlipNo" ||
                        e.name == "txtToClientId" ||
                        e.name == "txtInstConsideration"
                    ) {
                        e.onkeypress = new Function("eventHandler('NUMBER','')");
                        continue;
                    }
                    else if (e.name == "txtQuantity") {
                        e.onkeypress = new Function("eventHandler('QUANTITY','')");
                        e.onkeyup = new Function("NumberstoWords('txtQuantity','NumerWords');");
                        continue;
                    }
                    else if (e.name == "txtISINNo") {
                        e.onkeypress = new Function("eventHandler('ISIN','')");
                        continue;
                    }
                    else if (e.name == "txtInstConsideration") {
                        e.onkeypress = new Function("eventHandler('STRING')");
                    }
                    else if (e.name == "txtInstPurpose") {
                        e.onkeypress = new Function("eventHandler('STRING')");
                    }
                    else if (e.name == "txtSlipSeries" ||
                        //e.name == "txtFromCCId" || 
                        e.name == "txtFromSettlementNo" ||
                        e.name == "txtToSettlementNo"
                    ) {
                        e.onkeypress = new Function("eventHandler('SLIP','')");
                        continue;
                    }
                    else {
                        var genericMask = "!@#$%^&*_\\'{}<>?+=|/\"";
                        e.onkeypress = new Function("eventHandler('STRING','" + genericMask + "');");
                        continue;
                    }
                    NumberstoWords('txtQuantity', 'NumerWords');
                }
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
            function body_onload() {
                ddlTransferReasonCode_Onchange();
                //Block Mechanism
                AutoPleFlagUnSecurities_onchange();
                if (document.getElementById("txtPledgeeODepoClientCod").value.trim() == '') {
                    document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                }
                chkShowCPCode_onclick();
                //optEarlyPayDisableEnable();

                if (document.all("chkShowCCDetails").checked == false) {
                    if (document.all("ddlTransferReasonCode").value == "99")
                        document.all("txtInstPurpose").readOnly = false;
                    else
                        document.all("txtInstPurpose").readOnly = "readOnly";
                }
                //document.all("txtInstPurpose").readOnly = true;
                if (bLoadDefaults) {
                    loadDefaultValues();

                }
                if (document.all("txtSlipSeries").value == "" && document.all("txtSlipNo").value == "" && document.all("txtSlipSrNo").value == "1") {
                    document.all("txtInstPurpose").value = "";
                    document.all("txtInstConsideration").value = "";
                }
                if (document.all("cmdSaveCopy") != null) {
                    if (document.all("cmdSaveCopy").value != "Update") {
                        document.all("cmdSaveCopy").accessKey = "P";
                    }
                }
                //change for assigning code value to remark control
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'OFFMARKETTRANSFER', document.all("txtInstPurpose").value, 'txtInstPurpose');
                //document.all("txtRemarks").value
                loadCcMarketDetails();
                addhandlers(document.forms[0].all);
                InitializeMenuArea();

                var BranchCode = "";
                BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
                if (showSignatureToBranch(BranchCode)) {
                    if (document.all("txtClientId").value.length == 0) {
                        document.all("SignatureFrame").style.display = "none";
                        document.all("SignatureHead").style.display = "none";
                    }
                    else {
                        //if(document.all("divErrors").style.display == "none")
                        try {
                            getClientSignature('', document.all("txtClientId").value);
                        } catch (e) { }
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
                    document.all("txtISINNo").focus();
                }
                //document.all("divErrors").style.display="block";
                //document.all("divErrors").style.visibility="visible";
                var categoryCode;
                categoryCode = document.all("hdnCategoryCode").value;
                if (categoryCode == "3") {
                    document.getElementById("pnlCCdetails").style.display = "inline";
                    document.all("ChekAutoPleFlagUnSecurities").disabled = false;
                }
                else {
                    document.getElementById("pnlCCdetails").style.display = "none";
                    document.getElementById("hdnCategoryCode").value = "-1";
                    document.getElementById("txtFromSettlementNo").value = "";
                    document.all("ChekAutoPleFlagUnSecurities").disabled = true;
                }
                //document.all("lstCcinfo").selectedIndex = 0 ;

                if (document.all("hdnClearCC").value == "true") {
                    document.all("lstCcInfo").value = "0";
                    document.all("lstMarketType").value = "0";
                    document.all("hdnClearCC").value = "false";
                }

                try {
                    document.all("hdnRejectionCode").value == "0"
                } catch (e) { }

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
                document.all("txtBusinessDate").readOnly = true;
                if (document.getElementById("txtSlipNo").value == document.getElementById("txtClientId").value && (document.getElementById("txtSlipSeries").value.toUpperCase() == 'TR' || document.getElementById("txtSlipSeries").value.toUpperCase() == 'RO' || document.getElementById("txtSlipSeries").value.toUpperCase() == 'CL')) {
                    document.getElementById("txtSlipNo").value = '9999999999';
                }
            }
            //----------  list population 
            /*
            function populatelstCcInfo()
                    {					
                        var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
                        if(!objTypesXMLDOM.loadXML(XMLCCMKT.xml))
                        {		
                        var Err = "XML string incorrect " ;
                        alert(Err);		
                        }
                        else
                        {
                    	
                            var nodes = objTypesXMLDOM.getElementsByTagName("CC");						
                            for(var i=0 ; i < nodes.length ; i++)
                            {	
                            newoption = document.createElement("OPTION");
                            newoption.value = nodes.item(i).attributes.item(0).text ;
                            newoption.text = nodes.item(i).attributes.item(1).text + " (" + newoption.value +")" ;				
                            if (selectedCC  != null &&   newoption.value == selectedCC )	
                                {								
                                    newoption.selected = true ;		
                                	
                                }
                            document.getElementById("lstCcInfo").add(newoption);															
                            }				
                            if (selectedCC  != null)	
                                {								
                                document.getElementById("lstCcInfo").value=selectedCC;	
                                }	 
                                 
                            lstCcInfo_onchange();
                    }			
                }
            	
            function lstCcInfo_onchange()
                    {
                        var lstElement = document.getElementById("lstCcInfo")
                        var selectedItem = lstElement.value;			
                        var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
                        var OptionSize = document.getElementById("lstMarketType").options.length-1 ;
                        // remove all items 
                        for (var i= OptionSize; i>0; i--)		  
                        document.getElementById("lstMarketType").remove(i);					
                        if(!objTypesXMLDOM.loadXML(XMLCCMKT.xml ))
                            {		
                                var Err = "XML string incorrect " ;
                                alert(Err);		
                            }
                        else
                            {
                                var nodes = objTypesXMLDOM.getElementsByTagName("CC_MKT/CC");						
                                var listsize = document.getElementById("lstMarketType").options.length-1
            
                                for(var i=0 ; i < nodes.length ; i++)
                                    {	
                                        if (nodes.item(i).attributes.item(0).text == selectedItem )
                                            {
                                                for(var j=0 ; j < nodes.item(i).childNodes.length ; j++)
                                                    {
                                                        newoption = document.createElement("OPTION");			
                                                        newoption.value = nodes.item(i).childNodes.item(j).attributes(0).text;// nodes.item(i).attributes.item(0).text ;										
                                                        newoption.text = nodes.item(i).childNodes.item(j).attributes(1).text  + " ("+ newoption.value + ")";//nodes.item(i).attributes.item(1).text  ;			
                                                    	
                                                        document.getElementById("lstMarketType").add(newoption);
                                                                    	
                                                    }										
                                                    if (selectedMarket != null)													
                                                            document.all("lstMarketType").value= selectedMarket ;
                                                }
                                        }
                                }			
                        }
                */

            function ValidateClientIDFormat(TargetClientLen) {
                var sErrors = "";
                var mClientID = TargetClientLen;
                var res = "";
                res = TargetClientLen * 1;
                if (res.toString().length < 16) {
                    return false;
                }


                return true;
            }
            //---------------------------------
            function validateForm() {
                
                if (document.all("chkShowCCDetails").checked == false) {
                    document.all("lstCcInfo").value = 0;
                    document.all("lstMarketType").value = 0;
                    document.all("txtFromSettlementNo").value = "";
                }
                var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                var sErrors = "";
                if (document.all("ddlTransferReasonCode").value == "1" && document.all("txtInstConsideration").value == "")
                    sErrors = sErrors + "<LI>" + "Consideration is mandatory when Off Market Reason Code is Off-market Sale.";

                if (document.all("ddlTransferReasonCode").value == "22" && document.all("txtInstConsideration").value == "")
                    sErrors = sErrors + "<LI>" + "Consideration is mandatory when Off Market Reason Code is Commercial Paper Insurance.";

                if (document.all("ddlTransferReasonCode").value == "99" && document.all("txtInstPurpose").value == "")
                    sErrors = sErrors + "<LI>" + "Reason/Purpose is mandatory when Off Market Reason Code is Other.";

                if (document.all("txtSlipNo").value.length == 0)
                    sErrors = sErrors + "<LI>" + "Required : SlipNo";

                if (document.all("txtBusinessDate").value == "dd/mm/yyyy")
                    sErrors = sErrors + "<LI>" + "Required : Business Date";

                if (document.all("txtSlipSrNo").value.length == 0)
                    sErrors = sErrors + "<LI>" + "Required : Slip Serial No";
                else if (document.all("txtSlipSrNo").value == 0)
                    sErrors = sErrors + "<LI>" + "Slip serial Number must be greater than 1";

                if (document.all("txtClientId").value.length == 0)
                    sErrors = sErrors + "<LI>" + "Required : Source Client Id";

                if (document.all("txtToClientId").value.length == 0) {
                    sErrors = sErrors + "<LI>" + "Required : Target Client Id";
                }
                else {
                    if (document.all("txtToClientId").value.length < 16) {
                        sErrors = sErrors + "<LI>" + "Target Client Id should be 16 digit long";
                    }
                    else {
                        if (!ValidateClientIDFormat(document.all("txtToClientId").value)) {
                            sErrors = sErrors + "<LI>" + "Enter Valid Target Client Id";
                        }
                    }
                }

                if (document.all("txtToSettlementNo").value.length > 0 && document.all("txtToSettlementNo").value.length < 13)
                    sErrors = sErrors + "<LI>" + "Settlement No should be 13 digit long";

                if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtPledgeeODepoClientCod").value.trim() == "") {
                    sErrors = sErrors + "<LI>" + "Pledgee -Other Depository Client Code  is mandatory.";

                }


                if (document.all("txtISINNo").value.length == 0)
                    sErrors = sErrors + "<LI>" + "Required : ISIN";

                if (document.all("txtQuantity").value.length == 0)
                    sErrors = sErrors + "<LI>" + "Required : Quantity";

                var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS', 'NSDL');

                if (sMANDATORY_FIU_FIELDS == 'Y' && document.all("txtFromSettlementNo").value == "" && document.all("optDelivery").checked == true) {
                    //if(document.all("txtInstPurpose").value.trim().length ==0)
                    //sErrors = sErrors + "<LI>" + "Invalid Instruction Reason.";

                    var sReason = document.all("txtInstPurpose").value.trim().toUpperCase();
                    /*if(IsConsiderationRequired(sReason))
                    {
                        if(document.all("txtInstConsideration").value.trim().length ==0)
                            sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
                    }*/
                    if (document.all("HdnIsMandetory").value == "Y") {
                        if (document.all("txtInstConsideration").value.trim().length == 0)
                            sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
                    }
                }
                if (document.getElementById("trReasonPurpose").style.display != "none");
                if (document.all("txtInstPurpose").value.length > 255)
                    sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Reason.";
                if (document.getElementById("txtInstConsideration").style.display != "none");
                if (document.all("txtInstConsideration").value.length > 255)
                    sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Consideration.";



                else {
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

                if (document.all("ddlTransferReasonCode").value == "89") {
                    if (document.all("txtInstPurpose").value == "")
                        sErrors = sErrors + "<LI>" + "Reason/purpose is mandatory for reason code 89";
                }

                //Block Mechanism Circular
                if (document.all("optDelivery").checked == true) {
                    if (document.all("ddlTransferReasonCode").value == "10") {

                        //if (document.all("txtClientUCC").value.trim() == "")
                            //sErrors = sErrors + "<LI>" + "Client UCC is mandatory for reason code 10";

                        //if (document.all("txtTradingMemberId").value.trim() == "")
                            //sErrors = sErrors + "<LI>" + "TradingMember Id is mandatory for reason code 10";

                        //if (document.all("lstExchnageId").value == "00")
                            //sErrors = sErrors + "<LI>" + "Exchnage Id is mandatory for reason code 10";

                        //if (document.all("lstSegmentId").value == "00")
                            //sErrors = sErrors + "<LI>" + "Segment Id is mandatory for reason code 10";

                        if (document.all("lstBlockIndicator").value == "0")
                        	sErrors = sErrors + "<LI>" + "Block Indicator is mandatory for reason code 10";
                    }

                    if (document.all("ChkCustTranFlag").checked == true) {
                        if (document.all("txtCPCode").value.trim() == "")
                            sErrors = sErrors + "<LI>" + "CP Code is mandatory";
                    }
                }
                else {
                    //Set Values
                    document.all("txtClientUCC").value == "";
                    document.all("txtTradingMemberId").value == "";
                    document.all("lstExchnageId").value == "00";
                    document.all("lstSegmentId").value == "00";
                    document.all("lstBlockIndicator").value == "0";
                    document.all("ChkCustTranFlag").checked == false;
                    document.all("txtCPCode").value == "";
                }
                
                //End

                var sdate = document.all("txtExecutionDate").value
                if (sdate.length == 0)
                    sErrors = sErrors + "<LI>" + "Required : Execution Date";
                else if (isDate(sdate) == 0)
                    sErrors = sErrors + "<LI>" + "Execution date Invalid ";

                if ((document.all("txtRemarks").value != document.all("txtSlipSeries").value + document.all("txtSlipNo").value) && document.all("txtRemarks").value != "") {

                    var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
                    if (RetVal == false)
                        return false;
                }

                if (remarkRequiredFlag == "Y" && document.all("txtRemarks").value == "") {
                    document.all("txtRemarks").value = document.all("txtSlipSeries").value + document.all("txtSlipNo").value;
                }
                //Name -: Nauman shaikh| 25 / 09 / 2025 | CIRCULAR - 123 
                if (!document.all("chkShowCCDetails").checked) {
                if (document.all("txtDocumentRecivedDate").value.trim() == ("dd/mm/yyyy")) {
                    sErrors = sErrors + "<LI>" + "Date of Receipt is mandatory";
                }}
                     //Name -: Nauman shaikh| 25 / 09 / 2025 | CIRCULAR - 123 end
                //Added by Abhilash
               /* var lstElement = document.getElementById("ddlTransferReasonCode").value;

                if (lstElement == 1) {
                    if (document.all("txtInstConsideration").value.trim().length == 0) {
                        sErrors = sErrors + "<LI>" + "Consideration Amount is mandatory, if Trade Reason is off market sale/purchase";
                    }
                    if ((document.all("ddlPaymentMode").value == "1") && (document.all("txtTransfereeName").value == "")) {
                        sErrors = sErrors + "<LI>" + "Buyer's Name is mandatory, if Payment Mode is Cash Payment";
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

                }*/
                //End

                if (sErrors == "") {
                    document.all("divErrors").innerHTML = sErrors;
                    document.all("divErrors").style.display = "none";
                    document.all("divErrors").style.visibility = "hidden";
                    document.all("DivToggleErros").style.display = "none";
                    document.all("DivToggleErros").style.visibility = "hidden";

                    if (document.all("txtBusinessDate").value != "dd/mm/yyyy") {
                        if (document.all("txtBusinessDate").value != businessdate) {
                            var RetVal = confirm("Are you sure, you want to punch this instruction (Entered Business date is Different than System Business Date)?");
                            if (RetVal == true)
                                return true;
                            else
                                return false;
                        }
                    }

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

             //byp
            function optEarlyPayDisableEnable()
            {
                //byp

                if (document.all("ddlTransferReasonCode").value == "10" || (document.all("txtToSettlementNo").value.length > 0)) {
                    document.all("trEarilyPayIn").style.display = "inline";

                    if (document.all("optEarlyPayYes").checked != true) {
                        document.all("optEarlyPayNo").checked = true; 
                    }

                }
                else {
                    document.all("trEarilyPayIn").style.display = "none";
                    document.all("optEarlyPayNo").checked = false;
                    document.all("optEarlyPayYes").checked = false;
                    document.all("trEarilyPayIn").value = null;

                }

                //End


            }
   





          





            //-----------------------------------------	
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
                    document.all("trDeatils1").style.display = "inline";
                    document.all("trDeatils2").style.display = "inline";
                    document.all("trDeatils3").style.display = "inline";
                    document.all("trDeatils4").style.display = "inline";
                }
                else {
                    document.all("trDeatils1").style.display = "none";
                    document.all("trDeatils2").style.display = "none";
                    document.all("trDeatils3").style.display = "none";
                    document.all("trDeatils4").style.display = "none";
                }
                optEarlyPayDisableEnable();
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


       // byp 
                optEarlyPayDisableEnable();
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
            function ClearDetails() {
                document.all("txtSlipNo").value = "";
                document.all("txtSlipSeries").value = "";
                document.all("txtSlipSrNo").value = "";
                document.all("txtClientId").value = "";
                document.all("txtClientName").value = "";

                document.all("lstMarketType").selectedIndex = 0;
                document.all("lstCcInfo").selectedIndex = 0;
                document.all("txtFromSettlementNo").value = "";

                document.all("txtFromSettlementNo").value = "";
                document.all("txtToSettlementNo").value = "";
                document.all("txtToClientId").value = "";


                document.all("txtISINNo").value = "INE";
                document.all("txtISINShortName").value = "";

                document.all("txtRemarks").value = "";
                document.all("txtInstPurpose").value = "";
                document.all("txtInstConsideration").value = "";
                document.all("txtExecutionDate").value = document.all("txtBusinessDate").value;
                document.all("txtQuantity").value = "";

                document.all("divErrors").innerHTML = "";
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("DivToggleErros").style.display = "none";
                document.all("DivToggleErros").style.visibility = "hidden";
                document.all("chkShowCCDetails").checked = false;
                document.all("txtEntryBy").value = "";
                document.all("txtAuthoBy").value = "";
                document.all("txtAuthoBy2").value = "";
                document.all("txtLastModifiedBy").value = "";
                document.all("lblDeadLineDate").innerText = "";
                document.all("ddlTransferReasonCode").value = 0;
                document.all("ChekAutoPleFlagUnSecurities").checked = false;
                document.all("txtPledgeeODepoClientCod").value = "";
                chkShowCCDetails_onclick();
            }
            function ClearNewDetails() {
                document.all("txtInstId").value = "";
                document.all("txtSlipSrNo").value = (document.all("hdnInstPunched").value * 1) + 1;
                document.all("txtISINNo").value = "INE";
                document.all("txtISINShortName").value = "";
                document.all("txtQuantity").value = "";
                document.all("divErrors").innerHTML = "";
                document.all("divErrors").style.display = "none";
                document.all("divErrors").style.visibility = "hidden";
                document.all("DivToggleErros").style.display = "none";
                document.all("DivToggleErros").style.visibility = "hidden";
            }
           

            function  txtToSettlementNo_Onchange() {
                //byp
               
                optEarlyPayDisableEnable();
               
                //ChkEarlyPayDisableEnable();

            }
            
            function txtFromSettlementNo_Onchange() {
                document.all("lblDeadLineDate").innerHTML = "";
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
                        var currInstId = document.all("txtInstId").value;

                        InstrNode = NavigateCachedInstructions(currInstId, 'N', null);
                        document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text;

                    }

                    return true;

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

                    //document.all("hdnNextInstId").value = currInstId;
                    //alert("No records to display");		
                    return true;

                    //document.all("hdnNextInstId").value = currInstId;
                    //alert("No records to display");		
                    //return true;
                }
            }
            function cmdPrev_Click() {
                try {
                    var currInstId = document.all("txtInstId").value;
                    InstrNode = NavigateCachedInstructions(currInstId, 'P', null);
                    //PopulateDetailsFromCache(InstrNode);
                    document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text;
                    //alert(document.all("hdnNextInstId").value);
                    return true;
                }
                catch (e) {
                    document.all("hdnNextInstId").value = "-1";
                    alert("No records to display");
                    return false;
                }
            }

            function PopulateDetailsFromCache(InstrNode) {
                //alert('In PopulateDetailsFromCache');
                /*
                if(InstrNode != null)
                {
                    document.all("txtBusinessDate").value = changeDateFormat(InstrNode.selectSingleNode("BUSINESS_DATE").text,'DD/MM/YYYY');
                    document.all("txtInstId").value = InstrNode.selectSingleNode("INST_ID").text;
                    document.all("txtSlipSeries").value = InstrNode.selectSingleNode("SLIP_SERIES").text;
                    document.all("txtSlipNo").value = InstrNode.selectSingleNode("SLIP_NO").text;
                    document.all("txtSlipSerialNo").value = InstrNode.selectSingleNode("SLIP_SR_NO").text;
                    document.all("txtSourceClientId").value = InstrNode.selectSingleNode("CLIENT_ID").text;
                    document.all("txtSourceClientName").value = InstrNode.selectSingleNode("FIRST_HOLDER_NAME").text;
                    document.all("txtISINNo").value = InstrNode.selectSingleNode("ISIN").text;
                    document.all("txtISINShortName").value = InstrNode.selectSingleNode("ISIN_NAME").text;
                    document.all("txtQuantity").value = InstrNode.selectSingleNode("QUANTITY").text;
                    document.all("txtInstrStatus").value = InstrNode.selectSingleNode("BO_STATUS_DESCRIPTION").text;
                    document.all("txtExecutionDate").value = changeDateFormat(InstrNode.selectSingleNode("EXECUTION_DATE").text,'DD/MM/YYYY');
                    document.all("txtRemarks").value = InstrNode.selectSingleNode("REMARKS").text;
                	
                    if(InstrNode.selectSingleNode("CAN_RELEASE").text == "Y")
                        document.all("cmdRelease").disabled=false; 
                    else
                        document.all("cmdRelease").disabled="disabled"; 
                                        	
                    if(InstrNode.selectSingleNode("IS_BILLABLE").text == "Y")
                        document.all("chkBillable").checked=true; 
                    else
                        document.all("chkBillable").checked=false;
        
                    var Mkt = InstrNode.selectSingleNode("OTHER_DETAILS_1/Mkt").text;
                	
                    if(Mkt == 'ON')
                    {
                        ShowMktTab();
                        document.all("optMkt").checked = true;
                        var ToCmBPId = "";
                        var ToClientId = "";
                        try	
                        {
                            ToCmBPId =InstrNode.selectSingleNode("OTHER_DETAILS_1/ToCmBPId").text;
                        }
                        catch(e)
                        {
                            ToCmBPId="";
                            ToClientId = InstrNode.selectSingleNode("OTHER_DETAILS_1/ToClientId").text;
                        }
                        if(ToCmBPId != "")
                        {
                            document.all("txtCMBPId").value = ToCmBPId;
                            txtCMBPId_onchange(); 
                            ClearDescription('txtCMBPName');
                            setCmBpCcId(ToCmBPId);
                        }
                        document.all("txtSettlementNo").value = InstrNode.selectSingleNode("OTHER_DETAILS_1/SettlNo").text;
                        document.all("lstMarketType").value=InstrNode.selectSingleNode("OTHER_DETAILS_1/MktType").text ;
                    }
                    else
                    {
                        ShowOffMktTab();
                        document.all("optOffMkt").checked = true;
                    }
                    	
                    getClientSignature('',document.all("txtSourceClientId").value);
        
                    document.all("hdnLastModifiedOn").value=InstrNode.selectSingleNode("LAST_MODIFIED_ON").text.substring(0,23).replace('T',' '); 
                	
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
                else
                {
                    ShowMessage("No Records to Display");
                }
                */
            }
            function txtSlipNo_onChange() {
                document.all("txtClientId").value = "";
                document.all("txtClientName").value = "";
                if (document.all("txtSlipNo").value != "") {
                    GET_DECRIPTION_FOR_CODE('INTERDP', 'INWARDSLIPS', document.all('txtSlipSeries').value + ',' + document.all('txtSlipNo').value, 'optDelivery,txtSlipSeries,txtSlipNo,txtSlipSrNo,txtClientId,txtClientName,chkFAX,lstCcInfo,txtExecutionDate');
                    txtClientId_onBlur();
                    setCmCcId(document.all('txtClientId').value);
                    GET_DECRIPTION_FOR_CODE('INTERDP', 'HOLDER', document.all('txtClientId').value, 'txtClientName,txtSecondHolderName,txtThirdHolderName');
                }
            }

            function cmdSearchInstPurpose_Onclick() {
                var retVal;
                var oArg = new Object();
                oArg.AcctType = 'ACTIVE';
                retVal = window.showModalDialog("FrameInstPurposeHelpList.htm", oArg);
                if (retVal != null) {
                    document.getElementById("txtInstPurpose").value = retVal.sInstReason;
                    document.all("HdnIsMandetory").value = retVal.IsConsidearionMandetory;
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
            //END
            //------------------

            function AutoPleFlagUnSecurities_onchange() {
                // debugger;
                if (document.all("ChekAutoPleFlagUnSecurities").checked == false) {
                    document.getElementById("txtPledgeeODepoClientCod").value = "";
                    document.getElementById("txtPledgeeODepoClientCod").disabled = true;
                   
                }
                if (document.all("ChekAutoPleFlagUnSecurities").checked == true) {
                    document.getElementById("txtPledgeeODepoClientCod").disabled = false;
                    
                }
            }
		</script>
	</HEAD>
	<body onload="body_onload()">
		&nbsp; <INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
			value="../NSDL/Help/1033/InterDpTransferInstruction.htm" name="hdnHelpFileName">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 100%; VISIBILITY: visible; TOP: 10px; LEFT: 80px">
			<form id="DematInstruction" method="post" runat="server">

                 


				<asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
					Width="344px">Inter DP Transfer Instruction</asp:label><br>
				<asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="#C00000"></asp:label><br>
				<table id="pnlMain" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 85%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid">
					<TR>
						<TD>Instruction Type</TD>
						<TD><INPUT id="optDelivery" tabIndex="0" type="radio" value="delivery" name="optDeliveryRcpt"
								runat="server">&nbsp;Delivery <INPUT id="optReceipt" tabIndex="0" type="radio" value="receipt" name="optDeliveryRcpt"
								runat="server">&nbsp;Receipt&nbsp;&nbsp;&nbsp; <INPUT id="hdnDefaultValuesXml" style="WIDTH: 10px; HEIGHT: 22px" type="hidden" size="1"
								name="hdnDefaultValues" runat="server"></TD>
						<TD colSpan="2">
							<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD><asp:label id="lblInstruction" runat="server">Inst Id</asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
										&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtInstId" style="WIDTH: 106px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="7" name="txtInstId" runat="server"></TD>
									<TD>Business Date</TD>
									<TD><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="7" name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>

                   
					<tr>
						<td>
							<P>Slip Number</P>
						</td>
						<td><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 46px; HEIGHT: 20px" tabIndex="0"
								maxLength="8" size="2" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="0"
								maxLength="16" size="9" name="txtSlipNo" onchange="txtSlipNo_onChange();" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
								tabIndex="0" runat="server" value="Save">...</BUTTON></td>
						<td colSpan="2">Inst&nbsp;Sr No&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="0"
								size="7" value="1" name="txtSlipSrNo" runat="server" readOnly> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
								runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
								runat="server"> <INPUT id="hdnSuppressWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnSuppressWarnings" runat="server"><INPUT id="hdnRequestMode" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnRequestMode"
								runat="server"><INPUT id="hdnWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnWarnings"
								runat="server"><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
								runat="server">
                            <INPUT type=hidden style="WIDTH: 24px; HEIGHT: 19px" id="hdnlstTradeReasonold" value="1" name="hdnlstTradeReasonold" runat="server" >
						</td>
					</tr>
					<TR id="InstrDtls" style="DISPLAY: none" runat="server">
						<TD>Instruction No</TD>
						<TD><INPUT class="InputText" id="txtInstrNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
								readOnly name="Text1" runat="server"><INPUT id="hdnClearCC" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
						<TD colSpan="2">Inst Status&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="-1"
								readOnly size="41" name="Text1" runat="server"></TD>
					</TR>
					<TR>
						<TD>Client Id</TD>
						<TD><INPUT class="InputText" id="txtClientId" onblur="txtClientId_onBlur();setCmCcId(this.value)"
								onchange="txtClientId_onBlur();GET_DECRIPTION_FOR_CODE('INTERDP','HOLDER',this.value,'txtClientName,txtSecondHolderName,txtThirdHolderName');setCmCcId(this.value);"
								style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0" maxLength="8" name="txtClientId" runat="server"
								Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
								tabIndex="0" runat="server" value="Save">...</BUTTON></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtClientName" style="WIDTH: 273px; HEIGHT: 20px" tabIndex="-1"
								readOnly maxLength="0" size="30" name="txtClientName" runat="server" Width="271" Height="20"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD><INPUT id="hdnClientTimeStamp" style="WIDTH: 49px; HEIGHT: 19px" type="hidden" size="2"
								name="Hidden1" runat="server"> <INPUT id="hdnCategoryCode" style="WIDTH: 66px; HEIGHT: 19px" type="hidden" size="5" name="hdnCategoryCode"
								runat="server"></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtSecondHolderName" style="WIDTH: 273px; HEIGHT: 20px" disabled
								tabIndex="-1" readOnly size="39" name="txtThirdHolderName" runat="server" Width="271" Height="20"></TD>
					</TR>
					<TR>
						<TD><STRONG>CC DETAILS</STRONG>
						</TD>
						<TD><INPUT id="chkShowCCDetails" onclick="chkShowCCDetails_onclick()" tabIndex="0" type="checkbox"
								name="chkShowCCDetails" runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server">&nbsp;<INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
								runat="server"></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtThirdHolderName" style="WIDTH: 273px; HEIGHT: 20px" tabIndex="-1"
								readOnly size="37" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
					</TR>
					<TR>
						<TD style="BORDER-BOTTOM: 0px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 0px solid"
							colSpan="4">
							<TABLE id="pnlCCdetails" style="DISPLAY: none" cellSpacing="1" cellPadding="1" width="100%"
								border="0" runat="server">
								<TR>
									<TD width="20%"></TD>
									<TD width="20%"></TD>
									<TD width="20%"></TD>
									<TD width="20%"></TD>
									<TD width="20%"></TD>
								</TR>
								<TR>
									<TD>CC Id</TD>
									<TD colSpan="4"><SELECT id="lstCcInfo" style="WIDTH: 272px" tabIndex="-1" onchange="CcInfo_onchange(this.id,'lstMarketType')"
											name="lstCcInfo" runat="server">
											<OPTION value="0" selected>- Select CC Details -</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD>Market Type</TD>
									<TD><SELECT id="lstMarketType" style="WIDTH: 166px" tabIndex="0" name="lstMarketType" runat="server">
											<OPTION value="0" selected>- Select Market Type -</OPTION>
										</SELECT></TD>
									<TD align="left" colSpan="3">&nbsp; Settlement&nbsp;No &nbsp; <INPUT class="InputText" id="txtFromSettlementNo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="0"
											maxLength="7" onchange="txtFromSettlementNo_Onchange()" size="19" name="txtFromSettlementNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchFromSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchSettlementNo_Onclick();" tabIndex="0">...</BUTTON></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD align="right" colSpan="3">Deadline Date&nbsp;
										<DIV id="lblDeadLineDate" style="WIDTH: 167px; DISPLAY: inline; HEIGHT: 13px" align="left"
											runat="server" ms_positioning="FlowLayout"></DIV>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD colSpan="2"><STRONG>Target Details</STRONG></TD>
						<TD colSpan="2"></TD>
					</TR>
					<TR>
						<TD>Depository&nbsp;Id</TD>
						<TD><INPUT class="InputText" id="txtToDepositoryId" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="0"
								readOnly maxLength="8" name="txtToDepositoryId" runat="server"></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtToDepositoryName" style="WIDTH: 273px; HEIGHT: 20px" tabIndex="-1"
								readOnly size="40" name="txtToDepositoryName" runat="server"></TD>
					</TR>
					<TR>
						<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client&nbsp;Id</TD>
						<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtToClientId" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="0"
								maxLength="16" size="16" name="txtToClientId" runat="server"></TD>
						<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
							colSpan="2">Settlement No&nbsp; <INPUT class="InputText" id="txtToSettlementNo" style="WIDTH: 110px; HEIGHT: 20px" tabIndex="0"
								maxLength="13" size="25" name="txtToSettlementNo" runat="server" onchange="txtSettlementNo_Onchange();"> &nbsp;
						</TD>
					</TR>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD colSpan="2"></TD>
					</TR>
					<TR>
						<TD>ISIN</TD>
						<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0"
								maxLength="12" name="txtISINNo" runat="server" Width="134" Height="20" onchange="GET_DECRIPTION_FOR_CODE('INTERDP','ISIN',this.value,'txtISINShortName,');"
								value="INE">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
								tabIndex="0" name="cmd" runat="server" value="...">...</BUTTON></TD>
						<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 273px; HEIGHT: 20px" tabIndex="-1"
								readOnly size="35" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
					</TR>
					<TR>
						<TD>Quantity</TD>
						<TD><INPUT class="InputText" id="txtQuantity" dir="rtl" style="HEIGHT: 20px" tabIndex="0" maxLength="15"
								size="16" name="txtQuantity" runat="server">&nbsp;&nbsp;<BUTTON class="InputButton" id="cmdHolding" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
								accessKey="h" onclick="cmdHoldings_Click();" name="cmd" runat="server" value="...">H</BUTTON>&nbsp;<BUTTON class="InputButton" id="cmdValuation" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
								accessKey="v" onclick="cmdValuation_onclick();" name="cmd" runat="server" value="...">V</BUTTON></TD colspan="2">
						      <td>  <span id="NumerWords"></span></td> 
					
					</TR>
                    <tr>
                        <TD style="WIDTH: 244px">Execution Date </td>
                          <td>   <INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="0"
								maxLength="10" value="dd/mm/yyyy" name="&#9;ecutionDate" runat="server"></TD>
                    </tr>
					<TR>
						<TD onkeypress="toggleTblCertDetail()" style="HEIGHT: 16px; CURSOR: hand" onclick="toggleTblCertDetail()">Remarks</TD>
						<TD ><INPUT class="InputText" id="txtRemarks" style="WIDTH: 200px; HEIGHT: 20px" tabIndex="0"
								size="70" name="txtRemarks" runat="server" maxLength="20"></TD>
                          <td colspan="2">Stamp Duty Paid By&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optStpDP" checked value="0" type="radio" name="RadioGroupStpInd" runat="server">Depository Participant&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT id="optStpClient" value="1" type="radio" name="RadioGroupStpInd" runat="server">&nbsp;Client&nbsp;</td>
					</TR>
					<TR id="trTransferReasonCode" runat="server">
						<TD style="HEIGHT: 21px">Off Market Reason Code</TD>
						<TD style="HEIGHT: 21px" colSpan="2">
							<SELECT id="ddlTransferReasonCode" style="width: 205px" runat="server" NAME="ddlTransferReasonCode" onchange="ddlTransferReasonCode_Onchange();">
								<option selected value="0">--Select--</option>
							</SELECT>
						</TD>
					</TR>
					<tr id="trReasonPurpose" runat="server">
						<td>Reason/Purpose</td>
						<td><INPUT class="InputText" id="txtInstPurpose" style="WIDTH: 205px; HEIGHT: 20px" maxLength="22"
								size="28" name="txtInstPurpose" runat="server" WIDTH="202" Height="20">&nbsp;<BUTTON id="cmdOffMarketTransfer" 
                                                class="InputButton" onclick=cmdSearchOffMarketTransfer_Onclick(); name="cmdOffMarketTransfer" 
                                                 runat="server" value="...">...</BUTTON> 
                                                <INPUT  style="WIDTH: 13px; HEIGHT: 19px" id="hdnRelationshipCode" size=1 
                                                type=hidden name="hdnSuppressWarnings" runat="server"><INPUT id="HdnIsMandetory" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnIsMandetory"
								runat="server"> <INPUT style="Z-INDEX: 0; WIDTH: 16px; HEIGHT: 19px" id="hdnConfirm" size="1" type="hidden"
								name="HdnIsMandetory" runat="server">
						</td>
                         <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
                                        <td id="tddateofreceipt"  runat="server">Date of Receipt
									<INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtDocumentRecivedDate" class="InputText" value="dd/mm/yyyy"
											maxLength="10" width="96" size="8" height="20" name="txtDocumentRecivedDate" runat="server"></td>
										
                                         <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
					</tr>
					<tr id="trConsideration" runat="server">
						<td>Consideration</td>
						<td><INPUT class="InputText" id="txtInstConsideration" style="WIDTH: 205px; HEIGHT: 20px" maxLength="15"
								size="28" name="txtInstConsideration" runat="server" WIDTH="202" Height="20"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnStampDutyRate" size="1" type="hidden" name="hdnStampDutyRate" runat="server">&nbsp;
                                            <BUTTON accessKey="s" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdStampDuty"
												class="InputButton"  name="cmdStmpDuty" onclick="cmdStampDuty_onclick();" runat="server" value="...">S</BUTTON></td>
												 <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
                                    <TD id="tddelayReason"  runat="server">Reason for Delay Processing
                                        <INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtDelayReforTraProces" class="InputText" tabIndex="-1"
											 width="271" size="100" height="20" name="txtDelayReforTraProces" runat="server">
                                    </TD>
                                    
                                     <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-123 --%>
					</tr>
<%--//byp--%>
                     <TR id="trEarilyPayIn">
                                    <TD>Block Early Pay-In</TD>  
                                      <TD>
                                         
                                          <INPUT id="optEarlyPayYes" type="radio" group="optEarlyPayGroup"  name="optEarlyPayGroup" value="1"  runat="server">&nbsp;YES
                                          <INPUT id="optEarlyPayNo"   type="radio" group="optEarlyPayGroup" name="optEarlyPayGroup" value="0" runat="server" >&nbsp;NO



                      

                                         
                                        <%--  &nbsp;YES<INPUT id="chkEarlyPayYes"  tabIndex="0" type="checkbox" name="chkEarlyPayYes" runat="server" Width="108" onchange="chkchangedonoff();">
                                          &nbsp;NO<INPUT id="chkEarlyPayNo" tabIndex="0" type="checkbox" name="chkEarlyPayNo" runat="server" Width="108" onchange="chkchangedonoff1();">--%>



                                      </TD>
                         



                     </TR>

                     <!--Added by Abhilash  -->
                <tr id="trDeatils1">
                <td>
                    Mode of Payment
                </td>
                    <td>
                        <select id="ddlPaymentMode" style="width: 144px" tabindex="1" name="ddlPaymentMode" runat="server">
                            <option value="1">Cash</option>
                            <option value="2">Instrument</option>
                            <option value="3">Electronic Payment</option>                            
                        </select>
                    </td>
                    <td>
                        Buyer's Bank Account Number
                    </td>
                    <td>
                        <INPUT class="InputText" id="txtBankAcctNo" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtBankAcctNo" runat="server" Width="150" Height="20">
                    </td>
                </tr>
                <tr id="trDeatils2">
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
                <tr id="trDeatils3">
                    <td>
                        Buyer's Name(s)
                    </td>
                    <td>
                        <INPUT class="InputText" id="txtTransfereeName" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtTransfereeName" runat="server" Width="150" Height="20">
                    </td>
                     <td>
                         Payment Date
                    </td>
                    <td>
                        <INPUT class="InputText" value="dd/mm/yyyy" id="txtDateofIssue" name="txtDateofIssue" runat="server"  style="WIDTH: 96px; HEIGHT: 20px;" tabIndex="0" maxLength="10"
							size="11">
                    </td>
                </tr>
                <tr id="trDeatils4">
                    <td>
                        Trasanction Ref Number
                    </td>
                    <td>
                         <INPUT class="InputText" id="txtChequeRefNo" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtChequeRefNo" runat="server" Width="150" Height="20">
                    </td>
                </tr>
                <!-- End -->

					<TR id="BORej" style="DISPLAY: none" runat="server">
						<TD>Rejected Reason</TD>
						<TD align="left" colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="0" name="txtBORejReason"
								readOnly cols="48" runat="server">										</TEXTAREA></TD>
					</TR>
					<TR id="DPMRej1" style="DISPLAY: none" runat="server">
						<TD>Rejected Reason 1</TD>
						<TD align="left" colSpan="3"><INPUT class="InputText" id="txtDPMRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled
								tabIndex="-1" name="txtDPMRejReason1" runat="server"><INPUT id="hdnOPMode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnOPMode"
								runat="server"></TD>
					</TR>
                    <%--Block Mechanism Circular Start 05/08/2022--%>
                                    <TR id="TRClientUCC" runat="server">
										<TD style="HEIGHT: 21px">Client UCC</TD>
										<TD style="HEIGHT: 21px" colSpan="2"><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientUCC" class="InputText" tabIndex="-1" name="txtClientUCC" MaxLength="11" runat="server"></TD>
									</TR>
                                    <TR id="TRTradingMemberId" runat="server">
										<TD style="HEIGHT: 21px">Trading Member Id</TD>
										<TD style="HEIGHT: 21px"><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtTradingMemberId" class="InputText" tabIndex="-1" name="txtTradingMemberId" MaxLength="16" runat="server"></TD>
                                        <td>Block Indicator</td>
                                        <td><SELECT id="lstBlockIndicator" runat="server" NAME="lstBlockIndicator" style="WIDTH: 200px">
												<option selected value="0">--Select--</option>
                                                <option value="1">Block with Early Pay-in</option>
                                                <option value="2">Block with No Early Pay-in</option>
											</SELECT></td>
									</TR>
                                    <TR id="TRExchangeId" runat="server">
										<TD style="HEIGHT: 21px">Exchange Id</TD>
										<TD style="HEIGHT: 21px" ><SELECT id="lstExchnageId" runat="server" NAME="lstExchnageId" style="WIDTH: 150px">
												<option selected value="00">--Select--</option>
                                                <option value="01">NSE</option>
                                                <option value="02">BSE</option>
                                                <option value="03">MSEI</option>
                                                <option value="04">NCDEX</option>
                                                <option value="05">MCX</option>
                                                <option value="06">ICEX</option>
											</SELECT></TD>
                                        <td colSpan="2"><asp:checkbox style="Z-INDEX: 0" id="ChkCustTranFlag" runat="server" WIDTH="508px" Text="Custodial Transaction Flag" onclick="chkShowCPCode_onclick()"></asp:checkbox></td>
									</TR>
                                     <TR id="TRSegmentId" runat="server">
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
                                         <td></td>
									</TR>
                                    <tr id="TRCPCode" runat="server">
                                        <td>CP Code</td>
                                         <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtCPCode" class="InputText" name="txtCPCode" MaxLength="12" runat="server"></td>
                                    </tr>
                     <TR id="AutoPleFlagUnSecurities" runat="server">

                                        <td><asp:checkbox style="Z-INDEX: 0" id="ChekAutoPleFlagUnSecurities" runat="server" disable  WIDTH="240px" Text="Auto Pledge Flag for Unpaid Securities" onclick="AutoPleFlagUnSecurities_onchange()"></asp:checkbox>
									</td>
                                         </TR>
                     <tr id="PledgeOthDepoCilecode" runat="server">
                                        <td>Pledgee Other Depository Client Code</td>
                                         <td><INPUT style="WIDTH: 200px; HEIGHT: 20px" id="txtPledgeeODepoClientCod" class="InputText" name="txtPledgeeODepoClientCod" MaxLength="16" runat="server"></td>
                                    </tr>
									<%--Block Mechanism Circular End--%>
					<TR id="TrConfirm" style="DISPLAY: none" runat="server">
						<TD style="HEIGHT: 21px" colspan="3">
							<asp:checkbox style="Z-INDEX: 0" id="ChkConfirm" runat="server" WIDTH="508px" Text="Please confirm it if followup done with client,regarding receipt of instruction."></asp:checkbox>
						</TD>
					</TR>
					<TR>
						<TD></TD>
						<TD>&nbsp;</TD>
						<TD colSpan="2"><INPUT id="chkBillable" disabled tabIndex="0" type="checkbox" CHECKED name="chkBillable"
								runat="server" Width="68">&nbsp;Billable <INPUT id="chkFAX" disabled tabIndex="0" type="checkbox" name="chkFAX" runat="server" Width="108">&nbsp;FAX 
							Indemnity</TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4">
							<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
								<TR>
									<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
											maxLength="1" size="1" value="A" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" readOnly
											maxLength="3" size="1" value="925" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
											maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
											maxLength="7" name="Text2" runat="server"></TD>
								</TR>
							</TABLE>
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason"
											name="cmdSetRejectionReason" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
											type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
											onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdPrev_Click();" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
											onclick="cmdNext_Click();" type="submit" value="Next" name="cmdNext" runat="server"></TD>
									<TD><asp:button id="cmdReloadValues" accessKey="R" runat="server" CssClass="inputButton" Width="80px"
											Height="20px" Visible="False" BorderStyle="Groove" Text="Reset"></asp:button></TD>
									<TD><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="P"
											onclick="ClearNewDetails();" type="button" value="Copy" name="cmdNew" runat="server"></TD>
									<TD><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return (validateForm());" tabIndex="0" type="submit" value="Save" name="cmdOnlySave"
											runat="server"></TD>
									<TD><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="W"
											onclick="return validateForm()" tabIndex="0" type="submit" value="Save &amp; New" name="cmdSaveNew"
											runat="server"><INPUT class="InputButton" id="cmdConfirm" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
											onclick="return validateForm()" type="submit" value="Confirm" name="cmdConfirm" runat="server"></TD>
									<TD><INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="P"
											onclick="return validateForm()" tabIndex="0" type="submit" value="Save &amp; Copy"
											name="cmdSaveCopy" runat="server"></TD>
									<TD><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="ClearDetails();" tabIndex="0" runat="server">Clear</BUTTON></TD>
									<TD><asp:button id="cmdBack" accessKey="B" runat="server" CssClass="inputButton" Width="80px" Height="20px"
											BorderStyle="Groove" Text="Back"></asp:button><INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</table>
				<table style="WIDTH: 645px; HEIGHT: 369px" width="1128">
					<TR id="SignatureHead">
						<TD align="left" width="50%" colSpan="2"><b>Client Signature</b></TD>
						<TD align="left" width="50%" colSpan="2"><b>POA Signature</b></TD>
					</TR>
					<TR id="SignatureFrame">
						<TD align="left" width="50%" colSpan="2"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 220px"></IFRAME>
						</TD>
						<TD align="left" width="50%" colSpan="2"><IFRAME id="frmPOASignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 220px"></IFRAME>
						</TD>
					</TR>
					<tr>
						<TD vAlign="top" align="left" colSpan="4"><span id="spnOprDtls"></span></TD>
					</tr>
					<tr>
						<td vAlign="top" colSpan="4">
							<table width="100%" border="0">
								<tr>
									<td width="20%">Entry By</td>
									<td colSpan="3"><input class="InputText" id="txtEntryBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="50"
											name="txtEntryBy" runat="server" Height="20" WIDTH="137"></td>
								</tr>
								<tr>
									<td>Authorized By</td>
									<td colSpan="3"><input class="InputText" id="txtAuthoBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
											name="txtAuthoBy" runat="server" Height="20" WIDTH="137"></td>
								</tr>
								<tr>
									<td>Authorized By2</td>
									<td colSpan="3"><input class="InputText" id="txtAuthoBy2" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
											name="txtAuthoBy2" runat="server" Height="20" WIDTH="137">&nbsp;
									</td>
								</tr>
								<tr>
									<td>Last Modified On</td>
									<td colSpan="3"><input class="InputText" id="txtLastModifiedBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly
											size="35" name="txtLastModifiedBy" runat="server" Height="20" WIDTH="137">&nbsp;
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 500px"
			runat="server"><span id="s1" style="BACKGROUND-COLOR: gainsboro; CURSOR: hand" onclick="HideErrors();"
				runat="server">Hide</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; WIDTH: 35%; HEIGHT: 0%; COLOR: #ff0000; TOP: 18px; LEFT: 500px"
			runat="server"></SPAN></div>
	</body>
</HTML>
