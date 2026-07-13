<%@ Page language="c#" Codebehind="INST_PledgeConfirmation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_PledgeConfirmation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Cofirmation Instruction</title>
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
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		var remarkRequiredFlag ;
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
					document.all("hdnNextInstId").value = "-1";
					alert("No records to display");
					return false;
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
		if(document.all("hdnRejectionCode").value == "0")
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
		function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='M';
			
			//var retStr = InstCode + '/' + document.all("txtSlipSeries").value  + '/' + document.all("txtSlipNo").value;
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";
			return retStr ;
			
		}	
		
		function validateForm()
		{		
			var sErrors="";												
			
			if(document.all("txtSlipSrNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Slip Sr. number";			
			else if(document.all("txtSlipSrNo").value*1 <=0 ) 
			sErrors = sErrors +"<LI>" + "Slip Sr. number Should be greater than 0";						
			
			if(document.all("txtSlipNo").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Slip Number ";			
			
			//if(document.all("txtAgreementNo").value.length==0)	
           //     sErrors = sErrors + "<LI>" + "Required Agreement Number ";	

            if (document.all("lstPledgeRepledgeInd").value == "")
                sErrors = sErrors + "<LI>" + "Required Pledge Indicator";

            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.all("txtTransactionID").value.length == 0)
                sErrors = sErrors + "<LI>" + "Required Transaction ID ";

            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.getElementById("lstChannelInd").value.trim() == "0") {
                sErrors = sErrors + "<LI>" + "Channel Indicator should not be blank";
            }
			 
			if((!document.all("optAccept").checked) && (!document.all("optReject").checked))	
			sErrors = sErrors +"<LI>" + "Select Accept or Reject";						
			
			if(document.all("optReject").checked)	
				if (document.all("txtRejReason1").value == "" && 
				document.all("txtRejReason2").value == ""  &&
				document.all("txtRejReason3").value == "" &&
				document.all("txtRejReason4").value == "" )							
				sErrors = sErrors +"<LI>" + "Rejection reason is required" 
			
			if(document.all("txtPledgedQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtPledgedQty").value))
					return false;
			}		
			
			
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
			document.all("s1").innerText="Show Errors";
			
			}
			else
			{
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Errors";
			}
	}
	
	
	function cmdRejReason_onclick()
	{	
		var oArg = new Object();		 
		oArg.InstType = 4;
		var retVal = window.showModalDialog("FrameDPMRejectionReason.htm",oArg);				
		if (retVal != null)
		{
			if (event.srcElement.id == "cmdRejReason1")
			{
				document.all("hdnRejReason1").value = retVal.REJECTION_REASON_SUBTYPE;				
				document.all("txtRejReason1").value=retVal.DESCRIPTION;
				document.all("txtRejReason1").title= retVal.DESCRIPTION;
				
			}
			if (event.srcElement.id == "cmdRejReason2")
			{
				document.all("hdnRejReason2").value = retVal.REJECTION_REASON_SUBTYPE;
				document.all("txtRejReason2").value=retVal.DESCRIPTION;
				document.all("txtRejReason2").title= retVal.DESCRIPTION;
				
			}
			if (event.srcElement.id == "cmdRejReason3")
			{
				document.all("hdnRejReason3").value = retVal.REJECTION_REASON_SUBTYPE;
				document.all("txtRejReason3").value=retVal.DESCRIPTION;
				document.all("txtRejReason3").title= retVal.DESCRIPTION;
			}
			if (event.srcElement.id == "cmdRejReason4")
			{
				document.all("hdnRejReason4").value = retVal.REJECTION_REASON_SUBTYPE;
				document.all("txtRejReason4").value=retVal.DESCRIPTION;
				document.all("txtRejReason4").title= retVal.DESCRIPTION;
			}
			
		}
	}
		
function optReject_onclick()
	{
		
		document.all("txtRejReason1").readOnly  = false ;
		document.all("txtRejReason2").readOnly  = false ;
		document.all("txtRejReason3").readOnly  = false ;
		document.all("txtRejReason4").readOnly  = false ;
		
		/*
		document.all("txtRejReason1").style.display = "inline";
		document.all("txtRejReason2").style.display = "inline";
		document.all("txtRejReason3").style.display = "inline";
		document.all("txtRejReason4").style.display = "inline";
		*/
		document.all("cmdRejReason1").disabled = false ;				
		document.all("cmdRejReason2").disabled = false ;
		document.all("cmdRejReason3").disabled = false ;			
		document.all("cmdRejReason4").disabled = false ;
		
	}
function optAccept_onclick()
	{
	if(document.all("txtRejReason1").value != "" ||
		document.all("txtRejReason2").value    != "" ||
		document.all("txtRejReason3").value    != "" ||
		document.all("txtRejReason4").value    != "" ||				
		document.all("hdnRejReason1").value    != "" ||
		document.all("hdnRejReason2").value    != "" ||
		document.all("hdnRejReason3").value    != "" ||
		document.all("hdnRejReason4").value    != ""  )
		{
		if (confirm("Clear rejection reason(s)"))
			{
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
		 else 
			{
				document.all("optReject").checked = true;
				//document.all("optReject").onclick();				
			}	
		}
	else
		{
			document.all("txtRejReason1").readOnly  = true ;
			document.all("txtRejReason2").readOnly  = true ;
			document.all("txtRejReason3").readOnly  = true ;
			document.all("txtRejReason4").readOnly  = true ;
			
			document.all("cmdRejReason1").disabled = true ;		
			document.all("cmdRejReason2").disabled = true ;
			document.all("cmdRejReason3").disabled = true ;			
			document.all("cmdRejReason4").disabled = true ;
		}
		
	 }
	/*	function cmdSearchPledgeInstNo_onclick()
		{	
			var oArg = new Object();		 
			oArg.BO_STATUS = "";
			oArg.DPM_STATUS = "21";						
			//var retVal = window.showModalDialog("FramePledgeInstruction.htm",oArg);				
			var retVal = window.showModalDialog("FramePledgeInitiateInstr.htm",oArg);				
			if (retVal != null)
			{			
				document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO    
				document.all("txtBusinessDate").value  = retVal.BUSINESS_DATE 
				document.all("txtInstId").value  = retVal.INST_ID
				document.all("txtClientId").value  = retVal.CLIENT_ID
				document.all("txtClientName").value  = retVal.CLIENT_DETAILS
				// Michel - pushpi execution date not from database
				//document.all("txtExecutionDate").value  = retVal.EXECUTION_DATE 
				document.all("txtISINNo").value  = retVal.ISIN 
				document.all("txtISINShortName").value  = retVal.ISIN_DETAILS 
				document.all("txtPledgedQty").value  = retVal.PLEDGE_QTY 
				document.all("txtPledgeInstNo") .value  = retVal.PLEDGE_NO
				document.all("txtInstNumber") .value  = retVal.INSTRUCTION_NO	
				document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID 
				//document.all("txtPledgorClientName").value  = retVal. 
				
				document.all("txtPledgorDPId").value  = retVal.PLEDGOR_DP_ID 				
				document.all("txtPledgorDPName").value  = retVal.DP_DETAILS 				
				
				document.all("txtRejReason1").value  = "";
				document.all("txtRejReason2").value  = "";
				document.all("txtRejReason3").value  = "";
				document.all("txtRejReason4").value  = "";
				
				document.all("hdnRejReason1").value  = retVal.REJECT_REASON_CODE_1 ;
				document.all("hdnRejReason2").value  = retVal.REJECT_REASON_CODE_2 ;
				document.all("hdnRejReason3").value  = retVal.REJECT_REASON_CODE_3	;		
				document.all("hdnRejReason4").value  = retVal.REJECT_REASON_CODE_4 	;
				document.all("hdnClientTimeStamp").value =	retVal.LAST_MODIFIED_ON  ;
																		
				document.all("txtRemarks").value  = retVal.REMARKS ; 
				//document.all("txtSlipNo").value  = retVal.SLIP_NO ; 
				//document.all("txtSlipSrNo").value  = retVal.SLIP_SR_NO; 
				document.all("txtClosureDate").value =  retVal.CLOSURE_DATE;			
				if(retVal.TRANS_TYPE =="P")
					document.all("optPledge").checked = true  ;
				else if (retVal.TRANS_TYPE =="H")
					document.all("optHypothication").checked  = true ;
			}
		}		
	*/
			 
	function ShowMessage(msg)
	{
		alert(msg);
	}		 
	function cmdSearchPledgeInstNo_onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FramePledgeInitiateInstr.htm"); 			
			
			if(retVal)
			{
				/*
				alert("INSTRUCTION_NO:"+retVal.INSTRUCTION_NO);
				alert("PLEDGEE_DP_ID:"+retVal.PLEDGEE_DP_ID);
				alert("DP_DETAILS:"+retVal.DP_DETAILS);
				alert("PLEDGEE_CLIENT_ID:"+retVal.PLEDGEE_CLIENT_ID);
				alert("PLEDGEE_DETAILS:"+retVal.PLEDGEE_DETAILS);
				alert("ISIN:"+retVal.ISIN);
				alert("ISIN_DETAILS:"+retVal.ISIN_DETAILS);
				*/
				
				/*
				var execDt="";
				execDt = retVal.ExecutionDate;
				alert("execDt: "+execDt);
				
				if(retVal.execDt == "undefined" || retVal.execDt =="")
					alert(111);
				else
					alert(222);	
				*/	
				//alert("Exec Date: "+retVal.EXECUTION_DATE);
				
				
				//commented on 28-june, Kishor told it is not required to fetch EXEC DAte while we retrice data using Pledg No help list.
				//start
				//document.all("txtExecutionDate").value=retVal.EXECUTION_DATE;
				//end
				
				document.all("txtPledgeInstNo").value=retVal.INSTRUCTION_NO;
				//alert("txtPledgeInstNo:"+document.all("txtPledgeInstNo").value);
				
				//document.all("txtPledgeeDPId").value=retVal.PLEDGEE_DP_ID ;
				//document.all("txtPledgeeDPName").value=retVal.DP_DETAILS;	
				document.all("txtPledgorDPId").value=retVal.PLEDGEE_DP_ID ;
				document.all("txtPledgorDPName").value=retVal.DP_DETAILS;	
				
				/*
				document.all("txtClientId").value=retVal.CLIENT_ID;
				document.all("txtPledgorClientId").value=retVal.PLEDGEE_CLIENT_ID;
				*/
				document.all("txtClientId").value=retVal.PLEDGEE_CLIENT_ID;
				document.all("txtPledgorClientId").value=retVal.CLIENT_ID;
				
				document.all("txtClientName").value=retVal.PLEDGEE_DETAILS;	
                document.all("txtPledgorClientName").value = retVal.CLIENT_DETAILS;
                
				//jjaazz
				if(retVal.TRANS_TYPE == "P")
				{
					document.all("optPledge").style.display= "inline";
					document.all("lblPledge").style.display= "inline";
					document.all("optPledge").checked = true;
					//alert(1);
					document.all("optHypothication").style.display= "none";
					document.all("lblHypothication").style.display= "none";
					document.all("hdnTransType").value = "P";
				}
				else
				{
					//alert(2);
					document.all("optHypothication").style.display= "inline";
					document.all("lblHypothication").style.display= "inline";
					document.all("optHypothication").checked = true;
					document.all("optPledge").style.display= "none";
					document.all("lblPledge").style.display= "none";
					document.all("hdnTransType").value = "H";
				}
				document.all("txtISINNo").value=retVal.ISIN ;
				document.all("txtISINShortName").value=retVal.ISIN_DETAILS;	
				
				//document.all("txtPendingQty").value=retVal.PENDING_QTY;	
				document.all("txtPledgedQty").value=retVal.PENDING_QTY;	
				
                document.all("txtAgreementNo").value = retVal.AGREEMENT_NO;	
                if (retVal.CLOSURE_DATE != "" && retVal.CLOSURE_DATE!=null)
                    document.all("txtClosureDate").value = formatDate(retVal.CLOSURE_DATE);
                else
                    document.all("txtClosureDate").value = "dd/mm/yyyy";
                if (retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR != null && retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR != "")
                    document.all("lstPledgeRepledgeInd").value = retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR;
                lstPledgeRepledgeInd_onchange();
                if (retVal.CHANNEL_INDICATOR != null && retVal.CHANNEL_INDICATOR != "")
                    document.all("lstChannelInd").value = retVal.CHANNEL_INDICATOR;
                if (retVal.ORIGINAL_ORDER_REFERENCE != null && retVal.ORIGINAL_ORDER_REFERENCE != "")
                    document.all("txtTransactionID").value = retVal.ORIGINAL_ORDER_REFERENCE;

			}
		}
        function formatDate(date) {
            date = date.substring(0, 10);
            var dd = date.split("-");
            return dd[2] + "/" + dd[1] + "/" + dd[0];

        }
		
		function cmdSearchPledgorDP_onclick()
		{		
				
			var retVal; 
			retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 			
			document.all("txtPledgorDPId").value=retVal.DPId ;
			document.all("txtPledgorDPName").value=retVal.DPName;	
			
		}
		
		/****/
		function cmdSearchClient_OnClick()
		{		
			
			// if client id not from the house DP
			 if (event.srcElement.name == "cmdSearchPledgorClient")		
			 {
				var mNsdlDpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
				var mReqDpID = document.all("txtPledgorDPId").value;
				if(mReqDpID != mNsdlDpId)
					{
						alert("Client Search is allowed only for house DP");
						return;
					}		   		
			 }	
				
			// 
			var oArg = null;
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
			
			if (retVal != null)
			{	
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;				
				if (event.srcElement.name == "cmdSearchClient") 
					{
						document.getElementById("txtClientId").value =	retVal.ClientId;			
						document.getElementById("txtClientName").value  = retVal.ShortName;			
					}
				else  if (event.srcElement.name == "cmdSearchPledgorClient")		
					{	
						
						document.getElementById("txtPledgorClientId").value =	retVal.ClientId;			
						document.getElementById("txtPledgorClientName").value  = retVal.ShortName											
					}	
			}			
		
		}
		function cmdSearchSlipNo_Onclick()		
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'M';
			retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 
					
			if (retVal != null)
			{			
				oRemark = document.all("txtRemarks") ; 		
				// undo comments when remark required flag is enabled 
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  = retVal.SlipSeries +  retVal.SlipNo;
				document.all("txtExecutionDate").value=retVal.ExecutionDate;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				document.all("hdnInstCount").value=retVal.InstCount;
				document.all("hdnInstPunched").value=retVal.ActualInst;
				document.all("txtSlipNo").value=retVal.SlipNo;
				document.all("txtClientId").value=retVal.ClientId;
				document.getElementById("txtClientName").value  = retVal.ShortName			
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
				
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
				document.all("txtISINShortName").value=retVal.IsinShortName; 
			}
			return;
		}
	function mask(maskArray)
	{
		var i;
		for(i=0;i<maskArray.length;++i)
		{
			if(maskArray.charCodeAt(i) == event.keyCode)
				{			
				event.keyCode = 0;
				}
		}
}
//-------------------------------------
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
	e.name == "txtExecutionDate" ||
	e.name == "txtClosureDate"
		)
	{       		
		e.onkeydown = new Function("date_onkeydown();");
		continue;				
	}        
	// numbers         
	else if (e.name == "txtSlipSrNo" ||
				//e.name == "txtFromMarketType"  ||
				e.name == "txtSlipNo" ||							
				e.name == "txtClientId" ||							
                e.name == "txtPledgeeClientId" ||
                e.name == "txtTransactionID")
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   
	else if (e.name == "txtPledgedQty")
	{        
	    e.onkeypress = new Function("eventHandler('QUANTITY','')");
	    //e.onkeyup = new Function("NumberstoWords('txtPledgedQty','NumerWords');");
		continue;
	}        
	else if (e.name == "txtISINNo")
	{        
		e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
		continue;
	}     	
	else if (e.name == "txtSlipSeries" || 		  
		  e.name == "txtFromSettlementNo" || 
		  e.name == "txtToSettlementNo"
		  )
	{
		e.onkeypress = new Function ("eventHandler('SLIP','')") ;	
		continue;
	}             
if(e.name =="txtRemarks")
	{
		var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
		e.onkeypress = new Function ("eventHandler('STRING1','"+genericMask +"');") ;
		continue;
	} 
else
	{
		var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
		e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
		continue;
	} 

	}
	//NumberstoWords('txtPledgedQty', 'NumerWords');
}
function getSignatureClientId()
{
	return document.all("txtClientId").value;
}
function body_onload()
{
    addhandlers(document.forms[0].all);
    InitializeMenuArea();

    //if (document.all("txtPledgedQty").value != "")
    //{
    //    NumberstoWords('txtPledgedQty', 'NumerWords');
    //}

	if(document.all("txtClientId").value.length==0)
	{
		document.all("SignatureFrame").style.display = "none";
		document.all("SignatureHead").style.display = "none";
	}
	else
	{
	if(document.all("divErrors").style.display == "none")
		try{
		getClientSignature('',document.all("txtClientId").value);
		}catch(e){}
	}	
	//if(optReject.checked == true)
	if(document.all("optReject").checked == true)
	{
		//alert("checked");
		
		document.all("txtRejReason1").readOnly  = true ;
		document.all("txtRejReason2").readOnly  = true;
		document.all("txtRejReason3").readOnly  = true;
		document.all("txtRejReason4").readOnly  = true;
		
		document.all("cmdRejReason1").disabled = false ;				
		document.all("cmdRejReason2").disabled = false;
		document.all("cmdRejReason3").disabled = false;			
		document.all("cmdRejReason4").disabled = false;
		
	}
	else
	{
		document.all("optAccept").checked = true;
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
		
	/*
	document.all("txtRejReason1").value  = "";
	document.all("txtRejReason2").value  = "";
	document.all("txtRejReason3").value  = "";
	document.all("txtRejReason4").value  = "";				
	alert("inside body onload");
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
	*/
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
	
	document.all("divErrors").style.display="block";
	document.all("divErrors").style.visibility="visible";
            //if (document.all("hdnClientMode").value != "VIEW" && document.all("hdnClientMode").value != "VIEW_REFRESH" && document.all("hdnClientMode").value != "REFRESH_MODIFY")
            if (document.all("hdnClientMode").value == "")
                lstPledgeRepledgeInd_onchange();
}
function ClearDetails()
{
		
		document.all("lblMessage").value="";
		document.all("txtSlipNo").value="";
		document.all("txtSlipSeries").value="";
		document.all("txtPledgeInstNo").value="";
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		document.all("txtISINNo").value="";
		document.all("NumerWords").innerHTML = "";
		document.all("txtISINShortName").value="";
		document.all("txtExecutionDate").value="";
		document.all("txtAgreementNo").value="";
		
		document.all("txtPledgedQty").value="";
		document.all("txtRejReason1").value="";
		document.all("txtRejReason2").value="";
		document.all("txtRejReason3").value="";
		
		document.all("txtRejReason4").value="";
		document.all("txtRemarks").value="";
		
		//document.all("txtPledgorDPId").value="";
		//document.all("txtPledgorDPName").value="";
		document.all("txtPledgorClientId").value="";
		document.all("txtPledgorClientName").value="";
		document.all("hdnRejReason1").value="";
	
		document.all("hdnRejReason2").value="";
		document.all("hdnRejReason3").value="";
		document.all("hdnRejReason4").value="";
		document.all("txtSlipSrNo").value="";
		document.all("txtExecutionDate").value 	= document.all("txtBusinessDate").value ;									
		document.all("txtClosureDate").value 	= document.all("txtBusinessDate").value ;									
				
		//document.all("txtInstId").value="";
		document.all("hdnClientTimeStamp").value="";
		document.all("txtInstNumber").value="";

        document.all("lstPledgeRepledgeInd").value = "";
        document.all("lstChannelInd").value = "0";
        document.all("txtTransactionID").value = "";
}		
	function ClearNewDetails()
	{
		document.all("lblMessage").value="";
		document.all("txtISINNo").value="";
		document.all("txtISINShortName").value="";
		//document.all("txtPledgedQty").value="";
	}
	function fnOnPledgeNoChange()
	{
	    
	    if (GET_DECRIPTION_FOR_CODE('PLEDGE916', 'PLEDGE916', this.value, 'txtPledgeInstNo,txtPledgorDPId,txtPledgorDPName,txtClientId,txtPledgorClientId,txtPledgorClientName,txtISINNo,txtISINShortName,txtPledgedQty,txtAgreementNo,txtClosureDate')) {	        
	       // NumberstoWords('txtPledgedQty', 'NumerWords');	        
	    }
	    
	    return false;
	}
    function lstPledgeRepledgeInd_onchange() {
        if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00") {
            //Clear all fields if already set in case of Normal pledge
            document.getElementById("txtTransactionID").value = "";
            document.getElementById("lstChannelInd").value = "0";
            //Disable all fields of Normal pledge
            document.getElementById("txtTransactionID").disabled = true;
            document.getElementById("lstChannelInd").disabled = true;
        } else {
            document.getElementById("txtTransactionID").disabled = false;
            document.getElementById("lstChannelInd").disabled = false;
        }
    }
		</script>
	</HEAD>
	<body onload="body_onload()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblMessage" Width="563px" runat="server" ForeColor="#C00000"></asp:label>
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TR>
									<TD colSpan="4">
										<DIV class="pagetitle" id="lblTitle" style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px"
											align="left" runat="server" ms_positioning="FlowLayout">Pledge 
											Confirmation&nbsp;Instruction [916]</DIV>
									</TD>
								</TR>
								<TR>
									<TD width="98" style="WIDTH: 98px"><asp:label id="lblInstruction" runat="server">Instruction Id</asp:label></TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstId" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="7" name="txtInstId" runat="server"></TD>
									<TD width="20%">Business date</TD>
									<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
								<tr>
									<td width="98" style="WIDTH: 98px">
										<P>Slip Number</P>
									</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" size="6" name="txtSlipSeries" runat="server">&nbsp;<INPUT class="InputText" id="txtSlipNo" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="1"
											maxLength="16" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
											tabIndex="2" runat="server" value="Save">...</BUTTON></td>
									<td width="20%">Slip Sr No</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="3"
											size="7" name="txtInstId" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
											runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
											runat="server">
									</td>
								</tr>
								<TR>
									<TD width="98" style="WIDTH: 98px">Pledge&nbsp;no</TD>
									<TD width="30%"><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4"
											onchange="GET_DECRIPTION_FOR_CODE('PLEDGE916', 'PLEDGE916', this.value, 'txtPledgeInstNo,txtPledgorDPId,txtPledgorDPName,txtClientId,txtPledgorClientId,txtPledgorClientName,txtISINNo,txtISINShortName,txtPledgedQty,txtAgreementNo,txtClosureDate,txtTransactionID,lstPledgeRepledgeInd,lstChannelInd');"
											maxLength="14" name="txtPledgeInstNo" Width="137" runat="server" Height="20" >&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeInstNo" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchPledgeInstNo_onclick();NumberstoWords('txtPledgedQty', 'NumerWords');" tabIndex="5" name="cmdSearchPledgeInstNo" runat="server" value="Save">...</BUTTON></TD>
									<TD width="20%">Inst Number</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstNumber" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtInstNumber" Width="137" runat="server" Height="20"></TD>
								</TR>
								<TR id="InstrDtls" style="DISPLAY: none" runat="server">
									<TD width="98" style="WIDTH: 98px">Instruction Status</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server">&nbsp;</TD>
									<TD width="20%"></TD>
									<TD width="30%"><INPUT id="hdnClientTimeStamp" style="WIDTH: 31px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; WIDTH: 98px; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id&nbsp;</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtClientId" Width="137" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchClient" runat="server" value="Save">...</BUTTON></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtClientName" Width="271" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>Pledgor Details</STRONG></TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 98px">DP Id</TD>
									<TD><INPUT class="InputText" id="txtPledgorDPId" style="WIDTH: 137px; HEIGHT: 20px" disabled
											tabIndex="-1" readOnly maxLength="8" value="IN300280" name="txtPledgorDPId" Width="137"
											runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorDP" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled accessKey="S" onclick="cmdSearchPledgorDP_onclick()" tabIndex="-1" name="cmdSearchPledgorDP" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtPledgorDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" value="HOUSE DP NAME" name="txtPledgorDPName" Width="271" runat="server"
											Height="20"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; WIDTH: 98px; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgorClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtPledgorClientId" Width="137" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorClient" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchPledgorClient" runat="server" value="Save">...</BUTTON></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtPledgorClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtPledgorClientName" Width="271" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 98px">ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="12" onchange="clearISINName();" name="txtISINNo" Width="134" runat="server"
											Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled onclick="cmdSearchISIN_Onclick();" tabIndex="-1" name="cmd" runat="server" value="...">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											size="35" name="txtISINShortName" Width="271" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 98px">Pledged Qty</TD>
									<TD><INPUT class="InputText" id="txtPledgedQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1" 
											readOnly maxLength="15" name="txtPledgedQty" Width="134" runat="server" Height="20">&nbsp;</TD>
									 <td colspan="2">  <span id="NumerWords"></span></td> 
								</TR>
								<TR>
									<TD>Execution Date</TD>
									<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="6"
											size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server" maxLength="10">&nbsp;</TD>
									<TD>Closure&nbsp;Date</TD>
									<TD><INPUT class="InputText" id="txtClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="7"
											size="8" value="dd/mm/yyyy" name="txtClosureDate" runat="server" maxLength="10"></TD>
								</TR>
                                <tr>
                                    <td>Margin Pledge/Re-pledge Ind.</td>
                                    <td>
                                        <select id="lstPledgeRepledgeInd" onchange="lstPledgeRepledgeInd_onchange()" style="width: 145px" tabindex="7" name="lstPledgeRepledgeInd" runat="server">
                                            <option value="" selected>-- Select --</option>
                                            <option value="00">Normal Pledge</option>
                                            <option value="01">Margin Pledge</option>
                                            <option value="02">Margin Re-pledge (TM – CM) </option>
                                            <option value="03">Margin Re-Pledge (CM – CC) </option>
                                        </select></td>
                                    <td><input style="width: 8px; height: 22px" id="hdnClientMode" size="1" type="hidden" name="hdnClientMode"
								runat="server"></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td>Transaction ID </td>
                                    <td><INPUT class="InputText" id="txtTransactionID" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											maxLength="14" name="txtTransactionID" Width="134" runat="server" Height="20"></td>
                                    <td>Channel Indicator</td>
                                    <td><SELECT id="lstChannelInd" style="WIDTH: 145px" tabIndex="7" name="lstChannelInd" runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="23">CMS</OPTION>											
										</SELECT></td>
                                </tr>
								<TR>
									<TD style="WIDTH: 98px">Agreement No</TD>
									<TD><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="20" name="txtAgreementNo" Width="134" runat="server" Height="20"></TD>
									<TD colSpan="2"><INPUT id="optPledge" tabIndex="8" type="radio" CHECKED name="optPledgeHypothication" runat="server">&nbsp;
										<asp:label id="lblPledge" runat="server">Pledge</asp:label>
										<INPUT id="optHypothication" tabIndex="9" type="radio" name="optPledgeHypothication" runat="server">&nbsp;
										<asp:label id="lblHypothication" runat="server">Hypothication</asp:label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 98px"></TD>
									<TD><INPUT id="optAccept" onclick="optAccept_onclick()" tabIndex="10" type="radio" value="Radio2"
											name="optAR" runat="server">&nbsp;Accept <INPUT id="optReject" onclick="optReject_onclick()" tabIndex="11" type="radio" value="Radio1"
											name="optAR" runat="server">&nbsp;Reject</TD>
									<TD colSpan="2"><INPUT id="hdnRejReason1" style="WIDTH: 42px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason1"
											runat="server"> <INPUT id="hdnRejReason2" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason2"
											runat="server"> <INPUT id="hdnRejReason3" style="WIDTH: 38px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason3"
											runat="server"> <INPUT id="hdnRejReason4" style="WIDTH: 33px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason4"
											runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px">Reject Reason 1</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRejReason1" style="WIDTH: 365px; HEIGHT: 20px" tabIndex="8"
											maxLength="12" size="54" name="txtRejReason1" Width="134" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="12" name="cmdRejReason" runat="server" value="...">...</BUTTON>&nbsp;</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px">Reject Reason 2</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRejReason2" style="WIDTH: 365px; HEIGHT: 20px" tabIndex="10"
											maxLength="12" name="txtRejReason2" Width="134" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason2" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="13" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px">Reject Reason 3</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRejReason3" style="WIDTH: 365px; HEIGHT: 20px" tabIndex="12"
											maxLength="12" name="txtRejReason3" Width="134" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason3" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="14" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px">Reject Reason4</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRejReason4" style="WIDTH: 365px; HEIGHT: 20px" tabIndex="14"
											maxLength="12" name="txtRejReason4" Width="134" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason4" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="15" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 98px">Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 365px; HEIGHT: 20px" tabIndex="16"
											maxlength="35" name="txtRemarks" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 98px"></TD>
									<TD>&nbsp;<INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnTransType" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnTransType"
											runat="server"></TD>
									<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="17" type="checkbox" CHECKED name="chkBillable"
											Width="68" runat="server">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" Width="108" runat="server">&nbsp;FAX 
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
														tabIndex="18" maxLength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" tabIndex="19"
														readOnly maxLength="3" size="1" value="916" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
														tabIndex="20" maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
														tabIndex="21" maxLength="7" name="Text2" runat="server"></TD>
											</TR>
										</TABLE>
								<TR>
									<TD align="right" colSpan="5"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" tabIndex="24" type="button" value="Set Reason" name="cmdSetRejectionReason"
											runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
											tabIndex="22" type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											tabIndex="23" type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="cmdPrev_Click();" tabIndex="26" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNext_Click()"
											type="submit" value="Next" name="cmdNext" runat="server">
										<asp:button id="cmdReloadValues" tabIndex="21" Width="90px" runat="server" Height="20px" CssClass="inputButton"
											BorderStyle="Groove" Text="Reset" Visible="False"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearNewDetails();"
											type="submit" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
											tabIndex="18" type="submit" value="Save" name="cmdOnlySave" runat="server" accessKey="s"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
											tabIndex="18" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server" accessKey="w"><INPUT class="InputButton" id="cmdSaveAcTransferDetails" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return(validateForm());" tabIndex="19" type="submit" value="Save &amp; Copy" name="cmdSaveAcTransferDetails" runat="server" accessKey="p"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											tabIndex="22" runat="server" accessKey="c">Clear</BUTTON>
										<asp:button id="cmdBack" tabIndex="20" Width="90px" runat="server" Height="20px" CssClass="inputButton"
											BorderStyle="Groove" Text="Back" accessKey="B"></asp:button>
									</TD>
								</TR>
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
		<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeConfirmation"
			name="hdnHelpFileName">
		<DIV id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></DIV>
	</body>
</HTML>
