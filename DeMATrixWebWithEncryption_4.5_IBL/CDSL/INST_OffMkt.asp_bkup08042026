<%@ Page language="c#" Codebehind="INST_OffMkt.aspx.cs" AutoEventWireup="false" EnableEventValidation = "false" Inherits="eDPBOS.CDSL.INST_OffMkt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>On Market</title>
<meta name=vs_showGrid content=False>
<meta name=GENERATOR content="Microsoft Visual Studio 7.0">
<meta name=CODE_LANGUAGE content=C#>
<meta name=vs_defaultClientScript content=JavaScript>
<meta name=vs_targetSchema content=http://schemas.microsoft.com/intellisense/ie5><LINK rel=stylesheet type=text/css href="../cdsl/css/eDPBOSS.css" ><LINK rel=stylesheet type=text/css href="../cdsl/css/menu.css" ><LINK rel=stylesheet type=text/css href="../cdsl/css/tabsheet.css" >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<%--<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>--%>
<script language="javascript" src="../Core/Scripts/util.js"></script>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>

<script>
		var remarkRequiredFlag ;
		var selectedExchange ;
		var selectedMarket ;
		var SettlemenPocketFlag;
		var selectedSourceExchange ;
		var selectedSourceMarket ;
		function getScannedSlipInputs()
		{
			var instCode;
			instCode="M";
			
			var retStr = instCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
			return retStr ;
			
        }
        function lstTradeReason_onchange() {
            var lstElement = document.getElementById("lstTradeReason").value;           
            if (lstElement == 31) {
                document.all("cmdOffMarketTransfer").style.display = "inline";
                document.all("txtRemarks").readOnly = true;
                if (document.all("hdnOPMode").value == "ADD" || document.all("hdnOPMode").value == "")
                    document.all("txtRemarks").value = "";
                if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_UPDATE" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_COPY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_NEW")
                {
                    document.all("txtRemarks").value = "";
                }
               
            }
            else{
                document.all("cmdOffMarketTransfer").style.display = "none";
                document.all("txtRemarks").readOnly = false;
                //document.all("txtRemarks").value = "";
                if (document.all("hdnOPMode").value == "ADD" || document.all("hdnOPMode").value == "" )
                    document.all("txtRemarks").value = "";
                if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY") {
                    document.all("txtRemarks").value = "";
                }
                if (document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "MODIFY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_UPDATE" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_COPY" || document.all("hdnlstTradeReasonold").value != lstElement && document.all("hdnOPMode").value == "SAVE_NEW")
                {
                    document.all("txtRemarks").value = "";
                }
            }
            document.all("hdnlstTradeReasonold").value = document.getElementById("lstTradeReason").value;
        }
		function txtTargetClientID_onchange()
		{
			if(SettlemenPocketFlag == 'TRUE')
				GET_DECRIPTION_FOR_CODE('DEMAT','COUNTERCLIENTID',document.all("txtTargetClientDPID").value + document.all("txtTargetClientID").value,'lstExchangeInfo,txtTargetClientName');
		}
	
		function cmdSearchInstPurpose_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("../CDSL/FrameInstPurposeHelpList.htm",oArg); 
			if(retVal != null)
			{			
				document.getElementById("txtInstPurpose").value = retVal.sInstReason;
			}			
			return;
		}
	
		function cmdNext_Click()
		{
			try
			{
				
				/*var currInstId =  document.all("txtInstId").value;
				InstrNode = NavigateCachedInstructions(currInstId,'N',null);
				//PopulateDetailsFromCache(InstrNode);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
				//alert(document.all("hdnNextInstId").value);
				return true;
				*/
			var IncrementalId = "";
			var BranchCode = "";
			var InstCategory="";
			IncrementalId =	document.all("txtSearchInstIdNumeric").value; 
			BranchCode =	document.all("txtSearchBranchCode").value;
			InstCategory = document.all("txtSearchInstCategory").value;
			
			if((InstCategory != "") && (IncrementalId != "") && (BranchCode !=""))
			{
				document.all("hdnNextInstId").value = InstCategory +""+ document.all("txtSearchInstType").value + "" +  BranchCode + "" + IncrementalId;
			}
			else
			{
				var currInstId =  document.all("txtInstId").value;
				//alert("currInstId is:"+currInstId );
				InstrNode = NavigateCachedInstructions(currInstId,'N',null);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
				//alert("hdnNextInstId is: "+document.all("hdnNextInstId").value  );
			}
			return true;

		}
		catch(e)
		 {
					 var ShowNextInstCriteria = getKeyValueSetting('ShowNextInstCriteria','CDSL') ;
					if(ShowNextInstCriteria == "cache" || ShowNextInstCriteria == "Cache" || ShowNextInstCriteria == "CACHE")
					{
						document.all("hdnNextInstId").value = currInstId;
						alert("No records to display");		
						return true;
					}
					
					var newInstId = currInstId.substring(0,7);
					var newIncrementalNo = currInstId.substring(7,14);
					newIncrementalNo = (newIncrementalNo * 1) + (1* 1) ;
					//alert(newIncrementalNo);
					//alert(newInstId);
					
					newIncrementalNo = newIncrementalNo + '';
					var len1 = newIncrementalNo.length;
					var zeros = '0000000';
					newIncrementalNo =zeros.substring(0,7-len1) + ''+ newIncrementalNo ;
					newInstId = newInstId + '' +newIncrementalNo ; 
					
					document.all("hdnNextInstId").value =newInstId;
					
					//document.all("hdnNextInstId").value = currInstId;
					//alert("No records to display");		
					return true;
					
				//document.all("hdnNextInstId").value = "-1";
				//alert("No records to display");
				//return false;
		}
	}
		function ShowErrorForNoNextRecord()
		{
		}
		function cmdPrev_Click()
		{
			try
			{
				var currInstId =  document.all("txtInstId").value;
				InstrNode = NavigateCachedInstructions(currInstId,'P',null);
				//PopulateDetailsFromCache(InstrNode);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
				//alert(document.all("hdnNextInstId").value);
				return true;
			}
			catch(e)
			{
				document.all("hdnNextInstId").value = "-1";
				alert("No records to display");
				return false;
			}
		}
	 function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode="M";
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
		var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null)
		{	
			if(document.all("hdnRejectionCode").length!=0)
				document.all("hdnRejectionCode").value ="0";
			return;
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;									
			return ;
		}
	  } 
  function CancelInst()
	{

	  try
	  {
		
		
		var InstId =  document.all("txtInstId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		var InstCode="M";
		
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			
			var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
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

			var nodeResType = objXmlDom.getElementsByTagName("RES/CANCEL");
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
   }

function RejectInst()
{

	  try
	  {
		
		var InstId =  document.all("txtInstId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0" || document.all("hdnRejectionCode").value == "")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		var InstCode="M";
		
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var sURL = "INST_Search.aspx?OP_ID=Reject&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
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

			var nodeResType = objXmlDom.getElementsByTagName("RES/REJECT");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			alert(msg);
			if(code==0||code==1)
			{
				cmdNext_Click();
				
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
   }

	
	function ReleaseInst()
	{
		
		if(document.all("hdnHasWarnings").value == "Y")
		{
				var InstId1 =  document.all("txtInstId").value;
				var sURL = "InstructionWarnings.aspx?InstId="+InstId1.trim();
				var retVal = window.showModalDialog(sURL);
				if(retVal == null)
					return false;
	    }	 
	  
	
		
			//alert(2);
			 try
			{
			//var instid =  document.all("txtInstId").value;
			//var last_mod = document.all("hdnLastModifiedOn").value;
			//ReleaseInstruction(instcode,instid,last_mod);
			// document.all("cmdRelease").disabled=true;
			//return false; commented
			
			
			var InstId =  document.all("txtInstId").value;
			var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
			var InstCode="M";
			var sInstId="";
			sInstId = InstId+'$'+ClientTimeStamp;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
			var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
			//alert("sURL:"+sURL);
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
			//alert("szReply: "+szReply);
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
			
			if(code==0 || code==1)
			{
				cmdNext_Click();
				return true;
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
	 
	}
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				document.all("s1").innerText="Show Errors";
		
			}
			else
			{
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Errors";
			}
		}
		function getClientSignature(AcctId,ClientId)
		{
		try{
		gAcctId =AcctId;
		gClientId = ClientId;
		
		if(AcctId=='' && ClientId=='')
		{
		alert('Either account id or client id is missing');
		return ;
		}
		var SignatureNo = 1;					
		document.all("frmClientSignature").src="../CDSL/SignatureMPOA.aspx?SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO= "+SignatureNo;
		document.all("frmPOASignature").src="../CDSL/SignatureMPOA.aspx?SIGTYPE=POA&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO= "+SignatureNo;
		/*	document.all("frmClientSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
			document.all("frmPOASignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		*/
		}catch(exception){}
		}
		
	/*	function ReleaseInst()
		{
		var instcode = "M";	
		var instid =  document.all("txtInstId").value;
		var last_mod = document.all("hdnLastModifiedOn").value;		
		ReleaseInstruction("M",instid,last_mod);
		return false;
		}	
	*/	
		function cmdValuation_onclick()
		{
			var IsinNo = document.all("txtISINNo").value;
			var Quantity = document.all("txtQuantity").value;
			
			var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
				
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
				alert(sErr);
				document.write(szReply); 
				return;
			}
			var nodeResType = objXmlDom.getElementsByTagName("RES/VALUE_RATE");
			var ValuationRate = nodeResType.item(0).text;
			
			price=nodeResType.item(0).text;

			var nodeResType2 = objXmlDom.getElementsByTagName("RES/VALUE_DATE");
			var ValuationDate = nodeResType2.item(0).text;
			
			var valuation = ValuationRate * Quantity;
			valuation *= 100;
			valuation = Math.round(valuation);
			valuation /= 100;
			
			var sValuation = "Valuation Details \n";
			sValuation += "--------------------\n";
			sValuation += "Date \t:" + ValuationDate +"\n" ;
			sValuation += "Rate \t:Rs. " + FormatCurrency(ValuationRate) +"\n" ;
			sValuation += "Quantity  :" + Quantity +"\n\n" ;
			sValuation += "Valuation :Rs. " + FormatCurrency(valuation) ;
			alert(sValuation);
			//document.all("txtValuation").value=valuation ;
			return;
		}
		function FormatCurrency(num) 
{
	//alert(num);
	num = num.toString().replace(/\$|\,/g,'');
	if(isNaN(num))
	num = "0";
	sign = (num == (num = Math.abs(num)));
	num = Math.floor(num*100+0.50000000001);
	cents = num%100;
	num = Math.floor(num/100).toString();
	if(cents < 10)
	cents = "0" + cents;
	//alert(num + '.' + cents);
	return (num + '.' + cents);
}
		function cmdHoldings_Click()
		{
			var sClient;
			var sISIN;
			var sDate;
			if(document.all("txtClientId").value.length==0)
			{
				alert("Please enter Client ID");
				return;
			}
			else
			{sClient = document.all("txtClientDPId").value + document.all("txtClientId").value;}
				
			sISIN = document.all("txtISINNo").value;
			
			
			sDate = document.all("txtBusinessDate").value;
			var retVal;
			var oArg = new Object();
			oArg.clientid=sClient;
			oArg.isin=sISIN;
			oArg.date=sDate;
			retVal = window.showModalDialog("../CDSL/FrameClientHolding.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtISINNo").value=retVal.Isin;
			document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
			}
		
		}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtClientId" 
					|| e.name == "txtSlipSrlNo" 
					|| e.name == "txtTargetClientId"
					|| e.name == "txtTargetDPID"
					|| e.name == "txtSlipNo"
					|| e.name == "txtTargetClientDPID"
					|| e.name == "txtSettlementNo1"
                    || e.name == "txtSourceSettlementNo"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtBusinessDate"
                    || e.name == "txtExecutionDate	"
                    || e.name == "txtDateofIssue"
                ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				} 
				else if (e.name == "txtSlipSeries") 
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else if (e.name == "txtISINNo") 
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
				}
				else if (e.name == "txtQuantity") 
				{
				    e.onkeypress = new Function("eventHandler('QUANTITY')");
				    e.onkeyup = new Function("NumberstoWords('txtQuantity','NumerWords');");
				}
				else if (e.name == "txtRemarks") 
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
				else if (e.name == "txtInstConsideration")
				{
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				else if (e.name == "txtInstPurpose")
				{
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
                }
                else if (e.name == "txtBankName") {
                    e.onkeypress = new Function("eventHandler('STRING')");
                }
                else if (e.name == "txtBranchName") {
                    e.onkeypress = new Function("eventHandler('STRING')");
                }
                else if (e.name == "txtTransfereeName") {
                    e.onkeypress = new Function("eventHandler('STRING')");
                }
                else if (e.name == "txtBankAcctNo") {
                    e.onkeypress = new Function("eventHandler('STRING')");
                }
			}
			NumberstoWords('txtQuantity', 'NumerWords');
			return true;
		}
		function cmdSearchSlipNo_Onclick()
		{
			if(document.all("txtSlipNo").disabled==true)
			{
				document.all("cmdSearchSlipNo").blur();
				return;	
			}
			
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'M';
			retVal = window.showModalDialog("FrameInwardSlipsHelpList.htm",oArg); 
			if (retVal != null)
			{
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  =  retVal.SlipSeries + retVal.SlipNo;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				document.all("txtSlipNo").value=retVal.SlipNo;
				document.all("txtExecutionDate").value=retVal.ExecutionDate;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrlNo").value=(retVal.ActualInst * 1) + 1;
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;
				if(retVal.FaxIndemnity=="N")
					document.all("chkFAX").checked=false;
				else
					document.all("chkFAX").checked=true;
					
				txtSlipNo_OnChange();
			}
			return;
		}
		function cmdSearchSettlement_onClick()
		{
			var retVal; 
			var oArg = new Object();
			var sExchangeId = document.all("lstExchangeInfo").value;
			
			if(document.all("lstMarketType").value==-1)
			{
				alert("Please Select Market Type");
				return;
			}
			
			oArg.ExchangeId=sExchangeId;			
			oArg.MarketType=document.all("lstMarketType").value;
			retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 				
			/*
			if(sExchangeId.length!=0)
			{				
				oArg.ExchangeId=sExchangeId;
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 				
			}
			else			
			
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 
			*/
			if (retVal != null)
			{
				var SettlementNo= retVal.SettlementID;
				/*var len = SettlementNo.length;
				var end1 = len - 7;
				var SettlementNoPart1 = "";
				SettlementNoPart1 = SettlementNo.substring(0,end1);
				
				var end2 = SettlementNo.length;
				var start2 = end2 - 7;
				var SettlementNoPart2 = "";
				SettlementNoPart2 = SettlementNo.substring(start2,end2);
				
				document.all("txtSettlementNo").value=SettlementNoPart1;*/
				document.all("txtSettlementNo1").value=SettlementNo;
				
				
				//document.all("txtSettlementNo").value=retVal.SettlementID;
				//document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
			}
			return;
		}
		function cmdSourceSettlementHelplist_onClick()
		{
			var retVal; 
			var oArg = new Object();
			var sExchangeId = document.all("lstSourceExchangeId").value;
			
			if(document.all("lstSourceMarketType").value==-1)
			{
				alert("Please Select Market Type");
				return;
			}
			
			oArg.ExchangeId=sExchangeId;			
			oArg.MarketType=document.all("lstSourceMarketType").value;
			retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 				
			/*
			if(sExchangeId.length!=0)
			{				
				oArg.ExchangeId=sExchangeId;
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 				
			}
			else			
			
				retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 
			*/
			if (retVal != null)
			{
				var SettlementNo= retVal.SettlementID;
				/*var len = SettlementNo.length;
				var end1 = len - 7;
				var SettlementNoPart1 = "";
				SettlementNoPart1 = SettlementNo.substring(0,end1);
				
				var end2 = SettlementNo.length;
				var start2 = end2 - 7;
				var SettlementNoPart2 = "";
				SettlementNoPart2 = SettlementNo.substring(start2,end2);
				
				document.all("txtSettlementNo").value=SettlementNoPart1;*/
				document.all("txtSourceSettlementNo").value=SettlementNo;
				
				
				//document.all("txtSettlementNo").value=retVal.SettlementID;
				//document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
			}
			return;
		}
		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				/*
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("hdnExchangeId").value=retVal.ExId;
				if(retVal.FaxIndemnity=="N")
					document.all("chkFAX").checked=false;
				else
					document.all("chkFAX").checked=true;
				*/
				txtClientId_onChange();
			}
			return;
		}
		function cmdSearchTargetClient_OnClick()
		{ 
			var HouseDp = document.all("txtClientDPID").value;
			var TargetDp = document.all("txtTargetDPID").value;
			if((HouseDp != TargetDp) && (TargetDp.length != 0))
			{
			alert("Selection from helplist is allowed for house dp id only");
			return;
			}
			
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtTargetDPID").value=retVal.ClientId.substring(0,8);
				document.all("txtTargetClientDPID").value=retVal.ClientId.substring(0,8);
				document.all("txtTargetClientID").value=retVal.ClientId.substring(8,16);
				document.all("txtTargetClientName").value=retVal.FirstHolderName;
				document.all("txtTargetDPName").value=retVal.DpName;
				if(document.all("hdnExchangeId").value.length==0)
					document.all("hdnExchangeId").value=retVal.ExId;;
				
			}
			return;
		}
		function cmdSearchTargetDpId_OnClick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameDPMasterHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtTargetDPID").value=retVal.DPCode;
				document.all("txtTargetClientDPID").value=retVal.DPCode;
				document.all("txtTargetDPName").value=retVal.DPName;
			}
			return;
		
        }
    //Kiran 17/09/2019
        function cmdSearchOffMarketTransfer_Onclick()
        {
            var retVal;
            retVal = window.showModalDialog("frmoffMarketTransferHelplist.aspx");
            if (retVal != null)
            {
                document.all("txtRemarks").value = retVal.sRelationshipDescription   //Relationship Description need to assign
                document.all("hdnRelationshipCode").value = retVal.sRelationshipCode  //Relationship code need to assign
            }
            return;
        }
    //
		function txtTargetClientDPID_onChange()
		{
			var sTargetDPID = document.all("txtTargetDPID").value;
			var sTargetClientDPID = document.all("txtTargetClientDPID").value;
			if(sTargetDPID != sTargetClientDPID)
			{
				document.all("txtTargetDPID").value = sTargetClientDPID;
				document.all("txtTargetDPName").value = "";
			}
		
		}
		function txtTargetDPID_onChange()
		{
			var sTargetDPID = document.all("txtTargetDPID").value;
			var sTargetClientDPID = document.all("txtTargetClientDPID").value;
			if(sTargetDPID != sTargetClientDPID)
			{
				document.all("txtTargetClientDPID").value = sTargetDPID;
			}
			document.all("txtTargetDPName").value="";
			GET_DECRIPTION_FOR_CODE('','DPID',document.all("txtTargetDPID").value,'txtTargetDPName,,');	
		
		}
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtISINNo").value=retVal.Isin;
				document.all("txtISINShortName").value = retVal.IsinShortName;
			}
			return;
		}
		function validateForm()
		{	
		var sErrors="";
			//Slip SERIES 
			var sSlipSeries = document.all("txtSlipSeries").value.toString();
			//if(sSlipSeries.length == 0)
			//	sErrors = sErrors  +"<LI>" + "Slip Series not specified";
			//Slip No
			var sSlipNo = document.all("txtSlipNo").value.toString();
			if(sSlipNo.length == 0)
				sErrors = sErrors  +"<LI>" + "Slip No not specified";
			//Slip Sr No
			var sSlipSrlNo = document.all("txtSlipSrlNo").value.toString();
			if(sSlipSrlNo.length == 0)
				sErrors = sErrors  +"<LI>" + "Slip Sr No not specified";
			//Client ID
			var sClientId = document.all("txtClientId").value.toString();
			if(sClientId.length != 8 )
				sErrors = sErrors  +"<LI>" + "Invalid Source Client ID";			
			//Target Dp Id
			var sTgtDpId = document.all("txtTargetDPID").value.toString();
			if(sTgtDpId.length != 8)
				sErrors = sErrors  +"<LI>" + "Invalid Target DP ID";			
			//Target Client Id	
			var sTgtClientId = document.all("txtTargetClientID").value.toString();
			if(sTgtClientId.length != 8)
				sErrors = sErrors  +"<LI>" + "Invalid Target Client ID";			


            //SiddheshG|07102025|CDSL 543,552
            if (document.all("txtReceiptDateAct").value == "" || document.all("txtReceiptDateAct").value == "dd/mm/yyyy" || document.all("txtReceiptDateAct").value == "mm/dd/yyyy") {
                sErrors = sErrors + "<LI>" + "Receipt Date not specified";
            }

			//Trade Reason
			var sTradeReason = document.all("lstTradeReason").value.toString();
			if (document.all("txtSettlementNo1").value.trim().length != 0 || document.all("txtSourceSettlementNo").value.trim().length != 0)
            {
            }
			else
			{
				if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtSettlementNo1").value.trim() == "")) {
                    if(sTradeReason == "0")
				        sErrors = sErrors  +"<LI>" + "Trade Reason not specified";			
                }
				//if(sTradeReason == "0")
				//sErrors = sErrors  +"<LI>" + "Trade Reason not specified";				
			}
            if (sTradeReason == "31" && document.all("txtRemarks").value.trim()=="")
                sErrors = sErrors + "<LI>" + "Remark is mandatory for Trade Reason(31)";			

			var clid1 = document.all("txtClientDPID").value +""+ document.all("txtClientId").value;
			if(sTgtDpId + "" + sTgtClientId ==  clid1)
			{
				//sErrors = sErrors  +"<LI>" + "Source and Target Client Id can not be same.";			
			}
		
			var sExchangeId = document.all("lstExchangeInfo").value;
			var sMarketType = document.all("lstMarketType").value;
			var sSettlementNo = document.all("txtSettlementNo1").value.toString();
		
			var sExchangeId = document.all("lstExchangeInfo").value;
			var sMarketType = document.all("lstMarketType").value;
			var sSettlementNo = document.all("txtSettlementNo1").value.toString();
			
		
			if(sExchangeId!=-1 ||sMarketType!=-1 || sSettlementNo.length != 0 )
			{
				if(document.all("trTargetExchange").style.display == "inline")
				{
					if(document.all("hdnTrgSettlPocketFlag").value == "Y")
					{
						if(sExchangeId == -1)
							sErrors = sErrors  +"<LI>" + "Target Exchange ID not specified";	
							
						if(sMarketType == -1)
							sErrors = sErrors  +"<LI>" + "Target Market Type not specified";		
						
						if(sSettlementNo.length == 0)
							sErrors = sErrors  +"<LI>" + "Target Settlement No not specified.";				
						if(sSettlementNo.length != 7)
							sErrors = sErrors  +"<LI>" + "Invalid Target Settlement No. Settlement No must be 7 digit.";				
					}
					else
					{
						if(sExchangeId ==-1 ||sMarketType == -1 || sSettlementNo.length == 0 )
						{
							if(confirm("Target Settlement Pocket Details are incomplete, Client has not opted for settlement pocket, Do you want to skip Settlement Pocket Details"))  
							{
								document.all("lstExchangeInfo").value = -1;
								document.all("lstMarketType").value = -1;
								document.all("txtSettlementNo1").value ="";
							}
							else
							{
								if(sExchangeId == -1)
								sErrors = sErrors  +"<LI>" + "Target Exchange ID not specified";	
								
								if(sMarketType == -1)
									sErrors = sErrors  +"<LI>" + "Target Market Type not specified";		
								
								if(sSettlementNo.length == 0)
									sErrors = sErrors  +"<LI>" + "Target Settlement No not specified.";				
								if(sSettlementNo.length != 7)
									sErrors = sErrors  +"<LI>" + "Invalid Target Settlement No. Settlement No must be 7 digit.";				

							}
						}
					}	
				}
			}
			
			var sSourceExchangeId = document.all("lstSourceExchangeId").value;
			var sSourceMarketType = document.all("lstSourceMarketType").value;
			var sSourceSettlementNo = document.all("txtSourceSettlementNo").value.toString();
			
			if(sSourceExchangeId!=-1 ||sSourceMarketType!=-1 || sSettlementNo.length != 0 )
			{
				if(document.all("trSourceExchange").style.display == "inline")
				{
					if(document.all("hdnSrcSettlPocketFlag").value == "Y")
					{
						if(sSourceExchangeId == -1)
							sErrors = sErrors  +"<LI>" + "Source Exchange ID not specified";	
							
						if(sSourceMarketType == -1)
							sErrors = sErrors  +"<LI>" + "Source Market Type not specified";		
						
						if(sSourceSettlementNo.length == 0)
							sErrors = sErrors  +"<LI>" + "Source Settlement No not specified.";				
						if(sSourceSettlementNo.length != 7)
							sErrors = sErrors  +"<LI>" + "Invalid Source Settlement No. Settlement No must be 7 digit.";				
					}
					else
					{
						if(sSourceExchangeId == -1 ||sSourceMarketType == -1 || sSourceSettlementNo.length < 7 )
						{
							
							if(confirm("Source Settlement Pocket Details are incomplete, Client has not opted for settlement pocket, Do you want to skip Settlement Pocket Details"))  
							{ 
								document.all("lstSourceExchangeId").value = -1;
								document.all("lstSourceMarketType").value = -1;
								document.all("txtSourceSettlementNo").value = "";
							}
							else
							{
								if(sSourceExchangeId == -1)
									sErrors = sErrors  +"<LI>" + "Source Exchange ID not specified";	
									
								if(sSourceMarketType == -1)
									sErrors = sErrors  +"<LI>" + "Source Market Type not specified";		
								
								if(sSourceSettlementNo.length == 0)
									sErrors = sErrors  +"<LI>" + "Source Settlement No not specified.";				
								if(sSourceSettlementNo.length != 7)
									sErrors = sErrors  +"<LI>" + "Invalid Source Settlement No. Settlement No must be 7 digit.";				
							}
						}
					}	
				}
			}
			
			//ISIN
			var sISIN = document.all("txtISINNo").value.toString();
			if(sISIN.length == 0)
				sErrors = sErrors  +"<LI>" + "ISIN not specified";
			
			//Quantity	
			var sQty = document.all("txtQuantity").value.toString()
			if(sQty.length==0)
				sErrors = sErrors +"<LI>" + "Quantity not specified";
			if(document.all("txtQuantity").value.length > 0)
			{
				if ((document.all("txtQuantity").value * 1)==0)
				sErrors = sErrors +"<LI>" + "Quantity should not 0";
				
				if(!ValidateQuantity(document.all("txtQuantity").value))
				{
					return false;
				}
			}	
			//Execution Date
			var sExecDate = document.all("txtExecutionDate").value.toString();
			if(sExecDate=="dd/mm/yyyy")
                sErrors = sErrors + "<LI>" + "Executin Date not specified";
            //Added by chandni
            var lstElement = document.getElementById("lstTradeReason").value;
            if (lstElement == 2) {
                if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtSettlementNo1").value.trim() == "")) {
                    if (document.all("txtInstConsideration").value.trim().length == 0 || document.all("txtInstConsideration").value.trim() == "0") {
                    sErrors = sErrors + "<LI>" + "Consideration Amount is mandatory, if Trade Reason is off market sale/purchase";
                    }
                }
            }
            if (document.all("txtInstConsideration").value.trim().length != 0 && document.all("txtInstConsideration").value.trim() > "0") {
                if (document.all("trDeatils1").style.display == "inline"){
                    if ((document.all("ddlPaymentMode").value == "1") && (document.all("txtTransfereeName").value == "")) {
                        sErrors = sErrors + "<LI>" + "Transferee Name is mandatory, if PaymentMode is Cheque Payment";
                    }
                    if (document.all("ddlPaymentMode").value == "0") {
                        sErrors = sErrors + "<LI>" + "Payment Mode is mandatory, if Consideration Amount is present";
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
                if (document.all("txtSettlementNo1").value.trim().length != 0 || document.all("txtSourceSettlementNo").value.trim().length != 0)
                {
                }
                else
				{
					if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtSettlementNo1").value.trim() == "")) {
                        if(document.all("txtInstConsideration").value.trim().length == 0) 
					    {
						    sErrors = sErrors + "<LI>" + "Consideration Amount is mandatory";
					    }
                    }
				}
            }
            
            //End

			GET_DECRIPTION_FOR_CODE('DEMAT','HOLDER',document.all("txtClientId").value,'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType');
				
			var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS','CDSL') ;
		
			if( (sMANDATORY_FIU_FIELDS == 'Y') && (document.all("hdnAcctType").value !=  '02'))
            {	
                if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtSettlementNo1").value.trim() == "")) {
                    if(document.all("txtInstPurpose").value.trim().length ==0)
				        sErrors = sErrors + "<LI>" + "Invalid Instruction Reason."; 
                }				               
				
				var sReason = document.all("txtInstPurpose").value.trim().toUpperCase();
								
				/*if(IsConsiderationRequired(sReason))
				{
					if(document.all("txtInstConsideration").value.trim().length ==0)
                        sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
				}*/				
			}
			if(document.all("txtInstConsideration").value.length >255)
				sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Consideration.";
			
			// If source and target client details are same, then this is considered as InterSettlement Transfer
			// According to InterSettlement Transfer, settlement details must be present and settlement numbers must be different
			if(document.getElementById("txtClientDPID").value == document.getElementById("txtTargetClientDPID").value &&
			document.getElementById("txtClientId").value == document.getElementById("txtTargetClientID").value)
			{
				if(
				document.getElementById("lstSourceExchangeId").selectedIndex == -1 ||
				document.getElementById("lstSourceMarketType").selectedIndex == -1 ||
				document.getElementById("lstExchangeInfo").selectedIndex == -1 ||
				document.getElementById("lstMarketType").selectedIndex == -1 ||
				document.getElementById("txtSourceSettlementNo").value == "" ||
				document.getElementById("txtSettlementNo1").value == ""
				)
				{
					sErrors = sErrors  +"<LI>" + "Source and target settlement details are needed in InterSettlement Transfer";
				}

				if((document.getElementById("txtClientDPID").value == document.getElementById("txtTargetClientDPID").value)
					&&
					(document.getElementById("txtSourceSettlementNo").value == document.getElementById("txtSettlementNo1").value)
					&&
					(document.getElementById("lstSourceMarketType").selectedIndex == document.getElementById("lstMarketType").selectedIndex)
					&&
					(document.getElementById("lstSourceExchangeId").selectedIndex == document.getElementById("lstExchangeInfo").selectedIndex)
					)
				{
					sErrors = sErrors  +"<LI>" + "Source and target settlement numbers should be different in InterSettlement Transfer";
				}
			}
				
			if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
			{
			 
				var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
				if(RetVal==false)
					return false;
			}
			
			if (remarkRequiredFlag== "Y" && document.all("txtRemarks").value=="")				
			{
				document.all("txtRemarks").value = document.all("txtSlipSeries").value +  document.all("txtSlipNo").value;
            }
            if (document.all("ChkCuspaTra").checked == true && document.all("txtCuspaAcc").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "CUSPA Account is mandatory.";

            }
            if (document.all("ChkCuspaTra").checked == true && document.all("txtUCC").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "UCC is mandatory.";

            }

            <%--UCC Details Circular 22/08/2022--%>
            if ((document.all("txtSourceSettlementNo").value.trim() == "" && document.all("txtSettlementNo1").value.trim() != "")) {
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

			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";			
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				return false;			
			}	
		}
		function body_onload()
		{
			SettlemenPocketFlag = getKeyValueSetting('SETTLEMENT_POCKET_SUPPORT','NSDL');
			//alert(SettlemenPocketFlag);
			//if(SettlemenPocketFlag == "FALSE")	
			//	document.getElementById("trTargetExchange").style.display = "inline";
			
			addhandlers(document.all);
			InitializeMenuArea();		
            txtInstConsideration_Change();
            CacheCmBpCcDetails();
            lstTradeReason_onchange();
            ChkCuspaTra_onchange();
			if(SettlemenPocketFlag == "FALSE")
            {
				document.getElementById("trTargetExchange").style.display = "inline";
				document.getElementById("trSourceExchange").style.display = "None";
                populateCcInfo('lstExchangeInfo', 'lstTargetMarketType');
                HidePaymentDetails();
			}
			else
            {
                if (selectedExchange == -1 || selectedExchange == null) {
                    document.getElementById("trTargetExchange").style.display = "None";
                    if (document.getElementById("trSourceExchange").style.display != "inline") {
                        ShowPaymentDetails();
                    }
                }
                else {
                    document.getElementById("trTargetExchange").style.display = "inline";
                    HidePaymentDetails();
                }
				populateCcInfo('lstExchangeInfo','lstTargetMarketType');
                

                if (selectedSourceExchange == -1 || selectedSourceExchange == null) {
                    document.getElementById("trSourceExchange").style.display = "None";
                    if (document.getElementById("trTargetExchange").style.display != "inline") {
                        ShowPaymentDetails();
                    }
                }
                else {
                    document.getElementById("trSourceExchange").style.display = "inline";                    
                    HidePaymentDetails();
                }
				populateCcInfo('lstSourceExchangeId', 'lstSourceMarketType');
			}
			
			//populateCcInfo('lstExchangeInfo','lstMarketType');
			//populateCcInfo('lstSourceExchangeId','lstSourceMarketType');
			
			
			
			if(document.all("txtSlipSeries").value=="" && document.all("txtClientId").value=="" && document.all("txtSlipNo").value=="" && document.all("txtSlipSrlNo").value=="")
			{
				
				document.all("txtInstPurpose").value=""; 
				document.all("txtInstConsideration").value="";
			
			}
			try{
			document.all("hdnRejectionCode").value == "0"
			}catch(e){}

			
			if(document.all("cmdSaveCopy")!=null)
			{
				if(document.all("cmdSaveCopy").value!="Update")
				{
					document.all("cmdSaveCopy").accessKey = "p";
				}
			}
			
			
			
			//lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType');
			if (selectedExchange  != null)	
			{								
				document.all("lstExchangeInfo").value=selectedExchange;
				lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType');
			}	
			if(SettlemenPocketFlag != "FALSE")
				lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType');
				
			if (selectedMarket != null && document.all("lstMarketType").value == "-1")													
				document.all("lstMarketType").value= selectedMarket ;
							
			if (selectedSourceExchange  != null)								
				document.all("lstSourceExchangeId").value=selectedSourceExchange;
			
			if(SettlemenPocketFlag != "FALSE")	
				lstExchangeInfo_onchange('lstSourceExchangeId','lstSourceMarketType');
						
			if (selectedSourceMarket != null)													
				document.all("lstSourceMarketType").value= selectedSourceMarket;
		
			try
			{
				document.all("cmdPrev").style.display =document.all("cmdNext").style.display;
			}
			catch(e)
			{
				document.all("cmdPrev").style.display = "none";		
			}
			
			 try{ document.all("txtSlipSeries").focus();  }catch(e){}
			var mSlipNo = trim(document.all("txtSlipNo").value);
			var mIsin = trim(document.all("txtISINNo").value);
			if((mSlipNo != "") && (mIsin==""))
			{
			document.all("txtISINNo").focus(); 
			}
			var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			if(BranchCode == "000000") 
			{
				if(document.all("txtClientId").value.length==0)
				{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
				}
				else
				{
				var clid = document.all("txtClientDPID").value + document.all("txtClientId").value;
				if(document.all("divErrors").style.display == "none")
					getClientSignature('',clid);	
				}			
			}
			else
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
            }
            //change for assigning code value to remark control

            GET_DECRIPTION_FOR_CODE('DEMAT', 'OFFMARKETTRANSFER', document.all("txtRemarks").value,'txtRemarks');
            //document.all("txtRemarks").value
				
			try
			{
				document.all("tblSearchFilter").style.display =document.all("cmdNext").style.display;
				try
				{
					var instid =  document.all("txtInstId").value;
					//alert(instid.substring(4,7));
					document.all("txtSearchBranchCode").value = instid.substring(4,7);
				}
				catch(e)
				{}
			}
			catch(e)
			{
				document.all("tblSearchFilter").style.display = "none";		
			}	

			
		}
		
		function getSignatureClientId()
		{
			return document.all("txtClientDpId").value + document.all("txtClientId").value;
		}

		function ClearDetails()
		{
		
			document.all("txtSlipSeries").value="";
			document.all("txtSlipNo").value="";
			document.all("txtSlipSrlNo").value="";
			document.all("txtClientId").value="";
			document.all("txtClientName").value="";
			document.all("txtTargetDPID").value="";
			document.all("txtTargetClientDPID").value="";
			document.all("txtTargetDPName").value="";
			document.all("txtTargetClientID").value="";
			document.all("txtTargetClientName").value="";
			document.all("lstTradeReason").value="6";
			document.all("txtSettlementNo1").value="";
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtQuantity").value="";
			var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			document.all("txtExecutionDate").value=BusinessDate;
			document.all("txtRemarks").value="";
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("txtEntryBy").value="";
			document.all("txtAuthoBy").value="";
			document.all("txtAuthoBy2").value="";
			document.all("txtLastModifiedBy").value="";
			document.all("lstExchangeInfo").value=-1;
			document.all("lstMarketType").value=-1;
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
			document.all("txtInstPurpose").value = "";
			document.all("txtInstConsideration").value = "";
			
		}
		function ClearNewDetails()
		{
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtQuantity").value="";
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			HideErrors();
			return false;
		} 
		function txtClientId_onChange()
		{
			
			document.all("txtClientName").value="";
			document.all("txtSecondHolderName").value="";
			document.all("txtThirdHolderName").value="";
            if (SettlemenPocketFlag == 'TRUE') {
                GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType');
                debugger;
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
				GET_DECRIPTION_FOR_CODE('DEMAT','HOLDER',document.all("txtClientId").value,'txtClientName,txtSecondHolderName,txtThirdHolderName');	
				
		}
		 
		function txtISINNo_onChange()
		{
			document.all("txtISINShortName").value="";	
			GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',document.all("txtISINNo").value,'txtISINShortName');
		}
		function txtSlipNo_OnChange()		
		{
			//document.all("txtClientId").value="";
			//txtClientId_onChange();
			document.all('txtClientId').value = '';
			document.all('txtClientName').value = '';
			document.all('txtSecondHolderName').value = '';
			document.all('txtThirdHolderName').value = '';
			
			if(document.all('txtSlipNo').value != '')
			{
                var ValueCSV = 'M' + ',' + document.all('txtSlipSeries').value + ',' + document.all('txtSlipNo').value;
                
				GET_DECRIPTION_FOR_CODE('DEMAT','INWARDSLIPS',ValueCSV,'txtClientId,txtClientName,txtSecondHolderName,txtThirdHolderName,txtExecutionDate,txtSlipSrlNo');
                if (SettlemenPocketFlag == 'TRUE') {
                    GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,lstSourceExchangeId');
                    GET_DECRIPTION_FOR_CODE('DEMAT', 'HOLDER', document.all("txtClientId").value, 'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType');
                    if (document.all("hdnAcctType").value == "02" && document.getElementById("hdnAcctType") != null) {
                        HidePaymentDetails();
                    }
                    else {
                        if (document.getElementById("trTargetExchange").style.display != "inline") {
                            ShowPaymentDetails();
                        }
                    }
                }
			}
        }

        function cmdStampDuty_onclick() {
            GET_DECRIPTION_FOR_CODE('STAMPDUTY', 'STAMPDUTYRATE', document.all("txtISINNo").value, 'hdnStampDutyRate');
            var considerationAmount = document.all("txtInstConsideration").value;
            var StampDutyRate = document.all("hdnStampDutyRate").value;
            if (document.all("txtISINNo").value.trim().length != 0) {
                getEstimatedStampDuty(considerationAmount, StampDutyRate);
            }
            else {
                alert("Please Enter ISIN");
            }
            return;


        }
       //Added by kajal gohil to hde show payment details based on On market/Off market transaction
        function HidePaymentDetails()
        {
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
        function ShowPaymentDetails()
        {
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
            // debugger;
            if (document.all("ChkCuspaTra").checked == false) {
                document.getElementById("txtCuspaAcc").value = "";
                document.getElementById("txtCuspaAcc").disabled = true;
                

            }
            if (document.all("ChkCuspaTra").checked == true) {
                document.getElementById("txtCuspaAcc").disabled = false;
                
            }
        }
    //End
		</script>
</HEAD>
<body tabIndex=-1 onload=body_onload();>
<DIV 
style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><input id=hdnHelpFileName 
value=..\cdsl\help\1033\INST_OffMarketEntry.htm type=hidden name=hdnHelpFileName> 
<table>
  <tr>
    <td>
      <DIV style="WIDTH: 321px; DISPLAY: inline; HEIGHT: 13px" id=lblTitle 
      align=left ms_positioning="FlowLayout" 
      runat="server"><STRONG>Off Market 
      Instruction</STRONG></DIV></TD></TR>
  <tr>
    <td><asp:label id=lblMessage runat="server" ForeColor="#C00000" Width="563px"></asp:label></TD></TR></TABLE>
<TABLE width="90%" align=center>
  <TR>
    <td>
      <form id=OffMarketInstruction method=post 
      runat="server">
      <table 
      style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid" 
      width="100%">
        <TBODY>
        <TR>
          <TD style="WIDTH: 437px" width=437 colSpan=4 
        ></TD></TR>
        <TR>
          <TD width="20%"></TD>
          <TD width="30%"><INPUT 
            style="WIDTH: 13px; HEIGHT: 19px" id=hdnSuppressWarnings size=1 
            type=hidden name=hdnSuppressWarnings 
            runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" 
            id=hdnWarnings value=FALSE size=1 type=hidden name=hdnWarnings 
             runat="server">&nbsp;<INPUT 
            style="WIDTH: 8px; HEIGHT: 19px" id=hdnHasWarnings size=1 
            type=hidden name=hdnHasWarnings 
            runat="server"><INPUT style="WIDTH: 24px; HEIGHT: 19px" 
            id=hdnAcctType size=1 type=hidden><INPUT 
            style="WIDTH: 24px; HEIGHT: 19px" id=hdnIsSettlementPockectOn 
            value=FALSE size=1 type=hidden name=hdnIsSettlementPockectOn 
            > <INPUT style="WIDTH: 24px; HEIGHT: 19px" 
            id=hdnSrcSettlPocketFlag size=1 type=hidden> 
            <INPUT style="WIDTH: 24px; HEIGHT: 19px" id=hdnTrgSettlPocketFlag 
            size=1 type=hidden> </TD>
          <TD style="WIDTH: 103px" width="20%"><span 
            id=pnlInstId runat="server">Inst Id <INPUT 
            style="WIDTH: 105px; HEIGHT: 20px" id=txtInstId class=InputText 
            tabIndex=-1 readOnly maxLength=14 size=4 name=txtInstId 
             runat="server"></SPAN></TD>
          <TD width="30%">Business Date &nbsp;<INPUT 
            style="WIDTH: 79px; HEIGHT: 20px" id="txtBusinessDate" class="InputText" 
            disabled tabIndex="-1" value="dd/mm/yyyy" readOnly maxLength="10" size="7" 
            name="txtBusinessDate" runat="server"></TD></TR>
        <tr>
          <td width="20%">
            <P>Slip Number</P></TD>
          <td width="30%"><INPUT 
            style="WIDTH: 62px; HEIGHT: 20px" id=txtSlipSeries class=InputText 
            tabIndex=0 onchange=txtSlipNo_OnChange(); maxLength=8 size=5 
            name=txtSlipSeries runat="server"><INPUT 
            style="WIDTH: 121px; HEIGHT: 20px" id=txtSlipNo class=InputText 
            tabIndex=0 onchange=txtSlipNo_OnChange(); maxLength=16 size=17 
            name=txtSlipNo runat="server">&nbsp;<BUTTON 
            style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchSlipNo 
            class=InputButton tabIndex=0 onclick=cmdSearchSlipNo_Onclick(); 
             runat="server" value="Save">...</BUTTON></TD>
          <td width="20%">Inst Sr No</TD>
          <td width="30%"><INPUT 
            style="WIDTH: 88px; HEIGHT: 20px" id=txtSlipSrlNo class=InputText 
            tabIndex=0 value=1 readOnly maxLength=8 size=9 name=txtSlipSrlNo 
             runat="server"></TD></TR>
        <TR style="DISPLAY: none" id=InstrDtls 
        runat="server">
          <TD>Instruction No</TD>
          <TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" 
            id=txtInstructionNo class=InputText tabIndex=-1 readOnly maxLength=7 
            name=txtInstructionNo runat="server"></TD>
          <TD>Inst Status</TD>
          <td><INPUT style="WIDTH: 132px; HEIGHT: 20px" 
            id=txtInstStatus class=InputText tabIndex=-1 readOnly size=16 
            name=txtInstStatus runat="server"></TD></TR>
        <TR>
          <TD>Client Id </TD>
          <TD><INPUT style="WIDTH: 62px; HEIGHT: 20px" 
            id=txtClientDPID class=InputText tabIndex=-1 
            onchange=txtClientId_onChange() readOnly maxLength=8 width=137 
            size=5 height=20 name=txtClientDPID 
            runat="server"><INPUT onblur=addZerosToLeft(this); 
            style="WIDTH: 74px; HEIGHT: 20px" id=txtClientId class=InputText 
            tabIndex=0 onchange=txtClientId_onChange() maxLength=8 width=137 
            size=7 height=20 name=txtClientId 
            runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" 
            id=cmdSearchClient class=InputButton tabIndex=0 
            onclick=cmdSearchClient_OnClick(); 
            runat="server" value="Save">...</BUTTON></TD>
          <TD colSpan=2><INPUT 
            style="WIDTH: 246px; HEIGHT: 20px" id=txtClientName class=InputText 
            tabIndex=-1 readOnly maxLength=0 width=271 size=35 height=20 
            name=txtClientName runat="server"></TD></TR>
        <TR>
          <TD></TD>
          <TD></TD>
          <TD colSpan=2><INPUT 
            style="WIDTH: 246px; HEIGHT: 20px" id=txtSecondHolderName 
            class=InputText tabIndex=-1 readOnly maxLength=0 width=271 size=35 
            height=20 name=txtSecondHolderName 
            runat="server"></TD></TR>
        <TR>
          <TD></TD>
          <TD></TD>
          <TD colSpan=2><INPUT 
            style="WIDTH: 246px; HEIGHT: 20px" id=txtThirdHolderName 
            class=InputText tabIndex=-1 readOnly maxLength=0 width=271 size=35 
            height=20 name=txtThirdHolderName 
            runat="server"></TD></TR>
        <TR style="DISPLAY: none" id=trSourceExchange>
          <td colSpan=4><b>Source 
            Settlement Details </B>
            <table border=1 rules=none borderColor=black width="100%" 
            >
              <tr>
                <TD style="WIDTH: 154px">Exchange ID</TD>
                <TD colSpan=3><SELECT 
                  style="WIDTH: 416px" id=lstSourceExchangeId 
                  onchange="lstExchangeInfo_onchange('lstSourceExchangeId','lstSourceMarketType')" 
                  name=lstSourceExchangeId runat="server"> 
                    <OPTION selected value=-1>--Select 
                    Exchange Details--</OPTION></SELECT></TD></TR>
              <TR>
                <TD style="WIDTH: 154px">Market Type</TD>
                <TD style="WIDTH: 246px"><SELECT 
                  style="WIDTH: 216px" id=lstSourceMarketType 
                  name=lstSourceMarketType runat="server"> 
                    <OPTION selected value=-1>--Select 
                    Market Type--</OPTION></SELECT></TD>
                <TD colSpan=2>Settlement No&nbsp; <INPUT 
                  style="WIDTH: 55px; HEIGHT: 20px" id=txtSourceSettlementNo 
                  class=InputText tabIndex=0 maxLength=7 size=4 
                  name=txtSourceSettlementNo 
                  runat="server">&nbsp; <INPUT style="WIDTH: 20px; HEIGHT: 20px" id=cmdSourceSettlementHelplist class=InputButton tabIndex=0 onclick=cmdSourceSettlementHelplist_onClick(); value=... type=button name=cmdSourceSettlementHelplist runat="server"></TD></TR></TABLE></TD></TR>
        <TR>
          <TD>Target DP ID</TD>
          <TD><INPUT style="WIDTH: 62px; HEIGHT: 20px" 
            id=txtTargetDPID class=InputText tabIndex=0 
            onchange=txtTargetDPID_onChange(); maxLength=8 size=17 
            name=txtTargetDPID runat="server">&nbsp;<BUTTON 
            style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchTargetDpId 
            class=InputButton tabIndex=0 onclick=cmdSearchTargetDpId_OnClick(); 
            name=cmdSearchTargetDpId runat="server" 
            value="Save">...</BUTTON></TD>
          <TD colSpan=2><INPUT 
            style="WIDTH: 246px; HEIGHT: 20px" id=txtTargetDPName 
            class=InputText tabIndex=-1 readOnly size=35 name=txtTargetDPName 
             runat="server"></TD></TR>
        <TR>
          <TD>Target Client ID</TD>
          <TD><INPUT style="WIDTH: 62px; HEIGHT: 20px" 
            id=txtTargetClientDPID class=InputText tabIndex=0 
            onchange=txtTargetClientDPID_onChange(); maxLength=8 size=5 
            name=txtTargetClientDPID runat="server"><INPUT 
            style="WIDTH: 74px; HEIGHT: 20px" id=txtTargetClientID 
            class=InputText tabIndex=0 onkeypress="eventHandler('NUMBER')" 
            onchange="addZerosToLeft(this); txtTargetClientID_onchange();" 
            maxLength=8 size=7 name=txtTargetClientID 
            runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchTargetClientID class=InputButton tabIndex=0 onclick=cmdSearchTargetClient_OnClick(); value=... type=button name=cmdSearchTargetClientID runat="server"></TD>
          <TD colSpan=2><INPUT 
            style="WIDTH: 246px; HEIGHT: 20px" id=txtTargetClientName 
            class=InputText tabIndex=-1 readOnly size=35 
            name=txtTargetClientName 
        runat="server"></TD></TR></TR>
        <TR style="DISPLAY: none" id=trTargetExchange>
          <td colSpan=4><b>Target 
            Settlement Details </B>
            <table border=1 rules=none borderColor=black width="100%" 
            >
              <tr>
                <TD>Exchange ID</TD>
                <TD colSpan=3><SELECT 
                  style="WIDTH: 416px" id=lstExchangeInfo 
                  onchange="lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType')" 
                  name=lstExchangeInfo runat="server"> 
                    <OPTION selected value=-1>--Select 
                    Exchange Details--</OPTION></SELECT></TD></TR>
              <TR>
                <TD>Market Type</TD>
                <TD style="WIDTH: 244px"><SELECT 
                  style="WIDTH: 216px" id=lstMarketType name=lstMarketType 
                   runat="server"> <OPTION selected 
                    value=-1>--Select Market 
                  Type--</OPTION></SELECT></TD>
                <TD colSpan=2>Settlement No&nbsp; <INPUT 
                  style="WIDTH: 55px; HEIGHT: 20px" id=txtSettlementNo1 
                  class=InputText tabIndex=0 maxLength=7 size=4 
                  name=txtSettlementNo1 
                  runat="server">&nbsp; <INPUT style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchSettlement class=InputButton tabIndex=0 onclick=cmdSearchSettlement_onClick(); value=... type=button name=cmdSearchSettlement runat="server"></TD></TR></TABLE></TD></TR>
        <TR>
          <TD>Trade Reason</TD>
          <TD><SELECT style="WIDTH: 211px" 
            id=lstTradeReason tabIndex=0 name=lstTradeReason onchange="lstTradeReason_onchange()"
             runat="server"></SELECT></TD>
          <TD></TD>
          <TD>&nbsp;</TD></TR>
        <TR>
          <TD>Instruction Type</TD>
          <TD><INPUT style="WIDTH: 20px; HEIGHT: 20px" 
            id=optSell tabIndex=0 value=C CHECKED type=radio name=optSell 
             runat="server">&nbsp;Sell&nbsp;&nbsp; <INPUT 
            style="WIDTH: 20px; HEIGHT: 20px" id=optBuy disabled tabIndex=0 
            value=L type=radio name=optSell 
            runat="server">Buy</TD>
          <TD colSpan=2></TD></TR>
        <TR style="DISPLAY: none">
          <TD></TD>
          <TD></TD>
          <TD colSpan=2><INPUT id=optYes disabled 
            value=optYes type=radio name=optYes 
            runat="server"> <INPUT id=OptNo disabled value=OptNo type=radio 
            name=OptNo runat="server"> <INPUT id=optNotReq 
            disabled value=optNotReq CHECKED type=radio name=optNotReq 
             runat="server"></TD></TR>
        <TR>
          <TD>ISIN</TD>
          <TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" 
            id=txtISINNo class=InputText tabIndex=0 
            onchange=txtISINNo_onChange() maxLength=12 width=134 height=20 
            name=txtISINNo runat="server">&nbsp;<BUTTON 
            style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchISIN class=InputButton 
            tabIndex=0 onclick=cmdSearchISIN_Onclick(); name=cmd 
             runat="server" value="...">...</BUTTON></TD>
          <TD colSpan=2><INPUT 
            style="WIDTH: 249px; HEIGHT: 20px" id=txtISINShortName 
            class=InputText tabIndex=-1 readOnly width=271 size=36 height=20 
            name=txtISINShortName runat="server"></TD></TR>
        <TR>
          <TD>Quantity</TD>
          <TD><INPUT style="WIDTH: 113px; HEIGHT: 20px" 
            dir=rtl id=txtQuantity class=InputText tabIndex=0 maxLength=15 
            size=13 name=txtQuantity runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id=cmdHolding class=InputButton tabIndex=0 onclick=cmdHoldings_Click(); value=H type=button name=cmdHolding></BUTTON> 
<INPUT style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id=cmdValuation class=InputButton tabIndex=0 onclick=cmdValuation_onclick(); value=V type=button name=cmdValuation></BUTTON></TD>
          <td colspan="2">  <span id="NumerWords"></span></td> 
             </TR>
    <tr>
          <TD>Execution Date</TD>
          <TD><INPUT style="WIDTH: 88px; HEIGHT: 20px" 
            onkeydown=date_onkeydown(); id="txtExecutionDate" class="InputText" 
            tabIndex="0" value="dd/mm/yyyy" maxLength="10" size="9" 
            name="txtExecutionDate" runat="server"></TD>
    </tr>
        <TR style="DISPLAY: none" id=TradeID 
runat="server">
          <TD>Trade ID</TD>
          <TD><INPUT style="WIDTH: 136px; HEIGHT: 20px" 
            id=txtTradeId class=InputText tabIndex=-1 readOnly maxLength=12 
            size=17 name=txtTradeId runat="server"></TD>
          <TD></TD>
          <TD></TD></TR>
        <TR style="DISPLAY: none" id=BORej 
          runat="server"><TD>Rejected Reason </TD>
          <TD colSpan=3><TEXTAREA style="WIDTH: 404px; HEIGHT: 32px" id=txtBORejReason tabIndex=0 cols=48 name=txtBORejReason runat="server"></TEXTAREA></TD></TR>
        <TR style="DISPLAY: none" id=CDASRej1 
        runat="server">
          <TD>Rejected Reason 1 </TD>
          <TD colSpan=3><INPUT 
            style="WIDTH: 402px; HEIGHT: 20px" id=txtCDASRejReason1 
            class=InputText disabled tabIndex=-1 name=txtCDASRejReason1 
             runat="server"></TD></TR>
        <TR>
          <TD>Remarks</TD>
          <TD colSpan=3><INPUT 
            style="WIDTH: 336px; HEIGHT: 20px" id=txtRemarks class=InputText 
            tabIndex=0 maxLength=40 width=202 size=50 height=20 name=txtRemarks 
             runat="server">&nbsp;<BUTTON id="cmdOffMarketTransfer" 
            class="auto-style1" onclick=cmdSearchOffMarketTransfer_Onclick(); name="cmdOffMarketTransfer" 
             runat="server" value="...">...</BUTTON><INPUT 
            style="WIDTH: 13px; HEIGHT: 19px" id="hdnRelationshipCode" size=1 
            type=hidden name="hdnSuppressWarnings" 
            runat="server"></TD></TR>
        <TR>
          <TD>Reason/Purpose</TD>
          <TD colSpan=3><INPUT 
            style="WIDTH: 205px; HEIGHT: 20px" id=txtInstPurpose class=InputText 
            maxLength=255 width=202 size=28 height=20 name=txtInstPurpose 
             runat="server">&nbsp;<BUTTON 
            style="WIDTH: 20px; HEIGHT: 20px" id=cmdInstPurposeHelp 
            class=InputButton onclick=cmdSearchInstPurpose_Onclick(); name=cmd 
             runat="server" value="...">...</BUTTON></TD></TR>
        <TR>
          <TD>Consideration</TD>
          <TD><INPUT 
            style="WIDTH: 205px; HEIGHT: 20px" id=txtInstConsideration 
            class=InputText maxLength=255 width=202 size=28 height=20 
            name=txtInstConsideration runat="server" onchange="txtInstConsideration_Change()"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnStampDutyRate" size="1" type="hidden" name="hdnStampDutyRate" runat="server">&nbsp;
                                            <BUTTON accessKey="s" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdStampDuty"
												class="InputButton"  name="cmdStmpDuty" onclick="cmdStampDuty_onclick();" runat="server" value="...">S</BUTTON></TD>
            <td>Stamp Duty Paid By</td>
                    <td>
                        <INPUT id="optDP" value="0" type="radio" name="RadioGroupStpInd" runat="server">Depository Participant&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="optClient" value="1" type="radio" name="RadioGroupStpInd" runat="server">&nbsp;Client&nbsp;
                    </td>
        </TR>
         <!--Added by chandni  -->
                <tr id="trDeatils1">
                <td>
                    Payment Mode
                </td>
                    <td>
                        <select id="ddlPaymentMode" style="width: 144px" tabindex="1" name="ddlPaymentMode" runat="server">
                            <option value="0"> --Select--</option>
                            <option value="1"> Cheque Payment</option>
                            <option value="2">Electronic Payment</option>
                            <option value="3">Cash Payment</option>
                        </select>
                    </td>
                    <td>
                        Bank Account No
                    </td>
                    <td>
                        <INPUT class="InputText" id="txtBankAcctNo" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtBankAcctNo" runat="server" Width="150" Height="20">
                    </td>
                </tr>
                <tr id="trDeatils2">
                    <td>
                        Bank Name
                    </td>
                      <td>
                           <INPUT class="InputText" id="txtBankName" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtBankName" runat="server" Width="150" Height="20">
                    </td>
                      <td>
                          Branch Name
                    </td>
                      <td>
                          <INPUT class="InputText" id="txtBranchName" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtBranchName" runat="server" Width="150" Height="20">
                    </td>
                </tr>
                <tr id="trDeatils3">
                    <td>
                        Transferee Name
                    </td>
                    <td>
                        <INPUT class="InputText" id="txtTransfereeName" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtTransfereeName" runat="server" Width="150" Height="20">
                    </td>
                     <td>
                         Date of Issue
                    </td>
                    <td>
                        <INPUT class="InputText" value="dd/mm/yyyy" id="txtDateofIssue" name="txtDateofIssue" runat="server"  style="HEIGHT: 20px" tabIndex="0" maxLength="10"
							size="11">
                    </td>
                </tr>
                <tr id="trDeatils4">
                    <td>
                        cheque Reference No
                    </td>
                    <td>
                         <INPUT class="InputText" id="txtChequeRefNo" style="WIDTH: 150px; HEIGHT: 20px" size="43" name="txtChequeRefNo" runat="server" Width="150" Height="20">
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
            <%--UCC Details Circular End--%>
     <tr id="TrCuspaTra"  runat="server">
                <td style="height: 21px" colspan="3">
                    <asp:CheckBox Style="z-index: 0" ID="ChkCuspaTra" runat="server" Width="508px" Text="CUSPA Transaction Flag" onclick="ChkCuspaTra_onchange()"></asp:CheckBox>
                </td>
            </tr>
            <tr id="TrCuspaAccount" runat="server">
               <td>CUSPA Account 
                </td>
                <td>
                    <input class="InputText" id="txtCuspaAcc" maxlength="16" style="width: 150px; height: 20px" size="43" name="txtCuspaAccNSDL" runat="server" width="150" height="20">
                </td>

                
            </tr>
              <!-- SiddheshG. | 09092025 | CDSL Nominee Circular start-->
                                                           <tr>
																<td >Receipt Date</td>
																	<td colspan=3><input class="InputText" id="txtReceiptDateAct" style="WIDTH: 99px; HEIGHT: 19px" onkeydown="date_onkeydown()" 
																		maxLength="10" size="8" name="txtReceiptDateAct" runat="server" Value="dd/mm/yyyy"><FONT color="red">*</FONT></td>
																</tr>

                                                              <tr>
																	<td width="15%">
																		Reason For Delay
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtDelayReasonAct" style="WIDTH: 408px; HEIGHT: 20px" maxlength="100"
																			size="62" name="txtDelayReasonAct" runat="server">
																	</td>
																</tr>


                                                            <!-- SiddheshG. | 09092025 | CDSL Nominee Circular End-->



        <TR style="DISPLAY: none" id=TrConfirm 
        runat="server">
          <TD style="HEIGHT: 21px" colSpan=3><asp:checkbox style="Z-INDEX: 0" id=ChkConfirm runat="server" Text="Please confirm it if followup done with client,regarding receipt of instruction." WIDTH="508px"></asp:checkbox></TD></TR>
        <TR>
          <TD><INPUT style="WIDTH: 14px; HEIGHT: 19px" 
            id=hdnNextInstId size=1 type=hidden name=hdnNextInstId 
             runat="server"><INPUT 
            style="WIDTH: 16px; HEIGHT: 19px" id=hdnRejectionCode value=0 size=1 
            type=hidden name=hdnRejectionCode 
            runat="server"></TD>
          <TD><INPUT style="WIDTH: 14px; HEIGHT: 19px" 
            id=hdnLastModifiedOn size=1 type=hidden name=Hidden1 
             runat="server"> <INPUT 
            style="WIDTH: 14px; HEIGHT: 19px" id=hdnExchangeId size=1 
            type=hidden name=Hidden1 runat="server"><INPUT 
            style="WIDTH: 14px; HEIGHT: 19px" id=hdnOPMode size=1 type=hidden 
            name=hdnOPMode runat="server"> <INPUT type=hidden style="WIDTH: 24px; HEIGHT: 19px" 
            id="hdnlstTradeReasonold" value="1" name="hdnlstTradeReasonold" runat="server" ><INPUT 
            style="Z-INDEX: 0; WIDTH: 16px; HEIGHT: 19px" id=hdnConfirm size=1 
            type=hidden name=HdnIsMandetory runat="server"> 
          </TD>
          <TD colSpan=2>&nbsp; <INPUT id=chkBillable 
            disabled tabIndex=0 width=68 CHECKED type=checkbox name=chkBillable 
             
            runat="server">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
            <INPUT id=chkFAX disabled tabIndex=0 width=108 type=checkbox 
            name=chkFAX runat="server">&nbsp;FAX 
          Indemnity</TD></TR>
        <TR>
          <TD colSpan=4 align=right></TD></TR>
        <TR>
          <TD colSpan=4 align=right>
            <TABLE id=tblSearchFilter border=1 cellSpacing=1 cellPadding=1 
            width=332>
              <TR>
                <TD align=right>Search Filter<INPUT 
                  onblur=addZerosToLeft(this) style="WIDTH: 20px; HEIGHT: 20px" 
                  id=txtSearchInstCategory class=InputText value=B maxLength=1 
                  width=137 size=1 height=20 name=txtSearchInstCategory 
                   runat="server"><INPUT 
                  style="WIDTH: 31px; HEIGHT: 20px" id=txtSearchInstType 
                  class=InputText value=00M readOnly maxLength=3 width=137 
                  size=1 height=20 name=txtSearchInstType 
                  runat="server"><INPUT onblur=addZerosToLeft(this) 
                  style="WIDTH: 46px; HEIGHT: 20px" id=txtSearchBranchCode 
                  class=inputtext maxLength=3 width=137 height=20 
                  name=txtSearchInstType 
                  runat="server"><INPUT onblur=addZerosToLeft(this) 
                  style="WIDTH: 60px; HEIGHT: 20px" id=txtSearchInstIdNumeric 
                  class=inputtext maxLength=7 name=Text2 
                  runat="server"></TD></TR></TABLE>
        <TR>
        <TR>
          <TD colSpan=4 align=right><INPUT style="WIDTH: 80px; HEIGHT: 20px" id=cmdSetRejectionReason class=inputButton onclick="return cmdSetRejectionReason_onclick();" value="Set Reason" type=button name=cmdSetRejectionReason runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id=cmdCancel class=inputButton onclick=" return CancelInst();" value=Cancel type=submit name=cmdCancel runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id=cmdReject class=inputButton onclick=" return RejectInst();" value=Reject type=submit name=cmdReject runat="server"> 
<INPUT accessKey=L style="WIDTH: 80px; HEIGHT: 20px" id=cmdRelease class=inputbutton onclick="return ReleaseInst();" value=Release type=submit name=cmdRelease runat="server"> 
<INPUT accessKey=e style="WIDTH: 80px; HEIGHT: 20px" id=cmdPrev class=inputbutton onclick=cmdPrev_Click(); value=Prev type=submit name=cmdPrev runat="server"> 
<INPUT accessKey=">" style="WIDTH: 80px; HEIGHT: 20px" id=cmdNext class=inputbutton onclick="return cmdNext_Click();" value=Next type=submit name=cmdNext runat="server"><asp:button accessKey=R id=cmdReloadValues runat="server" Width="80px" Text="Reset" Visible="False" BorderStyle="Groove" CssClass="inputButton" Height="20px"></asp:button><INPUT accessKey=P style="WIDTH: 80px; HEIGHT: 20px" id=cmdNew class=InputButton onclick=ClearNewDetails(); value=Copy type=submit name=cmdNew runat="server"><INPUT accessKey=S style="WIDTH: 80px; HEIGHT: 20px" id=cmdOnlySave class=InputButton onclick=return(validateForm()); value=Save type=submit name=cmdOnlySave runat="server"><INPUT accessKey=W style="WIDTH: 80px; HEIGHT: 20px" id=cmdSaveNew class=InputButton tabIndex=0 onclick=return(validateForm()); value="Save &amp; New" type=submit name=cmdSaveNew runat="server"><INPUT accessKey=P style="WIDTH: 80px; HEIGHT: 20px" id=cmdSaveCopy class=InputButton tabIndex=0 onclick=return(validateForm()); value="Save &amp; Copy" type=submit name=cmdSaveCopy runat="server"><INPUT accessKey=f style="WIDTH: 80px; HEIGHT: 20px" id=cmdConfirm class=InputButton onclick=return(validateForm()); value=Confirm type=submit name=cmdConfirm runat="server"><INPUT accessKey=C style="WIDTH: 80px; HEIGHT: 20px" id=cmdClear class=InputButton tabIndex=0 onclick="return ClearDetails();" value=Clear type=submit name=cmdClear runat="server"> 
<asp:button accessKey=B id=cmdBack runat="server" Width="80px" Text="Back" Visible="False" BorderStyle="Groove" CssClass="inputButton" Height="20px"></asp:button></TD></TR>
        <TR id=SignatureHead>
          <TD class=pagetitle colSpan=2 align=left>Client 
            Signature</TD>
          <TD class=pagetitle colSpan=2 align=left>POA 
            Signature</TD>
          <TD class=pagetitle align=left></TD></TR>
        <TR id=SignatureFrame>
          <TD colSpan=2 align=left><IFRAME 
            style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px" 
            id=frmClientSignature></IFRAME></TD>
          <TD colSpan=2 align=left><IFRAME 
            style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px" 
            id=frmPOASignature></IFRAME></TD>
          <TD align=left></TD></TR></TABLE></FORM></TD></TR>
  <tr>
    <td>
      <table width="100%">
        <tr>
          <TD width="20%">Entry By</TD>
          <TD><INPUT style="WIDTH: 350px; HEIGHT: 20px" 
            id=txtEntryBy class=InputText readOnly width=137 size=50 height=20 
            name=txtEntryBy runat="server"></TD></TR>
        <tr>
          <TD width="20%">Authorized By</TD>
          <TD><INPUT style="WIDTH: 350px; HEIGHT: 20px" 
            id=txtAuthoBy class=InputText readOnly width=137 size=35 height=20 
            name=txtAuthoBy runat="server"></TD></TR>
        <tr>
          <TD width="20%">Authorized By2</TD>
          <TD><INPUT style="WIDTH: 350px; HEIGHT: 20px" 
            id=txtAuthoBy2 class=InputText readOnly width=137 size=35 height=20 
            name=txtAuthoBy2 runat="server"></TD></TR>
        <tr>
          <TD width="20%">Last Modified On</TD>
          <TD><INPUT style="WIDTH: 350px; HEIGHT: 20px" 
            id=txtLastModifiedBy class=InputText readOnly width=137 size=35 
            height=20 name=txtLastModifiedBy 
          runat="server"></TD></TR></TABLE></TD></TR></TBODY></TABLE></DIV>
<DIV 
style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px" 
id=DivToggleErros runat="server"><SPAN style="CURSOR: hand" 
id=s1 onclick=HideErrors(); runat="server"><U>Hide Errors</U></SPAN> </DIV>
<DIV 
style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px" 
id=divErrors runat="server"></SPAN></DIV>
	</body>
</HTML>

