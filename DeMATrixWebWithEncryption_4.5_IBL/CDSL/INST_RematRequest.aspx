<%@ Page language="c#" Codebehind="INST_RematRequest.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_RematRequest" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Remat Instruction</title>
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
  </HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onload()" ms_positioning="GridLayout">
		&nbsp;&nbsp;
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script>
		var remarkRequiredFlag = "N" ;		
		var bLoadDefaults;
		function Confirm()
		{
		var msg="";
		var RequestQty=document.all("txtRequestQty").value;
		var QtyPerCertificate=document.all("txtQtyPerCertificate").value;
		var NoofCertificate=Math.ceil(parseFloat(RequestQty)/parseFloat(QtyPerCertificate));
		if(NoofCertificate!="1")
		{
			msg="It will generate " +NoofCertificate+" certificates.";
			if(window.confirm(msg)){
				return true;
			} 
			else {
				return false;
			}
        }
        return true;
    }
		function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			
			var instCode ="" ;
			if(document.all("optRemat").checked==true)
				instCode="B";
			else
				instCode="W";
				
			//var retStr = InstCode + '/' + document.all("txtSlipSeries").value  + '/' + document.all("txtSlipNo").value;
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "" + '~' + "CDSL";

			return retStr ;
			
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
				
				InstrNode = NavigateCachedInstructions(currInstId,'N',null);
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
		
		var instCode ;
		if(document.all("optRemat").checked==true)
			instCode="B";
		else
			instCode="W";
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
		var retVal = window.showModalDialog("../CDSL/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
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
		
		var InstCode ;
		if(document.all("optRemat").checked==true)
			InstCode="B";
		else
			InstCode="W";
		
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
		var InstCode ;
			if(document.all("optRemat").checked==true)
			InstCode="B";
		else
			InstCode="W";
	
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
		//alert(121212);
		//Added on 10-May
		//alert("hdnHasWarnings:"+document.all("hdnHasWarnings").value );
		if(document.all("hdnHasWarnings").value == "Y")
		{
		
				//var oArg = new Object();
				//oArg.InstId = document.all("hdnInstId").value;
				
				var InstId =  document.all("txtInstId").value;
							
				//alert("inside Inst Search hdnInstId: "+document.all("hdnInstId").value);
				
				//var retVal = window.showModalDialog("./InstructionWarnings.aspx",oArg);			
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()
				//window.showModalDialog("./InstructionWarnings.aspx",oArg);
				//alert("sURL"+sURL);
				//window.showModalDialog(sURL);
				var retVal = window.showModalDialog(sURL);
				//alert("retVal :"+retVal );
				if(retVal != null)
				{
				
			try
			{
				//var instid =  document.all("txtInstId").value;
				//var last_mod = document.all("hdnLastModifiedOn").value;
				//ReleaseInstruction(instcode,instid,last_mod);
				// document.all("cmdRelease").disabled=true;
				//return false; commented
				
				var InstId =  document.all("txtInstId").value;
				var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
				var InstCode;
				
				if(document.all("optRemat").checked==true)
					InstCode="B";
				else
					InstCode="W";
				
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
			} // RetVal not null end
			else
			{
			return false;
			}
		 }		// End of IF(document.all("hdnHasWarnings").value == "Y") 
		 else
		 {
			try
			{
				//var instid =  document.all("txtInstId").value;
				//var last_mod = document.all("hdnLastModifiedOn").value;
				//ReleaseInstruction(instcode,instid,last_mod);
				// document.all("cmdRelease").disabled=true;
				//return false; commented
				
				var InstId =  document.all("txtInstId").value;
				var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
				var InstCode;
				
				if(document.all("optRemat").checked==true)
					InstCode="B";
				else
					InstCode="W";
				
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
			
	}
		function cmdSearchInwardSlips_onclick() 
		{		
			var retVal;
			var oArg = new Object();
			if(document.all("optRemat").checked == true)
				oArg.InstType='B';
			else
				oArg.InstType='W';
			
			retVal = window.showModalDialog("../CDSL/FrameInwardSlipsHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				document.all("hdnInstCount").value=retVal.InstCount;
				document.all("hdnInstPunched").value=retVal.ActualInst;
				document.all("txtSlipNo").value=retVal.SlipNo;
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSerialNo").value=(retVal.ActualInst * 1) + 1;
				txtClientId_onChange();
				oRemark = document.all("txtRemarks") ; 	
				
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
					oRemark.value  =  retVal.SlipSeries+retVal.SlipNo;		
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
				txtSlipNo_onChange();
			}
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

		function cmdValuation_onclick()
		{
			var IsinNo = document.all("txtISINNo").value;
			var Quantity = document.all("txtRequestQty").value;
			var QuantityPerCertificate=document.all("txtQtyPerCertificate").value;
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
				if(retVal.Isin != null)
				{
					document.all("txtISINNo").value=retVal.Isin;
					document.all("txtISINShortName").value = retVal.CompanyName + " [" + retVal.IsinShortName +"]";
				}
			}
		}

		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtISINNo").value=retVal.Isin;
			document.all("txtISINShortName").value= retVal.IsinShortName;
			}
			return;
		}
		
		function cmdLockinId_Onclick()
		{
			if(document.all("txtClientId").value.length==0)
			alert("Client Id is not entered.");
			else
			{
				var retVal; 
				var oArg = new Object();
				oArg.DPId=	document.all("txtClientDpId").value;
				oArg.ClientId =document.all("txtClientId").value ;
				oArg.ISIN =document.all("txtISINNo").value ;
				oArg.LockReasonCode =document.all("lstLockReason").value ;
				retVal = window.showModalDialog("FrameLockinIdHelpList.htm",oArg,"dialogWidth:800px"); 
				if(retVal != null)
				{
				document.all("txtLockinId").value=retVal.LOCKIN_ID;
				document.all("lstLockReason").value=retVal.LOCKIN_REASON_CODE;
				document.all("txtLockReleaseDt").value=retVal.LOCKIN_EXPIRY_DATE;
				}
				return;
			}
		}
		
		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="NonCM" ;
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}
			else
			{
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;	
				document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
			}			
		}
		
		function getSignatureClientId()
		{
			var ClientId = document.all("txtClientDPID").value + document.all("txtClientId").value;
			return ClientId ;	
		}
		
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++){
			var e = f[i];      
	         
			// numbers  
	        
			if (e.name == "txtSlipSerialNo" ||
				e.name == "txtClientId" ||
				e.name == "txtSlipNo" || e.name=="txtLockinId"
        		)
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}
			else if (	e.name == "txtRequestQty" ||
						e.name=="txtQtyPerCertificate" ||
						e.name == "txtQuantity" )
				{        
			    e.onkeypress = new Function("eventHandler('QUANTITY')");
			    e.onkeyup = new Function("NumberstoWords('txtRequestQty','NumerWords');");

				}    
			else if (e.name == "txtRemarks")
				{        
					e.onkeypress = new Function ("eventHandler('STRING1')") ;	
				}    
				else if (e.name == "txtSlipSeries")
				{     
					e.onkeypress = new Function ("eventHandler('SLIP')") ;	
				}        
				else if (e.name == "txtISINNo")
				{   
					e.onkeypress = new Function ("eventHandler('ISIN')") ;	
				}        
				else if (e.name == "txtLockReleaseDt")
				{        
					e.onkeydown = new Function("date_onkeydown();");
				}
		}
		NumberstoWords('txtRequestQty', 'NumerWords');
			return true ;
	}

	function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Messages";
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Messages";
		}
	}
			function ClearDetails()
		{
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtCertificatesCount").value="";
			document.all("txtRequestQty").value="";
			document.all("txtQtyPerCertificate").value="";
			document.all("txtRemarks").value="";
			document.all("txtSlipNo").value="";
			document.all("txtSlipSeries").value="";
			document.all("txtSlipSerialNo").value="1";
			document.all("txtClientId").value="";
			document.all("txtClientName").value="";
			document.all("txtSecondHolderName").value="";
			document.all("txtThirdHolderName").value="";
			//document.all("txtInstId").value="";
			document.all("divErrors").innerHTML = "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("txtEntryBy").value="";
			document.all("txtAuthoBy").value="";
			document.all("txtAuthoBy2").value="";
			document.all("txtLastModifiedBy").value=""; 
			document.all("txtSlipNo").Disabled=false;
			document.all("txtSlipSeries").Disabled=false;
			document.all("txtSlipSerialNo").Disabled=false;
		}	

		function ClearNewDetails()
		{
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtRequestQty").value="";
			document.all("txtQtyPerCertificate").value="";
			document.all("divErrors").innerHTML = "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			HideErrors();
		}	
	function ValidateInputForm()
	{
		var sErrors="";
		
		//set the no. of. certificates to default zero
		document.all("txtCertificatesCount").value=0;
		/*if(document.all("txtSlipNo").value.length==0)
			sErrors = sErrors +"<LI>" + "Slip number not specified.";
		*/
		if(document.all("txtSlipNo").value.length==0)
			document.all("txtSlipNo").value = 0;
		
		if(document.all("txtSlipSerialNo").value.length==0)
			sErrors = sErrors +"<LI>" + "Slip Serial No not entered.";
			
		if(document.all("txtClientId").value.length==0)
			sErrors = sErrors +"<LI>" + "Client Id is not entered.";	
		
		if(document.all("txtISINNo").value.length==0)
				sErrors = sErrors +"<LI>" + "ISIN not specified";
		
		if(document.all("optLockinBal").checked == true)
		{
			if(document.all("txtLockinId").value == "")
			{
				sErrors = sErrors +"<LI>" + "Lockin Id is not entered";
			}
			if(document.all("lstLockReason").value == "0")
			{
				sErrors = sErrors +"<LI>" + "Please Select Lock Reason";
			}
			var sLockReleaseDate = document.all("txtLockReleaseDt").value;
			
			if(sLockReleaseDate  == "dd/mm/yyyy" || sLockReleaseDate =="") 
				sErrors = sErrors +"<LI>" + "Required Lock Release Date";
			else if (!isDate(sLockReleaseDate))
				sErrors = sErrors +"<LI>" + "Lock Release Date incorrect format ";		
		}
				
		if(!document.all("optAllUnits").checked)
		{
			if(document.all("txtRequestQty").value.length==0)
			{
					if(document.all("optQuantity").checked)
						sErrors = sErrors +"<LI>" + "Quantity not specified";
					else
						sErrors = sErrors +"<LI>" + "Amount not specified";
			}
			else
			{
				var qty = 0;	
				qty = document.all("txtRequestQty").value;
				qty = qty * 1; 
				if (qty == 0)
				{	if(document.all("optQuantity").checked)
						sErrors = sErrors +"<LI>" + "Quantity cannot be zero";
					else
						sErrors = sErrors +"<LI>" + "Amount cannot be zero";
				}	
				
				if(!ValidateQuantity(document.all("txtRequestQty").value))
				{
					return false;
				}
			}
			//
			if(document.all("txtQtyPerCertificate").value.length==0)
			{
					if(document.all("optQuantity").checked)
						sErrors = sErrors +"<LI>" + "Quantity Per Certificate not specified";
					
			}
			if(!ValidateQuantity(document.all("txtQtyPerCertificate").value))
				{
					return false;
				}
			
			
		}
		/*if(document.all("txtCertificatesCount").value.length==0)
				sErrors = sErrors +"<LI>" + "No of Certificate not specified";		
		*/
		if(document.all("txtCertificatesCount").value.length != 0
			&& document.all("txtRequestQty").value.length != 0
			&& !document.all("optAllUnits").checked
			)
		{
			var qty = document.all("txtRequestQty").value * 1;
			var CertQty = document.all("txtCertificatesCount").value * 1;
			/*if (CertQty <= 0)
			{
				sErrors = sErrors +"<LI>" + "No of Certificate should be greater than 0";							
			}
			*/
			if (qty <= 0)
			{
				sErrors = sErrors +"<LI>" + "No of Requested Quantity should be greater than 0";							
			}				
			if (CertQty > 0 && qty > 0)
			{	
				if(CertQty > qty)
				{
					sErrors = sErrors +"<LI>" + "No of Certificate should not be greater than requested quantity.";		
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

		}
		if(sErrors=="")
		{
			document.all("divErrors").innerHTML =  sErrors;
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			return Confirm();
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
	function txtClientId_onChange()
	{
		document.all("txtClientName").value="";
		document.all("txtSecondHolderName").value="";
		document.all("txtThirdHolderName").value="";
		GET_DECRIPTION_FOR_CODE('REMAT','HOLDER',document.all("txtClientId").value,'txtClientName,txtSecondHolderName,txtThirdHolderName')
	}
	function txtISINNo_onChange()
	{
		document.all("txtISINShortName").value="";	
		GET_DECRIPTION_FOR_CODE('REMAT','ISIN',document.all("txtISINNo").value,'txtISINShortName,');
	}
	function txtSlipNo_onChange()
	{
		if(document.all("optRepurchase").checked ) 
		{
			 ValueCSV = 'W'+','+document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value;
		}
		else
		{
			ValueCSV = 'B'+','+document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value;
		} 

		if(document.all("txtSlipNo").value !="")
		{
			GET_DECRIPTION_FOR_CODE('REMAT','INWARDSLIPS',ValueCSV,'txtClientId,txtClientName,txtSecondHolderName,txtThirdHolderName,null,txtSlipSerialNo');
		}
		txtClientId_onChange();
	}
	function body_onload()
	{
		if(document.all("cmdSaveCopy")!=null)
		{
			if(document.all("cmdSaveCopy").value!="Update")
			{
				document.all("cmdSaveCopy").accessKey="P";
			}
		}
		
			try
			{
				document.all("tblSearchFilter").style.display =document.all("cmdNext").style.display;
				document.all("cmdPrev").style.display =document.all("cmdNext").style.display;
			}
			catch(e)
			{
				document.all("tblSearchFilter").style.display =  
				document.all("cmdPrev").style.display = "none";		
			}
			
			try{
			document.all("hdnRejectionCode").value == "0"
			}catch(e){}
			
			var mSlipNo = trim(document.all("txtSlipNo").value);
			var mIsin = trim(document.all("txtISINNo").value);
			
			if (bLoadDefaults)
				loadDefaultValues();	
			
			var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
			if(showSignatureToBranch(BranchCode)) 
			{
				if(document.all("txtClientId").value.length == 0)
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
			
			chkMF_OnClick();
			if(document.all("txtLockReleaseDt").value == "01/01/0001")
				document.all("txtLockReleaseDt").value = "dd/mm/yyyy";
	}
	
	function getClientSignature(AcctId,ClientId)
	{
		try
		{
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
			
		}catch(ex){}
	}
		
	function getPOASignature(AcctId,ClientId)
	{
		if(AcctId=='' && ClientId=='')
		{
			alert('Either account id or client id is missing');
			return ;
		}
		document.all("frmPOASignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
	}
	
	function chkMF_OnClick()
	{
		if(document.all("rdPurchase").checked)
		{
			//document.all("optQuantity").disabled=false;
			//document.all("optAllUnits").disabled=false;
			//document.all("optAmount").disabled=false;
			document.all("txtSlipSerialNo").readOnly = false;
			
			EnableDisable();
		}
		else
		{
			//document.all("optQuantity").checked=true;
			//document.all("optQuantity").disabled=true;
			//document.all("optAllUnits").disabled=true;
			//document.all("optAmount").disabled=true;
			document.all("txtSlipSerialNo").readOnly = true;
			document.all("txtRequestQty").readOnly = false;
			document.all("txtQtyPerCertificate").readOnly = false;
		}
	}
	function EnableDisable()
	{	
	
		
		if(document.all("optQuantity").checked)
		{
			document.all("txtRequestQty").readOnly = false;
			document.all("lblQuantity").innerText = "Requested Qty";
			//document.all("txtQtyPerCertificate").readOnly = false;
			//document.all("txtQtyPerCertificate").readOnly = false;
			
			
		}
		else if(document.all("optAllUnits").checked)
		{
			document.all("txtRequestQty").value="";
			document.all("txtRequestQty").readOnly = true;
			document.all("lblQuantity").innerText = "Requested Qty";
			document.all("txtQtyPerCertificate").value="";
			//document.all("txtQtyPerCertificate").readOnly = true;
			//document.all("txtQtyPerCertificate").readOnly = true;
			
			
		}
		else
		{
			document.all("txtRequestQty").readOnly = false;
			document.all("lblQuantity").innerText = "Amount";
			//document.all("txtQtyPerCertificate").readOnly = true;
			//document.all("txtQtyPerCertificate").value="";
			
		
		}
	}
	function optFreeBal_onClick()
	{
		document.all("txtLockReleaseDt").value = "dd/mm/yyyy";
		document.all("lstLockReason").value = "0" ;
		document.all("cmdLockinId").disabled = true;
		document.all("txtLockinId").disabled = true;
		document.all("lstLockReason").disabled = true;
		document.all("txtLockReleaseDt").disabled = true;
		document.all("txtLockinId").value="";
	}
	function optLockinBal_onClick()
	{
		document.all("cmdLockinId").disabled = false;
		document.all("txtLockinId").disabled = false;
		document.all("lstLockReason").disabled = false;
		document.all("txtLockReleaseDt").disabled = false;
	}
		</script>
		<input id="hdnHelpFileName" value="..\CDSL\help\1033\help_remat.htm" type="hidden" name="hdnHelpFileName">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblMessage" Width="563px" runat="server" ForeColor="#C00000"></asp:label>
			<TABLE width="90%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table>
								<TR>
									<TD>
										<DIV style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px" id="lblTitle" class="pageTitle"
											align="left" ms_positioning="FlowLayout" runat="server">Remat Instruction</DIV>
										<INPUT style="WIDTH: 10px; HEIGHT: 22px" id="hdnDefaultValuesXml" size="1" type="hidden"
											name="hdnDefaultValues" runat="server"> <INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnLastModifiedOn" size="1" type="hidden"
											name="hdnOPMode" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnOPMode" size="1" type="hidden" name="hdnOPMode"
											runat="server"> <INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnWarnings" value="FALSE" size="1" type="hidden"
											name="hdnWarnings" runat="server"> <INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnClientId" size="1" type="hidden" name="hdnClientId"
											runat="server">
									</TD>
								</TR>
							</table>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TBODY>
									<TR style="DISPLAY: none">
										<TD width="20%">Instruction Type
										</TD>
										<TD width="30%"><INPUT id="optRemat" value="receipt" CHECKED type="radio" name="RadioGroup" runat="server">Remat
											<INPUT id="optRepurchase" value="delivery" type="radio" name="RadioGroup" runat="server">Repurchase</TD>
										<TD>&nbsp;</TD>
										<TD></TD>
									</TR>
									<TR>
										<TD><!--Statement of Accounts (MF)--></TD>
										<TD><!--<INPUT id="chkMF" onclick="chkMF_OnClick();" type="checkbox" name="chkMF" runat="server">-->
										<input type=radio onclick="chkMF_OnClick();" id="rdPurchase" runat="server" VALUE="Y" NAME="StatementAccount" checked><label for="rdPurchase">Restat</label> 
										<input type=radio onclick="chkMF_OnClick();" id=rdRedemption runat="server" VALUE="N" NAME="StatementAccount"><label for="rdRedemption">Redemption</label> 
										</TD>
										<TD width=" 22%?"><asp:label id="lblinstid" Width="45px" runat="server" Font-Size="XX-Small" Height="13px">Inst Id</asp:label><INPUT style="WIDTH: 104px; HEIGHT: 20px" id="txtInstId" class="InputText" readOnly maxLength="8"
												width="137" size="12" height="20" name="txtInstId" runat="server"></label></TD>
										<TD width="28%">Business Date <INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtBusinessDate" class="InputText" readOnly size="8" name="txtBusinessDate" runat="server"></TD>
									</TR>
									<tr>
										<td>
											<P>Slip Number</P>
										</td>
										<td><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtSlipSeries" class="InputText" maxLength="8"
												size="6" name="txtSlipSeries" runat="server"><INPUT style="WIDTH: 121px; HEIGHT: 20px" id="txtSlipNo" class="InputText" onchange="txtSlipNo_onChange();"
												maxLength="16" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSlipNo" class="InputButton" onclick="cmdSearchInwardSlips_onclick();"
												runat="server" value="Save">...</BUTTON></td>
										<td>Inst Sr Number</td>
										<td><INPUT style="WIDTH: 102px; HEIGHT: 20px" id="txtSlipSerialNo" class="InputText" value="1"
												readOnly maxLength="5" width="58" size="2" height="20" name="txtSlipSerialNo" runat="server">&nbsp;
											<INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnInstCount" size="1" type="hidden" name="hdnInstCount"
												runat="server">&nbsp; <INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnInstPunched" size="1" type="hidden" name="hdnInstPunched"
												runat="server"></td>
									</tr>
									<TR style="DISPLAY: none" id="InstrDtls" runat="server">
										<TD>Instruction No</TD>
										<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtInstrNo" class="InputText" readOnly name="Text1"
												runat="server"></TD>
										<TD>Inst Status</TD>
										<TD><INPUT style="WIDTH: 102px; HEIGHT: 20px" id="txtInstrStatus" class="InputText" tabIndex="-1"
												readOnly size="11" name="Text1" runat="server"></TD>
									</TR>
									<TR>
										<TD>Client Id</TD>
										<TD><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtClientDpId" class="InputText" tabIndex="-1"
												onchange="txtClientId_onChange()" readOnly maxLength="8" width="137" size="5" height="20"
												name="txtClientDPID" runat="server">&nbsp;<INPUT onblur="addZerosToLeft(this)" style="WIDTH: 75px; HEIGHT: 20px" id="txtClientId"
												class="InputText" onchange="txtClientId_onChange();" maxLength="8" width="137" height="20" name="txtClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick();"
												runat="server" value="Save">...</BUTTON></TD>
										<TD colSpan="2"><INPUT style="WIDTH: 235px; HEIGHT: 20px" id="txtClientName" class="InputText" tabIndex="-1"
												readOnly maxLength="0" width="271" size="33" height="20" name="txtClientName" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD>&nbsp;&nbsp;</TD>
										<TD colSpan="2"><INPUT style="WIDTH: 235px; HEIGHT: 20px" id="txtSecondHolderName" class="InputText" tabIndex="-1"
												readOnly maxLength="0" width="271" size="33" height="20" name="txtClientName" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD>&nbsp;&nbsp;</TD>
										<TD colSpan="2"><INPUT style="WIDTH: 235px; HEIGHT: 20px" id="txtThirdHolderName" class="InputText" tabIndex="-1"
												readOnly maxLength="0" width="271" size="33" height="20" name="txtClientName" runat="server"></TD>
									</TR>
									<TR>
										<TD>ISIN</TD>
										<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtISINNo" class="InputText" onchange="txtISINNo_onChange()"
												maxLength="12" width="134" height="20" name="txtISINNo" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchISIN" class="InputButton" onclick="cmdSearchISIN_Onclick();"
												name="cmd" runat="server" value="...">...</BUTTON></TD>
										<TD colSpan="2"><INPUT style="WIDTH: 235px; HEIGHT: 20px" id="txtISINShortName" class="InputText" tabIndex="-1"
												readOnly width="271" size="33" height="20" name="txtISINShortName" runat="server"></TD>
									</TR>
									<TR>
										<TD>Balance Type</TD>
										<TD><INPUT id="optFreeBal" onclick="optFreeBal_onClick();" value="optFreeBal" CHECKED type="radio"
												name="optBalanceType" runat="server">&nbsp;Free &nbsp;<INPUT id="optLockinBal" onclick="optLockinBal_onClick();" value="optLockinBal" type="radio"
												name="optBalanceType" runat="server">&nbsp;Lockin</TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD>Lockin Id</TD>
										<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtLockinId" class="InputText" maxLength="16"
												width="134" height="20" name="txtLockinId" runat="server" disabled>&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdLockinId" class="InputButton" onclick="cmdLockinId_Onclick();"
												name="cmd" runat="server" value="..." disabled>...</BUTTON></TD>
										<TD colSpan="2"></TD>
									</TR>
									<TR>
										<TD>Lockin Details Reason</TD>
										<TD><SELECT style="WIDTH: 200px" id="lstLockReason" disabled name="lstLockReason" runat="server">
											</SELECT></TD>
										<TD>Lockin Release&nbsp;Date</TD>
										<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtLockReleaseDt" class="inputtext" disabled value="dd/mm/yyyy" maxLength="10" name="txtLockReleaseDt" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD><INPUT id="optQuantity" onclick="EnableDisable();" value="optQuantity" CHECKED type="radio"
												name="Quantity" runat="server">Quantity <INPUT id="optAllUnits" onclick="EnableDisable();" value="optAllUnits" type="radio" name="Quantity"
												runat="server">All Units <INPUT id="optAmount" onclick="EnableDisable();" value="optAmount" type="radio" name="Quantity"
												runat="server">Amount</TD>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD><asp:label id="lblQuantity" Width="160px" runat="server">Requested Qty</asp:label></TD>
										<TD><INPUT style="WIDTH: 113px; HEIGHT: 20px" dir="rtl" id="txtRequestQty" class="InputText" maxLength="15"
												 width="134" size="13" height="20" name="txtRequestQty" runat="server">&nbsp;<BUTTON accessKey="h" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdHolding"
												class="InputButton" onclick="cmdHoldings_Click();" name="cmd" runat="server" value="...">H</BUTTON>&nbsp;<BUTTON accessKey="v" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdValuation"
												class="InputButton" onclick="cmdValuation_onclick();" name="cmd" runat="server" value="...">V</BUTTON></TD>
									                       <td colspan="2"><span id="NumerWords"></span></td>
										
									</TR>
									<tr>
										<td><asp:label id="lblQuantityPerCertficate" Width="160px" runat="server">Quantity Per Certificate</asp:label></td>
					</td>
					<td><INPUT style="WIDTH: 113px; HEIGHT: 20px" dir="rtl" id="txtQtyPerCertificate" class="InputText"
							maxLength="15" width="134" size="13" height="20" name="txtQtyPerCertificate" runat="server">
					</td>
                    <TD><INPUT style="WIDTH: 102px; HEIGHT: 20px" dir="rtl" id="txtCertificatesCount" class="InputText"
												maxLength="8" width="134" size="8" height="20" name="txtCertificatesCount" runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none">
					<TD><asp:label id="lblValuation" Width="102px" runat="server">Valuation</asp:label></TD>
					<TD colSpan="3"><INPUT style="WIDTH: 112px; DIRECTION: rtl; HEIGHT: 17px" id="txtValuation" class="InputText"
							disabled tabIndex="-1" value="0" readOnly size="13" name="txtValuation" runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none" id="BORej" runat="server">
					<TD>Rejected Reason</TD>
					<TD colSpan="3"><TEXTAREA style="WIDTH: 355px; HEIGHT: 32px" id="txtBORejReason" cols="42" name="txtBORejReason"
							runat="server">										</TEXTAREA></TD>
				</TR>
				<TR style="DISPLAY: none" id="DPMRej1" runat="server">
					<TD>Rejected Reason 1</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 354px; HEIGHT: 20px" id="txtDPMRejReason1" class="InputText" disabled size="53" name="txtDPMRejReason1" runat="server"></TD>
				</TR>
				<TR>
					<TD>Remarks</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 353px; HEIGHT: 20px" id="txtRemarks" class="InputText" maxLength="20"
							width="202" size="53" height="20" name="txtRemarks" runat="server"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>&nbsp;<INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnNextInstId" size="1" type="hidden" name="hdnNextInstId"
							runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRejectionCode" value="0" size="1" type="hidden"
							name="hdnRejectionCode" runat="server">&nbsp;<INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnHasWarnings" size="1" type="hidden" name="hdnHasWarnings"
							runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnSuppressWarnings" size="1" type="hidden"
							name="hdnSuppressWarnings" runat="server"></TD>
					<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled width="68" CHECKED type="checkbox" name="chkBillable"
							runat="server">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="chkFAX" disabled width="108" type="checkbox" name="chkFAX" runat="server">&nbsp;FAX 
						Indemnity</TD>
				</TR>
				<TR>
					<TD colSpan="4" align="right"></TD>
				</TR>
				<TR>
					<TD colSpan="4" align="right">
						<TABLE id="tblSearchFilter" border="1" cellSpacing="1" cellPadding="1" width="332">
							<TR>
								<TD align="right">Search Filter<INPUT onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px" id="txtSearchInstCategory"
										class="InputText" value="B" maxLength="1" width="137" size="1" height="20" name="txtSearchInstCategory" runat="server"><INPUT style="WIDTH: 31px; HEIGHT: 20px" id="txtSearchInstType" class="InputText" value="902"
										readOnly maxLength="3" width="137" size="1" height="20" name="txtSearchInstType" runat="server"><INPUT onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px" id="txtSearchBranchCode"
										class="inputtext" maxLength="3" width="137" height="20" name="txtSearchInstType" runat="server"><INPUT onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px" id="txtSearchInstIdNumeric"
										class="inputtext" maxLength="7" name="Text2" runat="server"></TD>
							</TR>
						</TABLE>
				<TR>
				<tr>
					<td width="100%" colSpan="4" align="right"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdSetRejectionReason" class="inputButton"
							onclick="return cmdSetRejectionReason_onclick();" value="Set Reason" type="button" name="cmdSetRejectionReason" runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdCancel" class="inputButton" onclick=" return CancelInst();"
							value="Cancel" type="submit" name="cmdCancel" runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdReject" class="inputButton" onclick=" return RejectInst();"
							value="Reject" type="submit" name="cmdReject" runat="server"><INPUT accessKey="x" style="WIDTH: 80px; HEIGHT: 20px" id="cmdRelease" class="inputbutton"
							onclick="return ReleaseInst();" value="Release" type="submit" name="cmdRelease" runat="server"><INPUT accessKey="e" style="WIDTH: 80px; HEIGHT: 20px" id="cmdPrev" class="inputbutton"
							onclick="cmdPrev_Click();" value="Prev" type="submit" name="cmdPrev" runat="server"><INPUT accessKey="x" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNext" class="inputbutton"
							onclick="cmdNext_Click();" value="Next" type="submit" name="cmdNext" runat="server"><asp:button accessKey="r" id="cmdReloadValues" Width="80px" runat="server" Height="20px" Visible="False"
							BorderStyle="Groove" Text="Reset" CssClass="inputButton"></asp:button><INPUT accessKey="n" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNew" class="InputButton"
							onclick="ClearNewDetails();" value="New" type="submit" name="cmdNew" runat="server"><INPUT accessKey="s" style="WIDTH: 80px; HEIGHT: 20px" id="cmdOnlySave" class="InputButton"
							onclick="return ValidateInputForm();" value="Save" type="submit" name="cmdOnlySave" runat="server"><INPUT accessKey="w" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveNew" class="InputButton"
							onclick="return ValidateInputForm();" value="Save &amp; New" type="submit" name="cmdSaveNew" runat="server"><INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
							onclick="return (ValidateInputForm())" value="Confirm" type="submit" name="cmdConfirm" runat="server"><INPUT accessKey="p" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveCopy" class="InputButton"
							onclick="return ValidateInputForm();" value="Save &amp; Copy" type="submit" name="cmdSaveCopy" runat="server"><BUTTON accessKey="c" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
							onclick="ClearDetails();" runat="server">Clear</BUTTON><asp:button accessKey="b" id="cmdBack" Width="80px" runat="server" Height="20px" Visible="False"
							BorderStyle="Groove" Text="Back" CssClass="inputButton"></asp:button>
						<INPUT accessKey="s" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveDefaultValues" class="inputbutton"
							onclick="getDefaultValues(document.all);" value="Set" type="button" name="cmdSaveDefaultValues"
							runat="server"></td>
				</tr>
			</TABLE></FORM></TD></TR>
			<TR>
				<td vAlign="top" colSpan="4">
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
				</td>
			</TR></TBODY></TABLE></DIV>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Messages</u></span>
		</div>
		<div style="Z-INDEX: 103; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			id="divErrors" runat="server"></SPAN></div>
	</BODY>
</HTML>
