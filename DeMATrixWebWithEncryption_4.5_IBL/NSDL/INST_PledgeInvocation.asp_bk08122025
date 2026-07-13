<%@ Page language="c#" Codebehind="INST_PledgeInvocation.aspx.cs" AutoEventWireup="false" EnableEventValidation="false" Inherits="eDPBOS.NSDL.INST_PledgeInvocation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Invocation</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<%--<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>--%>
		<script language="javascript" src="../Core/Scripts/util.js"></script>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
	var iPendingQty;
	 var selectedCC;
            var selectedMarket;

		function clearAll()
		{
			document.all("txtBORejReason").value = "";
			document.all("txtClosureDate").value = "dd/mm/yyyy";
			document.all("txtExecutionDate").value = "dd/mm/yyyy";
			document.all("txtClientId").value = "";
			document.all("txtClientName").value = "";
			//document.all("txtPledgorDPId").value = "";
			document.all("txtPledgorDPName").value = "";
			document.all("txtPledgorClientId").value = "";
			document.all("txtPledgorClientName").value = "";
			document.all("txtISINNo").value = "";
			document.all("txtISINShortName").value = "";
			document.all("txtPledgedQty").value = "";
			document.all("txtPendingQty").value = "";
			document.all("txtActualQty").value = "";
			document.all("txtAgreementNo").value = "";
            document.all("txtRemarks").value = "";
            document.all("txtConsideration").value = "";
            document.all("txtOriginalOrderRefNo").value = "";
            document.all("lstPledgeRepledgeInd").value = "";
            document.all("lstChannelInd").value = "0";
		}
	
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
		var instCode="L";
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
		var InstCode="L";
		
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
		var InstCode="L";
		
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
			var InstCode="L";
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
            AutoPleFlagUnSecurities_onchange();
            OtherDepoPleFlagUnSecurities_onchange();
            loadCcMarketDetails();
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
	
		document.all("txtPledgorDPId").readOnly = true;
            if (document.all("hdnClientMode").value != "VIEW" && document.all("hdnClientMode").value != "VIEW_REFRESH" && document.all("hdnClientMode").value != "MODIFY")
            lstPledgeRepledgeInd_onchange();
	}
	function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='L';
			
			//var retStr = InstCode + '/' + document.all("txtSlipSeries").value  + '/' + document.all("txtSlipNo").value;
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";
			
			return retStr ;
			
		}	
			
	function cmdSearchSlipNo_Onclick()
	{			
		var retVal;
		var oArg = new Object();	
		oArg.InstType = 'L';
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
	//				document.all("lstCcInfo").value=retVal.CCId;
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
			document.all("txtISINShortName").value=retVal.CompanyName + "[" + retVal.IsinShortName + "]";	; 
		}
		return;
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
					document.getElementById("txtPledgorClientId").value =	retVal.ClientId;			
					document.getElementById("txtPledgorClientName").value  = retVal.ShortName											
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
        e.name == "txtConsideration" ||
        e.name == "txtOriginalOrderRefNo"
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

		function cmdSearchPledgorDP_OnClick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 					
			if (retVal!=null)
			{
				document.all("txtPledgeeDPId").value=retVal.DPId ;
				document.all("txtPledgeeDPName").value=retVal.DPName;
			}
		
		}
		function cmdSearchPledgeInstNo_onclick()
		{	
			var oArg = new Object();		 
			oArg.InstType="I";
			oArg.ClosureType = "U";
			//oArg.BO_STATUS = "";
			//oArg.DPM_STATUS = "21";						
			var retVal = window.showModalDialog("FramePledgeInstruction.htm",oArg);				
			if (retVal != null)
			{	
				var NSDLDPId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;		
				if(retVal.DP_ID != NSDLDPId)
				{
						alert("Source Client is registered with other DP.");
						clearAll();
						return;
				}
				document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO  ;  
				//document.all("txtBusinessDate").value  = retVal.BUSINESS_DATE ;
				/*
				document.all("txtClientId").value  = retVal.CLIENT_ID;
				document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID ;
				*/
				document.all("txtClientId").value  = retVal.CLIENT_ID ;
				document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID ;
				
				//alert(retVal.CLIENT_DETAILS);
				document.all("txtClientName").value  = retVal.CLIENT_NAME;
				document.all("txtExecutionDate").value  = retVal.EXECUTION_DATE ;
				document.all("txtISINNo").value  = retVal.ISIN ;
				document.all("txtISINShortName").value  = retVal.ISIN_DETAILS ;
				document.all("txtPledgedQty").value  = retVal.PLEDGE_QTY ;
				document.all("txtPledgeInstNo") .value  = retVal.PLEDGE_NO;
//				document.all("txtInstNumber") .value  = retVal.INSTRUCTION_NO	
				//document.all("txtPledgorClientId").value  = retVal.PLEDGOR_CLIENT_ID ;
				//document.all("txtPledgorClientName").value  = retVal. 
				document.all("txtPledgorDPId").value  = retVal.PLEDGOR_DP_ID ;
				document.all("txtPledgorDPName").value  = retVal.DP_DETAILS ;
//				document.all("txtRejReason1").value  = retVal.REJECT_REASON_CODE_1 
//				document.all("txtRejReason2").value  = retVal.REJECT_REASON_CODE_2 
//				document.all("txtRejReason3").value  = retVal.REJECT_REASON_CODE_3			
//				document.all("txtRejReason4").value  = retVal.REJECT_REASON_CODE_4 
//				document.all("txtRemarks").value  = retVal.REMARKS ; 
//				document.all("txtSlipNo").value  = retVal.SLIP_NO ; 
//				document.all("txtSlipSrNo").value  = retVal.SLIP_SR_NO; 
                if (retVal.CLOSURE_DATE != "" && retVal.CLOSURE_DATE != null)
                    document.all("txtClosureDate").value = retVal.CLOSURE_DATE;
				document.all("txtPledgorClientName").value = retVal.PLEDGOR_CLIENT_NAME;	
				/*
				iPendingQty = retVal.PLEDGE_QTY - (retVal.INVOKED_QTY*1)+(retVal.CLOSED_QTY*1);
				document.all("txtActualQty").value = iPendingQty ;
				*/
				document.all("txtActualQty").value = retVal.INVOKED_QTY ;
				document.all("txtPendingQty").value = retVal.PENDING_QTY ;
				
				
				if(retVal.TRANS_TYPE =="P")
				{
					document.all("optPledge").checked = true  ;
					document.all("optHypothication").style.display = "none";
					document.all("lblHypothication").style.display = "none";
				}
				else if (retVal.TRANS_TYPE =="H")
				{	
					document.all("optHypothication").checked  = true ;
					document.all("optPledge").style.display = "none";
					document.all("lblPledge").style.display = "none";
                }	
                if (retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR != null && retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR != "")
                document.all("lstPledgeRepledgeInd").value = retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR;
                lstPledgeRepledgeInd_onchange();
                if (retVal.ORIGINAL_ORDER_REFERENCE != null && retVal.ORIGINAL_ORDER_REFERENCE != "")
                    document.all("txtOriginalOrderRefNo").value = retVal.ORIGINAL_ORDER_REFERENCE;
                if (retVal.CHANNEL_INDICATOR != '' && retVal.CHANNEL_INDICATOR != null)
					document.all("lstChannelInd").value = retVal.CHANNEL_INDICATOR;

				<%--ManojK | 01st Oct 2025 | Handling New Fields--%>
                
                document.all("hdnPledgerBenfStatusCode").value = retVal.PLEDGER_BENEFICIARY_STATUS;
                document.all("hdnPledgeeBenfStatusCode").value = retVal.PLEDGEE_BENEFICIARY_STATUS;
                document.all("hdnPledgerBenfTypeCode").value = retVal.PLEDGER_BENEFICIARY_TYPE;
                document.all("hdnPledgeeBenfTypeCode").value = retVal.PLEDGEE_BENEFICIARY_TYPE;
                document.all("hdnPledgerBenfSubTypeCode").value = retVal.PLEDGER_BENEFICIARY_SUBTYPE;
                document.all("hdnPledgeeBenfSubTypeCode").value = retVal.PLEDGEE_BENEFICIARY_SUBTYPE;
				document.all("hdnSecurityTypeCode").value = retVal.SECURITY_TYPE_CODE;

				if ((retVal.PLEDGEE_BENEFICIARY_TYPE == 6 && retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 6) ||
					(retVal.PLEDGEE_BENEFICIARY_TYPE == 19 && (retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 1 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 2 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 3 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 4 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 5 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 6)) ||
					(retVal.PLEDGEE_BENEFICIARY_TYPE == 20 && (retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 1 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 2 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 3 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 6 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 7 || retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 5)) ||
					(retVal.PLEDGEE_BENEFICIARY_TYPE == 21 && (retVal.PLEDGEE_BENEFICIARY_SUBTYPE == 1)) ||
					(retVal.SECURITY_TYPE_CODE == 20)
				) {
					document.all("ddlAutoPleFlagUnSecurities").value = "Y";
					document.all("ddlAutoPleFlagUnSecurities").disabled = true;
					document.all("optQuantity").disabled = true;
                    document.all("optAllUnits").disabled = true;
                    document.all("optAmount").disabled = true;
					document.all("chkMFType").disabled = true;
					document.all("chkMFIndicator").disabled = true;
                    document.all("hdnAutoPledgeMandateFlag").value = "Y";
                    
                    
				}
				else if (retVal.SECURITY_TYPE_CODE == 20 || retVal.SECURITY_TYPE_CODE == 13) {
					document.all("ddlAutoPleFlagUnSecurities").value = "R";
					document.all("ddlAutoPleFlagUnSecurities").disabled = true;
					document.all("optQuantity").disabled = false;
                    document.all("optAllUnits").disabled = false;
                    document.all("optAmount").disabled = false;
					document.all("chkMFType").disabled = false;
					document.all("chkMFIndicator").disabled = false;
                    document.all("chkMFType").style.display = "block";
					document.all("chkMFIndicator").style.display = "block";
                    document.all("hdnAutoPledgeMandateFlag").value = "Y";
				}
				else if (retVal.PLEDGER_BENEFICIARY_STATUS == 2 || retVal.PLEDGER_BENEFICIARY_STATUS == 3) {
					document.all("ddlAutoPleFlagUnSecurities").value = "B";
					document.all("ddlAutoPleFlagUnSecurities").disabled = true;
					document.all("optQuantity").disabled = true;
                    document.all("optAllUnits").disabled = true;
                    document.all("optAmount").disabled = true;
					document.all("chkMFType").disabled = true;
					document.all("chkMFIndicator").disabled = true;
                    document.all("hdnAutoPledgeMandateFlag").value = "Y";
				}
				else {
					document.all("optQuantity").disabled = true;
                    document.all("optAllUnits").disabled = true;
                    document.all("optAmount").disabled = true;
					document.all("chkMFType").disabled = true;
					document.all("chkMFIndicator").disabled = true;
                    document.all("hdnAutoPledgeMandateFlag").value = "N";
                }

			}
			
			

		}
		
		function validateForm()
		{
		
			var sErrors="";
			if(document.all("txtAgreementNo").value.length==0) 
			sErrors = sErrors + "<LI>" + "Required  agreement Number";							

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
			
			/*
			sDate = document.all("txtClosureDate").value ;						
			if(sDate.length==0) 
			 sErrors = sErrors +"<LI>" + "Required Closure Date";
			else if (!isDate(sDate))
			 sErrors = sErrors +"<LI>" + "Closure Date incorrect format ";		

			*/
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
			{
				sErrors = sErrors +"<LI>" + "Required Invocation Quantity";
			}
			else
			{
				if(document.all("txtActualQty").value==0) 
				{
                    sErrors = sErrors +"<LI>" + "Invocation Quantity should be greater than Zero(0).";
				}
				else
				{
					var closedQty;
					var PendingQty;
					closedQty=document.all("txtActualQty").value;
					PendingQty=document.all("txtPendingQty").value;
					//if(document.all("txtActualQty").value > iPendingQty)
					//alert("closedQty :"+closedQty );
					//alert("PendingQty :"+PendingQty );
					if (closedQty * 1 > PendingQty * 1)
						sErrors = sErrors +"<LI>" + "Invoked Qty exceeds Pledge Qty";
					 
				}
			}
			
			if(document.all("txtActualQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtActualQty").value))
					return false;
			}	
			if(document.all("txtPendingQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtPendingQty").value))
					return false;
			}	
			
			if(document.all("txtExecutionDate").value.length==0)
			{
				sErrors = sErrors +"<LI>" + "Invalid Execution Date";
			}
			else
			{		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
					var ExecutionDate = document.all("txtExecutionDate").value;
					
					if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
					{
					var retValCompare = compareDates(BusinessDate,ExecutionDate);
					
						if(!retValCompare)
						{
						
						sErrors = sErrors +"<LI>" + "Error, Execution Date must be greater or equal to Business Date.";
						}
					}
					else
					{
					sErrors = sErrors +"<LI>" + "Invalid Execution Date Format";
					}
			}
			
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

            if (document.all("txtConsideration").value.length == 0)
            sErrors = sErrors + "<LI>" + "Required  Consideration";	

            //Added by Abhilash
            if (document.getElementById("txtOriginalOrderRefNo").value.length == 0 && (document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "")) {
                sErrors = sErrors + "<LI>" + "Required Original order Ref. Number";
            }
            if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Required Margin Pledge/Re-pledge Indicator";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.getElementById("lstChannelInd").value.trim() == "0") {
                sErrors = sErrors + "<LI>" + "Channel Indicator should not be blank";
            }

			/*ManojK | 01st Oct 2025 | Revised validations*/
            if ( document.all("ddlAutoPleFlagUnSecurities").value == "0" || document.all("ddlAutoPleFlagUnSecurities").value == "" ) {
				
                sErrors = sErrors + "<LI>" + "Auto Pledge Flag is Mandatory.";
			}
         /*   if (document.all("ddlAutoPleFlagUnSecurities").value == "Y" && (document.all("ddlBlockIndicator").value == "" || document.all("ddlBlockIndicator").value == "0")) {
                sErrors = sErrors + "<LI>" + "Block Indicator Flag is Mandatory.";
            }
*/
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("OtherDepoFlage").checked == false && document.all("txtCMBPID").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "CM BP ID is mandatory.";
			}
            if ((document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" || document.all("OtherDepoFlage").checked == true) && document.all("txtExchangeID").value == 0) {
                sErrors = sErrors + "<LI>" + "Exchange ID is mandatory.";

			}
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("OtherDepoFlage").checked == false && document.all("lstMarketType").value == 0) {
                sErrors = sErrors + "<LI>" + "Market Type is mandatory.";
			}
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("OtherDepoFlage").checked == false && document.all("txtSettlementNumber").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Settlement Number is mandatory.";
			}
            if (document.all("OtherDepoFlage").checked == true && document.all("ddlAutoPleFlagUnSecurities").value.trim() == "N" && document.all("txtOtherSetteDet").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Other Settlement Details is mandatory.";
			}
            if ((document.all("OtherDepoFlage").checked == true || document.all("ddlAutoPleFlagUnSecurities").value == "Y") && document.all("txtClientUCC").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Client UCC is mandatory.";
            }
            if ((document.all("OtherDepoFlage").checked == true || document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y") && document.all("txtTradingMemberID").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Trading Member ID is mandatory.";
			}
            if (document.all("OtherDepoFlage").checked == true || document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y") {
			if(document.all("txtSegmentID").value == "")
                sErrors = sErrors + "<LI>" + "Segment ID is mandatory.";

			}
            /*if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R" && document.all("txtSegmentID").value == 0) {
                sErrors = sErrors + "<LI>" + "Segment ID is mandatory.";

			}*/
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R" && document.all("optQuantity").selectedIndex == -1) {
                sErrors = sErrors + "<LI>" + "All Units/Amount Indicator/ Quantity is mandatory.";

			}
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("ddlBlockIndicator").value == 0) {
                sErrors = sErrors + "<LI>" + "Early PayIn flag is mandatory.";
			}
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R" && document.all("chkMFType").checked == false) {
                sErrors = sErrors + "<LI>" + "Mutual fund type is mandatory.";
			}
			if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R" && document.all("chkMFIndicator").checked == false) {
                sErrors = sErrors + "<LI>" + "Mutual fund Indicator is mandatory.";
            }
            if (document.all("OtherDepoFlage").checked == true && document.all("ddlAutoPleFlagUnSecurities").value.trim() == "N" && document.all("txtOtherClientCode").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Other Client Code is mandatory.";
            }
            
            /*
			  //176 circular polices
            if (document.all("OtherDepoFlage").checked == true && document.all("txtOtherClientCode").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Other Client Code is mandatory.";
            }

            if (document.all("OtherDepoFlage").checked == true && document.all("txtOtherSetteDet").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Other Settlement Details is mandatory.";
            }
            if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtCMBPID").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "CM BP ID is mandatory.";
            }
            //if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("OtherDepoFlage").checked == false) {
            //    sErrors = sErrors + "<LI>" + "Other Depository Flag for Unpaid Securities.";

            //}
            //if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("lstMarketType").value == 0) {
            //    sErrors = sErrors + "<LI>" + "Market Type is mandatory.";

            //}
            //if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtSettlementNumber").value.trim() == "") {
            //    sErrors = sErrors + "<LI>" + "Settlement Number is mandatory.";
            //}

            if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtClientUCC").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Client UCC is mandatory.";

            }
            if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtTradingMemberID").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Trading Member ID is mandatory.";
            }

            if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtExchangeID").value == 0) {
                sErrors = sErrors + "<LI>" + "Exchange ID is mandatory.";

            }
            if (document.all("ChekAutoPleFlagUnSecurities").checked == true && document.all("txtSegmentID").value == 0) {
                sErrors = sErrors + "<LI>" + "Segment ID is mandatory.";

            }
			*/
             //176 circular polices
            if ((!document.all("optAllUnits").checked) && document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R") {
                if (document.all("txtActualQty").value.length == 0) {
                    if (document.all("optQuantity").checked)
                        sErrors = sErrors + "<LI>" + "Quantity not specified";
                    else
                        sErrors = sErrors + "<LI>" + "Amount not specified";
                }
                else {
                    var qty = 0;
                    qty = document.all("txtActualQty").value;
                    qty = qty * 1;
                    if (qty == 0) {
                        if (document.all("optQuantity").checked)
                            sErrors = sErrors + "<LI>" + "Quantity cannot be zero";
                        else
                            sErrors = sErrors + "<LI>" + "Amount cannot be zero";
                    }
                }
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
		function ClearDetails()
		{
			
			document.all("txtPledgedQty").value="";
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value ="";								
			document.all("txtRemarks").value ="";					
			document.all("txtExecutionDate").value 	= document.all("txtBusinessDate").value ;
			document.all("txtSlipNo").value="";
			document.all("txtSlipSeries").value="";
			
			document.all("txtSlipSrNo").value = "" ;
			document.all("txtPledgorClientId").value ="";
			document.all("txtPledgorClientName").value="";				
			document.all("NumerWords").innerHTML = "";
			document.all("txtClientId").value = "";
			document.all("txtClientName").value="";
						
			//document.all("txtPledgorDPId").value = "";
			//document.all("txtPledgorDPName").value = "";			
			document.all("txtActualQty").value = "";			
			document.all("txtPendingQty").value = "";			
			document.all("txtAgreementNo").value="";			
			document.all("txtPledgeInstNo").value="";
			
			document.all("txtClosureDate").value = "dd/mm/yyyy";
			document.all("txtISINNo").value = ""; 
			document.all("txtISINShortName").value = "";
            document.all("txtRemarks").value = ""; 
            document.all("txtConsideration").value = "";

            document.all("txtOriginalOrderRefNo").value = "";
            document.all("lstPledgeRepledgeInd").value = "";
            document.all("lstChannelInd").value = "0";
			return true;
		}		
		function ClearNewDetails()
		{
			//document.all("txtISINNo").value="";
			//document.all("txtISINShortName").value ="";								
			document.all("txtActualQty").value = "";			
			return false;
            }

            function cmdStampDuty_onclick() {
                GET_DECRIPTION_FOR_CODE('STAMPDUTY', 'STAMPDUTYRATE', document.all("txtISINNo").value, 'hdnStampDutyRate');
                var considerationAmount = document.all("txtConsideration").value;
                var StampDutyRate = document.all("hdnStampDutyRate").value;
                if (document.all("txtISINNo").value.trim().length != 0) {
                    getEstimatedStampDuty(considerationAmount, StampDutyRate);
                }
                else {
                    alert("Please Enter ISIN");
                }
                return;
            }
            function lstPledgeRepledgeInd_onchange() {
                if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00") {
                    //Clear all fields if already set in case of Normal pledge
                    document.getElementById("txtOriginalOrderRefNo").value = "";
                    document.getElementById("lstChannelInd").value = "0";
                    //Disable all fields of Normal pledge
                    document.getElementById("txtOriginalOrderRefNo").disabled = true;
                    document.getElementById("lstChannelInd").disabled = true;
                } else {
                    document.getElementById("txtOriginalOrderRefNo").disabled = false;
                    document.getElementById("lstChannelInd").disabled = false;
                }
            }

            //176 circular polices
            function AutoPleFlagUnSecurities_onchange() {
                debugger;
                //ManojK | 1st Oct 2025 | Margin Obligation
                if (document.all("ddlAutoPleFlagUnSecurities").value.trim() !=  "Y") {
                    document.getElementById("txtCMBPID").value = "";
                    document.getElementById("txtCMBPID").disabled = true;
                    
                   // document.getElementById("OtherDepoFlage").disabled = true;
                   // document.getElementById("lstMarketType").value = 0;
                   // document.getElementById("lstMarketType").disabled = true;
                   // document.getElementById("lstCcInfo").value = 0;
                   // document.getElementById("lstCcInfo").disabled = true;
                   // document.getElementById("txtSettlementNumber").value = "";
                    document.getElementById("txtClientUCC").value = "";
                   // document.getElementById("txtSettlementNumber").disabled = true;
                    document.getElementById("txtClientUCC").disabled = true;
                    document.getElementById("txtTradingMemberID").value = "";
                    document.getElementById("txtTradingMemberID").disabled = true;
                    document.getElementById("txtExchangeID").value = 0;
                    document.getElementById("txtExchangeID").disabled = true;
                    document.getElementById("txtSegmentID").value = 0;
					
                }
                if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y") {
                    document.getElementById("txtCMBPID").disabled = false;
                    //document.getElementById("lstMarketType").disabled = false;
                    //document.getElementById("txtSettlementNumber").disabled = false;
                    //document.getElementById("lstCcInfo").disabled = false;
                    document.getElementById("txtClientUCC").disabled = false;
                    document.getElementById("txtTradingMemberID").disabled = false;
                    document.getElementById("txtExchangeID").disabled = false;
					document.getElementById("txtSegmentID").disabled = false;
                    document.getElementById("txtSegmentID").disabled = false;
                   // document.getElementById("OtherDepoFlage").disabled = false;
                    document.getElementById("optQuantity").disabled = true;
                    document.getElementById("optAllUnits").disabled = true;
                    document.getElementById("optAmount").disabled = true;
                    document.getElementById("chkMFIndicator").disabled = true;
                    document.getElementById("chkMFType").disabled = true;
				}
				if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R") {
					debugger;
                    document.getElementById("optQuantity").disabled = false;
                    document.getElementById("optAllUnits").disabled = false;
                    document.getElementById("optAmount").disabled = false;
                    document.getElementById("chkMFIndicator").disabled = false;
					document.getElementById("chkMFType").disabled = false;
                    document.all("chkMFType").style.display = "block";
                    document.all("chkMFIndicator").style.display = "block";
                }
            }

            function OtherDepoPleFlagUnSecurities_onchange() {
                //debugger;
                if (document.all("OtherDepoFlage").checked == false) {
                    document.getElementById("txtOtherClientCode").value = "";
                    document.getElementById("txtOtherClientCode").disabled = true;
                    document.getElementById("txtOtherSetteDet").value = "";
                    document.getElementById("txtOtherSetteDet").disabled = true;

                }
                if (document.all("OtherDepoFlage").checked == true) {
                    document.getElementById("txtOtherClientCode").disabled = false;
                    document.getElementById("txtOtherSetteDet").disabled = false;

                }
            }

            function loadCcMarketDetails() {

                //alert(selectedCC);

                CacheCmBpCcDetails();

                populateCcInfo('lstCcInfo', 'lstMarketType');

                if (selectedCC != null) {
                    document.all("lstCcInfo").value = selectedCC;
                    CcInfo_onchange('lstCcInfo', 'lstMarketType');
                }

                if (selectedMarket != null)
                    document.all("lstMarketType").value = selectedMarket;
            }
            function cmdSearchSettlementNo_Onclick() {
                var CCId;
                var MarketType;
                var DeadLineDate;
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                CCId = document.all("lstCcInfo").value;
                MarketType = document.all("lstMarketType").value;

                //if (document.all("optDelivery").checked == true) {
                //    if (document.all("txtCMBPId").value.length != 0 && document.all("txtCMBPId").value.length != 2) {
                //        DeadLineDate = "GE" + BusinessDate; //non pay in
                //        //alert('non pay in');
                //    }
                //}
                //else {
                //    if (document.all("txtCMBPId").value.length == 0 || document.all("txtCMBPId").value.length == 2) {
                //        DeadLineDate = "GE" + BusinessDate; //non pay in
                //        //alert('non pay in');
                //    }
                //}

                if (MarketType == "") {
                    alert("Please Select Market Type ");
                }
                else {
                    var retVal;

                    retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid=" + CCId + "&markettype=" + MarketType + "&deadlinedate=" + DeadLineDate);

                    if (retVal == null)
                        return;
                    document.all("txtSettlementNumber").value = retVal.SettlementNo;
                  //  document.all("lblDeadLineDate").innerHTML = "[" + retVal.DeadLineDate + "]";

                }
            }


            function CheckQuantityFlag() {
                if (document.all("lstCcInfo").selectedIndex != -1 && document.all("txtISINShortName").value.trim() != "") {
                    if (document.all("lstCcInfo").options[document.all("lstCcInfo").selectedIndex].text.indexOf("BOI SHAREHOLDING LIMITED") != -1
                        && document.all("txtCMBPId").value == "IN640016"
                        && document.all("txtISINNo").value.substring(2, 3) == "F") {
                     //   document.all("tdQtyFlg").disabled = false;
                    }
                    else {
                        //document.all("tdQtyFlg").disabled = true;
                      //  document.all("optQuantity").checked = true;
                    }
                }
              //  EnableDisable();
            }
             //176 circular polices
			//ManojK | 01st Oct 2025 | Allquantity enable disable 
            function EnableDisable() {
                if (document.all("optQuantity").checked) {
                    //document.all("txtRequestQty").value="";
                    document.all("txtActualQty").readOnly = false;
                    document.all("lblQuantity").innerText = "Invoke Qty";
                }
                else if (document.all("optAllUnits").checked) {
                    document.all("txtActualQty").value = "";
                    document.all("txtActualQty").readOnly = true;
                    document.all("lblQuantity").innerText = "Invoked Qty";
                }
                else {
                    //document.all("txtRequestQty").value="";
                    document.all("txtActualQty").readOnly = false;
                    document.all("lblQuantity").innerText = "Amount";
                }
			}

            function ddlAutoPledgeFlag_onchange() {
                if (document.getElementById("ddlAutoPleFlagUnSecurities").value.trim() == "R") {
                    
                } else {
                    
                }
            }

        </script>
	    <style type="text/css">
            .auto-style1 {
                height: 24px;
            }
        </style>
	</HEAD>
	<body onload="InitializeMenuArea();body_onLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblMessage" ForeColor="#C00000" Width="563px" runat="server"></asp:label>
			<TABLE width="93%" align="center">
				<TR>
					<td>
						<form id="PledgeInvocation" method="post" runat="server">
							<table>
								<TR>
									<TD>
										<DIV class="pagetitle" id="lblTitle" style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px"
											align="left" runat="server" ms_positioning="FlowLayout">Pledge 
											Invocation&nbsp;Instruction</DIV>
									</TD>
								</TR>
							</table>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TBODY>
									<TR>
										<TD width="20%"><asp:label id="lblInstID" Width="64px" runat="server">Instruction ID</asp:label></TD>
										<TD width="30%"><INPUT class="InputText" id="txtInstrId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly name="txtInstrId" runat="server"></TD>
										<TD style="WIDTH: 101px" width="101">Business Date&nbsp;</TD>
										<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
												readOnly size="8" name="txtBusinessDate" runat="server" disabled></TD>
									</TR>
									<tr>
										<td width="20%">
											<P>Slip Number</P>
										</td>
										<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
												maxLength="8" size="6" name="txtSlipSeries" runat="server">&nbsp;<INPUT class="InputText" id="txtSlipNo" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="1"
												maxLength="16" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
												tabIndex="2" runat="server" value="Save">...</BUTTON></td>
										<td style="WIDTH: 101px" width="101">Slip Serial No</td>
										<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 99px; HEIGHT: 20px" tabIndex="3"
												maxLength="8" size="11" name="txtSlipSrNo" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
												runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
												runat="server">
										</td>
									</tr>
									<TR id="InstrDtls" style="DISPLAY: none" runat="server">
										<TD width="20%">Instruction No</TD>
										<TD width="30%"><INPUT class="InputText" id="txtInstrNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly name="Text1" runat="server"></TD>
										<TD style="WIDTH: 101px" width="101">Instruction Status</TD>
										<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly name="Text1" runat="server"></TD>
									</TR>
									<TR>
										<TD width="20%">Pledge Inst no</TD>
										<TD width="30%"><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4"
												maxLength="14" onchange="GET_DECRIPTION_FOR_CODE('PLEDGEINV','PLEDGEINV',this.value+',U','txtAgreementNo,txtClientId,txtPledgorClientId,txtClientName,txtISINNo,txtISINShortName,txtPledgedQty,txtPledgeInstNo,txtPledgorDPId,txtPledgorDPName,txtClosureDate,txtActualQty,txtPendingQty,txtPledgorClientName,txtExecutionDate,txtOriginalOrderRefNo,lstPledgeRepledgeInd,lstChannelInd');"
												name="txtPledgeInstNo" Width="137" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeInstNo" style="WIDTH: 20px; HEIGHT: 20px"
												accessKey="S" onclick="cmdSearchPledgeInstNo_onclick();NumberstoWords('txtPledgedQty', 'NumerWords');" tabIndex="5" name="cmdSearchPledgeInstNo" runat="server" value="Save">...</BUTTON></TD>
										<TD style="WIDTH: 101px" width="101"><INPUT id="hdnClientTimeStamp" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" size="1"
												name="hdnClientTimeStamp" runat="server"></TD>
										<TD width="30%"></TD>
									</TR>
									<TR>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Pledgee 
											Client Id&nbsp;</TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="8" name="txtClientId" Width="137" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" disabled
												accessKey="S" onclick="cmdSearchClient_OnClick();" tabIndex="-1" name="cmdSearchClient" runat="server" value="Save">...</BUTTON></TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
											colSpan="2"><INPUT class="InputText" id="txtClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												maxLength="0" size="35" name="txtClientName" Width="271" runat="server" Height="20"></TD>
									</TR>
									<TR>
										<TD colSpan="2"><STRONG><STRONG>Other Client&nbsp;</STRONG> Details</STRONG></TD>
										<TD colSpan="2"></TD>
									</TR>
									<TR>
										<TD>DP Id</TD>
										<TD><INPUT class="InputText" id="txtPledgorDPId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="8" value="IN300280" name="txtPledgorDPId" Width="137" runat="server"
												Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorDP" style="WIDTH: 20px; HEIGHT: 20px" disabled
												accessKey="S" onclick="cmdSearchPledgorDP_OnClick();" tabIndex="3" name="cmdSearchPledgorDP" runat="server"
												value="Save">...</BUTTON></TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtPledgorDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												maxLength="0" size="35" value="HOUSE DP NAME" name="txtPledgorDPName" Width="271" runat="server"
												Height="20"></TD>
									</TR>
									<TR>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
											Id</TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgorClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="8" name="txtPledgorClientId" Width="137" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgorClient" style="WIDTH: 20px; HEIGHT: 20px"
												disabled accessKey="S" tabIndex="-1" name="cmdSearchPledgorClient" runat="server" value="Save">...</BUTTON></TD>
										<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
											colSpan="2"><INPUT class="InputText" id="txtPledgorClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												maxLength="0" size="35" name="txtPledgorClientName" Width="271" runat="server" Height="20"></TD>
									</TR>
									<TR>
										<TD>ISIN</TD>
										<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="12" onchange="clearISINName();" name="txtISINNo" Width="134" runat="server"
												Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" disabled
												onclick="cmdSearchISIN_Onclick();" tabIndex="-1" name="cmd" runat="server" value="...">...</BUTTON></TD>
										<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
												size="35" name="txtISINShortName" Width="271" runat="server" Height="20"></TD>
									</TR>
									<tr>
										<TD></TD>
										<TD><INPUT id="optQuantity" tabIndex="0" onclick="EnableDisable();" value="optQuantity" CHECKED type="radio" name="Quantity" runat="server">Quantity <INPUT id="optAllUnits" tabIndex="0" onclick="EnableDisable();" value="optAllUnits" type="radio"
											name="Quantity" runat="server">All Units <INPUT id="optAmount" tabIndex="0" onclick="EnableDisable();" value="optAmount" type="radio"
											name="Quantity" runat="server">Amount</TD>
									
                                         <td ><asp:checkbox style="Z-INDEX: 0" id="chkMFIndicator"  runat="server" WIDTH="300px" Text="MF Indicator"  ></asp:checkbox> </td>
										 <td><asp:checkbox style="Z-INDEX: 0" id="chkMFType" runat="server" WIDTH="240px" Text="MF Type/Redemption"></asp:checkbox> </td>
                                    <td>
                                    </td>
                                </tr>
									<TR>
										<TD>Pledged Qty</TD>
										<TD><INPUT class="InputText" id="txtPledgedQty" style="HEIGHT: 20px" tabIndex="-1" readOnly
												maxLength="15" name="txtPledgedQty" Width="134" runat="server" Height="20"></TD>
                                        <td><span id="NumerWords"></span></td>
										
									</TR>
									<TR>
										<TD>Pending Qty</TD>
										<TD><INPUT class="InputText" id="txtPendingQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="6"
												readOnly maxLength="16" name="txtPendingQty" Width="134" runat="server" Height="20"></TD>
										<TD style="WIDTH: 101px">Closure&nbsp;Date</TD>
										<TD><INPUT class="InputText" id="txtClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="10" size="8" value="dd/mm/yyyy" name="txtClosureDate" runat="server"></TD>
									</TR>
									<TR>
										<TD id="lblQuantity" style="HEIGHT: 24px">Invoke&nbsp;Qty</TD>
										<TD style="HEIGHT: 24px"><INPUT class="InputText" id="txtActualQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="6"
												maxLength="16" name="txtActualQty" Width="134" runat="server" Height="20"></TD>
										<TD style="WIDTH: 101px">Execution Date</TD>
										<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
												maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 23px">Agreement No</TD>
										<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 145px; HEIGHT: 20px" tabIndex="-1"
												readOnly maxLength="20" name="txtAgreementNo" Width="134" runat="server" Height="20"></TD>
										<TD style="HEIGHT: 23px" colSpan="2"><INPUT id="optPledge" tabIndex="-1" type="radio" CHECKED name="optPledgeHypothication"
												runat="server">&nbsp;
											<asp:label id="lblPledge" runat="server">Pledge</asp:label><INPUT id="optHypothication" tabIndex="-1" type="radio" name="optPledgeHypothication" runat="server">&nbsp;
											<asp:label id="lblHypothication" runat="server">Hypothication</asp:label></TD>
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
										<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 388px; HEIGHT: 20px" tabIndex="7"
												size="59" name="txtRemarks" Width="202" runat="server" Height="20"></TD>
									</TR>
									<TR>
                                        <%--Consideration field added by Abhilash --%>
										<%--<TD style="HEIGHT: 21px"></TD>--%>
                                        <TD style="HEIGHT: 23px">Consideration</TD>                                        
										<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtConsideration" style="WIDTH: 145px; HEIGHT: 20px" tabIndex="-1"
												maxLength="20" name="txtConsideration" Width="134" runat="server" Height="20"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnStampDutyRate" size="1" type="hidden" name="hdnStampDutyRate"
												runat="server">&nbsp; <BUTTON accessKey="s" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdStampDuty"
												class="InputButton" name="cmdStmpDuty" onclick="cmdStampDuty_onclick();" runat="server" value="...">
												S</BUTTON><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
												runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
												name="hdnRejectionCode" runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
												name="Hidden1" runat="server"></TD>
										<TD style="HEIGHT: 21px" colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="8" type="checkbox" CHECKED name="chkBillable"
												Width="68" runat="server">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
											<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" Width="108" runat="server">&nbsp;FAX 
											Indemnity</TD>
									</TR>
                                    <TR><TD>Stamp Duty Paid by</TD>
                                    <TD colSpan="4"><INPUT id="optSTPDP" tabIndex="-1" type="radio" value="0" name="optStampDutyIndicator" checked runat="server">&nbsp;Depository Participant
										<INPUT id="optSTPClient" tabIndex="-1" type="radio" value="1" name="optStampDutyIndicator" runat="server">&nbsp;Client</TD></TR>
                                    <tr>
                                    <td>Original Order Ref. No.</td>
                                    <td><INPUT class="InputText" id="txtOriginalOrderRefNo" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="15" 
											maxLength="14" size="18" name="txtOriginalOrderRefNo" runat="server" Width="134" Height="20"></td>
                                    <td>Margin Pledge/Re-pledge Ind.</td>
                                    <td><SELECT id="lstPledgeRepledgeInd" style="WIDTH: 145px" tabIndex="7" onchange="lstPledgeRepledgeInd_onchange()" name="lstPledgeRepledgeInd" runat="server">
											<OPTION value="" selected>--Select--</OPTION>
											<OPTION value="00">Normal Pledge</OPTION>
											<OPTION value="01">Margin Pledge</OPTION>
											<OPTION value="02">Margin Re-pledge (TM – CM) </OPTION>
											<OPTION value="03">Margin Re-Pledge (CM – CC) </OPTION>
										</SELECT></td>
                                </tr>
                                    <tr>
                                    <td>Channel Indicator </td>
                                    <td><SELECT id="lstChannelInd" style="WIDTH: 145px" tabIndex="7" name="lstChannelInd"  runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="23">CMS</OPTION>											
										</SELECT>
                                        <input style="width: 8px; height: 22px" id="hdnClientMode" size="1" type="hidden" name="hdnClientMode"
								runat="server">
                                    </td>
                                </tr>
									<tr>
										<td>Auto Pledge/CUSPA/EPI/Redemption flag</td>
										<td style="HEIGHT: 21px; width:80px;"><SELECT style="width:200px;" id="ddlAutoPleFlagUnSecurities" name="ddlAutoPleFlagUnSecurities" runat="server" onchange="AutoPleFlagUnSecurities_onchange()">
											<option selected value="0">--Select--</option>
										</SELECT>
									</td>
										<td>Block with Early PayIn Flag</td>
										<td>
											<SELECT id="ddlBlockIndicator" style="WIDTH: 145px" tabIndex="7" name="ddlBlockIndicator"  runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="Y">Yes</OPTION>											
											<OPTION value="N">No</OPTION>											
										</SELECT>
										</td>
									</tr>
                                     <tr>
                                         <td><asp:checkbox style="Z-INDEX: 0" id="OtherDepoFlage"  runat="server" WIDTH="300px" Text="Other Depository Flag for Unpaid Securitie"  onclick="OtherDepoPleFlagUnSecurities_onchange()" ></asp:checkbox> </td>
                                    
                                    <%--<td style="display:none;"><asp:checkbox style="Z-INDEX: 0" id="ChekAutoPleFlagUnSecurities" runat="server" WIDTH="240px" Text="Pledge Flag for Unpaid Securities" onclick="AutoPleFlagUnSecurities_onchange()"></asp:checkbox> </td>--%>
                                    <td>
                                    </td>
                                </tr>
                                     <tr>
                                     <td>CM BP ID  </td>
                                    <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtCMBPID" class="InputText" tabIndex="-1" name="txtCMBPID" MaxLength="8" runat="server">
                                    </td>
                                            <td>Client UCC  </td>
                                    <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientUCC" class="InputText" tabIndex="-1" name="txtClientUCC" MaxLength="11" runat="server">
                                    </td>
                                </tr>

                                     <tr>
                                  
                                       
                                          <td class="auto-style1">Trading Member ID</td>
                                    <td class="auto-style1"> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtTradingMemberID" class="InputText" tabIndex="-1" name="txtTradingMemberID" MaxLength="16" runat="server">
                                    </td>
                                          
                                </tr>

                                    <tr>
                                  
                                       
                                          <TD width="20%">CC Id</TD>
													<TD colSpan="2"><SELECT style="WIDTH: 292px" id="lstCcInfo" tabIndex="0" onchange="CcInfo_onchange(this.id,'lstMarketType');CheckQuantityFlag();"
															name="lstCcInfo" runat="server">
															<option selected value="0">- Select CC Details -</option>
														</SELECT></td>
                                          
                                </tr>


                                     <tr>
                                          <td>Market Type  </td>
                                     <TD><SELECT style="WIDTH: 166px" id="lstMarketType" name="lstMarketType" runat="server">
															<option selected value="0">--Select Market Type---</option>
														</SELECT>
                                    </td>
                                           <td>Settlement Number</td>
                                    <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtSettlementNumber" class="InputText" tabIndex="-1" name="txtSettlementNumber" MaxLength="7" runat="server"><BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSettlementNo" class="InputButton"
															onclick="cmdSearchSettlementNo_Onclick();" runat="server">...</BUTTON>
                                    </td>

                                    </tr>
                                        <tr>
                                          <td>Exchange ID  </td>
                                        
                                    <td>  <SELECT id="txtExchangeID" style="WIDTH: 145px" tabIndex="7" name="txtExchangeID"  runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="01">NSE</OPTION>
                                        <OPTION value="02">BSE</OPTION>
                                        <OPTION value="03">MSEI</OPTION>
                                        <OPTION value="04">NCDEX</OPTION>
                                        <OPTION value="05">MCX</OPTION>
                                        <OPTION value="06">ICEX</OPTION>
										</SELECT>
                                    </td>
                                             <td>Segment ID  </td>
                                    <td><SELECT id="txtSegmentID" style="WIDTH: 145px" tabIndex="7" name="txtSegmentID"  runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="01">Cash Market</OPTION>
                                        <OPTION value="02">Futures and Options Physical</OPTION>
                                        <OPTION value="03">SLB</OPTION>
                                        <OPTION value="04">OFS</OPTION>
                                        <OPTION value="05">Debt</OPTION>
                                        <OPTION value="06">Auction Cash, SLB, FO</OPTION>	
                                         <OPTION value="07">SME</OPTION>	
										</SELECT> 
                                       
                                    </td>
                                </tr>

                                    <tr>
                                    
                                    </td>
                                </tr>
                                  <tr>
                                     <td>Other Client Code  </td>
                                    <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtOtherClientCode" class="InputText" tabIndex="-1" name="txtCMBPID" MaxLength="16" runat="server">
                                    </td>
                                            <td>Other Settlement Details </td>
                                    <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtOtherSetteDet" class="InputText" tabIndex="-1" name="txtClientUCC" MaxLength="13" runat="server">
                                    </td>
                                </tr>

									<TR>
										<TD align="right" colSpan="4"></TD>
									</TR>
									<TR>
										<TD align="right" colSpan="4">
											<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
												<TR>
													<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
															tabIndex="18" maxLength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" tabIndex="19"
															readOnly maxLength="3" size="1" value="910" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
															tabIndex="20" maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
															tabIndex="21" maxLength="7" name="Text2" runat="server"></TD>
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
												type="submit" value="Next" name="cmdNext" runat="server"><asp:button id="cmdReloadValues" tabIndex="11" Width="80px" runat="server" Height="20px" Text="Reset"
												BorderStyle="Groove" CssClass="inputButton" Visible="False"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearNewDetails();"
												type="submit" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
												tabIndex="18" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
												tabIndex="9" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveCopy" style="CLIP: rect(auto auto auto auto); WIDTH: 80px; HEIGHT: 20px"
												onclick="return(validateForm());" tabIndex="10" type="submit" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
												tabIndex="13" type="submit" runat="server">Clear</BUTTON>
											<asp:button id="cmdBack" tabIndex="12" Width="80px" runat="server" Height="20px" Text="Back"
												BorderStyle="Groove" CssClass="inputButton"></asp:button></TD>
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
								<tr style="display:none;">
									<td>
										<%--ManojK | 01st Oct 2025 | Handling New Fields--%>
										<input style="width: 8px; height: 22px" id="hdnPledgerBenfStatusCode" size="1" type="hidden" name="hdnPledgerBenfStatusCode" runat="server">
										<input style="width: 8px; height: 22px" id="hdnPledgeeBenfStatusCode" size="1" type="hidden" name="hdnPledgeeBenfStatusCode" runat="server">
										<input style="width: 8px; height: 22px" id="hdnPledgerBenfTypeCode" size="1" type="hidden" name="hdnPledgerBenfTypeCode" runat="server">
										<input style="width: 8px; height: 22px" id="hdnPledgeeBenfTypeCode" size="1" type="hidden" name="hdnPledgeeBenfTypeCode" runat="server">
										<input style="width: 8px; height: 22px" id="hdnPledgerBenfSubTypeCode" size="1" type="hidden" name="hdnPledgerBenfSubTypeCode" runat="server">
										<input style="width: 8px; height: 22px" id="hdnPledgeeBenfSubTypeCode" size="1" type="hidden" name="hdnPledgeeBenfSubTypeCode" runat="server">
										<input style="width: 8px; height: 22px" id="hdnSecurityTypeCode" size="1" type="hidden" name="hdnSecurityTypeCode" runat="server">
										<input style="width: 8px; height: 22px" id="hdnAutoPledgeMandateFlag" size="1" type="hidden" name="hdnAutoPledgeMandateFlag" runat="server">
									</td>
								</tr>
							</table>
						</form>
					</td>
				</TR>
			</TABLE>
			<DIV></DIV>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeInvocation"
				name="hdnHelpFileName">
			<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 540px"
				runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
						Errors</u></span>
			</div>
			<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 540px"
				runat="server"></SPAN></div>
			</TD></TR></TBODY></TABLE></DIV>
	</body>
</HTML>
