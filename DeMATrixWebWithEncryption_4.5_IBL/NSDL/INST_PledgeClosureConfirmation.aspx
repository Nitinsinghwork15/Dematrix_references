<%@ Page language="c#" Codebehind="INST_PledgeClosureConfirmation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_PledgeClosureConfirmation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Closure Confirmation </title>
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
		</script>
		<SCRIPT>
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
		var instCode="O";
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
		//alert("InstId:"+InstId);
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		//alert("RejReasonCode:"+RejReasonCode);
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		//alert("ClientTimeStamp:"+ClientTimeStamp);
		var InstCode="O";
		
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			
			var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert("szReply:"+szReply);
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
		var InstCode="O";
		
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
			var InstCode="O";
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
			var InstCode='O';
			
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
			
			if(!(document.all("optNormal").checked) && !(document.all("optUniLateral").checked))	
			sErrors = sErrors +"<LI>" + "Select Closure Type";						
			
			
			if(document.all("txtAgreementNo").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Agreement Number ";		
			
			if(!(document.all("optReject").checked) && !(document.all("optAccept").checked))	
			sErrors = sErrors +"<LI>" + "Either Accept or Reject";						
			
			if(document.all("optReject").checked &&	document.all("txtRejReason1").value == "" && 
				document.all("txtRejReason2").value == ""  &&
				document.all("txtRejReason3").value == "" &&
				document.all("txtRejReason4").value == "" )											
			sErrors = sErrors +"<LI>" + "Rejection reason is required" 
			if(document.all("txtQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtQty").value))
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
	function cmdSearchPledgeInstNo_onclick()
	{		
			//var oArg = new Object();		 
			//oArg.BO_STATUS = "";
			//oArg.DPM_STATUS = 919;						
			//var retVal = window.showModalDialog("FramePledgeClosureConfInst.htm",oArg);				
			var retVal = window.showModalDialog("FramePledgeClosureConfInst.htm");
			if (retVal != null)
			{			
		
				//alert("EXECUTION_DATE:"+retVal.EXECUTION_DATE);
				//alert("retVal.AGREEMENT_NO: "+retVal.AGREEMENT_NO);
				document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO    
				//document.all("txtBusinessDate").value  = retVal.BUSINESS_DATE 
				//document.all("txtInstId").value  = retVal.INST_ID
				
                document.all("txtPledgorClientName").value  = retVal.CLIENT_DETAILS				
				/*
				document.all("txtClientId").value  = retVal.CLIENT_ID
				document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID 
				*/
				//qqq
				
				//alert("PLEDGOR_CLIENT_ID: "+retVal.PLEDGOR_CLIENT_ID);
				//alert("CLIENT_ID: "+retVal.CLIENT_ID);
				/*
				document.all("txtClientId").value  = retVal.PLEDGOR_CLIENT_ID
				document.all("txtPledgorClientId").value  = retVal.CLIENT_ID 
				*/
				document.all("txtClientId").value  = retVal.CLIENT_ID;
				document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID;
				
				
				//alert("txtPledgorClientId: "+document.all("txtPledgorClientId").value);
				//alert("txtClientId: "+document.all("txtClientId").value);
			
				//document.all("txtExecutionDate").value  =retVal.EXECUTION_DATE; 
				// Michel - pushpi execution date not from database
				//document.all("txtExecutionDate").value  = retVal.EXECUTION_DATE 
				document.all("txtISINNo").value  = retVal.ISIN 
				
				document.all("txtISINShortName").value  = retVal.ISIN_DETAILS 				
				document.all("txtPledgeInstNo") .value  = retVal.PLEDGE_NO
				document.all("txtIniInstNo") .value  = retVal.INSTRUCTION_NO	
				 
				//document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID 
				
				//document.all("txtPledgorClientName").value  = retVal.ClIENT_DETAILS; 
				
				document.all("txtPendingQty").value =	retVal.PENDING_QTY 
				document.all("txtQty").value =			retVal.CLOSED_QTY 
				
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
				//document.all("hdnClientTimeStamp").value =	retVal.LAST_MODIFIED_ON  ;												
									
				document.all("txtRemarks").value  = retVal.REMARKS ; 
				//document.all("txtSlipNo").value  = retVal.SLIP_NO ; 
				//document.all("txtSlipSrNo").value  = retVal.SLIP_SR_NO; 
				document.all("txtClosureDate").value =  retVal.CLOSURE_DATE;			
				
				if(retVal.TRANS_TYPE =="P")
					document.all("optPledge").checked = true  ;
				else if (retVal.TRANS_TYPE =="H")
					document.all("optHypothication").checked  = true ;
				
				//alert(retVal.CLOSURE_TYPE );
				
				if(retVal.CLOSURE_TYPE =="U")
				{
					document.all("optUnilateral").checked = true  ;
					document.all("optNormal").style.display = "none";
					document.all("lblNormal").style.display = "none";
					
				}
				else
				{ 
					document.all("optNormal").checked  = true ;
					document.all("optUnilateral").style.display = "none";
					document.all("lblUnilateral").style.display = "none";
				}	
					
			}
			
			
	}	
	function cmdSearchSlipNo_Onclick()		
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'O';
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
				//document.all("txtClientId").value=retVal.ClientId;
				document.getElementById("txtClientName").value  = retVal.ShortName			
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
				
			}
			return;
	}	
	
function optReject_onclick()
	{
		document.all("txtRejReason1").readOnly  = false ;
		document.all("txtRejReason2").readOnly  = false ;
		document.all("txtRejReason3").readOnly  = false ;
		document.all("txtRejReason4").readOnly  = false ;
		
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

	
	/***/
	
	
	function cmdRejReason_onclick()
	{	
		var oArg = new Object();		 
		oArg.InstType = 5;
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
			e.name == "txtSlipNo" ||				
			e.name == "txtClientId" ||							
			 e.name == "txtPledgorClientId")
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   
	else if (e.name == "txtPendingQty" ||
			e.name == "txtQty" 	)
	{        
		e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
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
else
	{
		var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
		e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
		continue;
	} 

  }
}

function ClearDetails()
{
	document.all("lblMessage").value=""
	document.all("txtSlipNo").value=""
    document.all("txtPledgeInstNo").value=""
	document.all("txtClientId").value=""
	document.all("txtClientName").value=""
	document.all("txtISINNo").value=""
	document.all("txtISINShortName").value=""
	document.all("txtPledgorClientId").value=""
	document.all("txtPledgorClientName").value=""
	//document.all("txtInstNo").value = "" ;
	//qw
	document.all("txtQty").value = "";
	document.all("txtExecutionDate").value = "";
	document.all("txtPendingQty").value = "";
	document.all("txtAgreementNo").value=""
	document.all("txtRejReason1").value=""
	document.all("txtRejReason2").value=""
	document.all("txtRejReason3").value=""
	document.all("txtRejReason4").value=""
	document.all("txtRemarks").value=""
	document.all("txtClosureDate").value=""
	document.all("chkBillable").value=""
	document.all("hdnRejReason1").value=""
	document.all("hdnRejReason2").value=""
	document.all("hdnRejReason3").value=""
	document.all("hdnRejReason4").value=""
	document.all("txtSlipSrNo").value=""
	//document.all("txtInstId").value=""
	document.all("hdnClientTimeStamp").value=""
	document.all("txtInstNumber").value=""
	document.all("txtIniInstNo").value="";
	document.all("DivToggleErros").style.display="none";
	document.all("divErrors").style.display="none";
	document.all("txtSlipSeries").value = "";
	document.all("NumerWords").innerHTML = "";
	//document.all("cmdSearchPledgeInstNo").disabled=true;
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
		document.all("s1").innerText="Hide Errors ";
		}
}
function getSignatureClientId()
{
	return document.all("txtClientId").value;
}
function body_onload()
{		
	InitializeMenuArea();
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
	}*/
	if(document.all("optReject").checked == true)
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
	


		
	}


		</SCRIPT>
	</HEAD>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblMessage" ForeColor="#C00000" runat="server" Width="563px"></asp:label>
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="INST_PledgeClosureConfirmation" method="post" runat="server">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TR>
									<TD colSpan="4">
										<DIV id="lblTitle" style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px" align="left" runat="server"
											ms_positioning="FlowLayout" class="pagetitle">Pledge&nbsp;Closure&nbsp;Confirmation 
											[919]</DIV>
									</TD>
								</TR>
								<TR>
									<TD width="20%">Initiation Instruction No</TD>
									<TD width="30%"><INPUT class="InputText" id="txtIniInstNo" style="WIDTH: 100px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="12" name="txtIniInstNo" runat="server"></TD>
									<TD width="20%"></TD>
									<TD width="30%"></TD>
								</TR>
								<TR>
									<TD width="20%">Inst number</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstNumber" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtInstNumber" runat="server" Width="137" Height="20"></TD>
									<TD width="20%">Business Date&nbsp;</TD>
									<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
								<tr>
									<td width="20%">
										<P>Slip Number</P>
									</td>
									<td width="30%">
										<INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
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
									<TD width="20%">Pledge&nbsp;no</TD>
									<TD width="30%"><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4"
											onchange="GET_DECRIPTION_FOR_CODE('PLEDGE919','PLEDGE919',this.value,'txtAgreementNo,txtClientName,txtClientId,txtPledgorClientId,txtISINNo,txtISINShortName,txtPledgeInstNo,txtInstNumber,txtPendingQty,txtQty,txtPledgorDPId,txtPledgorDPName,hdnRejReason1,hdnRejReason2,hdnRejReason3,hdnRejReason4,txtRemarks,txtClosureDate');"
											maxLength="14" name="txtPledgeInstNo" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeInstNo" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchPledgeInstNo_onclick(); NumberstoWords('txtQty', 'NumerWords');" tabIndex="5" name="cmdSearchPledgeInstNo" runat="server" value="Save">...</BUTTON></TD>
									<TD width="20%">
										<asp:label id="lblInstruction" runat="server">Instruction Id</asp:label></TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstId" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="7" name="txtInstId" runat="server"> <INPUT id="hdnClientTimeStamp" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"></TD>
								</TR>
								<TR id="InstrDtls" style="DISPLAY: none" runat="server">
									<TD width="20%">Instruction Status</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server">&nbsp;</TD>
									<TD width="20%"></TD>
									<TD width="30%"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id&nbsp;</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtClientId" runat="server" Width="137" Height="20">&nbsp;</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtClientName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>Pledgor Details</STRONG></TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD>DP Id</TD>
									<TD><INPUT class="InputText" id="txtPledgorDPId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" value="IN300280" name="txtPledgorDPId" runat="server" Width="137"
											Height="20">&nbsp;</TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtPledgorDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" value="HOUSE DP NAME" name="txtPledgorDPName" runat="server" Width="271"
											Height="20"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgorClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtPledgorClientId" runat="server" Width="137" Height="20">&nbsp;</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtPledgorClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtPledgorClientName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="12" onchange="clearISINName();" name="txtISINNo" runat="server"
											Width="134" Height="20">&nbsp;</TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											size="35" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>Execution Date</TD>
									<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
											size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server" maxLength="10"></TD>
                                    <TD></TD>
                                    <TD></TD>
								</TR>
                                <TR>
                                    <TD>Quantity</TD>
									<TD><INPUT class="InputText" id="txtQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="15" name="txtQty" runat="server" Width="134" Height="20"></TD>
                                    <TD colspan="2"><span id="NumerWords"></span></TD>
                                </TR>
								<TR>
									<TD>Pending Qty</TD>
									<TD><INPUT class="InputText" id="txtPendingQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="16" name="txtPendingQty" runat="server" Width="134" Height="20"></TD>
									<TD>Closure&nbsp;Date</TD>
									<TD><INPUT class="InputText" id="txtClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
											size="8" value="dd/mm/yyyy" name="txtClosureDate" runat="server" maxLength="10"></TD>
								</TR>
								<TR>
									<TD>Agreement No</TD>
									<TD><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											maxLength="20" name="txtAgreementNo" runat="server" Width="134" Height="20"></TD>
									<TD colSpan="2">
										&nbsp; <INPUT id="optNormal" tabIndex="-1" type="radio" CHECKED name="optClosureType" runat="server">&nbsp;
										<asp:label id="lblNormal" runat="server">Normal</asp:label>
										<INPUT id="optUnilateral" tabIndex="-1" type="radio" name="optClosureType" runat="server">&nbsp;
										<asp:label id="lblUnilateral" runat="server">Unilateral</asp:label></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;<INPUT id="optAccept" onclick="optAccept_onclick()" tabIndex="7" type="radio" name="optAcceptReject"
											runat="server">Accept&nbsp;&nbsp;<INPUT id="optReject" onclick="optReject_onclick()" tabIndex="8" type="radio" name="optAcceptReject"
											runat="server">Reject</TD>
									<TD colSpan="2"><INPUT id="hdnRejReason1" style="WIDTH: 42px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason1"
											runat="server"> <INPUT id="hdnRejReason2" style="WIDTH: 42px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason2"
											runat="server"> <INPUT id="hdnRejReason3" style="WIDTH: 42px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason3"
											runat="server"> <INPUT id="hdnRejReason4" style="WIDTH: 42px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason4"
											runat="server"></TD>
								</TR>
								<TR>
									<TD>Reject Reason 1</TD>
									<TD colspan="3"><INPUT class="InputText" id="txtRejReason1" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="7"
											maxLength="12" name="txtRejReason1" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="8" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD>Reject Reason 2&nbsp;</TD>
									<TD colspan="3"><INPUT class="InputText" id="txtRejReason2" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="9"
											maxLength="12" name="txtRejReason2" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason2" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="10" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD>Reject Reason 3</TD>
									<TD colspan="3"><INPUT class="InputText" id="txtRejReason3" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="11"
											maxLength="12" name="txtRejReason3" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason3" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="12" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD>Reject Reason&nbsp;4&nbsp;</TD>
									<TD colspan="3"><INPUT class="InputText" id="txtRejReason4" style="WIDTH: 360px; HEIGHT: 20px" tabIndex="13"
											maxLength="12" name="txtRejReason4" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason4" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="14" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 388px; HEIGHT: 20px" tabIndex="15"
											size="59" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;<INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server">&nbsp;</TD>
									<TD colSpan="2">&nbsp; <INPUT id="chkBillable" tabIndex="15" type="checkbox" CHECKED name="chkBillable" runat="server"
											Width="68" disabled>&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" runat="server"
											Width="108">&nbsp;FAX Indemnity</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
											<TR>
												<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
														maxLength="1" tabindex="18" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" readOnly
														maxLength="3" tabindex="19" size="1" value="919" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
														maxLength="3" name="txtSearchInstType" tabindex="20" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
														maxLength="7" tabindex="21" name="Text2" runat="server"></TD>
											</TR>
										</TABLE>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" tabIndex="24" type="button" value="Set Reason" name="cmdSetRejectionReason"
											runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
											tabIndex="22" type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											tabIndex="23" type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="cmdPrev_Click();" tabIndex="26" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNext_Click()"
											type="submit" value="Next" name="cmdNext" runat="server"><asp:button id="cmdReloadValues" tabIndex="18" runat="server" Width="90px" Height="20px" Visible="False"
											Text="Reset" BorderStyle="Groove" CssClass="inputButton"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
											value="New" name="cmdNew" runat="server"> <INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
											tabIndex="16" type="submit" value="Save" name="cmdOnlySave" runat="server" accessKey="s">
										<INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
											tabIndex="17" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"
											accessKey="w"> <INPUT class="InputButton" id="cmdSaveAcTransferDetails" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return(validateForm());" tabIndex="18" type="submit" value="Save &amp; Copy" name="cmdSaveAcTransferDetails"
											runat="server" accessKey="p"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											tabIndex="20" runat="server" accessKey="c">Clear</BUTTON><asp:button id="cmdBack" tabIndex="19" runat="server" Width="80px" Height="20px" Text="Back"
											BorderStyle="Groove" CssClass="inputButton"></asp:button>
									</TD>
								</TR>
							</table>
						</form>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeClosureConfirm"
			name="hdnHelpFileName">
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
	</body>
</HTML>
