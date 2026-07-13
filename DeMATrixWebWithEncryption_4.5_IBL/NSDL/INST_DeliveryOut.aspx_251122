<%@ Page language="c#" Codebehind="INST_DeliveryOut.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_DeliveryOut"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_DeliveryOut</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT> 
		
		var MarketFlag;
		var AcctTypeFlag="All";
		var remarkRequiredFlag  = ""; 	
		var selectedCC ;
		var selectedMarket ;								
		var bLoadDefaults;
	

		
	function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='';
			InstCode = 'G';
			
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";
			return retStr ;
			
		}	
	function ReleaseInst()
	{
		//Added on 10-May
		//alert("hdnHasWarnings:"+document.all("hdnHasWarnings").value );
		if(document.all("hdnHasWarnings").value == "Y")
		{
			
				//var oArg = new Object();
				//oArg.InstId = document.all("hdnInstId").value;
				
				var InstId =  document.all("txtInstrId").value;
							
				//alert("inside Inst Search hdnInstId: "+document.all("hdnInstId").value);
				
				//var retVal = window.showModalDialog("./InstructionWarnings.aspx",oArg);			
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()+"&Token="+new Date().toUTCString();
				//window.showModalDialog("./InstructionWarnings.aspx",oArg);
				//alert("sURL"+sURL);
				//window.showModalDialog(sURL);
				var retVal = window.showModalDialog(sURL);
				//alert("retVal :"+retVal );
				if(retVal != null)
				{
					
				try
				{
					var InstId =  document.all("txtInstrId").value;
					var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
					var InstCode;
					var sInstId="";
					sInstId = InstId+'$'+ClientTimeStamp;
					
				
						InstCode="G";
					
						var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
						//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
						var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
						objHTTP.Open('POST',sURL,false)
						objHTTP.Send()
						var szReply = objHTTP.ResponseText;		
						//alert("objHTTP.ResponseText: "+objHTTP.ResponseText);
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
			} // RetVal not null end
			else
			{
			return false;
			}
		}	// End of IF(document.all("hdnHasWarnings").value == "Y") 
		else
		{
			try
				{
					var InstId =  document.all("txtInstrId").value;
					var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
					var InstCode;
					var sInstId="";
					sInstId = InstId+'$'+ClientTimeStamp;
					
				
						InstCode="G";
					
						var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
						//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
						var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
						objHTTP.Open('POST',sURL,false)
						objHTTP.Send()
						var szReply = objHTTP.ResponseText;		
						//alert("objHTTP.ResponseText: "+objHTTP.ResponseText);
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
		}	
   }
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
   function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstrId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode;
		
			instCode="G";
		//alert("hdnRejectionCode"+ document.all("hdnRejectionCode").value);	
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		//alert("hdnRejectionCode After"+ document.all("hdnRejectionCode").value);	
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
		var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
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
	
		
		var InstId =  document.all("txtInstrId").value;
		
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		//alert("InstId: "+InstId );
		//alert("RejReasonCode: "+ RejReasonCode);
		//alert("ClientTimeStamp: " + ClientTimeStamp);
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		
		var InstCode;
	
			InstCode="G";
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			
			var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
			objHTTP.Open('POST',sURL,false);
			objHTTP.Send();
			var szReply = objHTTP.ResponseText;		
			//alert("objHTTP.ResponseText: "+szReply);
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
		
		var InstId =  document.all("txtInstrId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		var InstCode;
	
			InstCode="G";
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
				// Comment return true; when cmdNext() functionality is added.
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
   function cmdNext_Click()
	{
		// nxt
		try
		{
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
				
				var currInstId =  document.all("txtInstrId").value;
				//alert("currInstId: "+currInstId);
					InstrNode = NavigateCachedInstructions(currInstId,'N',null);
					document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
					//alert("after gettin next: "+document.all("hdnNextInstId").value )
			}
				return true;
		}
		catch(e)
		{
		
					var ShowNextInstCriteria = getKeyValueSetting('ShowNextInstCriteria','NSDL') ;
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
	function cmdPrev_Click()
	{
		try
		{
			var currInstId =  document.all("txtInstrId").value;
			try
			{
				InstrNode = NavigateCachedInstructions(currInstId,'P',null);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
			}
			catch(e)
			{
				var newInstId = currInstId.substring(0,7);
				var newIncrementalNo = currInstId.substring(7,14);
				newIncrementalNo = (newIncrementalNo * 1) - (1* 1) ;
				//alert(newIncrementalNo);
				//alert(newInstId);
				newIncrementalNo = newIncrementalNo + '';
				var len1 = newIncrementalNo.length;
				var zeros = '0000000';
				newIncrementalNo =zeros.substring(0,7-len1) + ''+ newIncrementalNo ;
				newInstId = newInstId + '' +newIncrementalNo ; 
				document.all("hdnNextInstId").value =newInstId;
			}

			return true;
		}
		catch(e)
		{
			document.all("hdnNextInstId").value = "-1";
			alert("No records to display");
			return false;
		}
	}
	function PopulateDetailsFromCache(InstrNode)
	{
		if(InstrNode != null)
		{
			
				//alert(InstrNode.xml);
				try
				{			
				document.all("txtBusinessDate").value = changeDateFormat(InstrNode.selectSingleNode("BUSINESS_DATE").text,'DD/MM/YYYY');
				}catch(e){}
				try
				{
				document.all("txtInstrId").value = InstrNode.selectSingleNode("INST_ID").text;
				}catch(e){}
				try
				{
				document.all("txtSlipSeries").value = InstrNode.selectSingleNode("SLIP_SERIES").text;
				}catch(e){}
				try
				{
				document.all("txtSlipNo").value = InstrNode.selectSingleNode("SLIP_NO").text;
				}catch(e){}
				try
				{
				document.all("txtSlipSerialNo").value = InstrNode.selectSingleNode("SLIP_SR_NO").text;
				}catch(e){}
				try
				{
				document.all("txtCmId").value = InstrNode.selectSingleNode("CLIENT_ID").text;
				}catch(e){}
				try
				{
				document.all("txtSourceClientName").value = InstrNode.selectSingleNode("FIRST_HOLDER_NAME").text;
				}catch(e){}
				try
				{
				document.all("txtISINNo").value = InstrNode.selectSingleNode("ISIN").text;
				}catch(e){}
				try
				{
				document.all("txtISINShortName").value = InstrNode.selectSingleNode("ISIN_NAME").text;
				}catch(e){}
				try
				{
				document.all("txtQuantity").value = InstrNode.selectSingleNode("QUANTITY").text;
				}catch(e){}
				try
				{
				document.all("txtInstrStatus").value = InstrNode.selectSingleNode("BO_STATUS_DESCRIPTION").text;
				}catch(e){}
				try
				{
				document.all("txtExecutionDate").value = changeDateFormat(InstrNode.selectSingleNode("EXECUTION_DATE").text,'DD/MM/YYYY');
				}catch(e){}
				try
				{
				document.all("txtRemarks").value = InstrNode.selectSingleNode("REMARKS").text;
				}catch(e){}
				try
				{
				document.all("lblDeadLineDate").innerText = InstrNode.selectSingleNode("CC_NSDL_DEADLINE_TIME").text;
				}catch(e){}
				//alert(1);
				try
				{
				if(InstrNode.selectSingleNode("CAN_RELEASE").text == "Y")
					document.all("cmdRelease").disabled=false; 
				else
					document.all("cmdRelease").disabled="disabled"; 
				}catch(e){}

				try
				{
				if(InstrNode.selectSingleNode("CAN_MODIFY").text == "Y")
					document.all("cmdSaveAcTransferDetails").disabled=false; 
				else
					document.all("cmdSaveAcTransferDetails").disabled="disabled"; 
				}catch(e){}

				try
				{
				if(InstrNode.selectSingleNode("IS_BILLABLE").text == "Y")
					document.all("chkBillable").checked=true; 
				else
					document.all("chkBillable").checked=false;
				}
				catch(e){}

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
					ToClientId="";
					ClearDescription('txtTargetClientName');
				}
				catch(e)
				{
					ToCmBPId="";
					ClearDescription('txtCMBPName');
					ToClientId = InstrNode.selectSingleNode("OTHER_DETAILS_1/ToClientId").text;
				}
				try
				{
					if(ToCmBPId != "")
					{
							document.all("txtCMBPId").value = ToCmBPId;
							document.all("txtTargetClientId").value="";
							txtCMBPId_onchange(); 
							ClearDescription('txtCMBPName');
							setCmBpCcId(ToCmBPId);
					}
					else
					{
						document.all("txtTargetClientId").value=ToClientId;
						document.all("txtCMBPId").value = "";
					}
					document.all("txtSettlementNo").value = InstrNode.selectSingleNode("OTHER_DETAILS_1/SettlNo").text;
					document.all("lstMarketType").value=InstrNode.selectSingleNode("OTHER_DETAILS_1/MktType").text ;
				}
				catch(e)
				{	
				}
			}
			else
			{	try{
					ShowOffMktTab();
				}catch(e){} 
				try{
					document.all("txtCMBPId").value = "";
				}catch(e){} 
				try{
					document.all("txtTargetClientId").value="";
				}catch(e){} 
				try{
					document.all("txtDpIdOffMkt").value=InstrNode.selectSingleNode("OTHER_DETAILS_1/ToDpId").text;
				}catch(e){} 
				try{
					document.all("txtTargetClientIdOffMkt").value=InstrNode.selectSingleNode("OTHER_DETAILS_1/ToClientId").text;
				}catch(e){} 
				try{
					document.all("optOffMkt").checked = true;
				}catch(e){} 
			}

			//alert(3);
			try
			{
				getClientSignature('',document.all("txtCmId").value);
			}
			catch(e)
			{
				//alert("Error");
			}
			//alert(4);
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
	}
	function ShowErrorForNoNextRecord()
	{
	}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtCmId" 
					|| e.name == "txtSlipSrNo" 
					|| e.name == "txtSlipNo" 
					|| e.name == "txtSettlementNo"
					|| e.name == "txtMarketType"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtExecutionDate")
				{   
					//e.onkeypress = new Function ("eventHandler('DATE')");	
					e.onkeydown = new Function("date_onkeydown();");
			continue;				
				} 
				else if (e.name == "txtSlipSeries"
						 || e.name == "txtCcId"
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
		
		//-----------------------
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
		//------------------------
		function cmdValuation_onclick()
		{
		var IsinNo = document.all("txtISINNo").value;
			var Quantity = document.all("txtQuantity").value;
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			getValuation(IsinNo,Quantity,BusinessDate);
		return;
		}
	

		//------------------------
		function cmdHoldings_Click()
		{
			var sClient;
			var sISIN;
			var sDate;
			if(document.all("txtCmId").value.length==0)
			{
				alert("Please enter CM ID");
				return;
			}
			else
			{sClient = document.all("txtCmId").value;	}
				
			if( document.all("txtIsinNo").value.length==0)
			{
				alert("Please enter ISIN");
				return;
			}
				
			else
				{sISIN = document.all("txtIsinNo").value;}
			
			
			sDate = document.all("txtBusinessDate").value;
			var retVal;
			var oArg = new Object();
			oArg.clientid=sClient;
			oArg.isin=sISIN;
			oArg.date=sDate;
			retVal = window.showModalDialog("../NSDL/FrameClientHolding.htm",oArg); 
		
		}
				
	function ValidateInputForm()
	{
		var sErrors="";		
	
		if(document.all("txtSlipNo").value.length==0)
			sErrors = sErrors +"<LI>"+ "Invalid SlipNo";
		
		if(document.all("txtSlipSrNo").value.length==0)
			sErrors = sErrors +"<LI>" + "Invalid Slip Serial No";
		else if (document.all("txtSlipSrNo").value*1 <= 0)
			sErrors = sErrors +"<LI>" + "Slip serial number should be greater than 0";	
					
		if(document.all("txtCmId").value.length==0)
			sErrors = sErrors +"<LI>" + "Invalid CM Id";
		
		if (document.all("lstCcInfo").value <= 0)
			sErrors = sErrors +"<LI>" + "Invalid CC No";
			
		if (document.all("lstMarketType").value <= 0)
			sErrors = sErrors +"<LI>" + "Invalid Market type ";


		if(document.all("txtSettlementNo").value.length==0)
				sErrors = sErrors +"<LI>" + "Invalid Settlement";
			
		
		if(document.all("txtISINNo").value.length==0)
				sErrors = sErrors +"<LI>" + "Invalid ISIN";
		
			
		if(document.all("txtQuantity").value.length==0)
				sErrors = sErrors +"<LI>" + "Invalid Quantity";
		else
		{
			var qty = 0;	
			qty = document.all("txtQuantity").value;
			qty = qty * 1; 
			if (qty == 0)
			{
				sErrors = sErrors +"<LI>" + "Quantity cannot be zero";
			}	
			
			if(!ValidateQuantity(document.all("txtQuantity").value))
			{
				return false;
			}
		}
			
		if(document.all("txtExecutionDate").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Invalid Execution Date";
		}
		else
		{		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var ExecutionDate = document.all("txtExecutionDate").value;		
				if(!((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy"))))
				{				
					sErrors = sErrors + "<LI>" + "Invalid Execution Date Format";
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
	//------------------------------------------		
		function cmdSearchMarketType_Onclick()
		{
			var CCId;
			CCId = document.all("txtCcId").value;
			if (CCId=="")
			{
					alert("Please Select CC ID");
			}
			else
			{
				retVal = window.showModalDialog("MarketTypeHelpList.aspx?ccid="+CCId); 
				if (retVal != null)
				{
					document.all("txtMarketType").value = retVal.MarketType;
					document.all("txtMarketDesc").value = retVal.Description;
				}
			}
	
		}		
		function txtMarketType_onChange()
		{
			document.all("txtMarketDesc").value = "";
			document.all("txtSettlementNo").value = "";		
		}
	//---------------------------------------------	
		function cmdSearchSettlementNo_Onclick()
		{		
		var CCId;
		var MarketType;		
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		//CCId = document.all("txtCCId").value;
		CCId  = document.all("lstCcInfo").value ;
		//MarketType= document.all("txtMarketType").value;
		MarketType= document.all("lstMarketType").value ;
		
			if(MarketType=="")
			{
				alert("Please Select Market Type ");
			}
			else
			{
				var retVal;
				var DealLineDate = 'GE'+ BusinessDate;
				//alert("SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+BusinessDate);
				retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DealLineDate); 
				if (retVal != null)
				{
					document.all("txtSettlementNo").value=retVal.SettlementNo;
					document.all("lblDeadLineDateFromSttmt").innerHTML = retVal.DeadLineDate;	
				}
			}
	
		}
		
		
		//--------------------------
		function cmdSearchSlipNo_Onclick()
		{	
			if(document.all("txtSlipNo").disabled==true)
			{
				document.all("cmdSearchSlipNo").blur();
				return;
			}
				
			var retVal;
			var oArg = new Object();	
			
						
			oArg.InstType = 'G';
			retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 
			if (retVal != null)
			{				
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )	
		 		oRemark.value  = retVal.SlipSeries +  retVal.SlipNo;					
		 		document.all("txtExecutionDate").value=retVal.ExecutionDate;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				document.all("txtSlipNo").value=retVal.SlipNo;				
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				document.all("txtCmName").value=retVal.FirstHolderName;
				document.all("txtCmId").value=retVal.ClientId;				
				document.all("lstCcInfo").value=retVal.CCId;
				document.all("hdnInstCount").value=retVal.InstCount;
				document.all("hdnInstPunched").value=retVal.ActualInst;
				document.all("txtSlipSrNo").value=retVal.InstSrNo;
				CcInfo_onchange('lstCcInfo','lstMarketType');
				if(document.all("txtCmId").value != "")
				{	
				setCmCcId(document.all("txtCmId").value);
				}
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
			}
			txtSlipNo_onChange();
			return;
		}
		
	//---------------------------------	

		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="CM";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			
			if (retVal != null)
			{

			    document.all("txtCmId").value = retVal.ClientId;
			    document.all("txtCmName").value = retVal.ShortName;

			    if (retVal.FaxIndemnity == "N")
			        document.all("chkFax").checked = false;
			    else
			        document.all("chkFax").checked = true;
			    if (retVal.BeneficiaryCategoryCode == 3)
			    {
			        AcctTypeFlag = "CM";

			        document.all("lstCcInfo").value = retVal.CcId;
			        CcInfo_onchange('lstCcInfo', 'lstMarketType');
			    }
			}
			
		
		}
		function txtCCId_onChange()
		{
			document.all("txtCCName").value = "";
			
			document.all("txtMarketType").value = "";			
			txtMarketType_onChange();
			
		}			
		
		//-----------------------
		function getSignatureClientId()
		{
			return document.all("txtCmId").value;
		}
		//--------------

		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtISINNo").value=retVal.Isin;
				document.all("txtISINShortName").value=retVal.CompanyName + "[" + retVal.IsinShortName + "]"; 
			}
			return;
		}
		//-----------------
		function validateForm()
		{	
			//Slip No
			var sSlipNo = document.all("txtSlipNo").value.toString();
			if(sSlipNo.length == 0)
			{
				alert("Enter Slip No")
				return false; 
			}
			//Slip Srl No
			var sSlipSrNo = document.all("txtSlipSrNo").value.toString();
			if(sSlipSrNo.length == 0)
			{
				alert("Enter Slip Srl No")
				return false; 
			}
			//Client ID
			var sClientId = document.all("txtCmId").value.toString();
			if(sClientId.length == 0)
			{
				alert("Enter CM ID")
				return false; 
			}
			//CC ID
			var sCCId = document.all("txtCcId").value.toString();
			if(sCCId.length == 0)
			{
				alert("Invalid CC ID")
				return false; 
			}
			//Market Type
			var sMkTyp = document.all("txtMarketType").value.toString();
			if(sMkTyp.length == 0)
			{
				alert("Enter Market Type")
				return false; 
			}
			//Settlement No
			var sSetlNo = document.all("txtSettlementNo").value.toString();
			if(sSetlNo.length == 0)
			{
				alert("Enter Settlement No")
				return false; 
			}
			//ISIN
			var sISIN = document.all("txtISINNo").value.toString();
			if(sISIN.length == 0)
			{
				alert("Enter ISIN")
				return false; 
			}
			
			//Quantity
			var sQty = document.all("txtQuantity").value.toString();
			if(sQty.length == 0)
			{
				alert("Enter Quantity")
				return false; 
			}
			if(document.all("txtQuantity").value == 0)
			{
				alert("Quantity should be greater than zero")
				return false; 
			}
			//Execution Date
			var sExecDate = document.all("txtExecutionDate").value.toString();
			var sBusinessDate = document.all("txtBusinessDate").value.toString();
			if(sExecDate.length == 0)
			{
				alert("Enter Execution Date")
				return false; 
			}
			if (!isDate(sExecDate,"dd-MM-yyyy"))
			{
				alert("Invalid Execution Date")
				return false; 
			}
			var retValCompare = compareDates(sBusinessDate,sExecDate);
			if(!retValCompare)
			{
				alert("Execution Date should be greater than Business Date.");
				return(retValCompare);
			
			}		
			return true;
						
		}
	//---------------------	
	
	function setCmCcId(ClientId)

		{
		if(ClientId.length < 8)
			return;
		var oldCcId = document.getElementById("lstCcInfo").value;
		var sCcId = getCmCcId(ClientId);
		
		if(sCcId != null)
		{
			document.getElementById("lstCcInfo").value=sCcId;	
			//if(oldCcId != sCcId)
				CcInfo_onchange('lstCcInfo','lstMarketType');
		}
	}
	
		
	function ClearDetails()
	{
		
		document.all("lstCcInfo").value = "0";
		document.all("txtExecutionDate").value 	=  document.all("txtBusinessDate").value  ; 
		
		document.all("txtISINNo").value="";
		document.all("txtISINShortName").value="";
		document.all("lstMarketType").value  = "0";		
		document.all("txtQuantity").value="";
		document.all("txtRemarks").value="";
		document.all("txtSettlementNo").value="";
		document.all("txtSlipSeries").value="";
		document.all("txtSlipNo").value="";
		document.all("txtSlipSrNo").value="";
		document.all("txtCmId").value="";
		document.all("txtCmName").value="";
		document.all("chkReversible").checked=false;
		//document.all("txtInstrId").value="";
		document.all("divErrors").innerHTML =  "";
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";			
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";

		return true;
	}
	function ClearNewDetails()
	{
		document.all("txtSlipSrNo").value = (document.all("hdnInstPunched").value * 1)+1;
		document.all("txtISINNo").value="";
		document.all("txtISINShortName").value="";
		document.all("txtQuantity").value="";
		document.all("divErrors").innerHTML =  "";
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";			
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";

	}
//--------------

	function loadCcMarketDetails()
	{
		CacheCmBpCcDetails();
		populateCcInfo('lstCcInfo','lstMarketType');
		
		if (selectedCC  != null)	
		{								
			document.all("lstCcInfo").value=selectedCC;
			CcInfo_onchange('lstCcInfo','lstMarketType');
		}	
		
		if (selectedMarket != null)													
					document.all("lstMarketType").value= selectedMarket ;
	}

		function body_onload()
		{
			if (bLoadDefaults)
			{	
				loadDefaultValues();	
							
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
		
			addhandlers(document.all);			
			//InitializeMenuArea();	
			loadCcMarketDetails();
			
			var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			if(showSignatureToBranch(BranchCode)) 
			{
				if(document.all("txtCmId").value.length==0)
				{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
				}
				else
					getClientSignature('',document.all("txtCmId").value);
			}
			else
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
			}			
			try{ document.all("txtSlipSeries").focus();  }catch(e){}
			var mSlipNo = trim(document.all("txtSlipNo").value);
			var mIsin = trim(document.all("txtISINNo").value);
			if((mSlipNo != "") && (mIsin=="" || mIsin=="IN"))
			{
			document.all("txtISINNo").focus(); 
			}
			try
			{
				document.all("tblSearchFilter").style.display =document.all("cmdNext").style.display;
				try
				{
					var instid =  document.all("txtInstrId").value;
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
		
		function txtSlipNo_onChange()
		{
			document.all("txtCmId").value="";
			document.all("txtCmName").value="";
			if(document.all("txtSlipNo").value !="")
			{
				GET_DECRIPTION_FOR_CODE('DIO','INWARDSLIPS','G'+','+ document.all('txtSlipSeries').value+','+ document.all("txtSlipNo").value,'optDelivery,txtSlipSeries,txtSlipNo,txtSlipSrNo,txtCmId,txtClientName,chkFAX,lstCcInfo,txtExecutionDate');
				setCmCcId(document.all('txtCmId').value); 
				GET_DECRIPTION_FOR_CODE('DIO','HOLDER',document.all('txtCmId').value,'txtCmName,txtSecondHolderName,txtThirdHolderName');
			}
		}
		
		</SCRIPT>
	</HEAD>
	<body tabIndex="-1" onload="body_onload();InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 7px"
			tabIndex="-1"><input id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_deliveryout.htm"
				name="hdnHelpFileName">
			<table>
				<TR>
					<TD>
						<DIV class="pagetitle" id="lblTitle" style="DISPLAY: inline; WIDTH: 357px; HEIGHT: 16px"
							align="left" ms_positioning="FlowLayout" runat="server">Delivery Out 
							Instruction</DIV>
					</TD>
				</TR>
				<tr>
					<td><asp:label id="lblMessage" runat="server" ForeColor="#C00000" Width="563px"></asp:label></td>
				</tr>
			</table>
			<TABLE width="100%" align="center">
				<TR>
					<td>
						<form id="INST_DeliveryOut" method="post" runat="server">
							<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								width="100%" border="0">
								<TBODY>
									<TR>
										<TD width="8%"></TD>
										<TD width="20%"><INPUT id="hdnDefaultValuesXml" style="WIDTH: 10px; HEIGHT: 22px" type="hidden" size="1"
												name="hdnDefaultValues" runat="server"><INPUT id="Hidden1" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
												runat="server"><INPUT id="hdnSuppressWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1"
												name="hdnSuppressWarnings" runat="server"><INPUT id="hdnRequestMode" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnRequestMode"
												runat="server"><INPUT id="hdnWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnWarnings"
												runat="server"><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
												runat="server"><INPUT id="hdnRejCode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejCode"
												runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
												name="Hidden1" runat="server"></TD>
										<TD width="10%">
											<div id="divInstId" runat="server">Inst Id <INPUT class="InputText" id="txtInstrId" style="WIDTH: 106px; HEIGHT: 20px" tabIndex="-1"
													readOnly type="text" size="14" name="txtInstrId" runat="server">
											</div>
										</TD>
										<TD width="15%">Business Date <INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 77px; HEIGHT: 20px" tabIndex="-1"
												readOnly type="text" size="7" name="txtBusinessDate" runat="server"></TD>
									</TR>
									<tr>
										<td>
											<P>Slip Number</P>
										</td>
										<td><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 63px; HEIGHT: 20px" tabIndex="0"
												type="text" maxLength="8" size="5" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 90px; HEIGHT: 20px" tabIndex="0"
												type="text" maxLength="16" size="9" name="txtSlipNo" runat="server" onchange="txtSlipNo_onChange();">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick()"
												tabIndex="0" type="button" runat="server" value="Save">...</BUTTON></td>
										<td>Inst Serial No</td>
										<td><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="0"
												type="text" maxLength="8" size="5" value="1" name="txtSlipSrNo" runat="server">
											<INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
												runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
												runat="server">
										</td>
									</tr>
									<TR id="InstrDtls" style="DISPLAY: none" runat="server">
										<TD>Instruction No</TD>
										<TD><INPUT class="InputText" id="txtInstrNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly type="text" name="Text1" runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
												name="hdnRejectionCode" runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
												runat="server">&nbsp;<INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
												runat="server"></TD>
										<TD>Inst Status</TD>
										<TD><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 138px; HEIGHT: 20px" tabIndex="-1"
												readOnly type="text" size="17" name="Text1" runat="server"></TD>
									</TR>
									<TR>
										<TD>CM Id</TD>
										<TD><INPUT class="InputText" id="txtCmId" onblur="setCmCcId(this.value);GET_DECRIPTION_FOR_CODE('DIO','HOLDER',document.all('txtCmId').value,'txtCmName,txtSecondHolderName,txtThirdHolderName');"
												style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0" maxLength="8" name="txtCmId" runat="server"
												Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchCmId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
												tabIndex="0" name="cmdSearchCmId" type="button" runat="server" value="Save">...</BUTTON></TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtCmName" style="WIDTH: 236px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="0" size="34" name="txtCmName" runat="server" Width="271px" Height="20px">&nbsp;</TD>
									</TR>
									<TR>
										<TD style="FONT-WEIGHT: bold">CC&nbsp;Details</TD>
										<TD style="WIDTH: 270px">&nbsp;</TD>
										<TD colSpan="2"></TD>
									</TR>
									<TR>
										<TD>CC Id</TD>
										<TD colSpan="2"><SELECT id="lstCcInfo" style="WIDTH: 284px" tabIndex="-1" onchange="CcInfo_onchange('lstCcInfo','lstMarketType')"
												name="lstCcInfo" runat="server">
												<OPTION value="0" selected>- Select CC Details -</OPTION>
											</SELECT></TD>
										<TD>&nbsp;</TD>
									</TR>
									<TR>
										<TD>Market Type</TD>
										<TD><SELECT id="lstMarketType" style="WIDTH: 166px" name="lstMarketType" runat="server">
												<OPTION value="0" selected>--Select Market Type---</OPTION>
											</SELECT></TD>
										<TD>Settlement No</TD>
										<TD><INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
												type="text" maxLength="7" size="9" name="txtSettlementNo" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
												onclick="cmdSearchSettlementNo_Onclick();" tabIndex="0" type="button" value="..." name="cmdSearchSettlementNo" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD></TD>
										<TD colSpan="2">Deadline Date&nbsp; &nbsp;
											<DIV id="lblDeadLineDateFromSttmt" style="DISPLAY: inline; WIDTH: 141px; HEIGHT: 20px"
												ms_positioning="FlowLayout" runat="server"></DIV>
										</TD>
									</TR>
									<TR>
										<TD>ISIN</TD>
										<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0"
												maxLength="12" name="txtISINNo" runat="server" onchange="GET_DECRIPTION_FOR_CODE('INTERSETTL','ISIN',this.value,'txtISINShortName,');"
												Width="134px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
												tabIndex="0" name="cmdSearchISINNo" type="button" runat="server" value="...">...</BUTTON></TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 238px; HEIGHT: 20px" tabIndex="-1"
												readOnly size="34" name="txtISINShortName" runat="server" Width="271px" Height="20px"></TD>
									</TR>
									<TR>
										<TD>Quantity</TD>
										<TD><INPUT class="InputText" onkeypress="eventHandler('QUANTITY')" id="txtQuantity" dir="rtl"
												style="WIDTH: 114px; HEIGHT: 20px" tabIndex="0" maxLength="15" size="13" name="txtQuantity"
												runat="server" Width="134px" Height="20px"> <INPUT class="InputButton" id="cmdHoldings" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
												accessKey="h" onclick="cmdHoldings_Click();" tabIndex="0" type="button" value="H" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdValuation" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
												accessKey="v" onclick="cmdValuation_onclick();" name="cmd" type="button" runat="server" value="...">V</BUTTON></TD colspan="2">
										  <td colspan="2">  <span id="NumerWords"></span></td> 
									</TR>
                                    <tr>
                                        <TD>Execution Date</TD>
										<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 83px; HEIGHT: 20px" tabIndex="0"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
                                    </tr>
									<TR id="BORej" style="DISPLAY: none" runat="server">
										<TD>Rejected Reason
										</TD>
										<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 376px; HEIGHT: 32px" tabIndex="0" name="txtBORejReason"
												rows="2" cols="44" runat="server">										</TEXTAREA></TD>
									</TR>
									<TR id="DPMRej1" style="DISPLAY: none" runat="server">
										<TD>Rejected Reason 1</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtDPMRejReason1" style="WIDTH: 373px; HEIGHT: 20px" disabled
												tabIndex="0" type="text" size="56" name="txtDPMRejReason1" runat="server"></TD>
									</TR>
									<TR>
										<TD>Remarks</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 373px; HEIGHT: 20px" tabIndex="0"
												maxLength="20" size="56" name="txtRemarks" runat="server" Width="202px" Height="20px"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD>&nbsp;DO Type <INPUT id="chkReversible" tabIndex="0" type="checkbox" CHECKED name="chkReversible" runat="server">Reversible</TD>
										<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="0" type="checkbox" CHECKED name="chkBillable"
												runat="server" Width="68px">&nbsp;Billable&nbsp; <INPUT id="chkFAX" disabled tabIndex="0" type="checkbox" name="chkFAX" runat="server" Width="108px">&nbsp;FAX 
											Indemnity</TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 21px" align="right" colSpan="4">
											<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
												<TR>
													<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
															type="text" maxLength="1" size="1" value="A" name="txtSearchInstCategory" runat="server" Height="20px" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" type="text"
															maxLength="3" size="1" value="906" name="txtSearchInstType" runat="server" Height="20px" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
															type="text" maxLength="3" name="txtSearchInstType" runat="server" Height="20px" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
															type="text" maxLength="7" name="Text2" runat="server">
													</TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR>
										<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
												onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason"
												runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
												type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
												type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
												onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
												onclick="return cmdPrev_Click();" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
												onclick="return cmdNext_Click();" type="submit" value="Next" name="cmdNext" runat="server"><asp:button id="cmdReloadValues" accessKey="r" runat="server" Width="80px" Height="20px" CssClass="inputButton"
												Text="Reset" BorderStyle="Groove"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
												onclick="ClearNewDetails();" type="submit" value="Copy" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
												onclick="return(ValidateInputForm());" tabIndex="0" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="w"
												onclick="return ValidateInputForm();" tabIndex="0" type="submit" size="15" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
												onclick="return ValidateInputForm();" tabIndex="0" type="submit" size="15" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
												onclick="return ValidateInputForm();" value="Confirm" type="submit" name="cmdConfirm" runat="server"><INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
												onclick="return ClearDetails();" tabIndex="0" type="submit" size="15" value="Clear" name="cmdClear" runat="server"><asp:button id="cmdBack" accessKey="b" runat="server" Width="80px" Height="20px" CssClass="inputButton"
												Text="Back" BorderStyle="Groove" Visible="False"></asp:button><INPUT id="cmdSetDefaultValue" style="WIDTH: 89px; HEIGHT: 20px" onclick="getDefaultValues(document.all);"
												type="button" value="Button" runat="server"><INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
												accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues" runat="server"></TD>
									</TR>
								</TBODY>
							</table>
							<table style="WIDTH: 720px; HEIGHT: 369px">
								<TR id="SignatureHead">
									<TD align="left" width="50%" colSpan="2"><b>Client Signature</b></TD>
									<TD align="left" width="50%" colSpan="2"><b>POA Signature</b></TD>
								</TR>
								<TR id="SignatureFrame">
									<TD vAlign="top" align="left" width="50%" colSpan="2"><IFRAME id="frmClientSignature" style="WIDTH: 100%; HEIGHT: 220px; BACKGROUND-COLOR: transparent"></IFRAME>
									</TD>
									<TD vAlign="top" align="left" width="50%" colSpan="2"><IFRAME id="frmPOASignature" style="WIDTH: 100%; HEIGHT: 220px; BACKGROUND-COLOR: transparent"></IFRAME>
									</TD>
								</TR>
								<tr>
									<TD vAlign="top" align="left" colSpan="4"><span id="spnOprDtls"></span></TD>
								</tr>
								<TR>
									<TD><IFRAME id="frmClient" style="WIDTH: 100%; HEIGHT: 1px; BACKGROUND-COLOR: transparent" src="FRM_AutoRefresh.aspx"></IFRAME>
									</TD>
								</TR>
							</table>
						</form>
					</td>
				</TR>
				<TR>
					<td vAlign="top" colSpan="4">
						<table width="100%" border="0">
							<tr>
								<td width="20%">Entry By</td>
								<td colSpan="3"><input class="InputText" id="txtEntryBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
										size="50" name="txtEntryBy" runat="server" Height="20px" WIDTH="137"></td>
							</tr>
							<tr>
								<td>Authorized By</td>
								<td colSpan="3"><input class="InputText" id="txtAuthoBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
										size="35" name="txtAuthoBy" runat="server" Height="20px" WIDTH="137"></td>
							</tr>
							<tr>
								<td>Authorized By2</td>
								<td colSpan="3"><input class="InputText" id="txtAuthoBy2" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
										size="35" name="txtAuthoBy2" runat="server" Height="20px" WIDTH="137">&nbsp;
								</td>
							</tr>
							<tr>
								<td>Last Modified On</td>
								<td colSpan="3"><input class="InputText" id="txtLastModifiedBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly
										type="text" size="35" name="txtLastModifiedBy" runat="server" Height="20px" WIDTH="137">&nbsp;
								</td>
							</tr>
						</table>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 620px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 620px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: #ffffcc"
			runat="server"></SPAN></div>
	</body>
</HTML>
