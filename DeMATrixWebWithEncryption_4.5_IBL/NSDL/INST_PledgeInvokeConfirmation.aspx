<%@ Page language="c#" Codebehind="INST_PledgeInvokeConfirmation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_PledgeInvokeConfirmation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Invocation Confirmation </title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<%--<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>--%>
		<script language="javascript" src="../Core/Scripts/util.js"></script>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script> 
		function cmdNext_Click()
		{
			try
			{
				/*var currInstId =  document.all("txtInstrId").value;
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
					var currInstId =  document.all("txtInstrId").value;
					
					InstrNode = NavigateCachedInstructions(currInstId,'N',null);
					document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
					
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
		function cmdPrev_Click()
		{
			try
			{
				var currInstId =  document.all("txtInstrId").value;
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
		var currInstId =  document.all("txtInstrId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode="N";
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
		
		var InstCode="N";
		
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var sURL="";
			var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
			
			
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert("szReply :"+szReply );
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
	    try
	    {
			//var instid =  document.all("txtInstrId").value;
			//var last_mod = document.all("hdnLastModifiedOn").value;
			//ReleaseInstruction(instcode,instid,last_mod);
			// document.all("cmdRelease").disabled=true;
			//return false; commented
			
			var InstId =  document.all("txtInstrId").value;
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
	function ShowErrorForNoNextRecord()
	{
	}
	function getSignatureClientId()
	{
		return document.all("txtClientId").value;
	}
	function body_onLoad()
	{
		 addhandlers(document.forms[0].all);
	/*
		if(document.all("txtClientId").value.length==0)
		{
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
		}
		else
		{
		//if(document.all("divErrors").style.display == "none")
			try{
			getClientSignature('',document.all("txtClientId").value);
			}catch(e){}
		}
	*/	 
	if(document.all("OptReject").checked == true)
	{
		//alert("checked");
		
		document.all("txtRejReason1").readOnly  = true ;
		document.all("txtRejReason2").readOnly  = true ;
		document.all("txtRejReason3").readOnly  = true ;
		document.all("txtRejReason4").readOnly  = true ;
		
		document.all("cmdRejReason1").disabled = false ;				
		document.all("cmdRejReason2").disabled = false ;
		document.all("cmdRejReason3").disabled = false ;			
		document.all("cmdRejReason4").disabled = false ;
		
	}
	else
	{
		document.all("OptAccept").checked = true;
		document.all("txtRejReason1").value  = "";
		document.all("txtRejReason2").value  = "";
		document.all("txtRejReason3").value  = "";
		document.all("txtRejReason4").value  = "";				
		
		document.all("txtRejReason1").readOnly  = true ;
		document.all("txtRejReason2").readOnly  = true ;
		document.all("txtRejReason3").readOnly  = true ;
		document.all("txtRejReason4").readOnly  = true ;
		
		document.all("cmdRejReason1").disabled = true ;				
		document.all("cmdRejReason2").disabled = true ;
		document.all("cmdRejReason3").disabled = true ;			
		document.all("cmdRejReason4").disabled = true ;
		
		document.all("hdnRejReason1").value  = "" ;
		document.all("hdnRejReason2").value  = "" ;
		document.all("hdnRejReason3").value  = "" ;
		document.all("hdnRejReason4").value  = ""; 	
	} 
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
		function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='N';
			
			//var retStr = InstCode + '/' + document.all("txtSlipSeries").value  + '/' + document.all("txtSlipNo").value;
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";
			return retStr ;
			
		}	
		function validateForm()
		{
		
			var sErrors="";
		
			var ClientId="";
			var PledgorClientId="";
			ClientId = document.all("txtClientId").value;
			PledgorClientId = document.all("txtPledgorClientId").value;
				  
			if(ClientId == PledgorClientId)	  
			{
				sErrors = sErrors + "<LI>" + "Pledgor ClientId and Pledgee ClientId can nto be same."; 
			}
			if ((document.all("OptAccept").checked || document.all("OptReject").checked)==false)
			{
			 sErrors = sErrors + "<LI>" + "Required  Accepted or Rejected";							
			}
			
			var RejCount;
			RejCount = document.all("hdnRejReason1").value.length+document.all("hdnRejReason2").value.length+document.all("hdnRejReason3").value.length+document.all("hdnRejReason4").value.length
			if (document.all("OptReject").checked && RejCount==0 ) 
			{
				 sErrors = sErrors + "<LI>" + "Required Rejection Reason";							
			}
			
			//if(document.all("txtAgreementNo").value.length==0) 
			//sErrors = sErrors + "<LI>" + "Required  agreement Number";							

			if(document.all("txtClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Client Id ";			

			if(document.all("txtPledgeInstNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledge Instruction No ";			
			
			var sDate ; 
			sDate = document.all("txtBusinessDate").value ;						
			if(sDate.length==0) 
			 sErrors = sErrors +"<LI>" + "Required Business Date";
			else if (!isDate(sDate))
			 sErrors = sErrors +"<LI>" + "Business Date incorrect format ";		
			
			
			sDate = document.all("txtClosureDate").value ;						
			if(sDate.length==0) 
			 sErrors = sErrors +"<LI>" + "Required Closure Date";
			else if (!isDate(sDate))
			 sErrors = sErrors +"<LI>" + "Closure Date incorrect format ";		

			
			sDate = document.all("txtExecutionDate").value ;						
			if(sDate.length==0) 			
			 sErrors = sErrors +"<LI>" + "Required Execution Date";			 			
			else if (!isDate(sDate))			
			 sErrors = sErrors +"<LI>" + "Execution Date incorrect format ";
			else 
			{
				var exdate = document.all("txtExecutionDate").value ;
				var closureDate = document.all("txtClosureDate").value ;
			}
			if(document.all("txtISINNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required ISIN number";			
			
			if(document.all("txtPledgedQty").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required pledge Quantity";

			if(document.all("txtActualQty").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Invocation Quantity";
			
			if(document.all("txtActualQty").value==0) 
			sErrors = sErrors +"<LI>" + "Invocation Quantity should be > 0";
			
			if(document.all("txtPledgorClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgor Client Id";			
			if(document.all("txtPledgorDPId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgee DP Id";			
			//if(document.all("txtRemarks").value.length==0) 
			//sErrors = sErrors + "";			
 			
			if(document.all("txtSlipNo").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Slip Number ";			
			
			if(document.all("txtSlipSrNo").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Slip Serial Number ";		
			
			if(document.all("txtActualQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtActualQty").value))
					return false;
			}		
			if(document.all("txtPledgedQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtPledgedQty").value))
					return false;
            }	

            if (document.all("txtConsideration").value.length == 0 && (document.all("optHypothication").checked))
                sErrors = sErrors + "<LI>" + "Required Consideration";	
		//----------------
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
                //document.all("divErrors").styeventHandler('NUMBER', '').display="block";
                document.all("divErrors").style.display = "block";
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
			document.all("s1").innerText="Show Errors";
			
			}
			else
			{
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Errors";
			}
		}
	function cmdSearchSlipNo_Onclick()
	{			
		var retVal;
		var oArg = new Object();	
		
					
		oArg.InstType = 'N';
		retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 
		if (retVal != null)
		{				
			oRemark = document.all("txtRemarks") ; 		
			oRemark.value  = retVal.SlipSeries +  retVal.SlipNo;
			document.all("txtExecutionDate").value=retVal.ExecutionDate;					
			document.all("txtSlipSeries").value=retVal.SlipSeries;
			if(retVal.InstCount!=retVal.ActualInst)
				document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
			document.all("hdnInstCount").value=retVal.InstCount;
			document.all("hdnInstPunched").value=retVal.ActualInst;
			document.all("txtSlipNo").value=retVal.SlipNo;				
			//document.all("txtClientId").value=retVal.ClientId;				
			if(retVal.FaxIndemnity=="N")
				document.all("chkFax").checked=false;
			else
				document.all("chkFax").checked=true;
	//				document.all("lstCcInfo").value=retVal.CCId;
		}
		return;
	}

	function cmdRejReason_onclick()
	{	
		var oArg = new Object();		 
		oArg.InstType = 6;
		var retVal = window.showModalDialog("FrameDPMRejectionReason.htm",oArg);				
		if (retVal != null)
		{
			if (event.srcElement.id == "cmdRejReason1")
			{
				document.all("hdnRejReason1").value = retVal.REJECTION_REASON_SUBTYPE;
				document.all("txtRejReason1").value=retVal.DESCRIPTION;
			}
			if (event.srcElement.id == "cmdRejReason2")
			{
				document.all("hdnRejReason2").value = retVal.REJECTION_REASON_SUBTYPE;
				document.all("txtRejReason2").value=retVal.DESCRIPTION;
			}
			if (event.srcElement.id == "cmdRejReason3")
			{
				document.all("hdnRejReason3").value = retVal.REJECTION_REASON_SUBTYPE;
				document.all("txtRejReason3").value=retVal.DESCRIPTION;
			}
			if (event.srcElement.id == "cmdRejReason4")
			{
				document.all("hdnRejReason4").value = retVal.REJECTION_REASON_SUBTYPE;
				document.all("txtRejReason4").value=retVal.DESCRIPTION;
			}
			
		}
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
	if (e.name == "txtBusinessDate" || 
	e.name == "txtExecutionDate"  ||
	e.name == "txtClosureDate"
		)
	{        
		//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
		e.onkeydown = new Function("date_onkeydown();");
		continue;				
	}        
	// numbers    
	//jazzz     
	else if (e.name == "txtSlipSrNo" ||
				//e.name == "txtFromMarketType"  ||
				e.name == "txtSlipNo" ||							
				e.name == "txtClientId" ||							
                e.name == "txtPledgorClientId" ||
                e.name == "txtConsideration"
        )
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   
	else if (e.name == "txtPledgedQty"
        || e.name == "txtActualQty"        
    )
	
	{        
		e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
		continue;
	}        
	else if (e.name == "txtISINNo")
	{        
		e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
		continue;
	}     	
	else if (e.name == "txtSlipSeries" //|| 
		  //e.name == "txtFromCCId" || 
		  //e.name == "txtFromSettlementNo" || 
		  //e.name == "txtToSettlementNo"
		  )
	{
		e.onkeypress = new Function ("eventHandler('SLIP','')") ;	
		continue;
	}             
	else
	{
		var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
		e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
		continue;
	} 

  }
}	 
    	function cmdSearchPledgeInstNo_onclick()
		{	
			var oArg = new Object();		 
			oArg.BO_STATUS = "";
			oArg.DPM_STATUS = "27";						
			var retVal = window.showModalDialog("Frame_pledgeInvConfHelpList.htm",oArg);				
			if (retVal != null)
			{			
				document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO  ;  
				//document.all("txtBusinessDate").value  = retVal.BUSINESS_DATE ;
				
                document.all("txtPledgorClientName").value = retVal.CLIENT_DETAILS;
                GET_DECRIPTION_FOR_CODE('CLIENTMODIFICATION', 'CLIENTINFO', document.all("txtClientId").value, 'txtClientName');
				//document.all("txtExecutionDate").value  = retVal.EXECUTION_DATE ;
				document.all("txtISINNo").value  = retVal.ISIN ;
				document.all("txtISINShortName").value  = retVal.ISIN_DETAILS ;
				
				document.all("txtPledgedQty").value  = retVal.PLEDGE_QUANTITY;			
				document.all("txtActualQty").value = retVal.INVOKED_QUANTITY;
				
				document.all("txtPledgeInstNo").value  = retVal.PLEDGE_NO;
				
				document.all("txtIniInstNo").value  = retVal.INSTRUCTION_NO	;
				
				//document.all("txtInstrId").value = retVal.INST_ID;
				
				/*
				document.all("txtClientId").value  = retVal.CLIENT_ID ;
				document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID ;
				*/
				document.all("txtClientId").value  = retVal.PLEDGOR_CLIENT_ID ;
				document.all("txtPledgorClientId").value  = retVal.CLIENT_ID ;
				
				//document.all("txtPledgorClientName").value  = retVal. 
				document.all("txtPledgorDPId").value  = retVal.PLEDGOR_DP_ID ;
				
				document.all("txtPledgorDPName").value  = retVal.DP_DETAILS ;
				
				//document.all("txtRemarks").value  = retVal.REMARKS ;
				// alert("retVal.CLOSURE_DATE	:"+retVal.CLOSURE_DATE	);
                document.all("txtClosureDate").value = formatDate(retVal.CLOSURE_DATE);

				//alert("TRANS_TYPE: "+retVal.TRANS_TYPE);
				
				//jjaazz
				if(retVal.TRANS_TYPE == "P")
				{
					document.all("optPledge").checked = true;
					//alert(1);
					document.all("optHypothication").style.display= "none";
					document.all("lblHypothication").style.display= "none";
					document.all("hdnTransType").value = "P";
				}
				else
				{
					//alert(2);
					document.all("optHypothication").checked = true;
					document.all("optPledge").style.display= "none";
					document.all("lblPledge").style.display= "none";
					document.all("hdnTransType").value = "H";
				}
				/*
				if(retVal.TRANS_TYPE =="P")
				{
					document.all("optPledge").checked = true  ;
					document.all("hdnTransType").value = "P";
				}
				if (retVal.TRANS_TYPE =="H")
				{
					document.all("optHypothication").checked  = true ;
					document.all("hdnTransType").value = "H";
				}*/
			}
         }
            
        function formatDate(date) {
            debugger;
            date = date.substring(0, 10);
            var dd = date.split("-");
            return dd[2] + "/" + dd[1] + "/" + dd[0];

        }
		function OptAccept_onclick()
		{
			document.all["hdnRejReason1"].value = "";
			document.all["hdnRejReason2"].value = ""; 
			document.all["hdnRejReason3"].value = "";
			document.all["hdnRejReason4"].value = "";
			
			document.all["txtRejReason1"].value = "";
			document.all["txtRejReason2"].value = ""; 
			document.all["txtRejReason3"].value = "";
			document.all["txtRejReason4"].value = "";
			
			document.all["cmdRejReason1"].disabled = true;
			document.all["cmdRejReason2"].disabled = true;
			document.all["cmdRejReason3"].disabled = true;
			document.all["cmdRejReason4"].disabled = true;
			
		}
		 
		function OptReject_onclick()
		{
			document.all["cmdRejReason1"].disabled = false;
			document.all["cmdRejReason2"].disabled = false;
			document.all["cmdRejReason3"].disabled = false;
			document.all["cmdRejReason4"].disabled = false;
		}
		function ClearDetails()
		{
			
			document.all("txtPledgedQty").value="";
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value ="";								
			document.all("txtRemarks").value = "";

			
			//document.all("txtInstrId").value="";
				
			document.all("txtExecutionDate").value 	= document.all("txtBusinessDate").value ;									
			//document.all("txtInstrId").value = ""; 				
			document.all("txtSlipNo").value="";
			document.all("txtSlipSeries").value="";
			document.all("txtSlipSrNo").value = "" ;
			document.all("txtPledgorClientId").value ="";
			document.all("txtPledgorClientName").value="";				
			document.all("NumerWords").innerHTML = "";
			document.all("txtPledgeInstNo").value="";
			document.all("txtAgreementNo").value="";
			document.all("txtActualQty").value="";
			document.all("txtExecutionDate").value = "" ;
			document.all("txtClientName").value ="";
			document.all("txtClientId").value="";				
				
			//document.all("txtInstrId").value = "";
			document.all("txtInstructionNo").value="";
			document.all("txtIniInstNo").value="";
			
			//document.all("txtPledgorDPId").value = "";
			// document.all("txtPledgorDPName").value = "";			
			
			document.all("txtRejReason1").value="";
			document.all("txtRejReason2").value="";
			document.all("txtRejReason3").value="";
			document.all("txtRejReason4").value="";
			
			document.all("hdnRejReason1").value="";
			document.all("hdnRejReason2").value="";
			document.all("hdnRejReason3").value="";
			document.all("hdnRejReason4").value="";
					
			document.all("txtClosureDate").value = "dd/mm/yyyy";
			document.all("txtISINNo").value = ""; 
			document.all("txtISINShortName").value = "";
			
			document.all("txtPledgedQty").value = ""; 
			document.all("txtRemarks").value = ""; 
			document.all("DivToggleErros").style.display="none";
			document.all("divErrors").style.display="none";
            document.all("cmdSearchPledgeInstNo").disabled = false;
            document.all("txtConsideration").value = "";

			return true;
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
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();body_onLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblMessage" runat="server" Width="563px" ForeColor="#C00000"></asp:label>
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TBODY>
									<TR>
										<TD colSpan="4">
											<DIV class="pagetitle" id="lblTitle" style="WIDTH: 398px; DISPLAY: inline; HEIGHT: 32px"
												align="left" runat="server" ms_positioning="FlowLayout">Pledge/Hypothication 
												Invocation&nbsp;Confirmation</DIV>
										</TD>
									</TR>
									<TR>
										<TD width="20%">Initiation Instruction No</TD>
										<TD width="30%"><INPUT class="InputText" id="txtIniInstNo" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="-1"
												readOnly size="12" name="txtIniInstNo" runat="server"></TD>
										<TD style="WIDTH: 138px" width="138"></TD>
										<TD width="30%"></TD>
									</TR>
									<tr>
										<td width="20%">
											<P>Slip Number</P>
										</td>
										<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
												maxLength="8" size="6" name="txtSlipSeries" runat="server">&nbsp;<INPUT class="InputText" id="txtSlipNo" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="1"
												maxLength="16" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
												tabIndex="2" runat="server" value="Save">...</BUTTON></td>
										<td style="WIDTH: 138px" width="138">Slip Serial No</td>
										<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="3"
												maxLength="8" size="11" name="txtSlipSrNo" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
												runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
												runat="server">
										</td>
									</tr>
									<TR>
										<TD width="20%"><asp:label id="lblInstID" runat="server">Instruction Id</asp:label></TD>
										<TD width="30%"><INPUT class="InputText" id="txtInstrId" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="-1"
												readOnly size="7" name="txtInstrId" runat="server"></TD>
										<TD style="WIDTH: 138px" width="138">Instruction No</TD>
										<TD width="30%"><INPUT class="InputText" id="txtInstructionNo" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="-1"
												size="12" name="txtInstructionNo" runat="server">&nbsp;</TD>
									</TR>
									<TR>
										<TD width="20%">Pledge Inst no</TD>
										<TD width="30%"><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4"
												maxLength="14" onchange="GET_DECRIPTION_FOR_CODE('PLEDGEINVCNF','PLEDGEINVCNF',this.value,'txtAgreementNo,txtClientName,txtISINNo,txtISINShortName,txtPledgedQty,txtActualQty,txtPledgeInstNo,txtIniInstNo,txtClientId,txtPledgorClientId,txtPledgorDPId,txtPledgorDPName,txtClosureDate');"
												name="txtPledgeInstNo" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeInstNo" style="WIDTH: 20px; HEIGHT: 20px"
												accessKey="S" onclick="cmdSearchPledgeInstNo_onclick();NumberstoWords('txtPledgedQty', 'NumerWords');" tabIndex="5" name="cmdSearchPledgeInstNo" runat="server" value="Save">...</BUTTON>&nbsp;</TD>
										<TD style="WIDTH: 138px" width="138">Business Date</TD>
										<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
												readOnly size="8" name="txtBusinessDate" runat="server" disabled></TD>
									</TR>
									<TR id="InstrDtls" style="DISPLAY: none" runat="server">
										<TD width="20%">Instruction Status</TD>
										<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly name="Text1" runat="server"></TD>
										<TD style="WIDTH: 138px" width="138"></TD>
										<TD width="30%"></TD>
									</TR>
									<TR>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Pledgee 
											Client Id&nbsp;</TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="8" name="txtClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" disabled
												accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchClient" runat="server" value="Save">...</BUTTON></TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
											colSpan="2"><INPUT class="InputText" id="txtClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												maxLength="0" size="35" name="txtClientName" runat="server" Width="271" Height="20"></TD>
									</TR>
									<TR>
										<TD><STRONG>Pledgor Details</STRONG></TD>
										<TD></TD>
										<TD colSpan="2"><INPUT id="hdnClientTimeStamp" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
												name="hdnClientTimeStamp" runat="server"></TD>
									</TR>
									<TR>
										<TD>DP Id</TD>
										<TD><INPUT class="InputText" id="txtPledgorDPId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="8" value="IN300280" name="txtPledgorDPId" runat="server" Width="137"
												Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorDP" style="WIDTH: 20px; HEIGHT: 20px" disabled
												accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchPledgorDP" runat="server"
												value="Save">...</BUTTON></TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtPledgorDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												maxLength="0" size="35" value="HOUSE DP NAME" name="txtPledgeeDPName" runat="server" Width="271"
												Height="20"></TD>
									</TR>
									<TR>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
											Id</TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgorClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="8" name="txtPledgorClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorClient" style="WIDTH: 20px; HEIGHT: 20px"
												disabled accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchPledgorClient" runat="server" value="Save">...</BUTTON></TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
											colSpan="2"><INPUT class="InputText" id="txtPledgorClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												maxLength="0" size="35" name="txtPledgorClientName" runat="server" Width="271" Height="20"></TD>
									</TR>
									<TR>
										<TD>ISIN</TD>
										<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="12" onchange="clearISINName();" name="txtISINNo" runat="server"
												Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" disabled
												onclick="cmdSearchISIN_Onclick();" tabIndex="-1" name="cmd" runat="server" value="...">...</BUTTON></TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												size="35" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
									</TR>
									<TR>
										<TD>Pledged Qty</TD>
										<TD><INPUT class="InputText" id="txtPledgedQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="15" name="txtPledgedQty" runat="server" Width="134" Height="20">&nbsp;</TD>
                                        <td><span id="NumerWords"></span></td>
										
									</TR>
									<TR>
										<TD>Invoke&nbsp;Qty</TD>
										<TD><INPUT class="InputText" id="txtActualQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="16" name="txtActualQty" runat="server" Width="134" Height="20">&nbsp;</TD>
										<TD style="WIDTH: 138px">Closure&nbsp;Date</TD>
										<TD><INPUT class="InputText" id="txtClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
												maxLength="10" size="8" name="txtClosureDate" runat="server" value="dd/mm/yyyy"></TD>
									</TR>
									<TR>
										<TD>Agreement No</TD>
										<TD><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="20" name="txtAgreementNo" runat="server" Width="134" Height="20"></TD>
										<TD style="WIDTH: 138px">Execution Date</TD>
										<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
												maxLength="10" size="8" name="txtExecutionDate" runat="server" value="dd/mm/yyyy"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD><INPUT id="OptAccept" onclick="OptAccept_onclick()" tabIndex="6" type="radio" CHECKED value="Radio1"
												name="RadioGroup" runat="server">&nbsp;Accept <INPUT id="OptReject" onclick="OptReject_onclick()" tabIndex="7" type="radio" value="Radio2"
												name="RadioGroup" runat="server">&nbsp;Reject</TD>
										<TD colSpan="2"><INPUT id="optPledge" type="radio" CHECKED name="optPledgeHypothication" runat="server">&nbsp;
											<asp:label id="lblPledge" runat="server">Pledge</asp:label>&nbsp; <INPUT id="optHypothication" type="radio" value="optHypothication" name="optPledgeHypothication"
												runat="server">&nbsp;
											<asp:label id="lblHypothication" runat="server">Hypothication</asp:label></TD>
									</TR>
									<TR>
										<TD>Reject Reason 1</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtRejReason1" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="12" name="txtRejReason1" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
												tabIndex="8" name="cmdRejReason1" runat="server" value="...">...</BUTTON>&nbsp;</TD>
									</TR>
									<TR>
										<TD>Reject Reason 2</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtRejReason2" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="12" name="txtRejReason2" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason2" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
												tabIndex="9" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
									</TR>
									<TR>
										<TD>Reject Reason 3
										</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtRejReason3" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="12" name="txtRejReason3" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason3" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
												tabIndex="10" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
									</TR>
									<TR>
										<TD>Reject Reason&nbsp;4</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtRejReason4" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="12" name="txtRejReason4" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason4" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
												tabIndex="11" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
									</TR>
									<TR>
										<TD>Remarks</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 388px; HEIGHT: 20px" tabIndex="12"
												size="59" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 98px">Consideration</TD>
										<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtConsideration" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												maxLength="15" name="txtConsideration" Width="134" runat="server" Height="20"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnStampDutyRate" size="1" type="hidden" name="hdnStampDutyRate"
												runat="server">&nbsp; <BUTTON accessKey="s" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdStampDuty"
												class="InputButton" name="cmdStmpDuty" onclick="cmdStampDuty_onclick();" runat="server" value="...">
												S</BUTTON>&nbsp;<INPUT id="hdnRejReason1" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason1"
												runat="server"><INPUT id="hdnRejReason3" style="WIDTH: 9px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason3"
												runat="server"> <INPUT id="hdnRejReason4" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason4"
												runat="server"> <INPUT id="hdnRejReason2" style="WIDTH: 10px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason2"
												runat="server"></TD>
										<TD style="HEIGHT: 22px">&nbsp;<INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
												runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
												name="hdnRejectionCode" runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
												name="Hidden1" runat="server">&nbsp;<INPUT id="hdnTransType" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnTransType"
												runat="server">&nbsp;<INPUT id="Hidden1" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnTransType"
												runat="server"></TD>
										<TD style="HEIGHT: 22px" colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="13" type="checkbox" CHECKED name="chkBillable"
												runat="server" Width="68">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" runat="server"
												Width="108">&nbsp;FAX Indemnity</TD>
									</TR>
                                    <TR><TD>Stamp Duty Paid by</TD>
                                    <TD colSpan="4"><INPUT id="optSTPDP" tabIndex="-1" type="radio" value="0" checked name="optStampDutyIndicator" runat="server">&nbsp;Depository Participant
										<INPUT id="optSTPClient" tabIndex="-1" type="radio" value="1" name="optStampDutyIndicator" runat="server">&nbsp;Client</TD></TR>
								<TR>
									<TR>
										<TD align="right" colSpan="4"></TD>
									</TR>
									<TR>
										<TD align="right" colSpan="4">
											<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
												<TR>
													<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
															tabIndex="18" maxLength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" tabIndex="19"
															readOnly maxLength="3" size="1" value="918" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
															tabIndex="20" maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
															tabIndex="21" maxLength="7" name="Text2" runat="server"></TD>
												</TR>
											</TABLE>
									<TR>
										<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
												tabIndex="22" type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
												tabIndex="23" type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
												onclick="return cmdSetRejectionReason_onclick();" tabIndex="24" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
												onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
												onclick="cmdPrev_Click();" tabIndex="26" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNext_Click()"
												type="submit" value="Next" name="cmdNext" runat="server">
											<asp:button id="cmdReloadValues" tabIndex="17" runat="server" Width="80px" Height="20px" Visible="False"
												CssClass="inputButton" BorderStyle="Groove" Text="Reset"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
												value="New" name="cmdNew" runat="server"> <INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
												tabIndex="18" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
												tabIndex="14" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server">
											<INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
												tabIndex="15" type="submit" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ClearDetails();"
												tabIndex="18" runat="server">Clear</BUTTON>
											<asp:button id="cmdBack" tabIndex="16" runat="server" Width="80px" Height="20px" CssClass="inputButton"
												BorderStyle="Groove" Text="Back"></asp:button></TD>
									</TR>
								</TBODY>
							</table>
							<table width="100%">
								<TR id="SignatureHead">
									<TD class="pagetitle" align="left" colSpan="4">Client Signature</TD>
								</TR>
								<TR id="SignatureFrame">
									<TD align="left" colSpan="4"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 52.96%; HEIGHT: 269px"></IFRAME>
									</TD>
								</TR>
							</table>
						</form>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeInvocationConfirm"
			name="hdnHelpFileName">&nbsp;
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 540px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 540px"
			runat="server"></SPAN></div>
	</body>
</HTML>
