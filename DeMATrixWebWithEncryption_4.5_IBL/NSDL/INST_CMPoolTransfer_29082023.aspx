<%@ Page language="c#" Codebehind="INST_CMPoolTransfer.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_CMPoolTransfer" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title></title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var price;
		var MarketFlag;
		var AcctTypeFlag="CM";
		var remarkRequiredFlag  = ""; 					
		var selectedCC ;
		var selectedMarket ;								
		var selectedTargetMarket ;		
		var selectedTargetCC ;
		var bLoadDefaults;
		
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
					
					//document.all("hdnNextInstId").value = currInstId;
					//alert("No records to display");		
					//return true;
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
		function ReleaseInst()
		{
		//Added on 10-May
			//alert("hdnHasWarnings:"+document.all("hdnHasWarnings").value );
			if(document.all("hdnHasWarnings").value == "Y")
			{
				//alert(1);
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
						var InstId =  document.all("txtInstId").value;
						var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
						var InstCode;
						var sInstId="";
						sInstId = InstId+'$'+ClientTimeStamp;
						
					/*	if(document.all("optDelivery").checked==true)
							ReleaseInstruction("D",instid,last_mod);
						else
							ReleaseInstruction("Q",instid,last_mod);
					*/
							if(document.all("optDelivery").checked==true)
								InstCode="D";
							else
								InstCode="Q";
					
							var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
							//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
							var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
							//alert(sURL);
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
							//alert("szReply:"+szReply);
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
				}	
					else
					{
					try
					{
						var InstId =  document.all("txtInstId").value;
						var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
						var InstCode;
						var sInstId="";
						sInstId = InstId+'$'+ClientTimeStamp;
						
					/*	if(document.all("optDelivery").checked==true)
							ReleaseInstruction("D",instid,last_mod);
						else
							ReleaseInstruction("Q",instid,last_mod);
					*/
							if(document.all("optDelivery").checked==true)
								InstCode="V";
							else
								InstCode="R";
					
							var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
							//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
							var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
							//alert(sURL);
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
							//alert("szReply:"+szReply);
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
			
			var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
			var InstCode;
		
			if(document.all("optDelivery").checked==true)
				InstCode="V";
			else
				InstCode="R";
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
		function cmdSetRejectionReason_onclick()
		{	
			var rejectionReasonCode ; 		
			var retVal ; 				
			var currInstId =  document.all("txtInstId").value;
			//var instCode = currInstId.substring(0,1);
			//alert("Inst Code Is:"+instCode);
			var instCode ;
				if(document.all("optDelivery").checked==true)
				instCode="V";
			else
				instCode="R";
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
			
			var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
			var InstCode;
		
			if(document.all("optDelivery").checked==true)
				InstCode="V";
			else
				InstCode="R";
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

	function ShowErrorForNoNextRecord()
	{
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
			if(document.all("optDelivery").checked==true)
				instCode="V";
			else
				instCode="R";
				
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";
			return retStr ;
			
		}
	function loadCcMarketDetails()
	{
	CacheCmBpCcDetails();
		populateCcInfo('lstCcInfo','lstMarketType');
		populateCcInfo('lstTargetCcInfo','lstTargetMarketType');
		
		if (selectedCC  != null)	
		{								
			document.all("lstCcInfo").value=selectedCC;
			CcInfo_onchange('lstCcInfo','lstMarketType');
		}	
		if (selectedTargetCC  != null)	
		{								
			document.all("lstTargetCcInfo").value=selectedTargetCC;	
			CcInfo_onchange('lstTargetCcInfo','lstTargetMarketType');
		}
		
		if (selectedMarket != null)													
					document.all("lstMarketType").value= selectedMarket ;
			
		if (selectedTargetMarket != null)													
					document.all("lstTargetMarketType").value= selectedTargetMarket ;
	}
	function page_onload()
	{
		if (bLoadDefaults)
		{	
			loadDefaultValues();	
							
		}	
		if(document.all("cmdSaveCopy")!=null)
		{
			if(document.all("cmdSaveCopy").value!="Update")
			{
				document.all("cmdSaveCopy").accessKey="P";
			}
		}
	
		try{
			document.all("hdnRejectionCode").value == "0"
			}catch(e){}	
		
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
		
		
		document.all("txtBusinessDate").value=window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		loadCcMarketDetails();			
		if(document.all("hdnHideCcDetails").value=="true")
		{
		document.all("hdnHideCcDetails").value="false"
		}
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
			{
				getClientSignature('',document.all("txtClientId").value);
			}	
		}
		else
		{
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
		}		
		try{ document.all("txtSlipSeries").focus();  }catch(e){}
		var mSlipNo = trim(document.all("txtSlipNo").value);
		var mIsin = trim(document.all("txtISINNo").value);
		if((mSlipNo != "") && (mIsin==""))
		{
		document.all("txtISINNo").focus(); 
		}
		//Block Mechanism
        chkShowCPCode_onclick();
	}		
	
	function cmdValuation_onclick()
	{
		var IsinNo = document.all("txtISINNo").value;
		var Quantity = document.all("txtQuantity").value;
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		getValuation(IsinNo,Quantity,BusinessDate);
		return;
	}	

	function getSignatureClientId()
	{
	return document.all("txtClientId").value;
	}			
	function cmdSearchSlipNo_onclick() 
	{
		if(document.all("txtSlipNo").disabled==true)
		{
			document.all("cmdSearchSlipNo").blur();
			return;
		}
			
		var retVal;
		var oArg = new Object();
		
		if(document.all("optDelivery").checked==true)
			oArg.InstType='V';
		else
			oArg.InstType='R';
			
		retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 
		
		if(retVal != null)
		{
		ClearDetails();
			
			oRemark = document.all("txtRemarks") ; 		
			if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
			{				
				oRemark.value  = retVal.SlipSeries + retVal.SlipNo;					
			}
			document.all("txtExecutionDate").value=retVal.ExecutionDate;
			document.all("txtSlipSeries").value=retVal.SlipSeries;
			document.all("txtSlipNo").value=retVal.SlipNo;
			if(retVal.InstCount!=retVal.ActualInst)
				document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
			document.all("txtClientId").value=retVal.ClientId;
			document.all("txtClientName").value=retVal.FirstHolderName;
			document.all("hdnInstCount").value=retVal.InstCount;
			document.all("hdnInstPunched").value=retVal.ActualInst;
			document.all("txtSlipSrNo").value=retVal.InstSrNo;
			if(retVal.FaxIndemnity=="N")
				document.all("chkFax").checked=false;
			else
				document.all("chkFax").checked=true;
			if(retVal.BeneficiaryCategoryCode == 3)
			{		
								
				document.all("lstCcInfo").value=retVal.CCId;
				CcInfo_onchange('lstCcInfo','lstMarketType');
			}
			txtSlipNo_onChange();
		}
	
	}
	
	function ValidateInputForm()
	{
	
		var sErrors="";
		
		if(document.all("txtSlipNo").value.length == 0)
			sErrors = sErrors +"<LI>"+ "Invalid SlipNo";			
			
		
		
		if(document.all("txtSlipSrNo").value.length==0)
			sErrors = sErrors +"<LI>" + "Invalid Slip Serial No";
		else if(document.all("txtSlipSrNo").value *1 == 0)
		sErrors = sErrors +"<LI>"+ "Slip serial number greater than 0";		
		
			
		if(document.all("txtClientId").value.length==0)
			sErrors = sErrors +"<LI>" + "Invalid Source Client Id";
		 	
		
		if(document.all("lstCcInfo").value.length==0)
			sErrors = sErrors +"<LI>" + "From CC Id Reuired ";
			
		if(document.all("lstMarketType").value.length==0)
			sErrors = sErrors +"<LI>" + "From Market Type Required " ;
		
		if(document.all("lstTargetCcInfo").value  == "0" )
			sErrors = sErrors +"<LI>" + "Target CC Id Required";
			
		if(document.all("lstTargetMarketType").value  == "0")
			sErrors = sErrors +"<LI>" + "Target Market Type Required";
		
		
		if(document.all("txtFromSettlementNo").value.length==0)
			sErrors = sErrors +"<LI>" + "Invalid From Settlement No";	
		
		if(document.all("txtToCMBPId").value.length==0 || document.all("txtToCMBPId").value.length==2)
			sErrors = sErrors +"<LI>" + "Invalid entry CM BP Id";
		
		
	
		if(document.all("txtToSettlementNo").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Invalid To Settlement No";	
		}
		
		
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
		
				if(!((isDate(ExecutionDate)) || (isDate(ExecutionDate))))
				{
				sErrors = sErrors +"<LI>" + "Invalid Execution Date Format";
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

        //Block Mechanism Circular
        if (document.all("optDelivery").checked == true) {
            //if (document.all("ChkCustTranFlag").checked == true) {
            //    if (document.all("txtCPCode").value.trim() == "")
            //        sErrors = sErrors + "<LI>" + "CP Code is mandatory";
            //}

            // if (document.all("txtClientUCC").value.trim() == "")
            //    sErrors = sErrors + "<LI>" + "Client UCC is mandatory";

            // if (document.all("txtTradingMemberId").value.trim() == "")
            //    sErrors = sErrors + "<LI>" + "Trading Member Id is mandatory";

            //if (document.all("lstExchnageId").value == "00")
            //    sErrors = sErrors + "<LI>" + "Exchnage Id is mandatory";

            //if (document.all("lstSegmentId").value == "00")
            //    sErrors = sErrors + "<LI>" + "Segment Id is mandatory";

            //if (document.all("txtClientPan").value == "")
            //    sErrors = sErrors + "<LI>" + "Client Pan is mandatory";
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
		document.all("divErrors").innerHTML = sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
		return false;			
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
	
	
function cmdSearchClient_Onclick()
{
var retVal; 
var oArg = new Object();
	oArg.AcctType="CM";

retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
	if(retVal != null)
	{
	document.all("txtClientId").value=retVal.ClientId;
	document.all("txtClientName").value=retVal.FirstHolderName;
	if(retVal.FaxIndemnity=="N")
		document.all("chkFax").checked=false;
	else
		document.all("chkFax").checked=true;	
	if(retVal.BeneficiaryCategoryCode == 3)
		{
			var oldCcId = document.getElementById("lstCcInfo").value;
			var sCcId = retVal.CcId;
			if(sCcId != null)
			{
			document.getElementById("lstCcInfo").value=sCcId;	
			if(oldCcId != sCcId)
				CcInfo_onchange('lstCcInfo','lstMarketType');
			}
		}
	}
}

	function setCmBpCcId(CmBpId)
	{
	
		if(CmBpId != "" && CmBpId != "IN")
		{
			var oldCcId = document.getElementById("lstTargetCcInfo").value;
			var sCcId = getCcId(CmBpId);
			if(sCcId != null)
			{
			document.getElementById("lstTargetCcInfo").value=sCcId;	
			if(oldCcId != sCcId)
				CcInfo_onchange('lstTargetCcInfo','lstTargetMarketType');
			}
		}
		if(CmBpId == "" )
		{
			
			document.all("txtToCMBPId").value = "IN";
		}
	}
	
	function setCmCcId(ClientId)
	{
		var oldCcId = document.getElementById("lstCcInfo").value;
		var sCcId = getCmCcId(ClientId);
		if(sCcId != null)
		{
			document.getElementById("lstCcInfo").value=sCcId;	
			CcInfo_onchange('lstCcInfo','lstMarketType');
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
	document.all("txtISINShortName").value=retVal.CompanyName + "[" + retVal.IsinShortName + "]";
	}
	return;
}
function cmdSearchCMBPId_Onclick()
{
var retVal; 
retVal = window.showModalDialog("CMBPIdHelpList.htm"); 
	if(retVal != null)
	{
	document.all("txtToCMBPId").value=retVal.CMBPId ;
	document.all("txtToCMBPName").value=retVal.CMName ;
	//document.all("txtToCCId").value=retVal.CCId ;	
	//document.all("txtToCCName").value=retVal.CCName;
	document.all("lstTargetCcInfo").value=retVal.CCId;	
	CcInfo_onchange('lstTargetCcInfo','lstTargetMarketType');
	}
}

function cmdSearchFromMarketType_Onclick()
{
var CCId;
//CCId = document.all("txtFromCCId").value;
CCId = document.all("lstCcInfo").value;
if(CCId.length==0)
{
alert("From CC Id not selected");
return;
}
retVal = window.showModalDialog("MarketTypeHelpList.aspx?ccid="+CCId); 
if(retVal == null)
		{
		return;
		}

document.all("txtFromMarketType").value=retVal.MarketType;
document.all("txtFromMarketDesc").value=retVal.Description;
}

function cmdSearchToMarketType_Onclick()
{
var CCId;
//CCId = document.all("txtToCCId").value;
CCId = document.all("lstTargetCcInfo").value;

if(CCId.length==0)
{
alert("To CC Id not selected");
return;
}
retVal = window.showModalDialog("MarketTypeHelpList.aspx?ccid="+CCId); 
if(retVal == null)
		{
		return;
		}

document.all("txtToMarketType").value=retVal.MarketType;
document.all("txtToMarketDesc").value=retVal.Description;
}
function cmdSearchToSettlementNo_Onclick()
{
var CCId;
var MarketType;
var DeadLineDate;
	var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	CCId = document.all("lstTargetCcInfo").value;
	MarketType= document.all("lstTargetMarketType").value;
	if(MarketType==""){
	alert("Please Select Market Type ");
	}
	else
	{
	var retVal;
	var sLink="";	
	if (document.all("optReceipt").checked )
		{			
			sLink = "SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType;			
		}
	else if( document.all("optDelivery").checked )
	{		
		sLink = "SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="
			+MarketType+"&deadlinedate=GE"+BusinessDate; 
	}	
	retVal = window.showModalDialog(sLink); 		
	if(retVal == null)
		{
		return;
		}
	document.all("txtToSettlementNo").value=retVal.SettlementNo;
	document.all("lblDeadLineDateToSttmt").innerHTML = retVal.DeadLineDate;					
	
	}
	
}

function cmdSearchFromSettlementNo_Onclick()
{
var CCId;
var MarketType;
var DeadLineDate;

CCId = document.all("lstCcInfo").value;
MarketType = document.all("lstMarketType").value;

var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText; 
	if(MarketType == '')
	{
	alert("Please Select Market Type ");
	}
	else 
	{
	var retVal;
	var sLink ;
	if (document.all("optReceipt").checked )			
		{				
			DeadLineDate="GE"+BusinessDate; //non pay in					
			sLink = "SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate
		}
	else if (document.all("optDelivery").checked)	
		{		
			sLink =	"SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType				
		}	
	retVal = window.showModalDialog(sLink); 		
	if(retVal == null)
		{
		return;
		}
	document.all("txtFromSettlementNo").value=retVal.SettlementNo;
	document.all("lblDeadLineDateFromSttmt").innerHTML = retVal.DeadLineDate;
	}
 }

	function ClearDetails()
	{
			document.all("txtExecutionDate").value=window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("txtToCMBPId").value = "IN";			
			document.all("txtISINNo").value = "";
			document.all("txtISINShortName").value = "";
			document.all("txtQuantity").value = "";			
			document.all("txtFromSettlementNo").value = "";
			document.all("txtToSettlementNo").value = "";
			document.all("txtSlipSeries").value = "";
			document.all("txtSlipNo").value = "";
			document.all("txtSlipSrNo").value = "";
			document.all("txtClientId").value = "";
			document.all("txtClientName").value = "";
			document.all("txtToCMBPName").value = "";
			document.all("txtRemarks").value = "";
			document.all("lstCcInfo").value = "0";
			document.all("lstMarketType").value = "0";
			document.all("lstTargetCcInfo").value = "0";
			document.all("lstTargetMarketType").value = "0";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("txtEntryBy").value = "";
			document.all("txtAuthoBy").value = "";
			document.all("txtAuthoBy2").value = "";
			document.all("txtLastModifiedBy").value = "";
			document.all("frmClientSignature").src="";
	}	
		function ClearNewDetails()
		{
			document.all("txtSlipSrNo").value = (document.all("hdnInstPunched").value * 1)+1;
			document.all("txtISINNo").value = "";
			document.all("txtISINShortName").value = "";
			document.all("txtQuantity").value = "";			
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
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
			{
			  sClient = document.all("txtClientId").value;	
			}					
			
			if( document.all("txtIsinNo").value.length==0)
			{
				alert("Please enter ISIN");
				return;
			}				
			else
			{
				sISIN = document.all("txtIsinNo").value;
			}
			sDate = document.all("txtBusinessDate").value;
			var retVal;
			var oArg = new Object();
			oArg.clientid=sClient;
			oArg.isin=sISIN;
			oArg.date=sDate;
			retVal = window.showModalDialog("../NSDL/FrameClientHolding.htm",oArg); 			
	  }

function addhandlers(f)
{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];               
         // check for input control 
		if(e.tagName.toUpperCase() != "INPUT")
			{
			continue;
			}  
        // Dates        
        if (e.name == "txtExecutionDate")
			{        
				//e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");
				continue;				
				
			}      
			// Alpha numeric 
		else if (
					e.name == "txtFromSettlementNo" ||
					e.name == "txtToSettlementNo"  ||
					e.name == "txtSlipNo"  ||
					e.name == "txtCMBPId" ||
					e.name == "txtToCMBPId" ||
					e.name == "txtFromCCId" ||
					e.name == "txtToCCId" )
			{        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
			}          
        // numbers  
        
        else if (e.name == "txtSlipSrNo" ||							
				 e.name == "txtClientId" ||
				 e.name == "txtFromMarketType" ||
				 e.name == "txtToMarketType"				  
        		)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        else if (	e.name == "txtQuantity" )
        {        
            e.onkeypress = new Function("eventHandler('QUANTITY')");
            e.onkeyup = new Function("NumberstoWords('txtQuantity','NumerWords');");
        }        
        else if (	e.name == "txtFromMarketDesc" ||
					e.name == "txtToMarketDesc" ||					
					e.name == "txtClientName" )				  
			{        
			  e.onkeypress = new Function ("eventHandler('STRING1')") ;	
				
			}    
		
		else if (e.name == "txtISINNo") 
			{        
				e.onkeypress = new Function ("eventHandler('ISIN')") ;	
			}  
		else 
			{
			e.onkeypress = new Function ("eventHandler('STRING')") ;				
			}
			      
      }
      NumberstoWords('txtQuantity', 'NumerWords');
		 return true ;
		 
}		
function txtSlipNo_onChange()
{
	document.all("txtClientId").value="";
	document.all("txtClientName").value="";
	if(document.all("txtSlipNo").value !="")
	{
		GET_DECRIPTION_FOR_CODE('CMPOOL','INWARDSLIPS',document.all('txtSlipSeries').value+','+ document.all("txtSlipNo").value,'optDelivery,txtSlipSeries,txtSlipNo,txtSlipSrNo,txtClientId,txtClientName,chkFAX,lstCcInfo,txtExecutionDate');
		setCmCcId(document.all('txtClientId').value); 
		GET_DECRIPTION_FOR_CODE('CMPOOL','HOLDER',document.all('txtClientId').value,'txtClientName,txtSecondHolderName,txtThirdHolderName');
	}
}

//Block Meachanism Circular
    function chkShowCPCode_onclick() {
        if (document.all("ChkCustTranFlag").checked) {
            document.getElementById("TRBlockMech3").style.display = "block";
        }
        else {
            document.getElementById("TRBlockMech3").style.display = "none";
            document.all("txtCPCode").value="";
        }
    }
</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.forms[0].all);page_onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 7px"
			tabIndex="-1">
			<form id="INST_CMPoolTransfer" method="post" runat="server">
				<TABLE width="100%" align="center" border="0">
					<TR>
						<TD>
							<DIV class="PageTitle" id="lblTitle" style="DISPLAY: inline; BACKGROUND-COLOR: transparent"
								runat="server">CM Pool Transfer&nbsp;Instruction&nbsp; <INPUT id="hdnDefaultValuesXml" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
									name="hdnDefaultValues" runat="server"></DIV>
						</TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="#C00000" Width="563px"></asp:label></TD>
					</TR>
					<TR>
						<td>
							<table id="TABLE1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								width="90%" align="center" runat="server">
								<TR>
									<TD>Instruction Type</TD>
									<TD><INPUT id="optDelivery" tabIndex="0" type="radio" value="delivery" name="optDeliveryRecpt"
											runat="server">Delivery&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="optReceipt" tabIndex="3" type="radio" value="receipt" name="optDeliveryRecpt"
											runat="server">&nbsp;Receipt&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="hdnHideCcDetails" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="hdnHideCcDetails"
											runat="server"></TD>
									<TD colSpan="2">
										<TABLE id="Table4" cellSpacing="1" cellPadding="1" width="100%" border="0">
											<TR>
												<TD width="25%">
													<DIV id="Div1" runat="server"><asp:label id="lblinstid" runat="server" Font-Size="XX-Small">Inst Id</asp:label></DIV>
												</TD>
												<TD width="20%"><INPUT class="InputText" id="txtInstId" style="WIDTH: 106px; HEIGHT: 20px" tabIndex="-1"
														readOnly type="text" maxLength="8" size="12" name="txtInstId" runat="server" WIDTH="137" Height="20px"></TD>
												<TD width="30%">Business Date</TD>
												<TD width="25%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="-1"
														readOnly type="text" size="7" name="txtBusinessDate" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<tr>
									<td width="20%">
										<P>Slip Number</P>
									</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 63px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="8" size="5" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 107px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="16" onchange="txtSlipNo_onChange();"
											size="12" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_onclick()"
											tabIndex="0" type="button" runat="server">...</BUTTON></td>
									<td>Inst&nbsp;Serial No.
									</td>
									<td><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="0"
											type="text" size="5" value="1" name="txtSlipSrNo" runat="server"></td>
								</tr>
								<TR id="InstrDtls" style="DISPLAY: none" runat="server">
									<TD width="20%">Instruction No</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrNo" style="WIDTH: 138px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="17" name="Text1" runat="server"></TD>
									<TD colSpan="2">Inst Status <INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Client Id&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtClientId" onblur="setCmCcId(this.value);GET_DECRIPTION_FOR_CODE('CMPOOL','HOLDER',document.all('txtClientId').value,'txtClientName,txtSecondHolderName,txtThirdHolderName');"
											style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0" maxLength="8" name="txtClientId" runat="server"
											Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick();"
											tabIndex="0" type="button" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtClientName" style="WIDTH: 273px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="0" size="35" name="txtClientName" runat="server" Width="271px" Height="20px"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"></TD>
								</TR>
								<TR style="DISPLAY: none">
									<TD><STRONG>CC DETAILS</STRONG></TD>
									<TD></TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 0px solid">CC 
										Id</TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 0px solid; WIDTH: 179px; BORDER-BOTTOM: 0px solid"
										colSpan="3"><SELECT id="lstCcInfo" style="WIDTH: 284px" tabIndex="-1" onchange="CcInfo_onchange('lstCcInfo','lstMarketType');"
											name="lstCcInfo" runat="server">
											<OPTION value="0" selected>- Select CC Details -</OPTION>
										</SELECT>&nbsp;</TD>
								</TR>
								<TR>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid">Market 
										Type</TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; WIDTH: 179px; BORDER-BOTTOM: 1px solid"><SELECT id="lstMarketType" style="WIDTH: 166px" tabIndex="0" name="lstMarketType" runat="server">
											<OPTION value="0" selected>--Select Market Type---</OPTION>
										</SELECT>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid">Settlement 
										No</TD>
									<td><INPUT class="InputText" id="txtFromSettlementNo" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="7" name="txtFromSettlementNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchFromSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchFromSettlementNo_Onclick();" tabIndex="0" type="button" runat="server">...</BUTTON></td>
								</TR>
								<TR style="DISPLAY: none">
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid"></TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; WIDTH: 179px; BORDER-BOTTOM: 1px solid"></TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid"
										colSpan="2">Deadline Date&nbsp;&nbsp;
										<DIV id="lblDeadLineDateFromSttmt" style="DISPLAY: inline; WIDTH: 164px; HEIGHT: 20px"
											runat="server" ms_positioning="FlowLayout"></DIV>
									</TD>
								</TR>
								<TR>
									<TD><STRONG>Target Details</STRONG></TD>
									<TD></TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD>CM BP Id</TD>
									<TD><INPUT class="InputText" id="txtToCMBPId" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="8" onchange="setCmBpCcId(this.value)" name="txtToCMBPId" runat="server"
											value="IN">&nbsp;<BUTTON class="InputButton" id="cmdSearchCMBPId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchCMBPId_Onclick();"
											tabIndex="0" type="button" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtToCMBPName" style="WIDTH: 273px; HEIGHT: 20px" readOnly type="text" name="txtToCMBPName" runat="server">&nbsp;</TD>
								</TR>
								<TR>
									<TD>CC Id</TD>
									<TD colSpan="2"><SELECT id="lstTargetCcInfo" style="WIDTH: 284px" tabIndex="0" onchange="CcInfo_onchange('lstTargetCcInfo','lstTargetMarketType');"
											name="lstTargetCcInfo" runat="server">
											<OPTION value="0" selected>- Select CC Details -</OPTION>
										</SELECT></TD>
									<td>&nbsp;</td>
								</TR>
								<TR>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid">Market 
										Type</TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; WIDTH: 179px; BORDER-BOTTOM: 1px solid"><SELECT id="lstTargetMarketType" style="WIDTH: 166px" tabIndex="0" name="lstTargetMarketType"
											runat="server">
											<OPTION value="0" selected>--Select Market Type---</OPTION>
										</SELECT></TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid">Settlement 
										No
									</TD>
									<td><INPUT class="InputText" id="txtToSettlementNo" style="WIDTH: 133px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="7" name="txtToSettlementNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchToSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchToSettlementNo_Onclick();" tabIndex="0" type="button" runat="server">...</BUTTON>
									</td>
								</TR>
								<TR>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid"></TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; WIDTH: 179px; BORDER-BOTTOM: 1px solid"><INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
											runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
											runat="server"><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"><INPUT id="hdnClientTimeStamp" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server">&nbsp;<INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"></TD>
									<TD style="BORDER-RIGHT: 0px solid; BORDER-TOP: 0px solid; BORDER-LEFT: 0px solid; BORDER-BOTTOM: 1px solid"
										colSpan="2">Deadline Date&nbsp; &nbsp;
										<DIV id="lblDeadLineDateToSttmt" style="DISPLAY: inline; WIDTH: 165px; HEIGHT: 20px"
											runat="server" ms_positioning="FlowLayout"></DIV>
									</TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0"
											maxLength="12" name="txtISINNo" onchange="GET_DECRIPTION_FOR_CODE('CMPOOL','ISIN',this.value,'txtISINShortName,');"
											runat="server" Width="134px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 273px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="35" name="txtISINShortName" runat="server" Width="271px" Height="20px"></TD>
								</TR>
								<TR>
									<TD>Quantity</TD>
									<TD><INPUT class="InputText" id="txtQuantity" dir="rtl" style="WIDTH: 110px; HEIGHT: 20px"
											tabIndex="0" type="text" maxLength="15" size="13" name="txtQuantity" runat="server">&nbsp;
										<INPUT class="InputButton" id="cmdHoldings" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
											accessKey="h" onclick="cmdHoldings_Click();" tabIndex="0" type="button" value="H" name="cmdHoldings"
											runat="server">&nbsp;<BUTTON class="InputButton" id="cmdValuation" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
											accessKey="v" onclick="cmdValuation_onclick();" name="cmd" type="button" runat="server" value="...">V</BUTTON></TD>
								<td colspan="2">  <span id="NumerWords"></span></td> 
								</TR>
                                <tr>
                                    	<TD>Execution Date</TD>
									<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="10" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
                                </tr>
								<TR id="BORej" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason
									</TD>
									<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="0" name="txtBORejReason"
											rows="2" cols="48" runat="server">										</TEXTAREA></TD>
								</TR>
								<TR id="DPMRej1" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason 1</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtDPMRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled tabIndex="-1" type="text" name="txtDPMRejReason1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 312px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="20" size="46" name="txtRemarks" runat="server">&nbsp;
										<INPUT id="chkBillable" disabled tabIndex="0" type="checkbox" CHECKED name="chkBillable"
											runat="server" Width="68px">&nbsp;Billable <INPUT id="chkFAX" disabled tabIndex="-1" type="checkbox" name="chkFAX" runat="server"
											Width="108px">&nbsp;FAX Indemnity</TD>
								</TR>
                                <%--Block Mechanism Circular  103 & 143 Policy-Annexure Start 05/08/2022--%>
                                <tr id="TRBlockMech" runat="server">
                                    <td>Client PAN</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientPan" class="InputText" name="txtClientPan" MaxLength="10" runat="server"></td>
                                    <td>Client UCC</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientUCC" class="InputText" name="txtClientUCC" MaxLength="11" runat="server"></td>
                                </tr>
                                <tr id="TRBlockMech1" runat="server">
                                    <td>Trading Member ID</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtTradingMemberId" class="InputText" name="txtTradingMemberId" MaxLength="16" runat="server"></td>
                                    <td>Exchange ID</td>
                                    <td><SELECT id="lstExchnageId" runat="server" NAME="lstExchnageId" style="WIDTH: 150px">
												<option selected value="00">--Select--</option>
                                                <option value="01">NSE</option>
                                                <option value="02">BSE</option>
                                                <option value="03">MSEI</option>
                                                <option value="04">NCDEX</option>
                                                <option value="05">MCX</option>
                                                <option value="06">ICEX</option>
											</SELECT></td>
                                </tr>
                                <tr id="TRBlockMech2" runat="server">
                                    <td>Segment ID</td>
                                    <td><SELECT id="lstSegmentId" runat="server" NAME="lstSegmentId" style="WIDTH: 200px">
												<option selected value="00">--Select--</option>
                                                <option value="01">Cash Market</option>
                                                <option value="02">Future and Options Physical</option>
                                                <option value="03">SLB</option>
                                                <option value="04">OFC</option>
                                                <option value="05">Debt</option>
                                                <option value="06">Auction Cash,SLB,FO</option>
                                                <option value="07">SME</option>
											</SELECT></td>   
                                    <td colspan="2"><asp:checkbox style="Z-INDEX: 0" id="ChkCustTranFlag" runat="server" WIDTH="508px" Text="Custodial Transaction Flag" onclick="chkShowCPCode_onclick()"></asp:checkbox></td>
                                </tr>
                                <tr id="TRBlockMech3" style="DISPLAY: none" runat="server">                                    
                                    <td>CP Code</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtCPCode" class="InputText" tabIndex="-1" name="txtCPCode" MaxLength="12" runat="server"></td>
                                </tr>
                                <%--Block Mechanism Circular  103 & 143 Policy-Annexure End 05/08/2022--%>
								<TR>
									<TD align="right" colSpan="4"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
											<TR>
												<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
														type="text" maxLength="1" size="1" value="A" name="txtSearchInstCategory" runat="server" WIDTH="137" Height="20px"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" readOnly type="text" maxLength="3" size="1" value="934" name="txtSearchInstType" runat="server" WIDTH="137" Height="20px"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
														type="text" maxLength="3" name="txtSearchInstType" runat="server" WIDTH="137" Height="20px"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
														type="text" maxLength="7" name="Text2" runat="server"></TD>
											</TR>
										</TABLE>
										<TABLE id="Table2" cellSpacing="0" cellPadding="0" border="0">
											<TR>
												<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
														onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason"
														runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
														type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
														type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
														onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
														onclick="return cmdPrev_Click();" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
														onclick="cmdNext_Click();" type="submit" value="Next" name="cmdNext" runat="server"><INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues" runat="server"><asp:button id="cmdReloadValues" accessKey="r" runat="server" Width="80px" Height="20px" BorderStyle="Groove"
														Visible="False" Text="Reset" CssClass="inputButton"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
														onclick="ClearNewDetails();" type="submit" value="Copy" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
														onclick="return(ValidateInputForm());" tabIndex="0" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="w"
														onclick="return ValidateInputForm();" tabIndex="0" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
														onclick="return ValidateInputForm();" tabIndex="0" type="submit" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="ClearDetails();" tabIndex="0" type="button" runat="server">Clear</BUTTON><asp:button id="cmdBack" accessKey="b" runat="server" Width="80px" Height="20px" BorderStyle="Groove"
														Visible="False" Text="Back" CssClass="inputButton"></asp:button>
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</table>
						</td>
					</TR>
				</TABLE>
				<table style="WIDTH: 680px; HEIGHT: 369px">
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
						<td vAlign="top" colSpan="4">
							<table width="100%" border="0">
								<tr>
									<td width="20%">Entry By</td>
									<td colSpan="3"><input class="InputText" id="txtEntryBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
											size="50" name="txtEntryBy" runat="server" WIDTH="137" Height="20px"></td>
								</tr>
								<tr>
									<td>Authorized By</td>
									<td colSpan="3"><input class="InputText" id="txtAuthoBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
											size="35" name="txtAuthoBy" runat="server" WIDTH="137" Height="20px"></td>
								</tr>
								<tr>
									<td>Authorized By2</td>
									<td colSpan="3"><input class="InputText" id="txtAuthoBy2" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text"
											size="35" name="txtAuthoBy2" runat="server" WIDTH="137" Height="20px">&nbsp;
									</td>
								</tr>
								<tr>
									<td>Last Modified On</td>
									<td colSpan="3"><input class="InputText" id="txtLastModifiedBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly type="text" size="35" name="txtLastModifiedBy" runat="server" WIDTH="137" Height="20px">&nbsp;
									</td>
								</tr>
							</table>
						</td>
					</TR>
				</table>
			</form>
		</DIV>
		<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\INST_CMPoolTransfer.htm"
			name="hdnHelpFileName">
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: #ffffcc"
			runat="server"></SPAN></div>
	</body>
</HTML>
