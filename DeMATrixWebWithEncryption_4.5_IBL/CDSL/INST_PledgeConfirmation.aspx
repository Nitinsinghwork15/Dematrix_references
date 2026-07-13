<%@ Page language="c#" Codebehind="INST_PledgeConfirmation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_PledgeConfirmation" %>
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
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		var remarkRequiredFlag ;
		function getScannedSlipInputs()
		{
			var instCode;
			instCode="G";
			
			var retStr = instCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
			return retStr ;
			
		}
		function getSignatureClientId()
		{
			//AAAAA
			var ClientId = document.all("txtClientId").value;
			return ClientId ;	
			//return document.all("txtClientDpId").value + document.all("txtClientId").value;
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
				document.all("frmClientSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
				document.all("frmPOASignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
				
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
		function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='G';
			
			//var retStr = InstCode + '/' + document.all("txtSlipSeries").value  + '/' + document.all("txtSlipNo").value;
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "CDSL";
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
			
			if(document.all("txtAgreementNo").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Agreement Number ";			
			
			if(document.all("txtPledgedQty").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Pledge Quantity.";			
			if(document.all("txtPledgeValue").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Pledge Value.";			
			
			 
			if((!document.all("optAccept").checked) && (!document.all("optReject").checked))	
			sErrors = sErrors +"<LI>" + "Select Accept or Reject";						
			
			if(document.all("optReject").checked)	
				if (document.all("txtRejReason1").value == "" && 
				document.all("txtRejReason2").value == ""  &&
				document.all("txtRejReason3").value == "" &&
				document.all("txtRejReason4").value == "" )							
				sErrors = sErrors +"<LI>" + "Rejection reason is required" 
			
			//Added by Abhilash            
            if (document.getElementById("txtExchange_id").value.length == 0 && document.getElementById("ddlPledgeidentifier").value.trim() != "") {
                sErrors = sErrors + "<LI>" + "Required Exchange Id";
            }
            if (document.getElementById("TxtUCC_id").value.length == 0 && document.getElementById("ddlPledgeidentifier").value.trim() != "") {
                sErrors = sErrors + "<LI>" + "Required UCC Id";
            }
            if (document.getElementById("lstSegmentid").value.length == 0 && document.getElementById("ddlPledgeidentifier").value.trim() != "") {
                sErrors = sErrors + "<LI>" + "Required Segment Id";
            }
            if (document.getElementById("txtCC_ID").value.length == 0 && document.getElementById("ddlPledgeidentifier").value.trim() != "") {
                sErrors = sErrors + "<LI>" + "Required CC Id";
            }
            if (document.getElementById("txtCM_ID").value.length == 0 && document.getElementById("ddlPledgeidentifier").value.trim() != "") {
                sErrors = sErrors + "<LI>" + "Required CM Id";
            }
            if ((document.getElementById("txtTM_ID").value.length == 0 && document.getElementById("txt_CP_ID").value.length == 0) && document.getElementById("ddlPledgeidentifier").value.trim() != "") {
                sErrors = sErrors + "<LI>" + "Either TM ID or CP ID is required";
            } 
            if ((document.getElementById("txtTM_ID").value.length != 0 && document.getElementById("txt_CP_ID").value.length != 0) && document.getElementById("ddlPledgeidentifier").value.trim() != "") {
                sErrors = sErrors + "<LI>" + "Either TM ID or CP ID is required";
            } 
            if (document.getElementById("txtMargin_Pledge_Sequence_Number").value.length == 0 && document.getElementById("ddlPledgeidentifier").value.trim() == "MR") {
                sErrors = sErrors + "<LI>" + "Required Margin Pledge Sequence number";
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
		function cmdSearchPledgeInstNo_onclick()
		{	
			var oArg = new Object();		 
			oArg.BO_STATUS = "";
			oArg.DPM_STATUS = "21";						
			var retVal = window.showModalDialog("FramePledgeInitiateInstr.htm",oArg);				
			if (retVal != null)
			{			
				//retVal.PLEDGE_VALUATION 
				document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO    ;
				document.all("txtBusinessDate").value  = retVal.BUSINESS_DATE ;
				//document.all("txtInstId").value  = retVal.INST_ID
				document.all("txtPledgorClientId").value  = retVal.CLIENT_ID;
				//document.all("txtClientName").value  = retVal.CLIENT_DETAILS
				// Michel - pushpi execution date not from database
				//document.all("txtExecutionDate").value  = retVal.EXECUTION_DATE 
				document.all("txtISINNo").value  = retVal.ISIN ;
				document.all("txtISINShortName").value  = retVal.ISIN_DETAILS ;
				document.all("txtPledgedQty").value  = retVal.PLEDGE_QTY ;
				document.all("txtPledgeValue").value  = retVal.PLEDGE_VALUATION ;
				
				document.all("txtPledgeInstNo") .value  = retVal.INSTRUCTION_NO
				//document.all("txtInstNumber") .value  = retVal.INSTRUCTION_NO	
				document.all("txtClientId").value  = retVal.PLEDGEE_CLIENT_ID 
				document.all("txtPledgorClientName").value  = retVal.CLIENT_DETAILS 
				
				document.all("txtPledgorDPId").value  = retVal.PLEDGEE_DP_ID 				
				document.all("txtPledgorDPName").value  = retVal.DP_DETAILS 				
				
				document.all("txtRejReason1").value  = "";
				document.all("txtRejReason2").value  = "";
				document.all("txtRejReason3").value  = "";
				document.all("txtRejReason4").value  = "";
				//document.all("hdnRejReason1").value  = retVal.REJECT_REASON_CODE_1 ;
				//document.all("hdnRejReason2").value  = retVal.REJECT_REASON_CODE_2 ;
				//document.all("hdnRejReason3").value  = retVal.REJECT_REASON_CODE_3	;		
				//document.all("hdnRejReason4").value  = retVal.REJECT_REASON_CODE_4 	;
				//alert(retVal.LAST_MODIFIED_ON);
				document.all("hdnClientTimeStamp").value =	retVal.LAST_MODIFIED_ON  ;
																		
				document.all("txtRemarks").value  = retVal.REMARKS ; 
				//document.all("txtSlipNo").value  = retVal.SLIP_NO ; 
				//document.all("txtSlipSrNo").value  = retVal.SLIP_SR_NO; 
				document.all("txtExpiryDate").value =  retVal.EXPIRY_DATE;			
				if(retVal.TRANS_TYPE =="P")
					document.all("optPledge").checked = true  ;
				else if (retVal.TRANS_TYPE =="H")
					document.all("optHypothication").checked  = true ;

                document.all("ddlPledgeidentifier").value = retVal.PLEDGE_IDENTIFIER;
                PledgeIdentifier_onChange();
                document.all("txtExchange_id").value = retVal.EXCHANGEID;
                document.all("TxtUCC_id").value = retVal.UCC_ID;
                document.all("lstSegmentid").value = retVal.SEGMENT_ID
                document.all("txtCC_ID").value = retVal.CC_ID
                document.all("txtCM_ID").value = retVal.CM_ID;
                document.all("txtTM_ID").value = retVal.TM_ID;
                document.all("txt_CP_ID").value = retVal.CP_ID;
                document.all("txtMargin_Pledge_Sequence_Number").value = retVal.MARGIN_PLEDGE_SEQUENCE_NUMBER;

			}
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
				var mCdslDpId = window.parent.frames("Header").document.all('lblCDSLpId').innerText;
				var mReqDpID = document.all("txtPledgorDPId").value;
				if(mReqDpID != mCdslDpId )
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
			oArg.InstType = 'G';
			retVal = window.showModalDialog("../CDSL/FrameInwardSlipsHelpList.htm",oArg); 
					
			if (retVal != null)
			{			
				oRemark = document.all("txtRemarks") ; 		
				// undo comments when remark required flag is enabled 
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  = retVal.SlipSeries +  retVal.SlipNo;
				//document.all("txtExecutionDate").value=retVal.ExecutionDate;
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
	e.name == "txtExpiryDate"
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
        e.name == "txtExchange_id" ||
        e.name == "txtMargin_Pledge_Sequence_Number" || e.name=="txtCC_ID")
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   
	else if (e.name == "txtPledgedQty")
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
function body_onload()
{
	addhandlers(document.forms[0].all);	
	InitializeMenuArea();	
	document.all("divErrors").style.display="block";
	document.all("divErrors").style.visibility="visible";
	var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
	
			if(BranchCode == "000000") 
			{
				if(document.all("txtClientId").value.length==0)
				{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
				}
				else
				{
				//var clid = document.all("txtClientDPID").value + document.all("txtClientId").value;
				var clid =  document.all("txtClientId").value;
				
				if(document.all("divErrors").style.display == "none")
					getClientSignature('',clid);	
				}
			}
			else
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
		    }
	document.all("txtPledgorDPId").readOnly  = true ;
	if(document.all("optReject").checked == true)
	{
		//alert("checked");
		
		document.all("txtRejReason1").readOnly  = false ;
		document.all("txtRejReason2").readOnly  = false;
		document.all("txtRejReason3").readOnly  = false;
		document.all("txtRejReason4").readOnly  = false;
		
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
            if (document.all("hdnmode").value != "VIEW" && document.all("hdnmode").value != "REFRESH_VIEW")
                PledgeIdentifier_onChange();
}
function ClearDetails()
{
		document.all("lblMessage").value="";
		document.all("txtSlipNo").value="";
		document.all("txtPledgeInstNo").value="";
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		document.all("txtISINNo").value="";
		document.all("txtISINShortName").value="";
		//document.all("txtExecutionDate").value="";
		document.all("txtAgreementNo").value="";
		document.all("txtPledgedQty").value = "";
		document.all("NumerWords").innerHTML = "";
		document.all("txtRejReason1").value="";
		document.all("txtRejReason2").value="";
		document.all("txtRejReason3").value="";
		document.all("txtRejReason4").value="";
		document.all("txtRemarks").value="";
		document.all("txtExpiryDate").value="dd/mm/yyyy";
		//document.all("txtPledgorDPId").value="";
		//document.all("txtPledgorDPName").value="";
		document.all("txtPledgorClientId").value="";
		document.all("txtPledgorClientName").value="";
		document.all("hdnRejReason1").value="";
		document.all("hdnRejReason2").value="";
		document.all("hdnRejReason3").value="";
		document.all("hdnRejReason4").value="";
		document.all("txtSlipSrNo").value="";
		//document.all("txtInstId").value="";
		document.all("hdnClientTimeStamp").value="";
		document.all("txtInstNumber").value="";

        //Added by ABhilash
            document.all("ddlPledgeidentifier").value = "";
            document.all("txtExchange_id").value = "";
            document.all("TxtUCC_id").value = "";
            document.all("lstSegmentid").value = "";
            document.all("txtCC_ID").value = "";
            document.all("txtCM_ID").value = "";
            document.all("txtTM_ID").value = "";
            document.all("txt_CP_ID").value = "";
            document.all("txtMargin_Pledge_Sequence_Number").value = "";
}		
	function ClearNewDetails()
	{
		document.all("lblMessage").value="";
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		//document.all("txtBusinessDate").value =businessdate
		//document.all("txtExecutionDate").value =businessdate
		
		//document.all("txtISINNo").value="";
		//document.all("txtISINShortName").value="";
	}		
            function PledgeIdentifier_onChange() {
                
                if (document.getElementById("ddlPledgeidentifier").value.trim() == "") {
                    //Clear all fields if already set in case of Normal pledge
                    document.getElementById("txtExchange_id").value = "";
                    document.getElementById("TxtUCC_id").value = "";
                    document.getElementById("lstSegmentid").value = "";
                    document.getElementById("txtCC_ID").value = "";
                    document.getElementById("txtCM_ID").value = "";
                    document.getElementById("txtTM_ID").value = "";
                    document.getElementById("txt_CP_ID").value = "";
                    document.getElementById("txtMargin_Pledge_Sequence_Number").value = "";
                    //Disable all fields of Normal pledge
                    document.getElementById("txtExchange_id").disabled = true;
                    document.getElementById("TxtUCC_id").disabled = true;
                    document.getElementById("lstSegmentid").disabled = true;
                    document.getElementById("txtCC_ID").disabled = true;
                    document.getElementById("txtCM_ID").disabled = true;
                    document.getElementById("txtTM_ID").disabled = true;
                    document.getElementById("txt_CP_ID").disabled = true;
                    document.getElementById("txtMargin_Pledge_Sequence_Number").disabled = true;
                } else {
                    document.getElementById("txtExchange_id").disabled = false;
                    document.getElementById("TxtUCC_id").disabled = false;
                    document.getElementById("lstSegmentid").disabled = false;
                    document.getElementById("txtCC_ID").disabled = false;
                    document.getElementById("txtCM_ID").disabled = false;
                    document.getElementById("txtTM_ID").disabled = false;
                    document.getElementById("txt_CP_ID").disabled = false;
                    document.getElementById("txtMargin_Pledge_Sequence_Number").disabled = false;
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
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TR>
									<TD colSpan="4">
										<DIV class="pagetitle" id="lblTitle" style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px"
											align="left" runat="server" ms_positioning="FlowLayout">Pledge 
											Confirmation&nbsp;Instruction
										</DIV>
									</TD>
								</TR>
								<TR>
									<TD width="20%"></TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstNumber" style="WIDTH: 137px; DISPLAY: none; HEIGHT: 20px"
											tabIndex="-1" readOnly maxLength="10" name="txtInstNumber" runat="server" Width="137" Height="20"></TD>
									<TD width="20%">Business date</TD>
									<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
								<tr>
									<td width="20%">
										<P>Slip Number</P>
									</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" size="6" name="txtSlipSeries" runat="server">&nbsp;<INPUT class="InputText" id="txtSlipNo" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="1"
											maxLength="16" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
											tabIndex="2" runat="server" value="Save">...</BUTTON></td>
									<td width="20%">Slip Sr No.</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="3"
											size="7" name="txtInstId" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
											runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
											runat="server"><INPUT id="hdnmode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnmode" runat="server">
									</td>
								</tr>
								<TR>
									<TD width="20%">Pledge&nbsp;no</TD>
									<TD width="30%"><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4"
											maxLength="10" name="txtPledgeInstNo" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeInstNo" style="WIDTH: 20px; HEIGHT: 20px"
											accessKey="S" onclick="cmdSearchPledgeInstNo_onclick();  NumberstoWords('txtPledgedQty', 'NumerWords');"  tabIndex="5" name="cmdSearchPledgeInstNo" runat="server" value="Save">...</BUTTON></TD>
									<TD width="20%"><asp:label id="lblInstruction" runat="server">Instruction Id</asp:label></TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstId" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="7" name="txtInstId" runat="server">&nbsp;</TD>
								</TR>
								<TR id="InstrDtls" style="DISPLAY: none" runat="server">
									<TD width="20%">Instruction Status</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server"></TD>
									<TD width="20%"></TD>
									<TD width="30%"><INPUT id="hdnClientTimeStamp" style="WIDTH: 16px; HEIGHT: 11px" type="hidden" size="1"
											name="Hidden1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id&nbsp;</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchClient" runat="server" value="Save">...</BUTTON></TD>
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
											Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorDP" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled accessKey="S" onclick="cmdSearchPledgorDP_onclick()" tabIndex="-1" name="cmdSearchPledgorDP" runat="server"
											value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtPledgorDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" value="HOUSE DP NAME" name="txtPledgorDPName" runat="server" Width="271"
											Height="20"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgorClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" name="txtPledgorClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorClient" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchPledgorClient" runat="server" value="Save">...</BUTTON></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtPledgorClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtPledgorClientName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="12" onchange="clearISINName();" name="txtISINNo" runat="server"
											Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled onclick="cmdSearchISIN_Onclick();" tabIndex="-1" name="cmd" runat="server" value="...">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											size="35" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>Balance Type</TD>
									<TD><INPUT id="optPledge" disabled tabIndex="-1" type="radio" CHECKED value="optPledge" name="optPledgeHypothication"
											runat="server">&nbsp;Free <INPUT id="optHypothication" disabled tabIndex="-1" type="radio" value="optHypothication"
											name="optPledgeHypothication" runat="server">&nbsp;Lockin</TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 28px">Pledged Qty</TD>
									<TD style="HEIGHT: 28px"><INPUT class="InputText" id="txtPledgedQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											maxLength="15" name="txtPledgedQty" runat="server" Width="134" Height="20" readOnly></TD>
									<TD colSpan="2"><span id="NumerWords"></span></TD>
								</TR>
								<TR>
									<TD>Pledge Value</TD>
									<TD><INPUT class="InputText" id="txtPledgeValue" dir="rtl" style="WIDTH: 136px; HEIGHT: 20px"
											tabIndex="13" maxLength="12" size="17" name="txtPledgeValue" runat="server" Width="134"></TD>
									<TD>Expiry&nbsp;Date</TD>
									<TD><INPUT class="InputText" id="txtExpiryDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
											size="8" value="dd/mm/yyyy" name="txtExpiryDate" runat="server" maxLength="10"></TD>
								</TR>
								<TR>
									<TD>Agreement No</TD>
									<TD><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											maxLength="20" name="txtAgreementNo" runat="server" Width="134" Height="20"></TD>
                                    <TD style="HEIGHT: 28px"></TD>
									<TD style="HEIGHT: 28px"><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											tabIndex="-1" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server" maxLength="10">&nbsp;</TD>
									
								</TR>
                                <%--Added by Abhilash     --%>
                                <TR><TD  >Pledge Identifier</TD>
                                    <TD ><SELECT id="ddlPledgeidentifier" onchange="PledgeIdentifier_onChange()" style="WIDTH: 156px"  name="ddlPledgeidentifier" runat="server" >
											<OPTION value="" selected>Normal Pledge</OPTION>
											<OPTION value="MP">Margin Pledge</OPTION>
											<OPTION value="MR">Margin Repledge</OPTION>
										</SELECT></TD>
                                    <TD  >Exchange ID</TD>
                                    <TD >
                                         <INPUT class="InputText" id="txtExchange_id" style="WIDTH: 125px; HEIGHT: 20px" tabIndex="3" maxLength="2" name="txtExchange_id" Width="137" runat="server" Height="20">
                                    </TD>
                                </TR>
                                <TR>
									<TD  >UCC ID</TD>
                                    <TD >
                                        <INPUT class="InputText" id="TxtUCC_id" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="11"  name="TxtUCC_id" runat="server" Height="20">
                                    </TD>
                                    <TD  >Segment ID</TD>
                                    <TD >
                                        <%--<INPUT class="InputText" id="txtSegment_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="2"  name="txtSegment_ID" runat="server" Height="20">--%>

                                        <SELECT id="lstSegmentid" style="WIDTH: 156px; height: 19px;" tabIndex="7" name="lstSegmentid" runat="server" >
											<OPTION value="" >--select--</OPTION>
                                            <OPTION value="CM" >Cash segment</OPTION>
											<OPTION value="FO">Equity Derivatives Segment</OPTION>
                                            <OPTION value="CD">Currency Derivative Segment</OPTION>
                                            <OPTION value="DT" >Debt Segment</OPTION>
											<OPTION value="CO">Commodity Derivatives Segment</OPTION>
                                            <OPTION value="SB">SLB Segment</OPTION>
                                            <OPTION value="AL">All Segments</OPTION>
                                            </SELECT>
                                    </TD>
								</TR>
                                <TR>
									<TD>CC ID</TD>
                                    <TD>
                                        <INPUT class="InputText" id="txtCC_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="2"  name="txtCC_ID" runat="server" Height="20">
                                    </TD>
                                    <TD  >CM ID</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtCM_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="8"  name="txtCM_ID" runat="server" Height="20">
                                    </TD>
								</TR>
                                <TR>
									<TD>TM ID</TD>
                                    <TD>
                                        <INPUT class="InputText" id="txtTM_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="12"  name="txtTM_ID" runat="server" Height="20">
                                    </TD>
                                    <TD>CP ID</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txt_CP_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="12"  name="txt_CP_ID" runat="server" Height="20">
                                    </TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT id="optAccept" onclick="optAccept_onclick()" tabIndex="6" type="radio" value="Radio2"
											name="optAR" runat="server">&nbsp;Accept <INPUT id="optReject" onclick="optReject_onclick()" tabIndex="7" type="radio" value="Radio1"
											name="optAR" runat="server">&nbsp;Reject</TD>
                                    <TD  >Margin Pledge Sequence Number</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtMargin_Pledge_Sequence_Number" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="10"  name="txtMargin_Pledge_Sequence_Number"  runat="server" Height="20">
                                    </TD>
									<TD colSpan="2"><INPUT id="hdnRejReason1" style="WIDTH: 42px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason1"
											runat="server"> <INPUT id="hdnRejReason2" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason2"
											runat="server"> <INPUT id="hdnRejReason3" style="WIDTH: 38px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason3"
											runat="server"> <INPUT id="hdnRejReason4" style="WIDTH: 33px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejReason4"
											runat="server"></TD>
								</TR>
								<TR id="BORej" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason
									</TD>
									<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="0" name="txtBORejReason"
											cols="48" runat="server"></TEXTAREA></TD>
								</TR>
								<TR>
									<TD>Reject Reason 1</TD>
									<TD><INPUT class="InputText" id="txtRejReason1" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="8"
											maxLength="12" name="txtRejReason1" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="9" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
									<TD>Reject Reason 2&nbsp;</TD>
									<td><INPUT class="InputText" id="txtRejReason2" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="10"
											maxLength="12" name="txtRejReason2" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason2" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="11" name="cmdRejReason" runat="server" value="...">...</BUTTON></td>
								</TR>
								<TR>
									<TD>Reject Reason 3</TD>
									<TD><INPUT class="InputText" id="txtRejReason3" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="12"
											maxLength="12" name="txtRejReason3" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason3" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="13" name="cmdRejReason" runat="server" value="...">...</BUTTON></TD>
									<TD>Reject Reason&nbsp;4&nbsp;</TD>
									<td><INPUT class="InputText" id="txtRejReason4" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="14"
											maxLength="12" name="txtRejReason4" runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdRejReason4" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdRejReason_onclick()"
											tabIndex="15" name="cmdRejReason" runat="server" value="...">...</BUTTON></td>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 388px; HEIGHT: 20px" tabIndex="16"
											size="59" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;</TD>
									<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="17" type="checkbox" CHECKED name="chkBillable"
											runat="server" Width="68">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" runat="server"
											Width="108">&nbsp;FAX Indemnity</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD align="right" colSpan="3"><asp:button id="cmdBack" tabIndex="20" runat="server" Width="80px" Height="20px" CssClass="inputButton"
											BorderStyle="Groove" Text="Back"></asp:button><asp:button id="cmdReloadValues" tabIndex="21" runat="server" Width="80px" Height="20px" CssClass="inputButton"
											BorderStyle="Groove" Text="Reset" Visible="False"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearNewDetails();"
											type="submit" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
											tabIndex="18" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
											tabIndex="18" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server">
										<INPUT class="InputButton" id="cmdSaveAcTransferDetails" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return(validateForm());" tabIndex="19" type="submit" value="Save &amp; Copy"
											name="cmdSaveAcTransferDetails" runat="server"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											tabIndex="22" runat="server">Clear</BUTTON>
									</TD>
								</TR>
								<TR id="SignatureHead">
									<TD class="pagetitle" align="left" colSpan="2" width="50%">Client Signature</TD>
									<TD class="pagetitle" align="left" colSpan="2" width="50%">POA Signature</TD>
									<TD align="left"></TD>
								</TR>
								<TR id="SignatureFrame">
									<TD colSpan="2" align="left"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
									<TD colSpan="2" align="left"><IFRAME id="frmPOASignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
									<td align="left"></td>
								</TR>
							</table>
						</form>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<INPUT id="hdnHelpFileName" type="hidden" value="..\cdsl\help\1033\help_PledgeInst.htm#PledgeConfirmation"
			name="hdnHelpFileName">
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
	</body>
</HTML>
