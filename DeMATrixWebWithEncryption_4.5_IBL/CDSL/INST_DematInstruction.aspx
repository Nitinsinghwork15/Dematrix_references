<%@ Page language="c#" Codebehind="INST_DematInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_DematInstruction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DematInstruction</title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../cdsl/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../cdsl/css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="../cdsl/css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var remarkRequiredFlag ;
		
		function EnableDisable()
		{
	
		
		if(document.all("optQuantity").checked)
		{
			document.all("txtRequestQty").readOnly = false;
			document.all("lblRequestQty").innerText = "Requested Qty";		
			
		}
		else if(document.all("optAllUnits").checked)
		{
	
			document.all("txtRequestQty").value="";
			document.all("txtRequestQty").readOnly = true;
			document.all("txtRequestQty").value=0;
			document.all("lblRequestQty").innerText = "Requested Qty";			
			
		}
		else
		{
		
			document.all("txtRequestQty").readOnly = false;
			document.all("lblRequestQty").innerText = "Amount";
			
		}
	}
	
		function optFreeBal_onClick()
		{
			//document.all("txtLockReleaseDt").value = "dd/mm/yyyy";
			document.all("txtDate").value = "dd/mm/yyyy";
			
			//document.all("lstLockReason").value = "0" ;
			document.all("lstLockReason").disabled = true;
			//document.all("txtLockReleaseDt").disabled = true;
			document.all("txtDate").disabled = true;
			document.all("LockInDtls").style.display = "none";
			
		}
		function optLockinBal_onClick()
		{
			if(document.all("optLockinBal").disabled ==false)
			{ 
				document.all("lstLockReason").disabled = false;
				//document.all("txtLockReleaseDt").disabled = false;
				document.all("txtDate").disabled = false;
				document.all("LockInDtls").style.display = "inline";
			}
			//document.all("txtDate").value = "dd/mm/yyyy";
			
		}
		function getScannedSlipInputs()
		{
			var instCode;
			instCode="A";
			
			var retStr = instCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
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
				//return true;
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
		var instCode="A";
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
	
		function visibleCertAdd(mode)
		{
			var eleCertificateDetails = document.all("cmdCertificateDetails")
			eleCertificateDetails.style.display	= mode
		}
		function toggleTblCertDetail()
		{	
			
			var eleTrCertDetails = document.all("trCertDetails")
			if (eleTrCertDetails.style.display == "none")
			{
				eleTrCertDetails.style.display = "block";
				document.all("trCertDetails").style.display = "inline"
			}
			else
			{
				eleTrCertDetails.style.display = "none";
				document.all("trCertDetails").style.display = "none"
			}
			visibleCertAdd(eleTrCertDetails.style.display);
			return;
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
		var InstCode="A";
		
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
		var InstCode="A";
		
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
	    
		/*
		//alert("hdnHasWarnings: "+document.all("hdnHasWarnings").value);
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
					var InstCode="A";
					
					var sInstId="";
					sInstId = InstId+'$'+ClientTimeStamp;
					
					var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
					//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
					var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
					alert("sURL:"+sURL);
			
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
		}	// end of If(document.all("hdnHasWarnings").value == "Y")
		else
		{
		*/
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
			var InstCode="A";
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
	  //} //end of ELSE
	}
	/*
	function ReleaseInst()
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
			var InstCode="A";
			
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
	*/	
		
	/*	function ReleaseInst()
		{
			
		var instid =  document.all("txtInstId").value;
		var last_mod = document.all("hdnLastModifiedOn").value;		
		ReleaseInstruction(instcode,instid,last_mod);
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
			var Quantity = document.all("txtRequestQty").value;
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
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtClientId" 
					|| e.name == "txtNoOfCertificates" 
					|| e.name == "txtFromDNR"
					|| e.name == "txtToDNR"
					|| e.name == "txtSlipNo"
					|| e.name == "txtSlipSrNo"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtBusinessDate"
						|| e.name == "txtRejectionAccepDate"
                        || e.name == "txtDate"
                        || e.name == "txtDispatchDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtSlipSeries"
						 || e.name == "txtFolioNumber"
						 || e.name == "txtFolioNo"
						 || e.name == "txtCertNo"
                    || e.name == "txtRBIReferenceNo"
                    || e.name == "txtDispatchDt"
						) 
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else if (e.name == "txtISINNo") 
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
				}
				else if (e.name == "txtRequestQty"
						|| e.name == "txtQty")

				{
				    e.onkeypress = new Function("eventHandler('QUANTITY')");
				    e.onkeyup = new Function("NumberstoWords('txtRequestQty','NumerWords');");
				}
				else if (e.name == "txtRemarks") 
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			NumberstoWords('txtRequestQty', 'NumerWords');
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
			oArg.InstType = 'A';
			retVal = window.showModalDialog("FrameInwardSlipsHelpList.htm",oArg); 
			if (retVal != null)
			{
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  =  retVal.SlipSeries + retVal.SlipNo;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				document.all("txtSlipNo").value=retVal.SlipNo;
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				//alert("FaxIndemnity: "+retVal.FaxIndemnity);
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
			var oArg = new Object();
			//oArg.AcctType="ALL";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				if(retVal.FaxIndemnity=="N")
					document.all("chkFAX").checked=false;
				else
					document.all("chkFAX").checked=true;
			}
			return;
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
				/*		
				document.all("frmClientSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
				document.all("frmPOASignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
				*/
				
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
		
		
		function CertOnChange()
		{
			var ctrl = event.srcElement;
			var parentrow = ctrl.parentElement.parentElement;
			parentrow.all("txtCertificateNoTo").value = parentrow.all("txtCertificateNo").value;
		}
		
		function ValidateCert()
		{

debugger;
			var ctrl = event.srcElement;
			var parentrow = ctrl.parentElement.parentElement;
			var certSrc = parentrow.all("txtCertificateNo").value ;
			var certNo = document.all("txtNoOfCertificates").value;
			var certDest = parentrow.all("txtCertificateNoTo").value;
			var certquant = (((1 * certDest) - (1 * certSrc)) + 1);
			if(certNo < certquant)
			{
			alert("Certificate quantity not within Range");
			parentrow.all("txtCertificateNoTo").value = parentrow.all("txtCertificateNo").value;
			}
		}
		
		function ValidateDrn()
		{
			var ctrl = event.srcElement;
			var parentrow = ctrl.parentElement.parentElement;
			var drnSrc = 1 * parentrow.all("txtDnrFrom").value;
			var drnDest = parentrow.all("txtDnrTo").value;
			var quant = 1 * parentrow.all("txtQuantity").value;
			if(quant < (((1 * drnDest) - (1 * drnSrc)) + 1))
			{
			alert("DRN quantity does not match Quantity");
			parentrow.all("txtDnrTo").value =  drnSrc + quant -1;	
			}					
		}
		
		function DrnOnChange()
		{
			
			var ctrl = event.srcElement;
			var parentrow = ctrl.parentElement.parentElement;
			if(parentrow.all("txtQuantity").value.length !=0 && parentrow.all("txtQuantity").value !=0)
			{
			var drnfrom = 1 * parentrow.all("txtDnrFrom").value;
			var quant = 1 * parentrow.all("txtQuantity").value;
			parentrow.all("txtDnrTo").value =  drnfrom + quant -1;	
			}
			else
			{
			parentrow.all("txtDnrTo").value =parentrow.all("txtQuantity").value; 
			}
		}
		
function cmdSearchISIN_Onclick()  
		{

debugger;
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
		     retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{
                document.all("txtISINNo").value = retVal.Isin;
                document.all("txtISINShortName").value = retVal.IsinShortName;
                document.all("hdnCIFCode").value = retVal.CFI_CODE;

                if (retVal.CFI_CODE == 2) {
                    document.getElementById("cmdCertificateDetails").disabled = true;
                    document.getElementById("txtNoOfCertificates").disabled = true;
                    return false;
                }
                else {
                    document.getElementById("cmdCertificateDetails").disabled = false;
                    document.getElementById("txtNoOfCertificates").disabled = false;

                }
			}
			return;
		}
		
		
		function cmdRemoveCertificate_onClick(targetRow)
		{
			oTable = document.all("tblCertDetails");				
			oTable.deleteRow(targetRow.rowIndex);
			SrNo = document.getElementsByName("txtSrNo");
			for (i=0; i < SrNo.length; i++)
			{
				SrNo[i].value = i * 1 + 1;
			}
		}
	
		function cmdCertificateDetails_OnClick()
        {
            if (document.all("txtISINNo").value == "") {
                alert("Please select ISIN");
                return;
            }

				var oTable;
				var newRow;
				var newCell;
				var curr_row;
				var SrNo;
				var row_nos;
				var sTmp;
				var i;
				
				oTable = document.all("tblCertDetails");				
				curr_row = oTable.rows.length;
				curr_row = curr_row * 1;
				row_nos = 0 * 1;
				sTmp = document.all("txtNoOfCertificates").value;
				SrNo = document.getElementsByName("txtSrNo");
				for (i=0; i < SrNo.length; i++)
				{
					SrNo[i].value = i * 1 + 1;
					row_nos = SrNo[i].value * 1
					
				}
            row_nos = row_nos * 1 + 1;
            //Addded by chandni
			/*	if (sTmp.length == 0)
				{
					alert("Cannot add cerficate details, No of Certificates not defined.");
					return false;
				}
				if (curr_row * 1  > document.all("txtNoOfCertificates").value )
				{	
					alert("Cannot add more than " + document.all("txtNoOfCertificates").value + " certificates");
					return false;
				}*/
				newRow = oTable.insertRow();
				var id = newRow.uniqueID ;
				newRow.id = id
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class = 'inputText' id='txtSrNo' name= 'txtSrNo' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='9' value = " + row_nos * 1 + " readonly = 'true' size='9'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtCertificateNo' onchange='CertOnChange();' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='12' size='11' name='txtCertNo'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtCertificateNoTo' onchange='ValidateCert();' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='12' size='11' name='txtCertNoTo'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtFolioNo' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='12' size='11' name='txtFolioNo'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtQuantity' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='15' size='11' name='txtQty'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtDnrFrom' onchange='DrnOnChange();' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='12' size='11' name='txtFromDNR'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtDnrTo' onchange='ValidateDrn();' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='12' size='11' name='txtToDNR'>"
                newCell = newRow.insertCell();	
                document.all("hdnRowid").value = id;
				newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveCertificate' style='WIDTH: 15px; HEIGHT: 18px' tabIndex='17' onclick='cmdRemoveCertificate_onClick("+id+")' type='button' value='-' name='cmdRemoveCertificate'>" ;	
		}

		function validateForm()  //byp
		{	



             
          //if ((window.retVal.CFI_CODE != null || window.retVal.CFI_CODE !=0) || (window.retVal.CFI_CODE != 2 || window.Securitytypecode != "1")) 

           //if(window.Securitytypecode == "1")
          {                  


			var CertSOA = document.all("optCertLetter_M").checked ? "SOA" : "Certificate";
			
			var sErrors="";
			//Slip SERIES 
			var sSlipSeries = document.all("txtSlipSeries").value.toString();
			//if(sSlipSeries.length == 0)
			//	sErrors = sErrors  +"<LI>" + "Slip Series not specified";
			//Slip No
			var sSlipNo = document.all("txtSlipNo").value.toString();
			if(sSlipNo.length == 0)
				sErrors = sErrors  +"<LI>" + "Slip No not specified";
			//Client ID
			var sClientId = document.all("txtClientId").value.toString();
			if(sClientId.length == 0)
				sErrors = sErrors  +"<LI>" + "Client ID not specified";			
			//ISIN
			var sISIN = document.all("txtISINNo").value.toString();
			if(sISIN.length == 0)
				sErrors = sErrors  +"<LI>" + "ISIN not specified";
				
			if(document.all("optLockinBal").checked == true)
			{
				if(document.all("lstLockReason").value == "0")
				{
					sErrors = sErrors +"<LI>" + "Please Select Lock Reason";
				}
				var sLockReleaseDate ;
				//sLockReleaseDate = document.all("txtLockReleaseDt").value ;						
				sLockReleaseDate = document.all("txtDate").value ;						
				
				if(sLockReleaseDate  == "dd/mm/yyyy" || sLockReleaseDate =="") 
				sErrors = sErrors +"<LI>" + "Required Lock Release Date";
				else if (!isDate(sLockReleaseDate))
				sErrors = sErrors +"<LI>" + "Lock Release Date incorrect format ";		
				else 
				{
					var EDate = document.all("txtBusinessDate").value ;
					if (!compareDates(EDate,sLockReleaseDate))				
					{
						sErrors = sErrors +"<LI>" + "LockRelease Date must be greater than Business Date";							
					}
					/*
					if(BDate == sLockReleaseDate)
					{
						sErrors = sErrors +"<LI>" + "LockRelease Date must be greater than Execution Date ";							
					}
					*/
				}
			}
			
			
            //circular mayur
                var sDispatchDate;
                //sLockReleaseDate = document.all("txtLockReleaseDt").value ;						
                sDispatchDate = document.all("txtDispatchDate").value;
                if (sDispatchDate == "dd/mm/yyyy" || sDispatchDate == "")
                    sErrors = sErrors + "<LI>" + "Required Dispatch Date";
                else if (!isDate(sDispatchDate))
                    sErrors = sErrors + "<LI>" + "Dispatch Date is in Incorrect format ";
                else
                     {
                       var EDate = document.all("txtBusinessDate").value;
                      if (!compareDates(EDate, sDispatchDate)) {
                         sErrors = sErrors + "<LI>" + "Dispatch Date must be greater than Business Date";
                     }
 
                      }

		if(document.all("txtRequestQty").value.length==0)
				sErrors = sErrors +"<LI>" + "Quantity not specified";
		else
		{
			var qty = 0;	
			qty = document.all("txtRequestQty").value;
			qty = qty * 1; 
			if (qty == 0)
			{
				if (document.all("optAllUnits").checked!=true)
				sErrors = sErrors +"<LI>" + "Quantity cannot be zero";
			}	
			if(!ValidateQuantity(document.all("txtRequestQty").value))
			{
				return false;
			}
		}
				 
		if(document.all("txtNoOfCertificates").value.length==0 && !document.all("optCertLetter_L").checked)
				sErrors = sErrors +"<LI>" + "No of " + CertSOA + " not specified";		
			
		if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
		{
		 
			var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
			if(RetVal==false)
				return false;
		}	
		if (remarkRequiredFlag== "Y" && document.all("txtRemarks").value=="")				
				document.all("txtRemarks").value = document.all("txtSlipSeries").value +  document.all("txtSlipNo").value;
		

			//Request Quantity
		if(document.all("txtNoOfCertificates").value.length != 0
			&& document.all("txtRequestQty").value.length != 0)
		{
			var qty = document.all("txtRequestQty").value * 1;
			var CertQty = document.all("txtNoOfCertificates").value * 1;
			//if (CertQty <= 0)
			//{
				//sErrors = sErrors +"<LI>" + "No of " + CertSOA + " should be greater than 0";							
			//}
			if(CertQty > 1 && document.all("optCertLetter_L").checked==true)
			{
				sErrors = sErrors +"<LI>" + "No of Certificate cannot be greater than 1 for Letter";							
			}
			if (qty <= 0)
			{
				if(document.all("optAllUnits").checked!=true)
				sErrors = sErrors +"<LI>" + "No of Requested Quantity should be greater than 0";							
			}				
			if (CertQty > 0 && qty > 0)
			{	
				if(CertQty > qty)
				{
					sErrors = sErrors +"<LI>" + "No of " + CertSOA + " should not be greater than requested quantity.";		
				}
			}	
		}
			
		if(document.all("txtFolioNumber").value.trim().length==0 && document.all("optCertLetter_M").checked)
				sErrors = sErrors +"<LI>" + "Folio Number not specified";
			
								
			//Certificate Detail validations
			var oTable;
			var oRow;
			var cur_row; 
			var cur_cell;
			var CertNo;
			var FolioNo;
			var Qty;
			var DnrFrom;
			var DnrTo;
			oTable = document.all("tblCertDetails");				
			curr_row = oTable.rows.length;
			CertNo = document.getElementsByName("txtCertNo");
			FolioNo = document.getElementsByName("txtFolioNo");
			Qty = document.getElementsByName("txtQty");
			DnrFrom = document.getElementsByName("txtFromDNR");
			DnrTo = document.getElementsByName("txtToDNR");
			//Certificate no and details
			/*if((curr_row * 1) -1 != document.all("txtNoOfCertificates").value * 1 && document.all("optCertLetter_C").checked==true)
			{
				sErrors = sErrors +"<LI>" + "Certficate Details not same as No Of Certificates ";
			}
			//
			if (CertNo.length > 0)
			{
				if (document.all("txtNoOfCertificates").value  != CertNo.length)
				{
					sErrors = sErrors +"<LI>" + "Certificate Detail and Certificate No mismatch " ;
				}
			}*/

            if (document.all('hdnsecuritytypecode').value == "1" && (document.all("hdnRowid").value == "" || document.all("hdnRowid").value != ""))
                {
                    if (!document.body.contains(document.getElementById('txtCertNo'))) {
                        sErrors = sErrors + "<LI>" + "Certificate No is mandatory for ISIN : " +document.all("txtISINNo").value;
                        }
                        //FolioNo
                    if (!document.body.contains(document.getElementById('txtFolioNo'))) {
                        sErrors = sErrors + "<LI>" + "Folio No is mandatory for ISIN : " +document.all("txtISINNo").value;
                        }
                        //Quantity
                    if (!document.body.contains(document.getElementById('txtQty')))  {
                        sErrors = sErrors + "<LI>" + "Quantity is mandatory for ISIN : "+document.all("txtISINNo").value;
                        }
                        //DNR From
                    if (!document.body.contains(document.getElementById('txtFromDNR')))  {
                        sErrors = sErrors + "<LI>" + "DNR is mandatory for ISIN : "+document.all("txtISINNo").value;
                        }
                   
               }   

			//Certificate No
			for (var i=0; i < CertNo.length; i++)
			{
				if (CertNo[i].value == "")
					sErrors = sErrors +"<LI>" + "Enter Certificate No for Sr No " + (i+1);					
			}		
			//FolioNo
			for (var i=0; i < FolioNo.length; i++)
			{
				if (FolioNo[i].value == "")
					sErrors = sErrors +"<LI>" + "Enter Folio No for Sr No " + (i+1);			
			}
			//Quantity
			for (var i=0; i < Qty.length; i++)
			{
				if (Qty[i].value == "" || Qty[i].value=="0" )
					sErrors = sErrors +"<LI>" + "Enter Quantity for Sr No " + (i+1);			
			}	
			//DNR From
			for (var i=0; i < DnrFrom.length; i++)
			{
				if (DnrFrom[i].value == "")
					sErrors = sErrors +"<LI>" + "Enter DNR From No. for Sr No " + (i+1);			
			}	
			//DNR To
			for (var i=0; i < DnrTo.length; i++)
			{
				if (DnrTo[i].value == "")
					sErrors = sErrors +"<LI>" + "Enter DNR To No. for Sr No " + (i+1);			
			}		
			//Check for the range of NDr From and To
			for (var i=0; i < DnrFrom.length; i++)
			{
				if (DnrFrom[i].value * 1 > DnrTo[i].value * 1)
					sErrors = sErrors +"<LI>" + "DNR From cannot be greater than DNR To " + (i+1);
			}
          
					
			if(Qty.length!=0)
			{
				var TotalCertQty;
				TotalCertQty=0;
				
				for (var i=0; i < Qty.length; i++)
				{
					if (Qty[i].value != "")
						TotalCertQty = TotalCertQty + (Qty[i].value * 1)
				}	
				if(TotalCertQty != document.all("txtRequestQty").value * 1 )
				{
					sErrors = sErrors +"<LI>" + "Certficate quantity does not match with Requested Qty. ";
				}
			}
			
			
			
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
}//byp
		function body_onload()
		{
			addhandlers(document.all);
			InitializeMenuArea();	
			document.all("optAmount").visible=false;

			if(document.all("optLockinBal").checked == true)
			{
				optLockinBal_onClick();
			}
			else
			{
				optFreeBal_onClick();
			}
			
			if(document.all("optCertLetter_C").checked==true)
				allowCertDtls('C');
			if(document.all("optCertLetter_L").checked==true)
				allowCertDtls('L');
			if(document.all("optCertLetter_M").checked==true)
				allowCertDtls('M');

			try
			{
				document.all("cmdPrev").style.display =document.all("cmdNext").style.display;
			}
			catch(e)
			{
				document.all("cmdPrev").style.display = "none";		
			}
			try{
			document.all("hdnRejectionCode").value == "0"
			}catch(e){}

			if(document.all("cmdSaveCopy")!=null)
			{
				if(document.all("cmdSaveCopy").value!="Update")
				{
					document.all("cmdSaveCopy").accessKey="p";
				}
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
			try
			{
				document.all("tblSearchFilter").style.display =document.all("cmdNext").style.display;
				try
				{
					var instid =  document.all("txtInstId").value;
					//alert("Branch Code is: "+instid.substring(4,7));
					document.all("txtSearchBranchCode").value = instid.substring(4,7);
					
				}
				catch(e)
				{}
			}
			catch(e)
			{
				document.all("tblSearchFilter").style.display = "none";		
			}	
			
			//document.all("LockInDtls").style.display = "none";
		}

		
		function getSignatureClientId()
		{
			return document.all("txtClientDpId").value + document.all("txtClientId").value;
		}
		function allowCertDtls(sLetterCert)
		{
			if (sLetterCert=="C")
			{
				document.all("cmdCertificateDetails").disabled = false;
				document.all("txtNoOfCertificates").readOnly = false;
			}
			else
			{
				document.all("txtNoOfCertificates").readOnly = true;
				document.all("cmdCertificateDetails").disabled = true;
				oTable = document.all("tblCertDetails");				
				for (i=oTable.rows.length-1; i >= 1; --i)
					oTable.deleteRow(i);	
			}
		
			if (sLetterCert=="M")
			{
				document.all("trCertSOA").innerText = "No of SOA";
				document.all("trFolioNumber").style.display = "inline";
				document.all("txtNoOfCertificates").readOnly = false;
				document.all("txtSlipSrNo").readOnly = false;
				document.all("optQuantity").disabled=false;
				document.all("optAllUnits").disabled=false;
				//document.all("optAmount").disabled=false;
				//document.all("txtSlipSerialNo").readOnly = false;	
				EnableDisable();
				
			}
			else
			{
				document.all("optQuantity").checked=true;
				document.all("optQuantity").disabled=true;
				document.all("optAllUnits").disabled=true;
				document.all("optAmount").disabled=true;
				//document.all("txtSlipSerialNo").readOnly = true;
				document.all("txtRequestQty").readOnly = false;
				document.all("trCertSOA").innerText = "No of Certificates";
				document.all("txtFolioNumber").value = "";
				document.all("trFolioNumber").style.display = "none";
				if (sLetterCert=="L")
				{
					document.all("txtNoOfCertificates").value = "1";
				}
				document.all("txtSlipSrNo").readOnly = true;
			}
		}
		
		function ClearDetails()
		{
			var oTable;
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtNoOfCertificates").value="";
			document.all("txtNoOfCertificates").readOnly = false;
			document.all("txtRequestQty").value="";
			document.all("txtRemarks").value="";
			document.all("optCertLetter_C").checked = "true";
			document.all("cmdCertificateDetails").disabled = false;
			document.all("txtNoOfCertificates").readOnly = false;
			document.all("txtFolioNumber").value="";
		
			document.all("txtSlipSeries").value="";
			document.all("txtSlipNo").value="";
			document.all("txtSlipSrNo").value="1";
			document.all("txtClientId").value="";
			try{document.all("txtInstId").value="";}
			catch(e){}
			document.all("txtClientName").value="";
			document.all("txtSecondHolderName").value="";
			document.all("txtThirdHolderName").value="";
			oTable = document.all("tblCertDetails");				
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("txtEntryBy").value="";
			document.all("txtAuthoBy").value="";
			document.all("txtAuthoBy2").value="";
			document.all("txtLastModifiedBy").value="";
			document.all("txtRBIReferenceNo").value="";
			document.all("NumerWords").innerText = "";
			for (i=oTable.rows.length-1; i >= 1; --i)
				oTable.deleteRow(i);	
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
            GET_DECRIPTION_FOR_CODE('DEMAT', 'ISIN', document.all("txtISINNo").value, 'txtISINShortName');
            //Added by chandni
            GET_DECRIPTION_FOR_CODE('DEMAT', 'ISINSECURITYTYPECODE', document.all('txtISINNo').value, 'hdnsecuritytypecode');
            var Securitytypecode = document.all('hdnsecuritytypecode').value;
           

           
           
            if (Securitytypecode == "1" || Securitytypecode == "01") 
              {
               // cmdRemoveCertificate_onClick(document.all("hdnRowid").value);
                //if (document.all("hdnRowid").value!="")
                
                cmdCertificateDetails_OnClick();
                toggleTblCertDetailForISISN("show");
                document.all("cmdCertificateDetails").style.display = "inline";
            }
            //End
            }
             function toggleTblCertDetailForISISN(mode) {
                if (document.all("optCertLetter_M").checked)
                    return;
                if (document.all("optCertLetter_L").checked)
                    return;

                var eleTrCertDetails = document.all("trCertDetails")
                if (mode== "show")
                    eleTrCertDetails.style.display = "block";
                else
                    eleTrCertDetails.style.display = "none";
                // added on 24-feb

                // added on 24-feb
                //document.all("cmdCertificateDetails").focus();
                //end
                return;
            }
		function txtSlipNo_OnChange()		
		{
			document.all('txtClientId').value = '';
			document.all('txtClientName').value = '';
			document.all('txtSecondHolderName').value = '';
			document.all('txtThirdHolderName').value = '';
			
			if(document.all('txtSlipNo').value != '')
			{
				var ValueCSV='A'+','+document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value;
				GET_DECRIPTION_FOR_CODE('DEMAT','INWARDSLIPS',ValueCSV,'txtClientId,txtClientName,txtSecondHolderName,txtThirdHolderName,null,txtSlipSrNo');
			}
		}
		function trCertDetails_onClick()
		{
			document.all("trCertDetails").style.display = "inline";
		}

		</script>
	    <style type="text/css">
            .auto-style1 {
                width: 279px;
            }
            .auto-style2 {
                cursor: hand;
                width: 279px;
            }
        </style>
	</HEAD>
	<body tabIndex="-1" onload="body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 98%; VISIBILITY: visible; TOP: 10px; LEFT: 40px"><input id="hdnHelpFileName" type="hidden" value="..\cdsl\help\1033\INST_DematEntry.htm"
				name="hdnHelpFileName">
			<table>
				<tr>
					<td>
						<DIV id="lblTitle" style="WIDTH: 344px; DISPLAY: inline" align="left" ms_positioning="FlowLayout"
							runat="server"><STRONG>Demat Instruction</STRONG></DIV>
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" Width="476px" ForeColor="#C00000"></asp:label></td>
				</tr>
			</table>
			<TABLE width="95%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TR>
									<TD class="auto-style1"></TD>
									<TD><INPUT id="hdnSuppressWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnSuppressWarnings" runat="server"><INPUT id="hdnWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" value="FALSE"
											name="hdnWarnings" runat="server"></TD>
									<TD style="WIDTH: 250px" colspan="2"><span id="pnlInstId" runat="server">Inst Id  &nbsp;&nbsp;<INPUT class="InputText" id="txtInstId" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="14" size="7" name="txtInstId" runat="server"></span></TD>
									
								</TR>
								<tr>
									<td class="auto-style1">Type</td>
									<TD style="WIDTH: 453px"><INPUT id="optCertLetter_C" style="WIDTH: 20px; HEIGHT: 20px" onclick="allowCertDtls('C');"
											tabIndex="-1" type="radio" CHECKED value="C" name="optCertLatter" runat="server">Certificate
										<INPUT id="optCertLetter_L" style="WIDTH: 20px; HEIGHT: 20px" onclick="allowCertDtls('L');"
											tabIndex="-1" type="radio" value="L" name="optCertLatter" runat="server">Letter
										<INPUT id="optCertLetter_M" style="WIDTH: 20px; HEIGHT: 20px" onclick="allowCertDtls('M');"
											tabIndex="-1" type="radio" value="M" name="optCertLatter" runat="server">Statement 
										of Accounts(MF)
									</TD>
									<td>Business Date </td>
                                    <td><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="10" size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server" disabled></td>
								</tr>
								<tr>
									<td class="auto-style1">
										<P>Slip Number</P>
									</td>
									<td><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" onchange="txtSlipNo_OnChange();" size="5" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="1"
											maxLength="16" onchange="txtSlipNo_OnChange()" size="16" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
											tabIndex="1" name="cmdSearchSlipNo" runat="server" value="Save">...</BUTTON>&nbsp;&nbsp;</td>
									<td style="WIDTH: 170px">Inst&nbsp;Sr No</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 82px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="5" size="8" value="1" name="txtSlipSrNo" runat="server"></td>
								</tr>
								<TR id="InstrDtls" runat="server">
									<TD class="auto-style1">
										<DIV id="lblInstructionNo" style="WIDTH: 84px; DISPLAY: inline; HEIGHT: 14px" ms_positioning="FlowLayout"
											runat="server">Instruction No</DIV>
									</TD>
									<TD style="WIDTH: 355px"><INPUT class="Inputtext" id="txtInstructionNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="7" name="txtInstructionNo" runat="server"></TD>
									<TD style="WIDTH: 170px">
										<DIV id="lblInstStatus" style="WIDTH: 104px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout"
											runat="server">Inst Status</DIV>
									</TD>
									<TD><INPUT class="InputText" id="txtInstStatus" style="WIDTH: 164px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="50" size="22" name="txtInstStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD class="auto-style1">Client Id&nbsp;</TD>
									<TD style="WIDTH: 355px"><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtClientDPID" runat="server" Width="137"
											Height="20"><INPUT class="InputText" id="txtClientId" onblur="addZerosToLeft(this)" style="WIDTH: 75px; HEIGHT: 20px"
											tabIndex="2" maxLength="8" onchange="txtClientId_onChange()" size="7" name="txtClientId" runat="server"
											Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
											tabIndex="2" runat="server" value="Save">...</BUTTON></TD>
                                    <TD>Client name</TD>
									<TD ><INPUT class="InputText" id="txtClientName" style="WIDTH: 281px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="0" size="41" name="txtClientName" runat="server" Width="271" Height="20"></TD>
									
								</TR>
								<TR>
									<td class="auto-style1"></td>
                                    <TD></TD>
									<td>Second holder name</td>
									<TD><INPUT class="InputText" id="txtSecondHolderName" style="WIDTH: 281px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="34" name="txtSecondHolderName" runat="server" Width="271" Height="20"></TD>
								
								</TR>
								<TR>
									
									<TD class="auto-style1"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
											runat="server"></TD>
                                    	<TD></TD>
                                      <TD>Third  holder name</TD>
									<TD><INPUT class="InputText" id="txtThirdHolderName" style="WIDTH: 281px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="34" name="txtThirdHolderName" runat="server" Width="271" Height="20" Enabled="False"></TD>
								
								</TR>
								<TR>
									<TD class="auto-style1">ISIN</TD>
									<TD style="WIDTH: 355px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="3"
											maxLength="12" onchange="txtISINNo_onChange()" name="txtISINNo" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											tabIndex="3" name="cmd" runat="server" value="...">...</BUTTON>
                                          <INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnsecuritytypecode" size="100" type="hidden" name="hdnsecuritytypecode"
            							runat="server">
                                    <INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnRowid" size="100" type="hidden" name="hdnRowid"
						            	runat="server">
                                     <INPUT id="hdnCIFCode"  type="hidden" size="1" name="cifcode"
							runat="server">
									</TD>
                                    
                                    
                                    <TD>ISIN Short Name</TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 281px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="34" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
									
								</TR>
								<tr>
									<td class="auto-style1"></td>
									<TD><INPUT id="optQuantity" onclick="EnableDisable();" type="radio" CHECKED value="optQuantity"
											name="Quantity" runat="server">Quantity <INPUT id="optAllUnits" onclick="EnableDisable();" type="radio" value="optAllUnits" name="Quantity"
											runat="server">All Units <INPUT id="optAmount" disabled onclick="EnableDisable();" type="radio" value="optAmount"
											name="Quantity" runat="server">Amount</TD>
									<td>Document Type</td>
									<td><SELECT id="lstDocumentType" style="WIDTH: 281px" tabIndex="9" name="lstDocumentType" runat="server">
										</SELECT></td>
								</tr>
								<TR>
									<TD class="auto-style1"><asp:label id="lblRequestQty" Runat="server">Requested Qty</asp:label></TD>
									<TD style="WIDTH: 355px"><INPUT class="InputText" id="txtRequestQty" dir="rtl" style="WIDTH: 137px; HEIGHT: 20px"
											tabIndex="4" maxLength="15" size="17" name="txtRequestQty" runat="server" Width="134" Height="20">
										<INPUT class="InputButton" id="cmdValuation" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											onclick="cmdValuation_onclick();" tabIndex="5" type="button" value="V" name="cmdValuation"></BUTTON></TD>
									 <td colspan="2">  <span id="NumerWords"></span></td> 
								</TR>
                                <tr>
                                    <TD class="auto-style1">
										<DIV id="lblAcceptedQty" style="WIDTH: 94px; DISPLAY: inline; HEIGHT: 12px" ms_positioning="FlowLayout"
											runat="server">Accepted Qty</DIV>
									</TD>
									<TD><INPUT class="InputText" id="txtAcceptedQty" style="WIDTH: 120px; DIRECTION: rtl; HEIGHT: 20px"
											disabled tabIndex="-1" readOnly size="14" name="txtAcceptedQty" runat="server"></TD>



                                   <%--circular changes  mayur--%>
									
									<TD style="WIDTH: 170px">Dispatch&nbsp;Date</TD>
									<TD><INPUT class="inputtext" id="txtDispatchDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="10" maxLength="10"
											value="dd/mm/yyyy" name="txtDispatchDate" runat="server">&nbsp; </TD>


                                </tr>
								<TR id="QuantityDtls" runat="server">
									<TD class="auto-style1">
										<DIV id="lblRejQty" style="WIDTH: 81px; DISPLAY: inline; HEIGHT: 12px" ms_positioning="FlowLayout"
											runat="server">Rejected Qty</DIV>
									</TD>
									<TD style="WIDTH: 355px"><INPUT class="InputText" id="txtRejectedQty" style="WIDTH: 134px; DIRECTION: rtl; HEIGHT: 20px"
											disabled tabIndex="6" readOnly size="17" name="txtRejectedQty" runat="server"></TD>
									<TD style="WIDTH: 170px">
										<DIV id="lblPendingQty" style="WIDTH: 70px; DISPLAY: inline; HEIGHT: 15px" ms_positioning="FlowLayout"
											runat="server">Pending Qty</DIV>
									</TD>
									<TD><INPUT class="InputText" id="txtPendingQty" style="WIDTH: 120px; DIRECTION: rtl; HEIGHT: 20px"
											disabled tabIndex="-1" readOnly size="9" name="txtPendingQty" runat="server"></TD>
								</TR>
								<TR>
									<TD class="auto-style1">Balance Type</TD>
									<TD><INPUT id="optFreeBal" onclick="optFreeBal_onClick();" tabIndex="7" type="radio" CHECKED
											value="optFreeBal" name="optBalanceType" runat="server">&nbsp;Free &nbsp;<INPUT id="optLockinBal" onclick="optLockinBal_onClick();" tabIndex="8" type="radio" value="optLockinBal"
											name="optBalanceType" runat="server">&nbsp;Lockin</TD>
									<TD id="trCertSOA" style="WIDTH: 170px">No of Certificates
									</TD>
									<TD><INPUT class="InputText" id="txtNoOfCertificates" dir="rtl" style="HEIGHT: 20px" tabIndex="8"
											maxLength="5" size="8" name="txtNoOfCertificates" runat="server" Width="134" Height="20"></TD>
								</TR>
								<TR id="LockInDtls" runat="server">
									<TD class="auto-style1">Lockin Details Reason</TD>
									<TD><SELECT id="lstLockReason" style="WIDTH: 156px" tabIndex="9" name="lstLockReason" runat="server">
										</SELECT></TD>
									<TD style="WIDTH: 170px">Lockin Release&nbsp;Date</TD>
									<TD><INPUT class="inputtext" id="txtDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="10" maxLength="10"
											value="dd/mm/yyyy" name="txtDate" runat="server">&nbsp; <INPUT class="inputtext" id="txtLockReleaseDt" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											tabIndex="7" maxLength="10" value="dd/mm/yyyy" name="txtLockReleaseDt" runat="server"></TD>
								</TR>
								<TR id="trFolioNumber" style="DISPLAY: none">
									<TD class="auto-style1">
										<DIV id="Div1" style="WIDTH: 104px; DISPLAY: inline; HEIGHT: 13px" ms_positioning="FlowLayout">Folio 
											Number</DIV>
									</TD>
									<TD colSpan="4"><INPUT class="InputText" id="txtFolioNumber" dir="ltr" style="WIDTH: 150px; HEIGHT: 20px"
											tabIndex="7" maxLength="20" name="txtFolioNo" runat="server" Width="134" Height="20"></TD>
								</TR>
								<TR style="DISPLAY: none">
									<TD class="auto-style1">
										<DIV id="lblLockReason" style="WIDTH: 90px; DISPLAY: inline; HEIGHT: 10px" ms_positioning="FlowLayout"
											runat="server">Lock In reason</DIV>
									</TD>
									<TD style="WIDTH: 355px"><INPUT class="InputText" id="txtLockInReason" style="WIDTH: 159px; DIRECTION: rtl; HEIGHT: 20px"
											disabled tabIndex="-1" readOnly size="21" name="txtLockInReason" runat="server"></TD>
									<TD style="WIDTH: 170px">
										<DIV id="lblLockDate" style="WIDTH: 115px; DISPLAY: inline; HEIGHT: 14px" ms_positioning="FlowLayout"
											runat="server">Lock In reason date</DIV>
									</TD>
									<TD><INPUT class="InputText" id="txtLockInDate" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="12" size="9" name="txtLockInDate" runat="server"></TD>
								</TR>
								<TR id="RejAccpDate" style="DISPLAY: none" runat="server">
									<TD class="auto-style1">Recection Acceptance Date</TD>
									<TD id="TD1" style="WIDTH: 355px"><INPUT class="InputText" id="txtRejectionAccepDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="6"
											maxLength="10" value="dd/mm/yyyy" name="txtRejectionAccepDate" runat="server">&nbsp;
										<INPUT id="hdnIsRelodge" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnIsRelodge"
											runat="server"> <INPUT id="hdnRelodgeInstId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnRelodgeInstId"
											runat="server"></TD>
									<TD style="WIDTH: 170px"></TD>
									<TD></TD>
								</TR>
								<TR id="BORej" style="DISPLAY: none" runat="server">
									<TD class="auto-style1">Rejected Reason
									</TD>
									<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="7" name="txtBORejReason"
											cols="48" runat="server">										</TEXTAREA></TD>
									<TD></TD>
								</TR>
								<TR id="CDASRej1" style="DISPLAY: none" runat="server">
									<TD class="auto-style1">Rejected Reason 1
									</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtCDASRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled
											tabIndex="-1" name="txtCDASRejReason1" runat="server"></TD>
									<TD></TD>
								</TR>
								<TR id="CDASRej2" style="DISPLAY: none" runat="server">
									<TD class="auto-style1">Rejected Reason 2</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtCDASRejReason2" style="WIDTH: 402px; HEIGHT: 20px" disabled
											tabIndex="-1" name="txtCDASRejReason2" runat="server"></TD>
									<TD></TD>
								</TR>
								<TR id="CDASRej3" style="DISPLAY: none" runat="server">
									<TD class="auto-style1">Rejected Reason 3&nbsp;</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtCDASRejReason3" style="WIDTH: 402px; HEIGHT: 20px" disabled
											tabIndex="-1" name="txtCDASRejReason3" runat="server"></TD>
									<TD></TD>
								</TR>
								<TR id="CDASRej4" style="DISPLAY: none" runat="server">
									<TD class="auto-style1">Rejected Reason 4</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtCDASRejReason4" style="WIDTH: 402px; HEIGHT: 20px" disabled
											tabIndex="-1" name="txtCDASRejReason4" runat="server"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD class="auto-style1">RBI Reference No</TD>
									<TD colSpan="3"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtRBIReferenceNo" class="InputText" tabIndex="9"
											name="txtRBIReferenceNo" runat="server" maxLength="30"></TD>
								</TR>
								<TR>
									<TD class="auto-style1">Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 402px; HEIGHT: 20px" tabIndex="10"
											maxLength="20" size="61" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD onkeypress="toggleTblCertDetail()" style="BACKGROUND-COLOR: #d0d5d0; FONT-WEIGHT: bold"
										onclick="toggleTblCertDetail()" class="auto-style2"><U tabIndex="15">Certificate Details</U></TD>
									<td><INPUT style="DISPLAY: none" class="InputButton"  id="cmdCertificateDetails" onclick="cmdCertificateDetails_OnClick(),addhandlers(document.all);"
											tabIndex="15" type="button" value="+" name="cmdCertificateDetails" runat="server"></td>
									<td style="WIDTH: 170px"></td>
								</TR>
								<TR id="trCertDetails" style="DISPLAY: none">
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
										colSpan="4">
										<TABLE id="tblCertDetails" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
											<TR>
												<TD>SR NO</TD>
												<TD>CERTIFICATE FROM</TD>
												<TD>CERTIFICATE TO</TD>
												<TD>FOLIO NO</TD>
												<TD>QUANTITY</TD>
												<TD>DRN FROM</TD>
												<TD>DRN TO</TD>
											</TR>
										</TABLE>
									</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT id="hdnOPMode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnOPMode"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"> <INPUT id="chkTransposition" type="checkbox" name="Checkbox1" runat="server">Transposition&nbsp;
										<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" runat="server"
											Width="108">&nbsp;Fax Indemnity <INPUT id="chkBillable" disabled tabIndex="15" type="checkbox" CHECKED name="chkBillable"
											runat="server" Width="68">Charges Received <INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"></TD>
									<TD align="right"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
											<TR>
												<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
														maxLength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" readOnly
														maxLength="3" size="1" value="00A" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
														maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
														maxLength="7" name="Text2" runat="server"></TD>
											</TR>
										</TABLE>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason"
											runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick="return RejectInst();"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="return CancelInst();"
											type="submit" value="Cancel" name="cmdCancel" runat="server"> <INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return ReleaseInst();" type="submit" value="Release" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="cmdPrev_Click();" type="submit" value="Prev" name="cmdPrev" runat="server">
										<INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" accessKey="X"
											onclick="return cmdNext_Click();" type="submit" value="Next" name="cmdNext" runat="server"><INPUT class="InputButton" id="cmdRelodge" style="WIDTH: 80px; HEIGHT: 20px" accessKey="G"
											type="button" value="Relodge" name="cmdRelodge" runat="server"><asp:button id="cmdReloadValues" accessKey="R" tabIndex="17" runat="server" Width="80px" Height="20px"
											Visible="False" BorderStyle="Groove" Text="Reset" CssClass="inputButton"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="ClearDetails();" type="submit" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="16" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="W"
											onclick="return(validateForm());" tabIndex="18" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="P"
											onclick="return(validateForm());" tabIndex="19" type="submit" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><INPUT class="InputButton" id="cmdConfirm" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
											onclick="return (validateForm())" type="submit" value="Confirm" name="cmdConfirm" runat="server"><INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="return ClearDetails();" tabIndex="20" type="submit" value="Clear" name="cmdClear" runat="server"><asp:button id="cmdBack" accessKey="B" tabIndex="16" runat="server" Width="80px" Height="20px"
											Visible="False" BorderStyle="Groove" Text="Back" CssClass="inputButton"></asp:button>
									</TD>
									<TD align="right"></TD>
								</TR>
								<TR id="SignatureHead">
									<TD class="pagetitle" align="left" width="50%" colSpan="2">Client Signature</TD>
									<TD class="pagetitle" align="left" width="50%" colSpan="2">POA Signature</TD>
									<TD align="left"></TD>
								</TR>
								<TR id="SignatureFrame">
									<TD align="left" colSpan="2"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
									<TD align="left" colSpan="2"><IFRAME id="frmPOASignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
									<td align="left"></td>
								</TR>
							</table>
						</form>
					</td>
				</TR>
				<TR>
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
								<TD><INPUT class="InputText" id="txtLastModifiedBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly
										size="35" name="txtLastModifiedBy" runat="server" Height="20" WIDTH="137"></TD>
							</tr>
						</table>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
		`
	</body>
</HTML>
