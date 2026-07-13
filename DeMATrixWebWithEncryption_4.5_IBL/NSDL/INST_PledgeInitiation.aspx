<%@ Page language="c#" Codebehind="INST_PledgeInitiation.aspx.cs" EnableEventValidation="false" AutoEventWireup="false" Inherits="eDPBOS.INST_PledgeInitiation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Remat Instruction</title>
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
		var instCode="F";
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
		var InstCode="F";
		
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
		var InstCode="F";
		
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
			var InstCode="F";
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
			var InstCode='F';
			
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";

			return retStr ;
			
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
			{sClient = document.all("txtClientId").value;	}
			if( document.all("txtISINNo").value.length==0)
			{
				alert("Please enter ISIN");
				return;
			}
				
			else
				{sISIN = document.all("txtISINNo").value;}
			
			
			sDate = document.all("txtBusinessDate").value;
			var retVal;
			var oArg = new Object();
			oArg.clientid=sClient;
			oArg.isin=sISIN;
			oArg.date=sDate;
			retVal = window.showModalDialog("../NSDL/FrameClientHolding.htm",oArg); 
		
		}
/*

retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 

*/
		function validateForm()
		{
			var sErrors="";						
            if (document.all("txtAgreementNo").value.length == 0 && (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00")) 
			sErrors = sErrors + "<LI>" + "Required  agreement Number";							
			if(document.all("txtClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Client Id ";			
			
			
			var sDate ; 
			sDate = document.all("txtBusinessDate").value ;						
			if(sDate == "dd/mm/yyyy") 
			 sErrors = sErrors +"<LI>" + "Required Business Date";
			else if (!isDate(sDate))
			 sErrors = sErrors +"<LI>" + "Business Date incorrect format ";		
			//QQQQQQ
			
			if(document.all("optLockedBal").checked == true)
			{
				if(document.all("lstLockReason").value == "0")
				{
					sErrors = sErrors +"<LI>" + "Please Select Lock Reason";
				}
				var sLockReleaseDate ;
				sLockReleaseDate = document.all("txtLockReleaseDt").value ;						
				if(sLockReleaseDate  == "dd/mm/yyyy" || sLockReleaseDate =="") 
				sErrors = sErrors +"<LI>" + "Required Lock Release Date";
				else if (!isDate(sDate))
				sErrors = sErrors +"<LI>" + "Lock Release Date incorrect format ";		
				else 
				{
					var EDate = document.all("txtExecutionDate").value ;
					if (!compareDates(EDate,sLockReleaseDate))				
					{
						sErrors = sErrors +"<LI>" + "LockRelease Date must be greater than Execution Date";							
					}
					/*
					if(BDate == sLockReleaseDate)
					{
						sErrors = sErrors +"<LI>" + "LockRelease Date must be greater than Execution Date ";							
					}
					*/
				}
			}
			
			sDate = document.all("txtClosureDate").value ;						
			
            if (sDate == "dd/mm/yyyy" && (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00")) 
			 sErrors = sErrors +"<LI>" + "Required Closure Date";
            else if (!isDate(sDate) && (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00"))
			 sErrors = sErrors +"<LI>" + "Closure Date incorrect format ";		
			
			
			
			sDate = document.all("txtExecutionDate").value ;						
			if(sDate == "dd/mm/yyyy") 			
			 sErrors = sErrors +"<LI>" + "Required Execution Date";			 			
			else if (!isDate(sDate))			
			 sErrors = sErrors +"<LI>" + "Execution Date incorrect format ";
			else 
			{
				var exdate = document.all("txtExecutionDate").value ;
				var closureDate = document.all("txtClosureDate").value ;
				
				//alert("exdate: "+exdate );
				//alert("closureDate : "+closureDate );
				if (isDate(closureDate))
				{
					if (!compareDates(exdate,closureDate))				
					{
						sErrors = sErrors +"<LI>" + "CloserDate must be greater than ExecutionDate ";							
					}
					if(exdate == closureDate)
					{
						sErrors = sErrors +"<LI>" + "CloserDate must be greater than ExecutionDate ";							
					}
				}
				
			}
			
			if(document.all("txtSlipSrNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Slip Sr. number";			
			else if(document.all("txtSlipSrNo").value*1 <=0 ) 
			sErrors = sErrors +"<LI>" + "Slip Sr. number Should be greater than 0";						
			
			if(document.all("txtISINNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required ISIN number";			
			
			if(document.all("txtPledgedQty").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required pledge Quantity";
			else if(document.all("txtPledgedQty").value*1 <=0 ) 
			sErrors = sErrors +"<LI>" + "Pledge Quantity should be greater than 0";
			
			if(document.all("txtPledgeeClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgee Client Id";			
			if(document.all("txtPledgeeDPId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgee DP Id";			
			//if(document.all("txtRemarks").value.length==0) 
			//sErrors = sErrors + "";			
			if(document.all("txtSlipNo").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Slip Number ";	

            if (document.all("txtPledgeeClientId").value.length != 0 && document.all("txtPledgeeClientId").value.length != 8){
                sErrors = sErrors + "<LI>" + "Pledgee Client Id should be of 8 digit ";	
            }

            if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "" ) {
                sErrors = sErrors + "<LI>" + "Pledge Indicator must not be blank";	
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.getElementById("lstSegment").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Segment must not be blank";
            }
            
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() == "02" || document.getElementById("lstPledgeRepledgeInd").value.trim() == "03") && document.getElementById("txtOriginalOrderRefNo").value.length == 0)
            {
                sErrors = sErrors + "<LI>" + "Original order Ref. No. should not be blank in case of Re-Pledge";	
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() == "01" || document.getElementById("lstPledgeRepledgeInd").value.trim() == "02") && document.getElementById("txtTMID").value.length == 0) {
                sErrors = sErrors + "<LI>" + "Trading Member ID should not be blank";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() == "01" || document.getElementById("lstPledgeRepledgeInd").value.trim() == "02") && document.getElementById("txtCMID").value.length == 0) {
                sErrors = sErrors + "<LI>" + "CM ID should not be blank";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() == "03") && document.getElementById("txtCCID").value.length == 0) {
                sErrors = sErrors + "<LI>" + "CC ID should not be blank";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.getElementById("txtUCCCode").value.length == 0)
            {
                sErrors = sErrors + "<LI>" + "UCC Code should not be blank";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.getElementById("lstChannelInd").value.trim() == "0") {
                sErrors = sErrors + "<LI>" + "Channel Indicator should not be blank";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.getElementById("lstExchangeCode").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Exchange Code should not be blank";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() == "02" || document.getElementById("lstPledgeRepledgeInd").value.trim() == "03") && document.getElementById("txtOriginalOrderDPID").value.length == 0) {
                sErrors = sErrors + "<LI>" + "Original Order DPID should not be blank";
            }

            var sReqRecDate;
            sReqRecDate = document.all("txtPledgeReqRecDate").value;
            if (sReqRecDate == "dd/mm/yyyy")
                sErrors = sErrors + "<LI>" + "Required Pledge Request Received Date";
            //end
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
		function clearISINName ()
		{
			document.all("txtISINShortName").value ="";		
		}
		function ClearDetails()
		{
			
			document.all("txtPledgedQty").value="";
			document.all("txtPledgeeClientId").value = ""; 
			
			document.all("txtPledgeeClientName").value =""; 
			document.all("txtISINNo").value="";
			
			document.all("txtISINShortName").value ="";								
			document.all("txtRemarks").value ="";					
			
			document.all("txtExecutionDate").value 	= document.all("txtBusinessDate").value ;									
			document.all("txtSlipNo").value="";
			document.all("txtSlipSeries").value="";
			document.all("txtAgreementNo").value="";
			document.all("txtSlipSrNo").value = "" ;
			document.all("txtClientId").value ="";
			
			document.all("txtClientName").value="";				
			document.all("txtClientId").value = "";
			document.all("txtClientName").value = "";			
			
			document.all("txtISINNo").value = ""; 
			document.all("txtISINShortName").value = "";
			document.all("txtPledgedQty").value = ""; 
			document.all("txtRemarks").value = ""; 
			document.all("lblMessage").innerText= ""; 
			
            document.all("txtClosureDate").value = "dd/mm/yyyy";
            document.all("txtPledgeReqRecDate").value = "dd/mm/yyyy";
			
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";		
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("lstLockReason").value="0";

            document.all("txtOriginalOrderRefNo").value = "";
            document.all("txtTMID").value = "";
            document.all("txtCMID").value = "";
            document.all("txtCCID").value = "";
            document.all("txtUCCCode").value = "";
            document.all("txtCPCode").value = "";
            document.all("lstPledgeRepledgeInd").value = "";
            document.all("lstExchangeCode").value = "";
            document.all("lstSegment").value = "";
            document.all("lstChannelInd").value = "0";
            document.all("txtOriginalOrderDPID").value = "";

			return true;
		}
		function ClearNewDetails()
		{
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value ="";								
			document.all("txtPledgedQty").value = ""; 
			return false;
		}
		function cmdSearchPledgeeDP_OnClick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 					
			if (retVal!=null)
			{
				document.all("txtPledgeeDPId").value=retVal.DPId ;
				document.all("txtPledgeeDPName").value=retVal.DPName;
			}
		
		}
		function cmdSearchClient_OnClick()
		{		
		
			// if client id not from the house DP
			

			 if (event.srcElement.name == "cmdSearchPledgeeClient")		
			 {
				var mNsdlDpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
				var mReqDpID = document.all("txtPledgeeDPId").value;
				if(mReqDpID != mNsdlDpId)
					{
						alert("Client Search is allowed only for house DP");
						return;
					}		   		
			 }	
			
			var oArg = null;
			var oArg = new Object();
			oArg.AcctType="NonCM";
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
						document.getElementById("txtClientName").value  = retVal.ShortName			
					}
				else  if (event.srcElement.name == "cmdSearchPledgeeClient")		
					{	
						document.getElementById("txtPledgeeClientId").value =	retVal.ClientId;			
						document.getElementById("txtPledgeeClientName").value  = retVal.ShortName											
					}	
			}			
		
		}
		function cmdSearchSlipNo_Onclick()		
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'F';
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
				document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
			}
			return;
		
		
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
    e.name == "txtClosureDate" ||
    e.name == "txtPledgeReqRecDate" ||
	e.name == "txtLockReleaseDt"
		)
	{        
		//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
		e.onkeydown = new Function("date_onkeydown();");
		continue;				
	}        
	// numbers         
	else if (e.name == "txtSlipSrNo" ||
				//e.name == "txtFromMarketType"  ||
				e.name == "txtSlipNo" ||							
				e.name == "txtClientId" ||							
                e.name == "txtPledgeeClientId" ||
                e.name == "txtOriginalOrderRefNo" )
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   
	else if (e.name == "txtPledgedQty")
	{        
	    e.onkeypress = new Function("eventHandler('QUANTITY','')");
	    e.onkeyup = new Function("NumberstoWords('txtPledgedQty','NumerWords');");
		continue;
	}        
	else if (e.name == "txtISINNo")
	{        
		e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
		continue;
	}     	
	else if (e.name == "txtSlipSeries" || 
		  //e.name == "txtFromCCId" || 
		  e.name == "txtFromSettlementNo" || 
		  e.name == "txtToSettlementNo"
		  )
	{
		e.onkeypress = new Function ("eventHandler('SLIP','')") ;	
		continue;
	}  
	
	else if (e.name == "txtAgreementNo")
	{
		//e.onkeypress = new Function ("eventHandler('AGREEMENTNO','')") ;	
		var genericMask  = "~;`.:[]!@#$%^&*-,_\\'{}<>?+=|\"";               
		e.onkeypress = new Function ("eventHandler('AGREEMENTNO','"+genericMask +"');") ;
		continue;
	}                        
else
	{
		genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
		e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
		continue;
	} 

	}
	NumberstoWords('txtPledgedQty', 'NumerWords');
}
function body_onload()
{	
	addhandlers(document.forms[0].all);
	InitializeMenuArea();		
	
	if(document.all("optLockedBal").checked == true)
	{
		optLockedBal_onClick()
	}
	else
	{
		optFreeBal_onClick();
	}
	/*
	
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
	*/
	document.all("txtBusinessDate").style.display = "block";

	if(document.all("txtClientId").value.length==0)
	{
	document.all("SignatureFrame").style.display = "none";
	document.all("SignatureHead").style.display = "none";
	}
	else
	{
	if(document.all("divErrors").style.display == "none")
	    {
		getClientSignature('',document.all("txtClientId").value);
		}
	}  
	document.all("divErrors").style.display="block";
	document.all("divErrors").style.visibility="visible";
    if (document.all("hdnClientMode").value != "VIEW" && document.all("hdnClientMode").value != "VIEW_REFRESH")
        lstPledgeRepledgeInd_onchange();
}
function getSignatureClientId()
{
	return document.all("txtClientId").value;
}


function cmdValuation_onclick()
{
		var IsinNo = document.all("txtISINNo").value;
		var Quantity = document.all("txtPledgedQty").value;
		
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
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
	var sValuation = "Valuation Details \n";
	sValuation += "--------------------\n";
	sValuation += "Date \t:" + ValuationDate +"\n" ;
	sValuation += "Rate \t:Rs. " + ValuationRate +"\n" ;
	sValuation += "Quantity  :" + Quantity +"\n\n" ;
	sValuation += "Valuation :Rs. " + valuation ;
	alert(sValuation);
	//document.all("txtValuation").value=valuation ;
	return;
}

	function txtSlipNo_onChange()
	{
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		if(document.all('txtSlipNo').value != '')
		{
			GET_DECRIPTION_FOR_CODE('PledgeInit','INWARDSLIPS',document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value,'null,null,null,txtSlipSrNo,txtClientId');
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'txtClientName,null,null')
		}
	}
	function txtClientId_onChange()
	{
		document.all("txtClientName").value="";
		GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'txtClientName,null,null')
	}
	function txtISINNo_onChange()
	{
		document.all("txtISINShortName").value="";	
		GET_DECRIPTION_FOR_CODE('PledgeInit','ISIN',document.all("txtISINNo").value,'txtISINShortName,');
	}
	
	function txtPledgeeDPId_OnChange()
	{
		ClearDescription('txtPledgeeDPName');
		ClearDescription('txtPledgeeClientName');
		GET_DECRIPTION_FOR_CODE('PledgeInit','DPNAME',document.all("txtPledgeeDPId").value,'txtPledgeeDPName,');
	}
	
	function txtPledgeeClientId_OnChange()
	{
		var mNsdlDpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
		var mReqDpID = document.all("txtPledgeeDPId").value;
		if(mNsdlDpId == mReqDpID)
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtPledgeeClientId").value,'txtPledgeeClientName');
	}
    function lstPledgeRepledgeInd_onchange() {
        if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00") {
            //Clear all fields if already set in case of Normal pledge
            document.getElementById("txtOriginalOrderRefNo").value = "";
            document.getElementById("txtTMID").value = "";
            document.getElementById("txtCMID").value = "";
            document.getElementById("txtCCID").value = "";
            document.getElementById("txtUCCCode").value = "";
            document.getElementById("lstExchangeCode").value = "";
            document.getElementById("lstSegment").value = "";
            document.getElementById("txtCPCode").value = "";
            document.getElementById("lstChannelInd").value = "0";
            document.getElementById("txtOriginalOrderDPID").value = "";
            //Disable all fields of Normal pledge
            document.getElementById("txtOriginalOrderRefNo").disabled = true;
            document.getElementById("txtTMID").disabled = true;
            document.getElementById("txtCMID").disabled = true;
            document.getElementById("txtCCID").disabled = true;
            document.getElementById("txtUCCCode").disabled = true;
            document.getElementById("lstExchangeCode").disabled = true;
            document.getElementById("lstSegment").disabled = true;
            document.getElementById("txtCPCode").disabled = true;
            document.getElementById("lstChannelInd").disabled = true;
            document.getElementById("txtOriginalOrderDPID").disabled = true;
        }
        else {
            document.getElementById("txtOriginalOrderRefNo").disabled = false;
            document.getElementById("txtTMID").disabled = false;
            document.getElementById("txtCMID").disabled = false;
            document.getElementById("txtCCID").disabled = false;
            document.getElementById("txtUCCCode").disabled = false;
            document.getElementById("lstExchangeCode").disabled = false;
            document.getElementById("lstSegment").disabled = false;
            document.getElementById("txtCPCode").disabled = false;
            document.getElementById("lstChannelInd").disabled = false;
            document.getElementById("txtOriginalOrderDPID").disabled = false;
        }
        if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "02") {
            var x = document.getElementById("lstSegment");
            var option = document.createElement("option");
            option.text = "All";
            option.value = "07";
            x.add(option);
        } else {
            var x = document.getElementById("lstSegment");
            x.remove(07);
        }
    }
		</script>
	</HEAD>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblMessage" ForeColor="#C00000" runat="server" Width="563px"></asp:label>
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table>
								<TR>
									<TD>
										<DIV class="pagetitle" id="lblTitle" style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px"
											align="left" runat="server" ms_positioning="FlowLayout">Pledge 
											Initiation&nbsp;Instruction</DIV>

                                        <%-- Dinesh P Start 22012026 --%>
                                        <INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnSuppressWarnings" size="1" type="hidden"
											name="hdnSuppressWarnings" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnWarnings" value="FALSE" size="1" type="hidden"
											name="hdnWarnings" runat="server">
                                        <%-- Dinesh P End 22012026 --%>
									</TD>
								</TR>
							</table>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TR>
									<TD width="20%"><asp:label id="lblInstruction" runat="server">Instruction Id</asp:label></TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="14" size="12" name="txtInstId" runat="server">&nbsp;</TD>
									<TD width="20%">Business Date&nbsp;</TD>
									<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 74px; HEIGHT: 20px" readOnly
											size="7" name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
								<tr>
									<td width="20%">
										<P>Slip Number</P>
									</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 46px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" size="6" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="1"
											maxLength="16" onchange="txtSlipNo_onChange();" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
											tabIndex="1" runat="server" value="Save">...</BUTTON></td>
									<td width="20%">Inst&nbsp;Sr No&nbsp;&nbsp;</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="2"
											size="7" name="txtSlipSrNo" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
											runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
											runat="server">
									</td>
								</tr>
								<TR id="InstrDtls" style="DISPLAY: none" runat="server">
									<TD width="20%">Instruction No</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server"></TD>
									<TD width="20%">Instruction Status</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id&nbsp;</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="2"
											maxLength="8" onchange="txtClientId_onChange()" name="txtClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
											tabIndex="3" name="cmdSearchClient" runat="server" value="Save">...</BUTTON></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtClientName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>Pledgee Details</STRONG></TD>
									<TD colSpan="2"><INPUT id="hdnClientTimeStamp" type="hidden" name="Hidden1" runat="server"></TD>
								</TR>
								<TR>
									<TD>DP Id</TD>
									<TD><INPUT class="InputText" id="txtPledgeeDPId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4"
											maxLength="8" onchange="txtPledgeeDPId_OnChange()" value="IN300280" name="txtPledgeeDPId"
											runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeeDP" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchPledgeeDP_OnClick();"
											tabIndex="5" name="cmdSearchPledgeeDP" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtPledgeeDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" value="HOUSE DP NAME" name="txtPledgeeDPName" runat="server" Width="271"
											Height="20"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgeeClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="6"
											maxLength="8" onchange="ClearDescription('txtPledgeeClientName');txtPledgeeClientId_OnChange()" name="txtPledgeeClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeeClient" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchClient_OnClick();" tabIndex="7" name="cmdSearchPledgeeClient" runat="server" value="Save">...</BUTTON></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtPledgeeClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtPledgeeClientName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>Pledged Positions</TD>
									<TD><INPUT id="optFreeBal" onclick="optFreeBal_onClick();" tabIndex="7" type="radio" CHECKED
											value="F" name="optBalanceType" runat="server">Free&nbsp; <INPUT id="optLockedBal" onclick="optLockedBal_onClick();" tabIndex="7" type="radio" value="L"
											name="optBalanceType" runat="server">&nbsp;Lock-in</TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD>Lockin Details Reason</TD>
									<TD><SELECT id="lstLockReason" style="WIDTH: 156px" tabIndex="7" name="lstLockReason" runat="server">
											<OPTION value="0" selected>None</OPTION>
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
									<TD><INPUT class="inputtext" id="txtLockReleaseDt" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="7"
											maxLength="10" value="dd/mm/yyyy" name="txtLockReleaseDt" runat="server"></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="8"
											maxLength="12" onchange="clearISINName();txtISINNo_onChange()" name="txtISINNo" runat="server"
											Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											tabIndex="9" name="cmd" runat="server" value="...">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											size="35" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>Pledged Qty</TD>
									<TD><INPUT class="InputText" id="txtPledgedQty" dir="rtl" style="WIDTH: 136px; HEIGHT: 20px"
											tabIndex="10" maxLength="15" size="17" name="txtPledgedQty" runat="server" Width="134">&nbsp;<INPUT class="InputButton" id="cmdHoldings" title="Holding" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											onclick="cmdHoldings_Click();" tabIndex="11" type="button" value="H" name="cmdHoldings" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdValuation" title="Valuation" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											onclick="cmdValuation_onclick();" tabIndex="12" name="cmd" runat="server" value="...">V</BUTTON>&nbsp;</TD>
									 <td colspan="2">  <span id="NumerWords"></span></td> 
								</TR>
								<TR>
									<TD>Execution Date</TD>
									<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="13"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
									<TD>Closure&nbsp;Date</TD>
									<TD><INPUT class="InputText" id="txtClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtClosureDate" runat="server"></TD>
								</TR>
                                <tr>
                                    <td>Original Order Ref. No.</td>
                                    <td><INPUT class="InputText" id="txtOriginalOrderRefNo" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="14" size="18" name="txtOriginalOrderRefNo" runat="server" Width="134" Height="20"></td>
                                    <td>Pledge Request Received Date</td>
                                    <td><INPUT class="InputText" id="txtPledgeReqRecDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtPledgeReqRecDate" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Margin Pledge/Re-pledge Ind.</td>
                                    <td><SELECT id="lstPledgeRepledgeInd" onchange="lstPledgeRepledgeInd_onchange()" style="WIDTH: 145px" tabIndex="7" name="lstPledgeRepledgeInd" runat="server">
                                            <OPTION value="" selected>-- Select --</OPTION>
											<OPTION value="00">Normal Pledge</OPTION>
											<OPTION value="01">Margin Pledge</OPTION>
											<OPTION value="02">Margin Re-pledge (TM – CM) </OPTION>
											<OPTION value="03">Margin Re-Pledge (CM – CC) </OPTION>
										</SELECT></td>
                                    <td>Trading Member Id</td>
                                    <td><INPUT class="InputText" id="txtTMID" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="8" size="18" name="txtTMID" runat="server" Width="134" Height="20"></td>
                                </tr>
                                <tr>
                                    <td>Clearing Member Id</td>
                                    <td><INPUT class="InputText" id="txtCMID" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="8" size="18" name="txtCMID" runat="server" Width="134" Height="20"></td>
                                    <td>CC Id</td>
                                    <td><INPUT class="InputText" id="txtCCID" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="8" size="18" name="txtCCID" runat="server" Width="134" Height="20"></td>
                                </tr>
                                <tr>
                                    <td>UCC Code</td>
                                    <td><INPUT class="InputText" id="txtUCCCode" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="10" size="18" name="txtUCCCode" runat="server" Width="134" Height="20"></td>
                                    <td>Exchange Code</td>
                                    <td><SELECT id="lstExchangeCode" style="WIDTH: 145px" tabIndex="7" name="lstExchangeCode" runat="server" >
											<OPTION value="" selected>--Select--</OPTION>
											<OPTION value="01">NSE</OPTION>
											<OPTION value="02">BSE</OPTION>
											<OPTION value="03">MSE</OPTION>
											<OPTION value="04">NCDEX</OPTION>
											<OPTION value="05">MCX</OPTION>
											<OPTION value="06">ICEX</OPTION>
										</SELECT></td>
                                </tr>
                                <tr>
                                    <td>Segment </td>
                                    <td><SELECT id="lstSegment" style="WIDTH: 145px" tabIndex="7" name="lstSegment"  runat="server">
                                            <OPTION value="" selected>-- Select --</OPTION>
											<OPTION value="01">Capital Market Segment</OPTION>
											<OPTION value="02">Futures & options Segment</OPTION>
											<OPTION value="03">Currency Derivatives Segment</OPTION>
                                            <OPTION value="04">SLBs</OPTION>
											<OPTION value="05">Commodity Derivatives Segment </OPTION>
											<OPTION value="06">Debt Segment</OPTION>
											<OPTION value="07">All</OPTION>
										</SELECT></td>
                                    <td>CP Code</td>
                                    <td><INPUT class="InputText" id="txtCPCode" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="12" size="18" name="txtCPCode" runat="server" Width="134" Height="20"></td>
                                </tr>
                                <tr>
                                    <td>Channel Indicator </td>
                                    <td><SELECT id="lstChannelInd" style="WIDTH: 145px" tabIndex="7" name="lstChannelInd"  runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="23">CMS</OPTION>											
										</SELECT></td>
                                    <td>Original Order DP ID</td>
                                    <td><INPUT class="InputText" id="txtOriginalOrderDPID" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="8" size="18" name="txtOriginalOrderDPID" runat="server" Width="134" Height="20"></td>
                                </tr>
								<TR>
									<TD>Agreement No</TD>
									<TD><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15"
											maxLength="20" size="18" name="txtAgreementNo" runat="server" Width="134" Height="20"></TD>
									<TD colSpan="2"><INPUT id="optPledge" tabIndex="16" type="radio" CHECKED name="optPledgeHypothication"
											runat="server">&nbsp;Pledge <INPUT id="optHypothication" tabIndex="17" type="radio" name="optPledgeHypothication" runat="server">&nbsp;Hypothecation</TD>
								</TR>
								<TR id="BORej" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason
									</TD>
									<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="7" name="txtBORejReason"
											cols="48" runat="server">										</TEXTAREA></TD>
								</TR>
								<TR id="DPMRej1" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason 1</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtDPMRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled
											tabIndex="-1" name="txtDPMRejReason1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 388px; HEIGHT: 20px" tabIndex="18"
											size="59" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;<INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server">&nbsp;<INPUT id="hdnHouseDpId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnHouseDpId"
											runat="server">
                                        <%-- Dinesh P Start 22012026 --%>
                                            <INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnOPMode" size="1" type="hidden" name="hdnOPMode"
											runat="server">
                                        <%-- Dinesh P End 22012026 --%>

									</TD>
									<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="19" type="checkbox" CHECKED name="chkBillable"
											runat="server" Width="68">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" runat="server"
											Width="108">&nbsp;FAX Indemnity</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><input style="width: 8px; height: 22px" id="hdnClientMode" size="1" type="hidden" name="hdnClientMode"
								runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
											<TR>
												<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
														tabIndex="18" maxLength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" tabIndex="19"
														readOnly maxLength="3" size="1" value="908" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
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
											type="submit" value="Next" name="cmdNext" runat="server"><asp:button id="cmdReloadValues" tabIndex="23" runat="server" Width="90px" Height="20px" Visible="False"
											CssClass="inputButton" BorderStyle="Groove" Text="Reset" accessKey="R"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearNewDetails();"
											type="submit" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="18" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="W"
											onclick="return(validateForm());" tabIndex="20" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveAcTransferDetails" style="CLIP: rect(auto auto auto auto); WIDTH: 80px; HEIGHT: 20px"
											accessKey="P" onclick="return(validateForm());" tabIndex="21" type="submit" value="Save &amp; Copy" name="cmdSaveAcTransferDetails" runat="server"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											tabIndex="13" runat="server" accessKey="c">Clear</BUTTON>
                                            <%-- Dinesh P Start 22012026--%>
                                            <INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
											onclick="return (validateForm());" value="Confirm" tabIndex="18" type="submit" name="cmdConfirm" runat="server">
                                            <%-- Dinesh P End 22012026--%>
                                            <asp:button id="cmdBack" tabIndex="22" runat="server" Width="80px" Height="20px" CssClass="inputButton"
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
				<TR>
					<td vAlign="top" colSpan="4">
						<table width="100%" border="0">
							<tr>
								<td width="20%">Entry By</td>
								<td colSpan="3"><input class="InputText" id="txtEntryBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="50"
										name="txtEntryBy" runat="server" Height="20" WIDTH="137"></td>
							</tr>
							<tr>
								<td>Authorized By</td>
								<td colSpan="3"><input class="InputText" id="txtAuthoBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
										name="txtAuthoBy" runat="server" Height="20" WIDTH="137"></td>
							</tr>
							<tr>
								<td>Authorized By2</td>
								<td colSpan="3"><input class="InputText" id="txtAuthoBy2" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
										name="txtAuthoBy2" runat="server" Height="20" WIDTH="137">&nbsp;
								</td>
							</tr>
							<tr>
								<td>Last Modified On</td>
								<td colSpan="3"><input class="InputText" id="txtLastModifiedBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly
										size="35" name="txtLastModifiedBy" runat="server" Height="20" WIDTH="137">&nbsp;
								</td>
							</tr>
						</table>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeInitiation"
			name="hdnHelpFileName">
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
	</body>
</HTML>
