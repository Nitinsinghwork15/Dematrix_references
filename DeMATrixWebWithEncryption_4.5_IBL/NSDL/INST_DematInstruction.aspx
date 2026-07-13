<%@ Page language="c#" Codebehind="INST_DematInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_DematInstruction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DematInstruction</title>
		<meta name="vs_showGrid" content="False">
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var remarkRequiredFlag ;
		var instcode="A";
		var certcount=0;
		var bLoadDefaults;
		function optFreeBal_onClick()
		{
			document.all("txtLockReleaseDt").value = "dd/mm/yyyy";
			document.all("lstLockReason").value = "0" ;
			document.all("lstLockReason").disabled = true;
			document.all("txtLockReleaseDt").disabled = true;
			
		}
		function optLockedBal_onClick()
		{
			document.all("lstLockReason").disabled = false;
			document.all("txtLockReleaseDt").disabled = false;
		}
		function getScannedSlipInputs()
		{
			
			//alert("inside demat form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='A';
			
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + " " +'~' + "NSDL";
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
		function ShowErrorForNoNextRecord()
		{
		}
		function ToggleCert()
		{
			//alert("event.keyCode: "+event.keyCode);
			if(event.keyCode != 9)
			{
				toggleTblCertDetail();	
			}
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
		
		function visibleCertAdd(mode)
		{
			var eleCertificateDetails = document.all("cmdCertificateDetails")
			eleCertificateDetails.style.display	= mode
			// modz
			// added on 24-feb
			if(mode == "block")
			{
				if(!document.all("cmdCertificateDetails").disabled)
					document.all("cmdCertificateDetails").focus();
			}	
			//alert("Mode is: "+ mode );
		}
		function toggleTblCertDetail()
		{
			if(document.all("optCertLetter_M").checked)
				return;
			if(document.all("optCertLetter_L").checked)
				return;
					
			var eleTrCertDetails = document.all("trCertDetails")
			if (eleTrCertDetails.style.display == "none")
				eleTrCertDetails.style.display = "block";
			else
				eleTrCertDetails.style.display = "none";
			visibleCertAdd(eleTrCertDetails.style.display);
			// added on 24-feb
			
			// added on 24-feb
			//document.all("cmdCertificateDetails").focus();
			//end
			return;
		}
		
		function CertOnChange()
		{
			var ctrl = event.srcElement;
			var parentrow = ctrl.parentElement.parentElement;
			parentrow.all("txtCertificateNoTo").value = parentrow.all("txtCertificateNo").value;
		}
		
		function ValidateCert()
		{
			//alert();
			var ctrl = event.srcElement;
			var parentrow = ctrl.parentElement.parentElement;
			var certSrc = parentrow.all("txtCertificateNo").value ;
			var certNo = document.all("txtCertificatesCount").value;
			var certDest = parentrow.all("txtCertificateNoTo").value;
			var certquant = (((1 * certDest) - (1 * certSrc)) + 1);
			
			//alert("certNo:"+certNo);
			//alert("certquant:"+certquant);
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
				parentrow.all("txtDnrTo").value =  dnrSrc + quant -1;	
			}
			if(parentrow.all("txtDnrTo").value=="NaN")
			{
				parentrow.all("txtDnrTo").value="";
			}
		}
		
		function DrnOnChange()
		{
			
				var ctrl = event.srcElement;
				var parentrow = ctrl.parentElement.parentElement;
			
				var drnfrom = 1 * parentrow.all("txtDnrFrom").value;
				
				var quant = 1 * parentrow.all("txtQuantity").value;
				if(parentrow.all("txtDnrFrom").value != '')
				{
				parentrow.all("txtDnrTo").value =  drnfrom + quant-1;	
				} 
				if(parentrow.all("txtDnrTo").value=="NaN")
				{
					parentrow.all("txtDnrTo").value="";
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
		if(document.all("hdnRejectionCode").value == "0")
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
		//alert("hdnHasWarnings: "+document.all("hdnHasWarnings").value);
		if(document.all("hdnHasWarnings").value == "Y")
		{
		
				//var oArg = new Object();
				//oArg.InstId = document.all("hdnInstId").value;
				
				var InstId =  document.all("txtInstId").value;
							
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
			try
				{
									
					var InstId =  document.all("txtInstId").value;
					var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
					var InstCode="A";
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
	function cmdValuation_onclick()
	{
			var IsinNo = document.all("txtISINNo").value;
			var Quantity = document.all("txtRequestQty").value;
			

			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

			if((IsinNo == 0) || (IsinNo.length != 12))
			{
				alert("Invalid Isin");
				return;
			}				

			if((Quantity == 0 ) || (Quantity.length == 0))
			{
			alert("Invalid Quantity");
			return;
			}
			
			getValuation(IsinNo,Quantity,BusinessDate);
			return;

/*		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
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
		var sValuation = "Valuation Details \n";
		sValuation += "--------------------\n";
		sValuation += "Date \t:" + ValuationDate +"\n" ;
		sValuation += "Rate \t:Rs. " + ValuationRate +"\n" ;
		sValuation += "Quantity  :" + Quantity +"\n\n" ;
		sValuation += "Valuation :Rs. " + valuation ;
		alert(sValuation);
		//document.all("txtValuation").value=valuation ;
		return;*/
	}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtClientId" 
					|| e.name == "txtCertificatesCount" 
					|| e.name == "txtSlipNo"
					|| e.name == "txtSlipSrlNo"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
					continue;
				}        
				 
				else if (e.name == "txtBusinessDate"||e.name == "txtRejAccDate"||e.name == "txtLockReleaseDt"|| e.name=="txtDocReceivedDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
					continue;
				} 
				else if (e.id == "txtFolioNumber"
						) 
				{
					e.onkeypress = new Function ("eventHandler('FOLIONUMBER')");	
					continue;
				}   
				else if (e.id == "txtSlipSeries"
						 || e.name == "txtCertNo" || e.name == "txtRBIReferenceNo" || e.name == "txtCRNNo"
						) 
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
					continue;
				}       
				else if (e.id == "txtISINNo") 
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
					continue;
				}
				else if (e.id == "txtRequestQty"
						|| e.id == "txtQty" ) 
				{
				    e.onkeypress = new Function("eventHandler('QUANTITY','')");
				    e.onkeyup = new Function("NumberstoWords('txtRequestQty','NumerWords');");
					continue;
				}				
				else if (e.name == "txtFromDNR"
					|| e.name == "txtToDNR" ) 
				{
					
					e.onkeypress = new Function ("eventHandler('ANY')");	
					continue;				
				}					
				else if (e.name == "txtRemarks")
				{
					
					e.onkeypress = new Function ("eventHandler('REMARK')");	
					continue;				
				}
				/*
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
					continue;				
				} */

			}
			NumberstoWords('txtRequestQty', 'NumerWords');
		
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
			retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 
			
					
		
			if (retVal != null)
			{
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  =  retVal.SlipSeries + retVal.SlipNo;
				document.all("txtSlipSeries").value=retVal.SlipSeries;	
				document.all("txtSlipNo").value=retVal.SlipNo;
				document.all("txtClientId").value=retVal.ClientId;
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				document.all("txtSlipSrlNo").value=retVal.InstSrNo;
				//alert("FaxIndemnity: "+retVal.FaxIndemnity);
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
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
				document.all("txtClientId").value=retVal.ClientId;
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				
				if(retVal.FaxIndemnity=="Y" || retVal.FaxIndemnity=="y")
					document.all("chkFax").checked=true;
				else
					document.all("chkFax").checked=false;
					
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
				document.all("txtISINShortName").value = retVal.CompanyName +"[" + retVal.IsinShortName +"]";
			}
			return;
		}
		function cmdRemoveCertificate_onClick(targetRow)
		{
			//alert("targetRow.rowIndex"+targetRow.rowIndex);
			oTable = document.all("tblCertDetails");				
			oTable.deleteRow(targetRow.rowIndex);
			SrNo = document.getElementsByName("txtSrNo");
			//alert("SrNo"+SrNo);
			//alert("SrNo.length"+SrNo.length);
			for (i=0; i < SrNo.length; i++)
			{
				SrNo[i].value = i * 1 + 1;
			}
		}
		
		function cmdCertificateDetails_OnClick()
		{
				//alert("wwwwww");
				if(document.all("optCertLetter_M").checked)
					return;
				if(document.all("optCertLetter_L").checked)
					return;
				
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
				sTmp = document.all("txtCertificatesCount").value;
				SrNo = document.getElementsByName("txtSrNo");
				for (i=0; i < SrNo.length; i++)
				{
					SrNo[i].value = i * 1 + 1;
					row_nos = SrNo[i].value * 1;
					
				}
				row_nos = row_nos * 1 + 1;
			
			
			/*	if (sTmp.length == 0)
				{
					alert("Cannot add cerficate details, No of Certificates not defined.");
					
					return false;
				}
				
				if (curr_row * 1  > document.all("txtCertificatesCount").value )
				{	
					alert("Cannot add more than " + document.all("txtCertificatesCount").value + " certificates");
					return false;
				}
			*/
			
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
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtQuantity'  onblur='DrnOnChange();' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='15' size='11' name='txtQty'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtDnrFrom' onchange='DrnOnChange();' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='255' size='11' name='txtFromDNR'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' id='txtDnrTo' onchange='ValidateDrn();' style='HEIGHT: 20px' tabIndex='17' type='text' maxLength='255' size='11' name='txtToDNR'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveCertificate' tabIndex='17' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveCertificate_onClick("+id+")' type='button' value='-' name='cmdRemoveCertificate'>" ;	
				
				// added on 24-feb
				
				//document.all("txtCertificateNo").focus();
				
		}

		function validateForm()
		{
		var sDate;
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

		var sErrors="";
		if(document.all("optLockedBal").checked == true)
			{
				if(document.all("lstLockReason").value == "0")
				{
					sErrors = sErrors +"<LI>" + "Please Select Lock Reason";
				}
				var sLockReleaseDate ;
				sLockReleaseDate = document.all("txtLockReleaseDt").value ;	
				//alert(sLockReleaseDate);					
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
			//Slip No
			/*var sSlipNo = document.all("txtSlipNo").value.toString();
			if(sSlipNo.length == 0)
				sErrors = sErrors  +"<LI>" + "Slip No not specified";*/
			//Client ID
			var sClientId = document.all("txtClientId").value.toString();
			if(sClientId.length == 0)
				sErrors = sErrors  +"<LI>" + "Client ID not specified";			
			//ISIN
			var sISIN = document.all("txtISINNo").value.toString();
			if(sISIN.length == 0)
				sErrors = sErrors  +"<LI>" + "ISIN not specified";
		
			if(!isDate(document.all("txtBusinessDate").value,'dd/mm/yyyy'))
			{
				sErrors = sErrors +"<LI>" + "Invalid Date";
			}
			if(!isDate(document.all("txtDocReceivedDate").value,'dd/mm/yyyy'))
			{
				sErrors = sErrors +"<LI>" + "Document Received Date not specified";
			}
		if(!document.all("chkAllUnits").checked)
		{		
			if(document.all("txtRequestQty").value.length==0)
					sErrors = sErrors +"<LI>" + "Quantity not specified";
			else
			{
				var qty = 0;	
				qty = document.all("txtRequestQty").value;
				qty = qty * 1; 
				if (qty == 0)
				{
					sErrors = sErrors +"<LI>" + "Quantity cannot be zero";
				}	
				
				if(!ValidateQuantity(document.all("txtRequestQty").value))
				{
					return false;
				}
				
			}
		}
			
		if(document.all("txtCertificatesCount").value.length==0 && document.all("optCertLetter_C").checked)
				sErrors = sErrors +"<LI>" + "No of Certificate not specified";	
				
		//Request Quantity
		if(!document.all("optCertLetter_M").checked && document.all("txtCertificatesCount").value.length != 0
			&& document.all("txtRequestQty").value.length != 0)
		{
			var qty = document.all("txtRequestQty").value * 1;
			var CertQty = document.all("txtCertificatesCount").value * 1;
			if (CertQty <= 0)
			{
				sErrors = sErrors +"<LI>" + "No of Certificate should be greater than 0";							
			}
			if (qty <= 0)
			{
				sErrors = sErrors +"<LI>" + "No of Requested Quantity should be greater than 0";							
			}				
			if (CertQty > 0 && qty > 0)
			{	
				if(CertQty > qty)
				{
					if(document.all("optCertLetter_C").checked)
						sErrors = sErrors +"<LI>" + "No of Certificate should not be greater than requested quantity.";
				}
			}	
		}	
		
		//Mutual Fund
		if(document.all("txtCertificatesCount").value.trim().length==0 && document.all("optCertLetter_M").checked)
				sErrors = sErrors +"<LI>" + "No of SOA not specified";	
				
		if(document.all("txtFolioNumber").value.trim().length==0 && document.all("optCertLetter_M").checked)
				sErrors = sErrors +"<LI>" + "Folio Number not specified";	
		
				
		//Request Quantity
		if(document.all("optCertLetter_M").checked && document.all("txtCertificatesCount").value.length != 0
			&& document.all("txtRequestQty").value.length != 0 && !document.all("chkAllUnits").checked)
		{
			var qty = document.all("txtRequestQty").value * 1;
			var CertQty = document.all("txtCertificatesCount").value * 1;
			if (CertQty <= 0)
			{
				sErrors = sErrors +"<LI>" + "No of SOA should be greater than 0";							
			}
			if (qty <= 0)
			{
				sErrors = sErrors +"<LI>" + "No of Requested Quantity should be greater than 0";							
			}				
			if (CertQty > 0 && qty > 0)
			{	
				if(CertQty > qty)
				{
					if(document.all("optCertLetter_C").checked)
						sErrors = sErrors +"<LI>" + "No of SOA should not be greater than requested quantity.";
				}
			}	
		}				
			//Certificate Detail validations
			var oRow;
			var cur_row; 
			var cur_cell;
			var CertNo;
			var CertNoTo;			
			var TempCertQuantity = 0;
			var FolioNo;
			var Qty;
			var DnrFrom;
			var DnrTo;
			
			CertNo	 = document.getElementsByName("txtCertNo");
			CertNoTo = document.getElementsByName("txtCertNoTo");
			FolioNo = document.getElementsByName("txtFolioNo");
			Qty = document.getElementsByName("txtQty");
			DnrFrom = document.getElementsByName("txtFromDNR");
			DnrTo = document.getElementsByName("txtToDNR");
										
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
				if (Qty[i].value == "" || Qty[i].value=="0")
					sErrors = sErrors +"<LI>" + "Enter Quantity for Sr No " + (i+1);			
			}	
			//DNR From
			for (var i=0; i < DnrFrom.length; i++)
			{
				if (DnrFrom[i].value == "")
					sErrors = sErrors +"<LI>" + "Enter DNR From No. for Sr No " + (i+1);			
			}	
			//DNR To
		/*	for (var i=0; i < DnrTo.length; i++)
			{
				if (DnrTo[i].value == "")
					sErrors = sErrors +"<LI>" + "Enter DNR To No. for Sr No " + (i+1);			
			}		
		*/
			//Check for the range of DNR From and To
			for (var i=0; i < DnrFrom.length; i++)
			{
				if (DnrFrom[i].value * 1 > DnrTo[i].value * 1)
					sErrors = sErrors +"<LI>" + "DNR From cannot be greater than DNR To for Sr No " + (i+1);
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
			
		//  Certificates Count Check.			
			var strTmpCertCnt = document.all("txtCertificatesCount").value;		
			var iCertNoFrom = 0;	
			var iCertNoTo	= 0;
			/*
			if(strTmpCertCnt != "")
			{									
				for (var i=0; i < CertNo.length; i++)
				{		
					if(CertNo[i].value != "")
					{
						iCertNoFrom = CertNo[i].value;			
					}
					if(CertNoTo[i].value != "")
					{
						iCertNoTo   = CertNoTo[i].value;
					}
					TempCertQuantity = TempCertQuantity + ( iCertNoTo - iCertNoFrom ) + 1;					
				}						
				if(document.all("optCertLetter_C").checked)
				{
					if(Qty.length!=0)
					{
						if(TempCertQuantity < strTmpCertCnt || TempCertQuantity > strTmpCertCnt)
						{
							sErrors = sErrors +"<LI>" + "Certificate count does not match with requested No. of Certificates.";
						}
					}
				}
			}	
			*/
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";			
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				var fromDate=document.all("txtDocReceivedDate").value;
				var toDate=document.all("txtBusinessDate").value;
				var DateDiff;
				if(!compareDates(fromDate,toDate))
				{
				alert("Document Received date must be less than or equal from bussiness date");
				return(false);
				}
				DateDiff=getDateDiff(fromDate,toDate);  
				if(DateDiff > 7)
				{
				alert("Document Received date and bussiness date difference can not be greater than 7 days");
				return(false);
				}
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
			if (bLoadDefaults)
			{	
				loadDefaultValues();	
			}	
			addhandlers(document.all);
			InitializeMenuArea();	
			if(document.all("optLockedBal").checked == true)
			{
				optLockedBal_onClick()
			}
			else
			{
				optFreeBal_onClick();
			}
			if(document.all("optCertLetter_C").checked==true)
				allowCertDtls('C')
			if(document.all("optCertLetter_L").checked==true)
				allowCertDtls('L')
			if(document.all("optCertLetter_M").checked==true)
				allowCertDtls('M')
			
			try
			{
				document.all("cmdPrev").style.display =document.all("cmdNext").style.display;
			}
			catch(e)
			{
				document.all("cmdPrev").style.display = "none";		
			}

			try
			{
				document.all("hdnRejectionCode").value == "0"
			}catch(e){}
			
			var txtSlipSeries = document.all("txtSlipSeries");
			try {txtSlipSeries.focus();} catch(e){}
			
			var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			if(showSignatureToBranch(BranchCode)) 
			{
				if(document.all("txtClientId").value.length==0)
				{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
				}
				else
				getClientSignature('',document.all("txtClientId").value);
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
		
			document.all("txtBusinessDate").readOnly = true;
		}
		
		function getSignatureClientId()
		{
			return document.all("txtClientId").value;
		}
		
		function ClearDetails()
		{
			var oTable;
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value="";
			document.all("txtCertificatesCount").value="";
			document.all("txtRequestQty").value="";
			document.all("txtRemarks").value="";
			document.all("txtSlipSeries").value = "";;
			document.all("txtFolioNumber").value="";
			document.all("txtSlipNo").value="";
			document.all("txtSlipSrlNo").value="1";
			document.all("txtClientId").value="";						
			//document.all("txtInstId").value = "" ;						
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
			document.all("chkAllUnits").checked=false;
			document.all("lstLockReason").value="0";
			document.all("optCertLetter_C").checked=true;
			for (i=oTable.rows.length-1; i > 0; --i)
				oTable.deleteRow(i);	
			document.all("txtDocReceivedDate").value="dd/mm/yyyy";
			document.all("txtRBIReferenceNo").value = "";
			document.all("txtCRNNo").value = "";
		}
		
		function txtClientId_onChange()
		{
			document.all("txtClientName").value="";
			document.all("txtSecondHolderName").value="";
			document.all("txtThirdHolderName").value="";
		}
		function txtISINNo_onChange()
		{
			document.all("txtISINShortName").value="";	
		}
		function txtSlipNo_OnChange()		
		{
			if(document.all("txtSlipNo").value !="")
			{
				GET_DECRIPTION_FOR_CODE('DEMAT','INWARDSLIPS','A'+','+document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value,'optDelivery,txtSlipSeries,txtSlipNo,txtSlipSrlNo,txtClientId,txtClientName,chkFAX,lstCcInfo,txtExecutionDate');
				txtClientId_onChange();
				GET_DECRIPTION_FOR_CODE('DEMAT','HOLDER',document.all('txtClientId').value,'txtClientName,txtSecondHolderName,txtThirdHolderName');
			}
		}
		function allowCertDtls(sLetterCert)
		{
			if (sLetterCert=="C")
			{
				document.all("cmdCertificateDetails").disabled = false;
				document.all("txtCertificatesCount").readOnly = false;
				document.all("chkAllUnits").checked = false;
				document.all("chkAllUnits").disabled = true;
				//chkAllUnits_OnClick();
				document.all("txtRequestQty").readOnly = false;
			}
			else
			{
				oTable = document.all("tblCertDetails");
				if(document.getElementById("txtSrNo")!=null)
				{
					if (sLetterCert=="L")
						var RetVal = confirm("Selection of Letter Option will remove the Certificate Details ,\n Do you want to continue ?");
					else if (sLetterCert=="M")
						var RetVal = confirm("Selection of Mutual Fund Option will remove the Certificate Details ,\n Do you want to continue ?");
					if(RetVal==false)
					{
						document.all("optCertLetter_C").checked = true;
						document.all("cmdCertificateDetails").disabled = false;
						document.all("txtCertificatesCount").readOnly = false;
						return;
					}
					else
					{
						document.all("cmdCertificateDetails").disabled = true;
						if (sLetterCert=="M")
							document.all("txtCertificatesCount").readOnly = false;
						else
							document.all("txtCertificatesCount").readOnly = true;
					}
				}
				for (i=oTable.rows.length-1; i >= 0; --i)
					oTable.deleteRow(i);	
			}
			if (sLetterCert=="M")
			{
				document.all("lblCertificate").innerText = "No of SOA";
				//document.all("txtFolioNumber").value = "";
				//document.all("txtCertificatesCount").value = "";
				document.all("trFolioNumber").style.display = "inline";
				document.all("txtCertificatesCount").readOnly = false;
				document.all("chkAllUnits").disabled = false;
				chkAllUnits_OnClick();
				//document.all("txtRequestQty").readOnly = true;
				document.all("txtSlipSrlNo").readOnly = false;
			}
			else
			{
				document.all("lblCertificate").innerText = "No of Certificates";
				document.all("txtFolioNumber").value = "";
				if (sLetterCert=="L")
					document.all("txtCertificatesCount").value = "";
				document.all("trFolioNumber").style.display = "none";
				if (sLetterCert=="L")
				{
					document.all("txtCertificatesCount").value = "1";
					document.all("txtCertificatesCount").readOnly = true;
					document.all("chkAllUnits").checked = false;
					document.all("chkAllUnits").disabled = true;
					document.all("txtRequestQty").readOnly = false;
				}
				document.all("txtSlipSrlNo").readOnly = true;
				//document.all("txtSlipSrlNo").value="1";
			}
		}		
		
		function CmdCheckList_onclick()
		{	
			if(document.all("txtSlipNo").value=="" && document.all("txtSlipSeries").value=="" )
			{
				alert("Enter Slip Series and Slip No.");
				return false;
			}
			//&SlipNo="+sSlipNo+"&SlipSeries="+sSlipSeries
			var sSlipNo;
			var sSlipSeries;
			if(document.all("txtSlipNo").value!="")
			{
				sSlipNo= document.all("txtSlipNo").value;
			}
			else
			{
				sSlipNo= null;
			}
			if(document.all("txtSlipSeries").value!="")
			{
				sSlipSeries= document.all("txtSlipSeries").value;
			}
			else
			{
				sSlipSeries= null;
			}
			//MODE=SAVE&SlipNo="+sSlipNo+"&SlipSeries="+sSlipSeries+"&ChkSum="+checkSum;
			//retVal = window.showModalDialog("../NSDL/frmDematCheckList.aspx?MODE=CHKLIST&SlipNo=424734&SlipSeries=null"); 
			retVal = window.showModalDialog("../NSDL/frmDematCheckList.aspx?MODE=CHKLIST&SlipNo="+sSlipNo+"&SlipSeries="+sSlipSeries); 
			return false;
		} 

function chkAllUnits_OnClick()
{
if(document.all("chkAllUnits").checked== true)
{
	document.all("txtRequestQty").value="";
	document.all("txtRequestQty").readOnly = true;
}
else
{
	document.all("txtRequestQty").readOnly = false;
}

}

		</script>
	</HEAD>
	<body tabIndex="-1" onload="body_onload()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 100%; VISIBILITY: visible; TOP: 10px; LEFT: 13px"><input id="hdnHelpFileName" value="..\nsdl\help\1033\help_demat.htm" type="hidden" name="hdnHelpFileName">&nbsp;<INPUT style="WIDTH: 10px; HEIGHT: 22px" id="hdnDefaultValuesXml" size="1" type="hidden"
				name="hdnDefaultValues" runat="server">
			<TABLE id="Table1" width="95%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<asp:label id="lblTitle" runat="server" Width="285px" CssClass="pageTitle">Demat Instruction</asp:label><br>
							<asp:label id="lblMessage" runat="server" Width="563px" CssClass="clsMsg" ForeColor="#C00000"></asp:label><br>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								id="Table2" width="100%">
								<TR>
									<TD style="WIDTH: 128px; HEIGHT: 24px" width="128"><asp:label id="lblIsInMsg" runat="server" Width="145px" ForeColor="#C04000" Font-Bold="True"></asp:label></TD>
									<TD style="WIDTH: 363px; HEIGHT: 24px" width="363"></TD>
									<TD style="WIDTH: 50%; HEIGHT: 24px" colSpan="2">
										<TABLE id="Table3" border="0" cellSpacing="0" cellPadding="0" width="100%">
											<TR>
												<TD style="WIDTH: 94px; HEIGHT: 24px" width="94">
													<div id="lblinstid" runat="server">Inst Id</div>
												</TD>
												<TD width="20%">&nbsp;<INPUT style="WIDTH: 106px; HEIGHT: 20px" id="txtInstId" class="InputText" tabIndex="-1"
														readOnly name="txtInstId" runat="server"></TD>
												<TD width="30%">&nbsp;Business Date</TD>
												<TD width="20%"><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtBusinessDate" class="InputText" tabIndex="-1"
														readOnly size="8" name="txtBusinessDate" runat="server" disabled></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<tr>
								<TR>
									<TD style="WIDTH: 128px">Type</TD>
									<TD style="WIDTH: 363px"><INPUT style="WIDTH: 20px; HEIGHT: 20px" id="optCertLetter_C" tabIndex="11" onclick="allowCertDtls('C');"
											value="C" CHECKED type="radio" name="optCertLatter" runat="server">Cerificate
										<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="optCertLetter_L" tabIndex="11" onclick="allowCertDtls('L');"
											value="L" type="radio" name="optCertLatter" runat="server">Letter <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="optCertLetter_M" tabIndex="11" onclick="allowCertDtls('M');"
											value="M" type="radio" name="optCertLatter" runat="server">Statement of 
										Accounts(MF)</TD>
									<TD></TD>
									<TD></TD>
								</TR>
				</TR>
				<tr>
					<td style="WIDTH: 128px; HEIGHT: 24px" width="128"><P>Slip Number</P>
					</td>
					<td style="WIDTH: 363px; HEIGHT: 24px" width="363"><INPUT style="WIDTH: 46px; HEIGHT: 20px" id="txtSlipSeries" class="InputText" tabIndex="1"
							onchange="txtSlipNo_OnChange();" maxLength="8" size="4" name="txtSlipNo" runat="server"><INPUT style="WIDTH: 91px; HEIGHT: 20px" id="txtSlipNo" class="InputText" tabIndex="1"
							onchange="txtSlipNo_OnChange();" maxLength="16" size="12" name="txtSlipNo" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSlipNo" class="InputButton" tabIndex="2"
							onclick="cmdSearchSlipNo_Onclick();" runat="server" value="Save">...</BUTTON></td>
					<td colSpan="2">Inst&nbsp;Serial No&nbsp;&nbsp;&nbsp;&nbsp; <INPUT style="WIDTH: 65px; HEIGHT: 20px" id="txtSlipSrlNo" class="InputText" tabIndex="-1"
							readOnly maxLength="5" name="txtSlipSrlNo" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnWarnings" size="1" type="hidden" name="hdnWarnings"
							runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnSuppressWarnings" size="1" type="hidden"
							name="hdnSuppressWarnings" runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnOPMode" size="1" type="hidden" name="hdnOPMode"
							runat="server"></td>
				</tr>
				<TR style="DISPLAY: none" id="InstrDtls" runat="server">
					<TD style="WIDTH: 128px" width="128">Instruction No</TD>
					<TD style="WIDTH: 363px" width="363"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtInstrNo" class="InputText" tabIndex="-1"
							readOnly name="Text1" runat="server"></TD>
					<TD colSpan="2">Inst Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; <INPUT style="WIDTH: 170px; HEIGHT: 20px" id="txtInstrStatus" class="InputText" tabIndex="-1"
							readOnly size="23" name="txtInstrStatus" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px">Client Id&nbsp;</TD>
					<TD style="WIDTH: 363px"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtClientId" class="InputText" tabIndex="4"
							onchange="txtClientId_onChange();GET_DECRIPTION_FOR_CODE('DEMAT','HOLDER',this.value,'txtClientName,txtSecondHolderName,txtThirdHolderName')"
							maxLength="8" width="137" height="20" name="txtClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchClient" class="InputButton" tabIndex="5"
							onclick="cmdSearchClient_OnClick();" runat="server" value="Save">...</BUTTON></TD>
					<TD colSpan="2"><INPUT style="WIDTH: 270px; HEIGHT: 20px" id="txtClientName" class="InputText" tabIndex="-1"
							readOnly maxLength="0" width="271" size="31" height="20" name="txtClientName" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px"></TD>
					<TD style="WIDTH: 363px"><INPUT id="hdnLastModified" type="hidden" name="Hidden1" runat="server"></TD>
					<TD colSpan="2"><INPUT style="WIDTH: 270px; HEIGHT: 20px" id="txtSecondHolderName" class="InputText" tabIndex="-1"
							readOnly width="271" size="35" height="20" name="txtSecondHolderName" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px"></TD>
					<TD style="WIDTH: 363px"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRejectionCode" value="0" size="1" type="hidden"
							name="hdnRejectionCode" runat="server"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnHasWarnings" size="1" type="hidden" name="hdnHasWarnings"
							runat="server"></TD>
					<TD colSpan="2"><INPUT style="WIDTH: 270px; HEIGHT: 20px" id="txtThirdHolderName" class="InputText" tabIndex="-1"
							readOnly width="271" size="35" height="20" name="txtThirdHolderName" runat="server" Enabled="False"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px">ISIN</TD>
					<TD style="WIDTH: 363px"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtISINNo" class="InputText" tabIndex="9"
							onchange="txtISINNo_onChange();GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',this.value,'txtISINShortName,')" maxLength="12"
							width="134" height="20" name="txtISINNo" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchISIN" class="InputButton" tabIndex="10"
							onclick="cmdSearchISIN_Onclick();" name="cmd" runat="server" value="...">...</BUTTON></TD>
					<TD colSpan="2"><INPUT style="WIDTH: 270px; HEIGHT: 20px" id="txtISINShortName" class="InputText" tabIndex="-1"
							readOnly width="271" size="35" height="20" name="txtISINShortName" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px; HEIGHT: 24px">Requested Qty</TD>
					<TD style="WIDTH: 363px; HEIGHT: 24px"><INPUT id="chkAllUnits" tabIndex="25" onclick="chkAllUnits_OnClick();" width="68" type="checkbox"
							name="chkAllUnits" runat="server">&nbsp;All Units<INPUT style="WIDTH: 137px; HEIGHT: 20px" dir="rtl" id="txtRequestQty" class="InputText"
							tabIndex="12" maxLength="15" width="134" size="12" height="20" name="txtRequestQty" runat="server" >&nbsp;<BUTTON accessKey="v" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px; FONT-WEIGHT: bold"
							id="cmdValuation" class="InputButton" onclick="cmdValuation_onclick();" name="cmd" runat="server" value="...">V</BUTTON>
                    </TD>
                         <td colSpan="2">  <span id="NumerWords"></span></td> 
			    </TR>
               <TR>
					<TD style="HEIGHT: 24px" colSpan="1">
						<DIV style="WIDTH: 104px; DISPLAY: inline; HEIGHT: 13px" id="lblCertificate" ms_positioning="FlowLayout">No 
							of Certificates</DIV>
                        	</TD>
                        <TD >
						<INPUT style="WIDTH: 80px; HEIGHT: 20px" dir="rtl" id="txtCertificatesCount" class="InputText"
							tabIndex="13" maxLength="9" width="134" size="7" height="20" name="txtCertificatesCount"
							runat="server">
                            </TD>
				
				</TR>
				<TR>
					<TD style="WIDTH: 128px">Balance Type</TD>
					<TD><INPUT id="optFreeBal" tabIndex="7" onclick="optFreeBal_onClick();" value="F" CHECKED type="radio"
							name="optBalanceType" runat="server">Free&nbsp; <INPUT id="optLockedBal" tabIndex="7" onclick="optLockedBal_onClick();" value="L" type="radio"
							name="optBalanceType" runat="server">&nbsp;Lock-in</TD>
					<TD colSpan="2"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px">Lockin Details Reason</TD>
					<TD><SELECT style="WIDTH: 156px" id="lstLockReason" tabIndex="7" name="lstLockReason" runat="server">
							<OPTION selected value="0">None</OPTION>
							<OPTION value="1">Employee Quota</OPTION>
							<OPTION value="2">Director/Relative Quota</OPTION>
							<OPTION value="3">Preferential Quota</OPTION>
							<OPTION value="4">Promoters Quota</OPTION>
							<OPTION value="5">Underwriters Quota</OPTION>
							<OPTION value="6">54E(A) Capital Gains</OPTION>
							<OPTION value="7">54E(B) All Capital Gains</OPTION>
							<OPTION value="8">Tax Savings Scheme</OPTION>
							<OPTION value="9">Pre IPO Share</OPTION>
							<OPTION value="10">Locked Certificate</OPTION>
							<OPTION value="11">Postal Cert.</OPTION>
						</SELECT></TD>
					<TD>Lockin Release&nbsp;Date</TD>
					<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtLockReleaseDt" class="inputtext" tabIndex="7"
							value="dd/mm/yyyy" maxLength="10" name="txtLockReleaseDt" runat="server"></TD>
				</TR>
				<TR id="trFolioNumber">
					<TD style="WIDTH: 128px">
						<DIV style="WIDTH: 104px; DISPLAY: inline; HEIGHT: 13px" id="Div1" ms_positioning="FlowLayout">Folio 
							Number</DIV>
					</TD>
					<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" dir="ltr" id="txtFolioNumber" class="InputText"
							tabIndex="14" maxLength="20" width="134" height="20" name="txtFolioNo" runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none">
					<TD style="WIDTH: 128px; HEIGHT: 21px"><asp:label id="lblValuation" runat="server" Width="86px">Valuation</asp:label></TD>
					<TD style="WIDTH: 363px; HEIGHT: 21px"><INPUT style="DIRECTION: rtl; HEIGHT: 20px" id="txtValuation" class="InputText" disabled
							value="0" readOnly name="txtValuation" runat="server">&nbsp;</TD>
					<TD></TD>
					<TD style="HEIGHT: 21px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px; HEIGHT: 21px"><asp:label id="lblAcceptedQty" runat="server" Width="100px">Accepted Quantity</asp:label></TD>
					<TD style="WIDTH: 363px; HEIGHT: 21px"><INPUT style="DIRECTION: rtl; HEIGHT: 20px" id="txtAcceptedQty" class="InputText" disabled
							tabIndex="-1" value="0" name="txtAcceptedQty" runat="server"></TD>
					<TD colSpan="2"><asp:label id="lblRejectedQty" runat="server" Width="100px">Rejected Qty</asp:label>&nbsp;<INPUT style="WIDTH: 80px; DIRECTION: rtl; HEIGHT: 20px" id="txtRejectedQty" class="InputText"
							disabled tabIndex="-1" value="0" size="8" name="txtRejectedQty" runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none" id="RejAccpDate" runat="server">
					<TD style="WIDTH: 128px; HEIGHT: 19px"></TD>
					<TD style="WIDTH: 363px; HEIGHT: 19px"></TD>
					<TD style="WIDTH: 140px; HEIGHT: 19px">Rejection Acceptance Date</TD>
					<TD style="HEIGHT: 19px"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtRejAccDate" class="InputText" value="dd/mm/yyyy"
							maxLength="10" size="8" name="txtRejAccDate" runat="server"> <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnIsRelodge" size="1" type="hidden" name="hdnIsRelodge"
							runat="server"> <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRelodgeInstId" type="hidden" name="hdnRelodgeInstId"
							runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none" id="BORej" runat="server">
					<TD style="WIDTH: 128px">Rejected Reason
					</TD>
					<TD colSpan="3"><TEXTAREA style="WIDTH: 404px; HEIGHT: 32px" id="txtBORejReason" tabIndex="7" cols="48" readOnly
							name="txtBORejReason" runat="server">										</TEXTAREA></TD>
				</TR>
				<TR style="DISPLAY: none" id="DPMRej1" runat="server">
					<TD style="WIDTH: 128px">Rejected Reason 1</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 402px; HEIGHT: 20px" id="txtDPMRejReason1" class="InputText" disabled
							tabIndex="-1" name="txtDPMRejReason1" runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none" id="DPMRej2" runat="server">
					<TD style="WIDTH: 128px">Rejected Reason 2</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 402px; HEIGHT: 20px" id="txtDPMRejReason2" class="InputText" disabled
							tabIndex="-1" name="txtDPMRejReason2" runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none" id="DPMRej3" runat="server">
					<TD style="WIDTH: 128px">Rejected Reason 3</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 402px; HEIGHT: 20px" id="txtDPMRejReason3" class="InputText" disabled
							tabIndex="-1" name="txtDPMRejReason3" runat="server"></TD>
				</TR>
				<TR style="DISPLAY: none" id="DPMRej4" runat="server">
					<TD style="WIDTH: 128px">Rejected Reason 4</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 402px; HEIGHT: 20px" id="txtDPMRejReason4" class="InputText" disabled
							tabIndex="-1" name="txtDPMRejReason4" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px">Document Received Date</TD>
					<TD colSpan="3"><INPUT style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px" id="txtDocReceivedDate" class="inputtext"
							tabIndex="13" value="dd/mm/yyyy" maxLength="10" name="txtDocReceivedDate" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px">RBI Reference No</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtRBIReferenceNo" class="InputText" tabIndex="14"
							name="txtRBIReferenceNo" runat="server" maxLength="30"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px">Remarks</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 471px; HEIGHT: 20px" id="txtRemarks" class="InputText" tabIndex="14"
							maxLength="20" width="202" size="73" height="20" name="txtRemarks" runat="server"></TD>
				</TR>
                <!-- Added By Chandani to Add CRN No -->
                <TR>
					<TD style="WIDTH: 128px">CRN No</TD>
					<TD colSpan="3"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtCRNNo" class="InputText" tabIndex="15"
							maxLength="30"  size="73" height="20" name="txtCRNNo" runat="server"></TD>
				</TR>
                <!-- END -->
				<TR>
					<TD style="BACKGROUND-COLOR: #d0d5d0; WIDTH: 128px; HEIGHT: 15px; CURSOR: hand; FONT-WEIGHT: bold"
						onkeydown="ToggleCert()"><U tabIndex="15" onclick="toggleTblCertDetail()">Certificate 
							Details</U></TD>
					<TD style="WIDTH: 363px; HEIGHT: 15px"><INPUT style="DISPLAY: none" id="cmdCertificateDetails" class="InputButton" tabIndex="16"
							onclick="cmdCertificateDetails_OnClick(),addhandlers(document.all);" value="+" type="button" name="cmdCertificateDetails"
							runat="server"></TD>
					<!--<TD style="WIDTH: 65px; CURSOR: hand; HEIGHT: 16px; BACKGROUND-COLOR: #999999" colspan="3" onkeypress="toggleTblCertDetail()" onclick="toggleTblCertDetail()"><U tabIndex="9">CertificateDetails</U>!-->
					<!--<TD><INPUT class="InputButton" id="cmdCertificateDetails" style="DISPLAY: none" onclick="cmdCertificateDetails_OnClick(),addhandlers(document.all);" type="button" value="+"></TD>!-->
					<TD style="HEIGHT: 15px"></TD>
				</TR>
				<TR style="DISPLAY: none" id="trCertDetails" runat="server">
					<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
						colSpan="4">
						<TABLE id="tblCertDetails" border="0" cellSpacing="1" cellPadding="1" width="100%" runat="server">
							<TR>
								<TD>SR NO</TD>
								<TD>CERTIFICATE FROM</TD>
								<TD>CERTIFICATE TO</TD>
								<TD>FOLIO NO</TD>
								<TD>QUANTITY</TD>
								<TD>DNR FROM</TD>
								<TD>DNR TO</TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 128px"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="CmdCheckList" class="inputButton" tabIndex="24"
							onclick="return CmdCheckList_onclick();" value="CheckList" type="submit" name="CmdCheckList"></TD>
					<TD style="WIDTH: 356px" align="right">&nbsp; <INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnLastModifiedOn" size="1" type="hidden"
							name="Hidden1" runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnNextInstId" size="1" type="hidden" name="hdnNextInstId"
							runat="server"></TD>
					<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="25" width="68" CHECKED type="checkbox" name="chkBillable"
							runat="server">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="chkFAX" disabled tabIndex="26" width="108" type="checkbox" name="chkFAX" runat="server">&nbsp;FAX 
						Indemnity <INPUT id="chkTransposition" disabled tabIndex="18" type="checkbox" name="chkTransposition"
							runat="server"> &nbsp;Transposition&nbsp;</TD>
				</TR>
				<TR>
					<TD colSpan="4" align="right"></TD>
				</TR>
				<TR>
					<TD colSpan="4" align="right">
						<TABLE id="tblSearchFilter" border="1" cellSpacing="1" cellPadding="1" width="332">
							<TR>
								<TD align="right">Search Filter<INPUT onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px" id="txtSearchInstCategory"
										class="InputText" tabIndex="18" value="B" maxLength="1" width="137" size="1" height="20" name="txtSearchInstCategory"
										runat="server"><INPUT style="WIDTH: 31px; HEIGHT: 20px" id="txtSearchInstType" class="InputText" tabIndex="19"
										value="901" readOnly maxLength="3" width="137" size="1" height="20" name="txtSearchInstType" runat="server"><INPUT onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px" id="txtSearchBranchCode"
										class="inputtext" tabIndex="20" maxLength="3" width="137" height="20" name="txtSearchInstType" runat="server"><INPUT onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px" id="txtSearchInstIdNumeric"
										class="inputtext" tabIndex="21" maxLength="7" name="Text2" runat="server"></TD>
							</TR>
						</TABLE>
				<TR>
					<TD colSpan="4" align="right">
						<TABLE id="Table4" border="0" cellSpacing="0" cellPadding="0">
							<TR>
								<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdSetRejectionReason" class="inputButton"
										tabIndex="24" onclick="return cmdSetRejectionReason_onclick();" value="Set Reason"
										type="button" name="cmdSetRejectionReason" runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdCancel" class="inputButton" tabIndex="22"
										onclick=" return CancelInst();" value="Cancel" type="submit" name="cmdCancel" runat="server"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdReject" class="inputButton" tabIndex="23"
										onclick=" return RejectInst();" value="Reject" type="submit" name="cmdReject" runat="server"><INPUT accessKey="x" style="WIDTH: 80px; HEIGHT: 20px" id="cmdRelease" class="inputbutton"
										tabIndex="25" onclick="return ReleaseInst();" value="Release" type="submit" name="cmdRelease" runat="server"><INPUT accessKey="e" style="WIDTH: 40px; HEIGHT: 20px" id="cmdPrev" class="inputbutton"
										tabIndex="26" onclick="cmdPrev_Click();" value="Prev" type="submit" name="cmdPrev" runat="server"><INPUT accessKey="x" style="WIDTH: 40px; HEIGHT: 20px" id="cmdNext" class="inputbutton"
										tabIndex="27" onclick="cmdNext_Click();" value="Next" type="submit" name="cmdNext" runat="server"><INPUT accessKey="G" style="WIDTH: 80px; HEIGHT: 20px" id="cmdRelodge" class="InputButton"
										tabIndex="28" value="Relodge" type="button" name="cmdRelodge" runat="server"></TD>
								<TD><asp:button accessKey="R" id="cmdReloadValues" tabIndex="29" runat="server" Width="80px" CssClass="inputButton"
										Height="20px" Visible="False" BorderStyle="Groove" Text="Reset"></asp:button></TD>
								<TD><INPUT accessKey="N" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNew" class="InputButton"
										tabIndex="30" value="New" type="button" name="cmdNew" runat="server"></TD>
								<TD><INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdOnlySave" class="inputbutton"
										tabIndex="31" onclick="return(validateForm());" value="Save" type="submit" runat="server"></TD>
								<TD><INPUT accessKey="W" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveNew" class="InputButton"
										tabIndex="32" onclick="return(validateForm());" value="Save &amp; New" type="submit"
										name="cmdSaveNew" runat="server"></TD>
								<TD><INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
										onclick="return validateForm()" value="Confirm" type="submit" name="cmdConfirm" runat="server"><INPUT accessKey="P" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveCopy" class="InputButton"
										tabIndex="33" onclick="return(validateForm());" value="Save &amp; Copy" type="submit" name="cmdSaveCopy" runat="server"></TD>
								<TD><BUTTON accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
										tabIndex="34" onclick="ClearDetails();" runat="server">Clear</BUTTON></TD>
								<TD><INPUT accessKey="s" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSaveDefaultValues" class="inputbutton"
										onclick="getDefaultValues(document.all);" value="Set" type="button" name="cmdSaveDefaultValues"
										runat="server"><asp:button accessKey="B" id="cmdBack" tabIndex="35" runat="server" Width="40px" CssClass="inputButton"
										Height="20px" Visible="False" BorderStyle="Groove" Text="Back"></asp:button></TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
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
								<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtEntryBy" class="InputText" readOnly width="137"
										size="50" height="20" name="txtEntryBy" runat="server"></td>
							</tr>
							<tr>
								<td>Authorized By</td>
								<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtAuthoBy" class="InputText" readOnly width="137"
										size="35" height="20" name="txtAuthoBy" runat="server"></td>
							</tr>
							<tr>
								<td>Authorized By2</td>
								<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtAuthoBy2" class="InputText" readOnly width="137"
										size="35" height="20" name="txtAuthoBy2" runat="server">&nbsp;
								</td>
							</tr>
							<tr>
								<td>Last Modified On</td>
								<td colSpan="3"><input style="WIDTH: 350px; HEIGHT: 20px" id="txtLastModifiedBy" class="InputText" readOnly
										width="137" size="35" height="20" name="txtLastModifiedBy" runat="server">&nbsp;
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
			</form></td></TR></TABLE></DIV>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			id="divErrors" runat="server"></SPAN></div>
	</body>
</HTML>
