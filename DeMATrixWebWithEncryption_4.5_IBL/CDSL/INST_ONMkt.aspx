<%@ Page language="c#" Codebehind="INST_ONMkt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_ONMkt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>On Market</title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../cdsl/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../cdsl/css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="script/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var remarkRequiredFlag ;
		var selectedExchange ;
		var selectedMarket ;			
		function getScannedSlipInputs()
		{
			var instCode;
			instCode="N";
			var retStr = instCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
			return retStr ;
			
		}
		/*function lstExchangeInfo_onchange()
		{	
			if(document.getElementById("txtExchangeID").value=="")
				return;
			var lstElement = document.getElementById("txtExchangeID")
			var selectedItem = lstElement.value;			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstMarketType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>0; i--)		  
			document.getElementById("lstMarketType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLExchangeMKT.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("Exchange_MKT/Exchange");						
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
				} //for
			}//else	
		}*/
		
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
				//alert("inside If");
				document.all("hdnNextInstId").value = InstCategory +""+ document.all("txtSearchInstType").value + "" +  BranchCode + "" + IncrementalId;
			}
			else
			{
				//alert("inside else");
				//alert("currInstId: "+currInstId);
				var currInstId =  document.all("txtInstId").value;
				var InstrNode = NavigateCachedInstructions(currInstId,'N',null);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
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
		var instCode="N";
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
		var InstCode="N";
		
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
		if(document.all("hdnRejectionCode").value == "0" || document.all("hdnRejectionCode").value =="")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		var InstCode="N";
		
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
	    
	    try
	    {
			//var instid =  document.all("txtInstId").value;
			//var last_mod = document.all("hdnLastModifiedOn").value;
			//ReleaseInstruction(instcode,instid,last_mod);
			// document.all("cmdRelease").disabled=true;
			//return false; commented
			
			var InstId =  document.all("txtInstId").value;
			var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
			var InstCode="N";
			var sInstId="";
			sInstId = InstId+'$'+ClientTimeStamp;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
			var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
			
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
			//alert("Reply is: "+szReply);
			alert(msg);
			//alert("Code:" +code);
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
		/*		
		document.all("frmClientSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		document.all("frmPOASignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		*/
		}catch(exception){}
		}
		
	/*	function ReleaseInst()
		{
		var instcode = "N";	
		var instid =  document.all("txtInstId").value;
		var last_mod = document.all("hdnLastModifiedOn").value;	
		ReleaseInstruction("N",instid,last_mod);
		return false;
		}	
	*/	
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
					|| e.name == "txtExchangeID" 
					|| e.name == "txtClearingHouseId" 
					|| e.name == "txtSlipSrlNo" 
					|| e.name == "txtSlipNo"
					|| e.name == "txtSettlementNo1"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtBusinessDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtSlipSeries"
						 || e.name == "txtCMId"
						 || e.name == "txtSettlementNo"
						
						 ) 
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
			oArg.InstType = 'N';
			retVal = window.showModalDialog("FrameInwardSlipsHelpList.htm",oArg); 
			
			if (retVal != null)
			{
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  =  retVal.SlipSeries + retVal.SlipNo;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				document.all("txtSlipNo").value=retVal.SlipNo;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrlNo").value=(retVal.ActualInst * 1) + 1;
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				if(retVal.FaxIndemnity=="N")
					document.all("chkFAX").checked=false;
				else
					document.all("chkFAX").checked=true;
				txtSlipNo_OnChange();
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
				if(retVal.FaxIndemnity=="N")
					document.all("chkFAX").checked=false;
				else
					document.all("chkFAX").checked=true;
				*/
				txtClientId_onChange();
			}
			return;
		}
		function cmdSearchCMID_OnClick()
		{ 
			var retVal; 
			var oArg = new Object();
			var ChId ="";
			var flag = false;	
			var sExchangeId = document.all("lstExchangeInfo").value;
			
			if(sExchangeId!="-1")
				oArg.ExchangeId=sExchangeId;
			else 
				oArg.ExchangeId="";	
			
			retVal = window.showModalDialog("FrameCMMasterHelpList.htm",oArg); 
			if (retVal != null)
			{
			
				document.all("txtCMID").value=retVal.CM_ID;
				document.all("txtCMName").value=retVal.CM_Name;
				
				/*if(document.all("lstExchangeInfo").value==-1)
				{
					flag=true;
					document.all("lstExchangeInfo").value=retVal.ExchangeId;
				}
				if(document.all("txtClearingHouseId").value.length==0)
				{
					document.all("txtClearingHouseId").value=retVal.ClearingHouseCode;
				}
				
				
				
				var ChId ="";
				var CmId ="";
				var ExchangeId = "";
				ChId = retVal.ClearingHouseCode;
				CmId= retVal.CM_ID;
				ExchangeId = retVal.ExchangeId; 
			//	alert("ExchangeId 2: "+retVal.ExchangeId);
			//	alert("Flag is: "+flag);
				if(flag==false)
				{
					
					document.all("lstExchangeInfo").value=retVal.ExchangeId;
				}
				
				//alert("Chid length= " + ChId.length);
				//alert("CmId length= " + CmId.length);
			
				if(ChId.length == 1)
				{
					ChId = "0" + ChId;
				}
				if(CmId.length == 1)
				{
					//alert("CmId Before " + CmId);
					CmId = "0" + CmId;
					//alert("CmId after " + CmId);
				}
				if(ExchangeId.length == 1)
				{
					ExchangeId = "0" + ExchangeId;
				}
				document.all("txtSettlementNo1").value = ExchangeId + ChId ; //+ CmId ;
				
				// alert(" Hi "+document.all("txtSettlementNo").value );*/
			}
			return;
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
		function cmdSearchExchangeID_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameExchangeHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtExchangeID").value=retVal.ExchangeId;
				document.all("txtExchangeName").value=retVal.ExchangeName;
				document.all("txtClearingHouseId").value=retVal.ClearingHouseCode;
				document.all("txtClearingHouseName").value=retVal.ClearingHouseName;
				lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType');
			}
			return;
		}
		function cmdSearchSettlement_onClick()
		{
						
			var retVal; 
			var oArg = new Object();
			
			if(document.all("lstMarketType").value==-1)
			{
				alert("Please Select Market Type");
				return;
			}
			if(document.getElementById ("optBuy").checked)
			{	
				oArg.EarMrkDate = document.all("txtBusinessDate").value; 					
				oArg.compareOperator = "GE";	
			}
			if(document.getElementById("optSell").checked )
			{				
				oArg.EarMrkDate = document.all("txtBusinessDate").value; 
				oArg.compareOperator = "GE";				
			}	
			var sExchangeId = document.all("lstExchangeInfo").value;			
			oArg.ExchangeId=sExchangeId;			
			oArg.MarketType=document.all("lstMarketType").value;
			
			retVal = window.showModalDialog("FrameSettlementHelpList.htm",oArg); 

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
				
				document.all("txtSettlementNo").value=SettlementNoPart1;
				document.all("txtSettlementNo1").value=SettlementNoPart2;
				
							
				//document.all("txtSettlementNo").value=retVal.SettlementID.substring(0,6);
				//document.all("txtSettlementNo1").value=retVal.SettlementID.substring(6,13);
				
				// document.all("txtSettlementNo").value=retVal.SettlementID;	
				*/
				document.all("txtSettlementNo1").value=SettlementNo;			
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
			
			//Slip No
			var sSlipSrlNo = document.all("txtSlipSrlNo").value.toString();
			if(sSlipSrlNo.length == 0)
				sErrors = sErrors  +"<LI>" + "Slip Srl No not specified";
				
			//Client ID
			var sClientId = document.all("txtClientId").value.toString();
			if(sClientId.length == 0)
				sErrors = sErrors  +"<LI>" + "Client ID not specified";			
						
			//Exchange ID			
			var sExchangeId = document.all("lstExchangeInfo").value;
			if(sExchangeId == -1)
				sErrors = sErrors  +"<LI>" + "Exchange ID not specified";	
			
			var sMarketType = document.all("lstMarketType").value;
			if(sMarketType == -1)
				sErrors = sErrors  +"<LI>" + "Market Type not specified";		
			
			//CM ID
			var sCMId = document.all("txtCMId").value.toString();
			if(sCMId.length == 0)
				sErrors = sErrors  +"<LI>" + "CM ID not specified";			
			
			//ISIN
			var sISIN = document.all("txtISINNo").value.toString();
			if(sISIN.length == 0)
				sErrors = sErrors  +"<LI>" + "ISIN not specified";
				
			//if(document.all("txtClearingHouseId").value.length==0)
			//	sErrors = sErrors +"<LI>" + "Clearing House ID not specified";	
			//Quatity
			if(document.all("txtQuantity").value.length==0)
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
	
				
			if(document.all("txtSettlementNo1").value.length==0)
			sErrors = sErrors +"<LI>" + "Settlement No not specified";	
			
			if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
			{
			 
				var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
				if(RetVal==false)
					return false;
			}
			
			if (remarkRequiredFlag== "Y" && document.all("txtRemarks").value=="")				
                document.all("txtRemarks").value = document.all("txtSlipSeries").value + document.all("txtSlipNo").value;
            if (document.all("ChkCuspaTra").checked == true && document.all("txtCuspaAcc").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "CUSPA Account is mandatory.";

            }
            if (document.all("ChkCuspaTra").checked == true && document.all("txtUCC").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "UCC is mandatory.";

            }
            <%--UCC Details Circular 22/08/2022--%>
            if(document.all("lstEntityIdentifier").value == "")
                sErrors = sErrors + "<LI>" + "Entity Identifier not specified";	

            //if(document.all("txtUCC").value.trim() == "")
            //    sErrors = sErrors + "<LI>" + "UCC not specified";	

            //if(document.all("txtSegmentId").value.trim() == "")
            //    sErrors = sErrors + "<LI>" + "Segment Id not specified";	

            //if(document.all("txtUCCCMId").value.trim() == "")
            //    sErrors = sErrors + "<LI>" + "UCC CM Id not specified";	

            //if(document.all("txtUCCTMorCPCode").value.trim() == "")
            //    sErrors = sErrors + "<LI>" + "UCC TM Code or CP Code not specified";	

            //if(document.all("txtUCCEXId").value.trim() == "")
            //    sErrors = sErrors + "<LI>" + "UCC EX Id not specified";	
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
			CacheCmBpCcDetails();
			populateCcInfo('lstExchangeInfo','lstMarketType');
		
			if(document.all("cmdSaveCopy")!=null)
			{
				if(document.all("cmdSaveCopy").value!="Update")
				{
					document.all("cmdSaveCopy").accessKey="p";
				}
			}
			try{
			document.all("hdnRejectionCode").value == "0"
			}catch(e){}

			addhandlers(document.all);
			InitializeMenuArea();	
            lstExchangeInfo_onchange('lstExchangeInfo', 'lstMarketType');
            ChkCuspaTra_onchange();
			if (selectedExchange  != null)	
			{								
				document.all("lstExchangeInfo").value=selectedExchange;
				lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType');
			}	
			
			if (selectedMarket != null)													
				document.all("lstMarketType").value= selectedMarket ;
					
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
				document.all("frmClientSignature").style.display = "none";
				document.all("frmPOASignature").style.display = "none";
				document.all("signHeading").style.display = "none";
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
				document.all("frmClientSignature").style.display = "none";
				document.all("frmPOASignature").style.display = "none";
				document.all("signHeading").style.display = "none";
			}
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
			document.all("txtSlipSeries").value = ""; 
			document.all("txtSlipNo").value="";
			document.all("txtSlipSrlNo").value="";
			document.all("txtClientId").value="";
			document.all("txtClientName").value="";
			document.all("txtSecondHolderName").value ="";
			document.all("txtThirdHolderName").value ="";
			
			document.all("txtClearingHouseId").value="";
			document.all("txtCMID").value="";
			document.all("txtCMName").value="";
			document.all("txtSettlementNo1").value="";
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtQuantity").value="";
			document.all("txtRemarks").value="";
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("txtEntryBy").value="";
			document.all("txtAuthoBy").value="";
			document.all("txtAuthoBy2").value="";
			document.all("txtLastModifiedBy").value="";
			
		}
		function ClearNewDetails()
		{
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtQuantity").value="";
			document.all("txtInstId").value = ""; 
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			return false;
			
		}
		function txtClientId_onChange()
		{
			document.all("txtClientName").value="";
			document.all("txtSecondHolderName").value="";
			document.all("txtThirdHolderName").value="";
			GET_DECRIPTION_FOR_CODE('DEMAT','HOLDER',document.all("txtClientId").value,'txtClientName,txtSecondHolderName,txtThirdHolderName');
		}
		function txtISINNo_onChange()
		{
			document.all("txtISINShortName").value="";	
			GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',document.all("txtISINNo").value,'txtISINShortName');
		}
		function txtCMID_onChange()
		{
			document.all("txtCMName").value="";	
			var sExchangeId = document.all("lstExchangeInfo").value;
			if(sExchangeId=="-1")
			{
				alert("Please select Exchange Code");
				return;
			}
			var sCsv = document.all("txtCMID").value +',' + sExchangeId ;
			GET_DECRIPTION_FOR_CODE('DEMAT','CMID',sCsv,'txtCMName');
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
				var ValueCSV='N'+','+document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value;
				GET_DECRIPTION_FOR_CODE('DEMAT','INWARDSLIPS',ValueCSV,'txtClientId,txtClientName,txtSecondHolderName,txtThirdHolderName,null,txtSlipSrlNo');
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

		</script>
</HEAD>
	<body tabIndex="-1" onload="body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><input id="hdnHelpFileName" type="hidden" value="..\cdsl\help\1033\INST_OnMarketEntry.htm"
				name="hdnHelpFileName">
			<table>
				<tr>
					<td>
						<DIV id="lblTitle" style="WIDTH: 344px; DISPLAY: inline" align="left" ms_positioning="FlowLayout"
							runat="server"><STRONG>On Market Instruction</STRONG></DIV>
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" Width="509px" ForeColor="#C00000"></asp:label></td>
				</tr>
			</table>
			<TABLE width="95%" align="center">
				<TR>
					<td>
						<form id="OnMarketInstruction" method="post" runat="server">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="95%">
								<TR>
									<TD colSpan="4">&nbsp;</TD>
								</TR>
								<TR>
									<TD width="20%"><SPAN id="Span1" runat="server"><asp:label id="lblInstruction" runat="server">Instruction Id</asp:label></SPAN></TD>
									<TD style="WIDTH: 226px" width="226"><INPUT class="InputText" id="txtInstId" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="14" size="6" name="txtInstId" runat="server"></TD>
									<TD width="20%"><span id="pnlInstId" runat="server"></span>Business Date</TD>
									<TD width="33%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 77px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="10" size="7" value="dd/mm/yyyy " name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
								<tr>
									<td>
										<P>Slip Number</P>
									</td>
									<td style="WIDTH: 226px"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" onchange="txtSlipNo_OnChange();" size="5" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="0"
											maxLength="16" onchange="txtSlipNo_OnChange();" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
											tabIndex="0" runat="server" value="Save">...</BUTTON></td>
									<td>Inst&nbsp;Sr No</td>
									<td><INPUT class="InputText" id="txtSlipSrlNo" style="WIDTH: 86px; HEIGHT: 20px" tabIndex="0"
											maxLength="5" size="9" value="1" name="txtSlipSrlNo" runat="server" readOnly>&nbsp;<INPUT id="hdnWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" value="FALSE"
											name="hdnWarnings" runat="server"><INPUT id="hdnSuppressWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnSuppressWarnings" runat="server"><INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
											runat="server"></td>
								</tr>
								<TR id="InstrDtls" runat="server">
									<TD>Instruction No</TD>
									<TD style="WIDTH: 226px"><INPUT class="InputText" id="txtInstructionNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="7" name="txtInstructionNo" runat="server"></TD>
									<TD>Inst Status</TD>
									<TD><INPUT class="InputText" id="txtInstStatus" style="WIDTH: 154px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="txtInstStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD>Client Id&nbsp;</TD>
									<TD style="WIDTH: 226px"><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtClientDPID" runat="server" Width="137"
											Height="20"><INPUT class="InputText" id="txtClientId" onblur="addZerosToLeft(this)" style="WIDTH: 75px; HEIGHT: 20px"
											tabIndex="0" maxLength="8" onchange="txtClientId_onChange()" size="7" name="txtClientId" runat="server"
											Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
											tabIndex="0" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtClientName" style="WIDTH: 288px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="0" size="42" name="txtClientName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD style="WIDTH: 226px"></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtSecondHolderName" style="WIDTH: 292px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="0" size="43" name="txtSecondHolderName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD style="WIDTH: 226px"><INPUT class="InputText" id="txtClearingHouseId" style="WIDTH: 136px; DISPLAY: none; HEIGHT: 20px"
											tabIndex="-1" readOnly maxLength="7" size="17" name="txtClearingHouseId" runat="server"></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtThirdHolderName" style="WIDTH: 292px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="0" size="43" name="txtThirdHolderName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD><STRONG>Market Details</STRONG></TD>
									<TD style="WIDTH: 226px"></TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD>Exchange ID</TD>
									<TD style="WIDTH: 226px" colSpan="3"><SELECT id="lstExchangeInfo" style="WIDTH: 408px" onchange="lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType')"
											name="lstExchangeInfo" runat="server">
											<OPTION value="-1" selected>--Select Exchange Details--</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 2px">Market Type</TD>
									<TD style="WIDTH: 226px; HEIGHT: 2px"><SELECT id="lstMarketType" style="WIDTH: 264px" name="lstMarketType" runat="server">
											<OPTION value="-1" selected>--Select Market Type--</OPTION>
										</SELECT></TD>
									<TD style="HEIGHT: 2px" colSpan="2">Settlement No<INPUT class="InputText" id="txtSettlementNo1" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="0"
											maxLength="7" size="6" name="txtSettlementNo1" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchSettlement" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSettlement_onClick();"
											tabIndex="0" type="button" value="..." name="cmdSearchSettlement" runat="server"></TD>
								</TR>
								<TR>
									<TD>CM ID</TD>
									<TD style="WIDTH: 226px"><INPUT class="InputText" onkeypress="eventHandler('SLIP')" id="txtCMID" style="WIDTH: 136px; HEIGHT: 20px"
											tabIndex="0" maxLength="8" onchange="txtCMID_onChange();" name="txtCMID" runat="server">
										<INPUT class="InputButton" id="cmdSearchCMID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchCMID_OnClick();"
											tabIndex="0" type="button" value="..." name="cmdSearchCMID" runat="server"></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtCMName" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="32" name="txtCMName" runat="server"></TD>
								</TR>
								<TR>
									<TD>Instr Type</TD>
									<TD style="WIDTH: 226px">&nbsp;<INPUT id="optSell" style="WIDTH: 20px; HEIGHT: 20px" tabIndex="0" type="radio" CHECKED value="C" name="optSell" runat="server">&nbsp;Sell&nbsp; <INPUT id="optBuy" style="WIDTH: 20px; HEIGHT: 20px" tabIndex="0" type="radio" value="L"
											name="optSell" runat="server" disabled>&nbsp;Buy</TD>
									<TD></TD>
									<TD>&nbsp;</TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD style="WIDTH: 226px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0"
											maxLength="12" onchange="txtISINNo_onChange()" name="txtISINNo" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											tabIndex="0" name="cmd" runat="server" value="...">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="35" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>Quantity</TD>
									<TD style="WIDTH: 226px"><INPUT class="InputText" id="txtQuantity" dir="rtl" style="WIDTH: 113px; HEIGHT: 20px; ALIGN: LEFT : WIDTH: 112px"
											tabIndex="0" maxLength="15" size="13" name="txtQuantity" runat="server"> <INPUT class="InputButton" id="cmdHolding" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											accessKey="h" onclick="cmdHoldings_Click();" tabIndex="0" type="button" value="H" name="cmdHolding"></BUTTON>
										<INPUT class="InputButton" id="cmdValuation" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											accessKey="v" onclick="cmdValuation_onclick();" tabIndex="0" type="button" value="V"
											name="cmdValuation"></BUTTON></TD>
									  <td colspan="2">  <span id="NumerWords"></span></td> 
								</TR>
								<TR id="OrderDtls" runat="server">
									<TD style="HEIGHT: 26px">Order Status</TD>
									<TD style="WIDTH: 226px; HEIGHT: 26px"><INPUT class="InputText" id="txtOrderStatus" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="5" name="txtOrderStatus" runat="server"></TD>
                                    <TD><asp:label id="lblShortQty" runat="server" Width="86px">Short Qty</asp:label></TD>
									<TD><INPUT class="InputText" id="txtShortQty" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="16" name="txtShortQty" runat="server"></TD>
									<TD style="HEIGHT: 26px"></TD>
									<TD style="HEIGHT: 26px"></TD>
								</TR>
								<TR id="BORej" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason
									</TD>
									<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="0" name="txtBORejReason"
											cols="48" runat="server"></TEXTAREA></TD>
								</TR>
								<TR id="CDASRej1" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason 1
									</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtCDASRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled tabIndex="-1" name="txtCDASRejReason1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 402px; HEIGHT: 20px" tabIndex="0"
											maxLength="20" size="61" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
								</TR>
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
                                 <tr id="TrCuspaTra" runat="server">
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
                                <%--UCC Details Circular End--%>
								<TR id="TrConfirm" style="DISPLAY: none" runat="server">
									<TD style="HEIGHT: 21px" colspan="3">
										<asp:checkbox style="Z-INDEX: 0" id="ChkConfirm" runat="server" WIDTH="508px" Text="Please confirm it if followup done with client,regarding receipt of instruction."></asp:checkbox>
									</TD>
								</TR>
								<TR>
									<TD><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"></TD>
									<TD style="WIDTH: 226px">&nbsp; <INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnLastModifiedOn" runat="server"><INPUT id="hdnOPMode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnOPMode"
											runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 16px; HEIGHT: 19px" 
            id=hdnConfirm size=1 type=hidden name=HdnIsMandetory 
          runat="server"></TD>
									<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="0" type="checkbox" CHECKED name="chkBillable"
											runat="server" Width="68">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="chkFAX" disabled tabIndex="0" type="checkbox" name="chkFAX" runat="server" Width="108">&nbsp;FAX 
										Indemnity</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<TABLE id="tblSearchFilter" style="DISPLAY: none" cellSpacing="1" cellPadding="1" width="332"
											border="1">
											<TR>
												<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
														maxLength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" readOnly maxLength="3" size="1" value="00N" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
														maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
														maxLength="7" name="Text2" runat="server"></TD>
											</TR>
										</TABLE>
								<TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason"
											runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
											type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return ReleaseInst();" type="submit" value="Release" runat="server">
										<INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdPrev_Click();" type="submit" value="Prev" name="cmdPrev" runat="server">
										<INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" accessKey=">"
											onclick="return cmdNext_Click();" type="submit" value="Next" name="cmdNext" runat="server"><asp:button id="cmdReloadValues" accessKey="R" runat="server" Width="80px" Height="20px" Visible="False"
											BorderStyle="Groove" Text="Reset" CssClass="inputButton"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="P"
											onclick="ClearNewDetails();" type="submit" value="Copy" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="W"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="P"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><INPUT class="InputButton" id="cmdConfirm" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
											onclick="return validateForm()" type="submit" value="Confirm" name="cmdConfirm" runat="server"><INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="return ClearDetails();" type="submit" value="Clear" name="cmdClear" runat="server"><asp:button id="cmdBack" accessKey="B" runat="server" Width="80px" Height="20px" Visible="False"
											BorderStyle="Groove" Text="Back" CssClass="inputButton"></asp:button></TD>
								</TR>
								<TR id="signHeading">
									<TD class="pagetitle" id="SignatureHeadClient" style="WIDTH: 355px" align="left" colSpan="2">Client 
										Signature</TD>
									<TD class="pagetitle" id="SignatureHeadPOA" align="left" colSpan="2">POA Signature</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 355px" align="left" colSpan="2"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
									<TD align="left" colSpan="2"><IFRAME id="frmPOASignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
								</TR>
							</table>
						</form>
					</td>
				</TR>
				<tr>
					<td>
						<table width="100%">
							<tr>
								<TD width="20%">Entry By</TD>
								<TD><INPUT class="InputText" id="txtEntryBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="50"
										name="txtEntryBy" runat="server" Height="20" WIDTH="137"></TD>
							</tr>
							<tr>
								<TD width="20%">Authorized By</TD>
								<TD><INPUT class="InputText" id="txtAuthoBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
										name="txtAuthoBy" runat="server" Height="20" WIDTH="137"></TD>
							</tr>
							<tr>
								<TD width="20%">Authorized By2</TD>
								<TD><INPUT class="InputText" id="txtAuthoBy2" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
										name="txtAuthoBy2" runat="server" Height="20" WIDTH="137"></TD>
							</tr>
							<tr>
								<TD width="20%">Last Modified On</TD>
								<TD><INPUT class="InputText" id="txtLastModifiedBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35" name="txtLastModifiedBy" runat="server" Height="20" WIDTH="137"></TD>
							</tr>
						</table>
					</td>
				</tr>
			</TABLE>
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
	</body>
</HTML>
