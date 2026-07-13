<%@ Page language="c#" Codebehind="AccountTransmissionInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.AccountTransmissionInstruction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Account Transmission Instruction</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var strAccoutTransmissionClient; 		
		function chkAccountClosure_Ojnclick ()
		{
		
		if(document.getElementById("lstType").value == "AC")
		{
					
				if(document.getElementById("chkAccountClosure").checked==false)
					{
						document.getElementById("chkAccountClosure").checked=true;
						alert("Account Closure flag is mandatory for 'Transmission– Account Transfer(AC)'");
					}
					
		}
			
		if(strAccoutTransmissionClient == "Y")
		{
			if(document.getElementById("lstType").value == "AC")
			{
					document.getElementById("txtSlipSeries").value = "CL";
					document.getElementById("txtSlipNo").value = '9999999999';
					document.getElementById("txtSlipSeries").readOnly = true;
					document.getElementById("txtSlipNo").readOnly = true;
					
			}
			else if(document.getElementById("lstType").value == "TS" ||
					document.getElementById("lstType").value == "TN" ||
					document.getElementById("lstType").value == "TC")
			{
			   
			    document.getElementById("txtSlipSeries").value = "TR";
			    document.getElementById("txtSlipNo").value = '9999999999';
					document.getElementById("txtSlipSeries").readOnly = true;
					document.getElementById("txtSlipNo").readOnly = true;
					
			}
		
			else
			{
					document.getElementById("txtSlipSeries").value = "";
					document.getElementById("txtSlipNo").value = '';
			}
		}
			else if(strAccoutTransmissionClient == "N" )
			{
					document.getElementById("txtSlipSeries").value = "";
					document.getElementById("txtSlipNo").value = '';
			}
		}
		function getSignatureClientId()
		{
			return document.all("txtSourceClientId").value;
		}
		
		function addhandlers(f)
		{
		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			
				if (e.name == "txtSourceClientId" || e.name == "txtTargetClientId" ||
					e.name == "txtToClientId" || e.name == "txtSlipNo")
				{
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}				
				if (e.name == "txtSourceClientName" || e.name == "txtSecondHolderName" || 
					e.name == "txtThirdHolderName" || e.name == "txtSlipSeries" )
				{
							e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				if(e.name == "txtDPId")
				{
				e.onkeypress = new Function ("eventHandler('STRING1')") ;
				}
                if (e.name == "txtBusinessDate" || e.name == "txtExecutionDate" || e.name =="txtDocumentRecivedDate")
				{
						e.onkeydown = new Function("date_onkeydown();");	
				}
			}      
			return true ;
		}

		// Clear Details
		function ClearDetails()
		{
			document.all("txtSourceClientId").value = "";
			document.all("txtSourceClientName").value = "";
			document.all("txtSecondHolderName").value = "";
			document.all("txtThirdHolderName").value = "";
			document.all("txtNSDLClientName").value = "";
			document.all("txtNSDLDPName").value = "";
			document.all("txtSlipSeries").value = "";
			document.all("txtSlipNo").value = "";
			document.all("txtTargetClientId").value = "";
			document.all("txtDPId").value = "IN";
			document.all("txtToClientId").value = "";					
			document.all("txtRemarks").value = "";
			document.all("txtInstPurpose").value = ""; 
			document.all("txtInstConsideration").value = "";  		
			document.all("lstType").value	=	"0";
			document.all("chkAccountClosure").checked = false;
			document.all("chkDemiseFlagHolder1").checked = false;
			document.all("chkDemiseFlagHolder2").checked = false;
			document.all("chkDemiseFlagHolder3").checked = false;
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("divErrors").innerHTML="";
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("trXmlTransmissionSecurityDetails").style.display="none";
			
			document.getElementById("chkDPBillable").checked = false;
			document.getElementById("chkNSDLBillable").checked = false;	
			document.getElementById("cmdFirst").style.display="none";	
			document.getElementById("CmdPrev").style.display="none";
			document.getElementById("cmdNext").style.display="none";
            document.getElementById("cmdLast").style.display = "none";
            document.getElementById("cmdSave").style.display = "inline";
			document.all("lblPageDetails").innerText = "";
			document.all("lblTotalRecords").innerText = "";	
			
			var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");
			var length =  chkBoxes.length;					
			for (var i=0 ;i<length; i++)    
			{			 	
				chkBoxes[i].checked = false;				
			}	
		}
		
		function chkDPBillable_OnClick()
		{
			if(document.all("chkDPBillable").checked)
			{
				document.all("chkNSDLBillable").checked = false;
			}			
		}
		
		function chkNSDLBillable_OnClick()
		{
			if(document.all("chkDPBillable").checked)
			{
				document.all("chkDPBillable").checked = false;
			}			
		}
		// Search Client.
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 

			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtSourceClientId").value		= retVal.ClientId;
            document.all("txtSourceClientName").value = retVal.FirstHolderName;
            document.all("txtSecondHolderName").value = retVal.SecondHolderName; 
            document.all("txtThirdHolderName").value = retVal.ThirdHolderName; 

            document.getElementById("chkDemiseFlagHolder1").disabled = (document.getElementById("txtSourceClientName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder2").disabled = (document.getElementById("txtSecondHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder3").disabled = (document.getElementById("txtThirdHolderName").value.trim() == "");
		}
		// Search Target Client.
		function cmdSearchTargetClient_Onclick()
		{
			var HouseDPID = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;

			if(document.all("txtDPId").value!= HouseDPID)
			{
				alert("Client Search is Allowed  only for House Dp ID");
				return;
			}

			var retVal; 
			var oArg = new Object();
				oArg.AcctType="NonCM";

			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtTargetClientId").value=retVal.ClientId;
				document.all("txtNSDLClientName").value=retVal.FirstHolderName;				
			}
		}

		// function To open Instruction Purpose Help List
		function cmdSearchInstPurpose_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameInstPurposeHelpList.htm",oArg); 
			if(retVal != null)
			{			
				document.all("txtInstPurpose").value = retVal.sInstReason;
			}			
			return;
		}
		//Helplist for DPID
		function cmdSearchDPId_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 
			if(retVal != null)
			{
 				document.all("txtDPId").value=retVal.DPId ;
				document.all("txtNSDLDPName").value=retVal.DPName;
			}
		}
		function optNSDL_OnChange(DPType)
		{
			if(DPType == "NSDL")
			{				
				document.all("trNSDLClient").style.display = "inline";
				document.all("trNSDLDP").style.display = "inline";
				document.all("txtDPId").value="IN";
				document.all("txtTargetClientId").value="";
				document.all("txtNSDLClientName").value="";
				document.all("trCDSLClient").style.display = "none";
			}
			if(DPType == "CDSL")
			{
				document.all("trNSDLClient").style.display = "none";
				document.all("trNSDLDP").style.display = "none";
				document.all("trCDSLClient").style.display = "inline";
				document.all("txtDPId").value="";
				document.all("txtNSDLClientName").value="";
				document.all("txtNSDLDPName").value="";
			}
		}
		function cmdSearchInwardSlips_onclick() 
		{	
			return true;
		}
		function ValidateClientIDFormat(TargetClientLen)
		{	
				var sErrors="";
				var mClientID = TargetClientLen;
			
				for(var i=0;i<mClientID.length;i++)
				{
					if(isNaN(mClientID.substr(i,1)))
					{
						return false;
					}
				}
				var res="";
				res=TargetClientLen * 1;
				if(res.toString().length<8)
				{
					return false;
				}						
				return true;
		}
		
/// Validate Input Form.
	function ValidateInputForm()
	{	
		var sErrors="";
		var TargetClientLen ="";
		var DpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
	
		if(document.all("lstType").value == "0")
		{
			sErrors = sErrors +"<LI>" + "Select Transmission Type";
		}
		
        if (document.all("txtSlipNo").value.length == 0 )
		    sErrors = sErrors +"<LI>" + "Invalid SlipNo";

        if (document.all("txtDocumentRecivedDate").value == "dd/mm/yyyy" )
            sErrors = sErrors + "<LI>" + "Document Received Date  required ";

		if(document.all("txtSourceClientId").value.length != 8 )
			sErrors = sErrors +"<LI>" + "Invalid Source Client Id";
	
		if(document.all("optNSDL").checked == true)
		{
			TargetClientLen = document.all("txtTargetClientId").value.length;
			var sDpId=document.all("txtDPId").value;
			
			if(document.all("txtDPId").value.length != 8)
			{
				sErrors = sErrors +"<LI>" + "Invalid DP ID";
			}
			else if(sDpId.indexOf("IN") != 0)
			{
				sErrors = sErrors +"<LI>" + "Invalid DP ID.";
			}
			if(TargetClientLen == 0 )
			{	
				sErrors = sErrors +"<LI>" + "Invalid Target Client Id";
			}
			
			if((TargetClientLen > 0 && TargetClientLen != 8))
			{	
				sErrors = sErrors +"<LI>" + "Invalid Target Client Id";
			}
			if((TargetClientLen > 0 && TargetClientLen == 8))
			{	
				if(!ValidateClientIDFormat(document.all("txtTargetClientId").value))
				{
					sErrors = sErrors +"<LI>" + "Invalid Target Client Id";
				}
			}			
		}
		else
		{
			TargetClientLen = document.all("txtToClientId").value.length;
			
			if(TargetClientLen == 0 )
			{	
				sErrors = sErrors +"<LI>" + "Invalid Target Client Id";
			}
			
			if((TargetClientLen > 0 && TargetClientLen != 16))
			{	
				sErrors = sErrors +"<LI>" + "Invalid Target Client Id";
			}
		}
					
							
		
		var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS','NSDL') ;
		if(sMANDATORY_FIU_FIELDS == 'Y')
		{
			if(document.all("txtInstPurpose").value.trim().length ==0)
				sErrors = sErrors + "<LI>" + "Invalid Instruction Reason.";
				
			var sReason = document.all("txtInstPurpose").value.trim().toUpperCase();
			
			if(IsConsiderationRequired(sReason))
			{
				if(document.all("txtInstConsideration").value.trim().length ==0)
					sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
			}			
		}			
		if(document.all("txtInstPurpose").value.length >255)
			sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Reason.";
		
		if(document.all("txtInstConsideration").value.length >255)
			sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Consideration.";
			
		var SourceClient = document.all("txtSourceClientId").value.trim();
		var TargetClient = document.all("txtTargetClientId").value.trim();
		var SourceDpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
		var TargetDpId = document.all("txtDpId").value.trim();
		
		if(SourceClient != "" || TargetClient != "")
		{
			if(SourceClient == TargetClient && SourceDpId == TargetDpId)
			{
				sErrors = sErrors +"<LI>" + "Source & Target Client Id can not be same";
			}		
		}		


		if(document.all("txtExecutionDate").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Invalid Execution Date";				
		}
		else
		{	
				var BusinessDate ;
				if (document.all("hdnRequestMode").value == "MODIFY")
					BusinessDate= document.all("txtBusinessDate").value;
				else	
					BusinessDate= window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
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
				
				if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
				{
					
					var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
					if(RetVal==false)
						return false;
				}
				
				if (document.all("txtRemarks").value=="")				
				{
					document.all("txtRemarks").value = document.all("txtSlipSeries").value +  document.all("txtSlipNo").value;
				}
				
		}	
				
		var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");
		var length =  chkBoxes.length;		
		var bAllRecived = false; 
		for (var i=0 ;i<length; i++)    
		{			 	
			if(chkBoxes[i].checked)
			{						
				bAllRecived = true;
				break;
			}
		}				
		if(!bAllRecived)
		{			
			if(document.getElementById("chkDPBillable").checked == false)			
			{
				sErrors =  sErrors +"<LI>" + "Select required document(s) from checklist"; 
			}
		}

		SetDemiseDetails();
		if(document.getElementById("hdnTransferMode").value=="C" && document.getElementById("ddlTransferReasonCode").value =="0")
		{
				sErrors =  sErrors +"<LI>" + "Select Transfer Reason Code"; 
		}
		
		
		var retmsg = ValidateDemiseDetails();
		if(retmsg != "Success")
		{
			sErrors = sErrors + "<LI>" + retmsg;
		}
		
		if(sErrors=="")
		{
			document.all("divErrors").innerHTML =  sErrors;
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			
			document.getElementById("lstType").disabled = false;
			document.all("cmdSave").style.display = "none";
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
/// Body Onload		
	function BodyOnLaod()
	{
		var DP;
		if(document.all("optNSDL").checked== true)
		{
			document.all("trNSDLClient").style.display = "inline";
			document.all("trNSDLDP").style.display = "inline";
			document.all("trCDSLClient").style.display = "none";
		}
		else
		{
			document.all("trNSDLClient").style.display = "none";
			document.all("trNSDLDP").style.display = "none";
			document.all("trCDSLClient").style.display = "inline";
		}

		document.all("trReleaseAllInstXML").style.display="none";
		
		var BranchCode = "";
		BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
		document.all("cmdSlipSearch").style.display = "none";
	
		if(showSignatureToBranch(BranchCode)) 
		{
			if(document.all("txtSourceClientId").value.length==0)
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
			}
			else
			{
				
				//if(document.all("divErrors").style.display == "none")
				
					getClientSignature('',document.all("txtSourceClientId").value);
			}
		}
		else
		{
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
		}
		
		EnableDisableControls();
		/*Transfer Reson code drop down need to show for only NSDL to CDSL Transmission*/
		if(document.getElementById("hdnTransferMode").value=="N")
		{
			document.getElementById("TransferReasonCode").style.display='none';
		}
		else
		{
			document.getElementById("TransferReasonCode").style.display='inline';
		}
		
	}	
	
	function EnableDisableControls()
	{
		if(document.all("hdnRequestMode").value == "MODIFY")
		{
			document.getElementById("lstType").disabled = true;
			document.getElementById("txtSlipSeries").readOnly = true;
			document.getElementById("txtSlipNo").readOnly = true;
			document.getElementById("txtExecutionDate").readOnly = true;
			document.getElementById("txtSourceClientId").readOnly = true;
		}
		else if(document.all("hdnRequestMode").value == "VIEW")
		{
			document.getElementById("lstType").disabled = true;
			document.getElementById("txtSlipSeries").readOnly = true;
			document.getElementById("txtSlipNo").readOnly = true;
			document.getElementById("txtExecutionDate").readOnly = true;
			document.getElementById("txtSourceClientId").readOnly = true;
			document.getElementById("txtDPId").readOnly = true;
		}
	}
///	Select All Check Boxes.
	function SelectAllReleaseCheckBoxes(Status)
	{			
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkStatus")
			{
				ele.checked=Status;
			}
			document.all("chkStatusALL").checked = Status;
		}
	}
	function SetBoStatus(BOStatus)
	{
			alert(BOStatus);
	}
		
/// Validation for Release Instructions
	function cmdRelease_OnClick()
	{
		var bCheck = CheckSelection("RELEASE");			
		if(!bCheck)
		{
			return false;
		}
						
		var numOfElements ;  
		var count ;
		
		chkCollection = document.getElementsByName("chkStatus")   ;
		
		count  = chkCollection.length;		
		for (i=0 ; i < count ; i ++)	
		{
			if (chkCollection.item(i).checked)  
			{	
				if(document.all("hdnHasWarnings").value == "Y")
				{
					var InstId =  chkCollection.item(i).value;
					alert(InstId);
					var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()+"&Token="+new Date().toUTCString();
					var retVal = window.showModalDialog(sURL);
				}
				return true ;
			}		
		}		
		
	}
/// Set Rejection Reason
	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstId").value;
		
		var instCode;
		if(document.all("optNSDL").checked==true)
			instCode="E";
		else
			instCode="D";
		
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
		var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null || retVal==0)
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
/// Validation Check
	function CheckSelection(strMode)
	{		
		var sErrors = "";
		var chkFlag = 0;
		for(var i = 0; i < document.getElementsByName("chkstatus").length; i++)
		{
			if(document.getElementsByName("chkstatus").item(i).checked)
			{
				chkFlag = 1;
				break;
			}		
		
		}	
		if(strMode == "RELEASE")
		{	
			if(document.all("hdnTransMode").value == "NSDL")
			{
				if(document.all("hdnEntryBy").value == document.all("hdnSessionUserId").value )
				{
					alert("Maker checker can not be same.");
					return false;
				}
				return true;
			}
			if(chkFlag == 0)
			{
				alert("Select Instruction to Release");
				return false;					
			}
		}			
		if(strMode == "CANCEL")
		{	
			if(document.all("hdnTransMode").value == "NSDL")
			{
				if(document.all("hdnRejectionCode").value == "")
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
				else
				return true;
			}
			if(chkFlag == 0)
			{
				alert("Select Instruction to be Cancel");
				return false;				
			}
			else
			{
				if(document.all("hdnRejectionCode").value == "")
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
			}
		}	
		if(strMode == "REJECT")
		{	
			if(document.all("hdnTransMode").value == "NSDL")
			{
				if(document.all("hdnRejectionCode").value == "" || document.all("hdnRejectionCode").value==0)
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
				else
				return true;
			}
			if(chkFlag == 0)
			{
				alert("Select Instruction to be Reject");
				return false;
			}
			else
			{
				if(document.all("hdnRejectionCode").value == "" || document.all("hdnRejectionCode").value==0)
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
			}
		}	
		return true;
	}
/// Hide Errors
	function HideErrors()
	{
		
		if(document.all("s1").innerText == "Show Errors")
		{
			var oMsgData = new Object();
			oMsgData.MsgHeader="";
			oMsgData.MsgDetails=document.all("trReleaseAllInstXML").innerHTML;
			window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:500px;dialogHeight:200px"); 
		}
		else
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
		
	}
/// Display Release Operation Result
	function DisplayOperationResult(sTableContent)
	{
		var	sContent = "Operation completed successfully, Following are the details<BR>";
		var sTableContent = "<Table border=1>" + sTableContent + "</Table>";
		sContent = sContent + sTableContent;
		
			var oMsgData = new Object();
			oMsgData.MsgHeader="";
			oMsgData.MsgDetails=sContent;
			var retVal = window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:450px;dialogHeight:400px"); 
	}
	function txtDpId_OnChange()
	{
		document.all("txtNSDLDPName").value="";
		GET_DECRIPTION_FOR_CODE('ACCTTRAN','DPNAME',document.all("txtDpId").value,'txtNSDLDPName,');
	}
	function txtTargetClientId_OnChange()
	{
		/*var HouseDPID = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
		
			if(document.all("txtDPId").value!= HouseDPID)
			{
				alert("Client Search is Allowed  only for House Dp ID");
				return;
			}*/
			
		document.all("txtNSDLClientName").value="";
		//GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',document.all("txtTargetClientId").value,'txtNSDLClientName,null,null');
		
	}
	

	function lstType_OnChanged()
	{
		
		if(strAccoutTransmissionClient == "Y")
		{
			if(document.getElementById("lstType").value == "AC")
			{
		 		document.getElementById("chkAccountClosure").checked =true;
		 		document.getElementById("txtSlipSeries").value = "CL";
				document.getElementById("txtSlipNo").value = '9999999999';
				document.getElementById("txtSlipSeries").readOnly = true;
				document.getElementById("txtSlipNo").readOnly = true;
				
			}
			
		 	else if(document.getElementById("lstType").value == "TS" || document.getElementById("lstType").value == "TC" || document.getElementById("lstType").value == "TN")
		 	{
		 	  
		 	    document.getElementById("chkAccountClosure").checked = true;
		 	    document.getElementById("txtSlipSeries").value = "TR";
		 	    document.getElementById("txtSlipNo").value = '9999999999';
		 	 
				if(document.getElementById("lstType").value == "TS")
				{
				
					document.getElementById("chkDemiseFlagHolder1").disabled = false;
					document.getElementById("chkDemiseFlagHolder2").disabled = false;
					document.getElementById("chkDemiseFlagHolder3").disabled = false;	
					SetDemiseDetails();
					
				}
			
				document.getElementById("txtSlipSeries").readOnly = true;
				document.getElementById("txtSlipNo").readOnly = true;
					
			}
		
			else 
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = true;
				document.getElementById("chkDemiseFlagHolder2").disabled = true;
				document.getElementById("chkDemiseFlagHolder3").disabled = true;
			
				document.getElementById("chkDemiseFlagHolder1").checked = false;
				document.getElementById("chkDemiseFlagHolder2").checked = false;
				document.getElementById("chkDemiseFlagHolder3").checked = false;
			
				document.getElementById("txtSlipSeries").value = "";
				document.getElementById("txtSlipNo").value = '';
			
			}
		}
		else if(strAccoutTransmissionClient == "N" )
		{
				if(document.getElementById("lstType").value == "AC")
				{
		 			document.getElementById("chkAccountClosure").checked =true;
		 		}
				document.getElementById("txtSlipSeries").value = "";
				document.getElementById("txtSlipNo").value = '';	
		}		
		
	}
	
	function ValidateDemiseDetails()
	{
		if(document.getElementById("lstType").value != "TS")
		{
			if
			(
				document.getElementById("chkDemiseFlagHolder1").checked ||
				document.getElementById("chkDemiseFlagHolder2").checked || 
				document.getElementById("chkDemiseFlagHolder3").checked
			)
			return "Demise indicators are allowed only for option Transmission – To Survivor(s)(TS)";
		}
		else
		{
			if(document.getElementById("txtSlipNo").value.trim() == "")
				return "Enter slip no";
			
			if(document.getElementById("txtSourceClientId").value.trim() == "")
				return "Enter source client id";
			
			if(document.getElementById("txtExecutionDate").value.trim() == "")
				return "Enter execution date";
			
			if(document.getElementById("chkDemiseFlagHolder2").disabled && document.getElementById("chkDemiseFlagHolder3").disabled)
				return "Second holder must be present to use option Transmission – To Survivor(s)(TS)";
			
			if(!document.getElementById("chkDemiseFlagHolder1").checked && !document.getElementById("chkDemiseFlagHolder2").checked && !document.getElementById("chkDemiseFlagHolder3").checked)
				return "At least one demise indicator should be selected to use option Transmission – To Survivor(s)(TS)";

			if(
			((!document.getElementById("chkDemiseFlagHolder1").disabled && document.getElementById("chkDemiseFlagHolder1").checked) || document.getElementById("chkDemiseFlagHolder1").disabled) &&
			((!document.getElementById("chkDemiseFlagHolder2").disabled && document.getElementById("chkDemiseFlagHolder2").checked) || document.getElementById("chkDemiseFlagHolder2").disabled) &&
			((!document.getElementById("chkDemiseFlagHolder3").disabled && document.getElementById("chkDemiseFlagHolder3").checked) || document.getElementById("chkDemiseFlagHolder3").disabled)
			)
				return "If all account holders are demised then use Transmission - To Nominee(TN) option";
		}
				
		return "Success";
	}
	
	function SetDemiseDetails()
	{
		if(document.getElementById("lstType").value == "TS")
		{
			document.getElementById("chkDemiseFlagHolder1").Checked = false;
			document.getElementById("chkDemiseFlagHolder2").Checked = false;
			document.getElementById("chkDemiseFlagHolder3").Checked = false;
			
			if(document.getElementById("hdnRequestMode").value.trim() == "VIEW")
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = true;
				document.getElementById("chkDemiseFlagHolder2").disabled = true;
				document.getElementById("chkDemiseFlagHolder3").disabled = true;
			}
			else
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = (document.getElementById("txtSourceClientName").value.trim() == "");
				document.getElementById("chkDemiseFlagHolder2").disabled = (document.getElementById("txtSecondHolderName").value.trim() == "");
				document.getElementById("chkDemiseFlagHolder3").disabled = (document.getElementById("txtThirdHolderName").value.trim() == "");
			}

			if(document.getElementById("chkDemiseFlagHolder1").disabled)
				document.getElementById("hdnDemiseFlagHolder1").value = ' ';
			else if(document.getElementById("chkDemiseFlagHolder1").checked)
				document.getElementById("hdnDemiseFlagHolder1").value = 'Y';
			else
				document.getElementById("hdnDemiseFlagHolder1").value = 'N';
			
			if(document.getElementById("chkDemiseFlagHolder2").disabled)
				document.getElementById("hdnDemiseFlagHolder2").value = ' ';
			else if(document.getElementById("chkDemiseFlagHolder2").checked)
				document.getElementById("hdnDemiseFlagHolder2").value = 'Y';
			else
				document.getElementById("hdnDemiseFlagHolder2").value = 'N';
			
			if(document.getElementById("chkDemiseFlagHolder3").disabled)
				document.getElementById("hdnDemiseFlagHolder3").value = ' ';
			else if(document.getElementById("chkDemiseFlagHolder3").checked)
				document.getElementById("hdnDemiseFlagHolder3").value = 'Y';
			else
				document.getElementById("hdnDemiseFlagHolder3").value = 'N';
		}
		else
		{
			document.getElementById("hdnDemiseFlagHolder1").value = ' ';
			document.getElementById("hdnDemiseFlagHolder2").value = ' ';
			document.getElementById("hdnDemiseFlagHolder3").value = ' ';
        }

        if (document.getElementById("hdnRequestMode").value.trim() != "VIEW") {
            document.getElementById("chkDemiseFlagHolder1").disabled = (document.getElementById("txtSourceClientName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder2").disabled = (document.getElementById("txtSecondHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder3").disabled = (document.getElementById("txtThirdHolderName").value.trim() == "");
        }
	}
	
	function txtSourceClientId_OnChange()
    {
		ClearDescription('txtSourceClientName');
		GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',document.getElementById('txtSourceClientId').value,'txtSourceClientName,txtSecondHolderName,txtThirdHolderName');
		SetDemiseDetails();
	}

	function BodyOnLoad()
	{
		InitializeMenuArea();
		addhandlers(document.all);
		BodyOnLaod();
		lstType_OnChanged();
		txtSourceClientId_OnChange();	
		strAccoutTransmissionClient = getKeyValueSetting('HardCodedSlipForTransmissionInst','NSDL') ;	
		
	}
		</script>
	</HEAD>
	<body onload="BodyOnLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 40px">
			<form id="AccountTransmissionInstruction" method="post" runat="server">
				<TABLE id="MainPanel" border="0" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Account Transfer Cum Transmission</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Height="8px" WIDTH="392px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 760px">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="90%">
								<TR>
									<TD>Type</TD>
									<TD width="30%"><SELECT style="WIDTH: 213px" id="lstType" onchange="lstType_OnChanged()" name="lstType"
											runat="server">
											<OPTION selected value="0">--Select Type---</OPTION>
											<OPTION value="AC">Transmission– Account Transfer(AC)</OPTION>
											<OPTION value="TS">Transmission– To Survivor(s)(TS)</OPTION>
											<OPTION value="TN">Transmission– To Nominee(TN)</OPTION>
											<OPTION value="TC">Transmission– Court Order/Legal Heir(s)TC)</OPTION>
										</SELECT></TD>
									<TD width="23%">Business Date</TD>
									<TD align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtBusinessDate" class="InputText" tabIndex="-1"
											readOnly maxLength="10" size="8" name="txtBusinessDate" runat="server"></TD>
								</TR>
								<tr>
									<td>Slip No</td>
									<td><INPUT style="WIDTH: 46px; HEIGHT: 20px" id="txtSlipSeries" class="InputText" maxLength="8"
											size="4" name="txtSlipNo" runat="server"><INPUT style="WIDTH: 91px; HEIGHT: 20px" id="txtSlipNo" class="InputText" onchange="GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',document.all('txtSourceClientId').value,'txtSourceClientName,txtSecondHolderName,txtThirdHolderName');"
											maxLength="16" size="11" name="Text1" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSlipSearch" class="InputButton" onclick="cmdSearchInwardSlips_onclick();"
											runat="server" value="Save">...</BUTTON></td>
									<td>Execution Date</td>
									<td align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtExecutionDate" class="InputText" value="dd/mm/yyyy"
											maxLength="10" width="96" size="8" height="20" name="txtExecutionDate" runat="server"></td>
								</tr>
                             	<tr>
									<td></td>
									<td></td>
									<td>Document Received Date</td>
									<td align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtDocumentRecivedDate" class="InputText" value="dd/mm/yyyy"
											maxLength="10" width="96" size="8" height="20" name="txtDocumentRecivedDate" runat="server"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 28px">Client Id</td>
									<td style="HEIGHT: 28px"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtSourceClientId" class="InputText" onchange="txtSourceClientId_OnChange();"
											maxLength="8" width="137" height="20" name="txtSourceClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSourceClient" class="InputButton"
											onclick="cmdSearchSourceClient_Onclick();" runat="server" value="Save">...</BUTTON></td>
									<td style="HEIGHT: 28px" colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSourceClientName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtSourceClientName" runat="server"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnSupressWarnings" value="N" size="1" type="hidden"
											name="hdnSupressWarnings" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRequestMode" size="1" type="hidden" name="hdnRequestMode"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="txtInstId" size="1" type="hidden" name="txtInstId"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRejectionCode" size="1" type="hidden" name="hdnRejectionCode"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnInstCode" size="1" type="hidden" name="hdnInstCode"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnCcid" value="0" size="1" type="hidden"
											name="hdnCcid" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnMktType" value="0" size="1" type="hidden"
											name="hdnMktType" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder1" value=" " size="1" type="hidden"
											name="hdnDemiseFlagHolder1" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder2" value=" " size="1" type="hidden"
											name="hdnDemiseFlagHolder2" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder3" value=" " size="1" type="hidden"
											name="hdnDemiseFlagHolder3" runat="server"></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSecondHolderName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtThirdHolderName" runat="server" Enabled="False"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnLastModifiedOn" size="1" type="hidden"
											name="Hidden1" runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnClientId" size="1" type="hidden" name="Hidden1"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnInstCount" size="1" type="hidden" name="hdnInstCount"
											runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnSuppressWarnings" size="1" type="hidden"
											name="hdnSuppressWarnings" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnWarnings" size="1" type="hidden" name="hdnWarnings"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnBoStatus" size="1" type="hidden" name="hdnBoStatus"
											runat="server"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnHasWarnings" size="1" type="hidden" name="hdnHasWarnings"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnEntryBy" size="1" type="hidden" name="hdnEntryBy"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnTransMode" size="1" type="hidden" name="hdnTransMode"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnSessionUserId" size="1" type="hidden" name="hdnSessionUserId"
											runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 14px; HEIGHT: 19px" id="hdnTransNo" size="1" type="hidden"
											name="hdnSessionUserId" runat="server"></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtThirdHolderName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtISINShortName" runat="server"></td>
								</tr>
								<TR id="trAccountClosuer">
									<TD style="HEIGHT: 6px">Initiate Account Closure</TD>
									<TD style="HEIGHT: 6px" colSpan="3"><INPUT id="chkAccountClosure" onclick="chkAccountClosure_Ojnclick ()" type="checkbox" name="chkAccountClosure"
											runat="server"> &nbsp;
									</TD>
								</TR>
								<TR id="trDemiseFlags">
									<TD style="HEIGHT: 6px">Demise Indicator</TD>
									<TD style="HEIGHT: 6px" colSpan="3"><INPUT id="chkDemiseFlagHolder1" type="checkbox" runat="server">&nbsp;First 
										Holder <INPUT id="chkDemiseFlagHolder2" type="checkbox" runat="server">&nbsp;Second 
										Holder <INPUT id="chkDemiseFlagHolder3" type="checkbox" runat="server">&nbsp;Third 
										Holder
									</TD>
								</TR>
								<TR style="DISPLAY: none" id="trInstType">
									<TD style="HEIGHT: 6px">Instruction Type</TD>
									<TD style="HEIGHT: 6px" colSpan="2"><INPUT id="optInterDP" onclick="optNSDL_OnChange('NSDL');" value="Inter DP" CHECKED type="radio"
											name="InstCode" runat="server">&nbsp;Inter DP <INPUT id="optAcctTransfer" onclick="optNSDL_OnChange('NSDL');" value="Account Transfer"
											type="radio" name="InstCode" runat="server">&nbsp;Account Transfer</TD>
									<TD style="HEIGHT: 6px"></TD>
								</TR>
								<tr>
									<td>Target Depository</td>
									<td><INPUT id="optNSDL" onclick="optNSDL_OnChange('NSDL');" value="NSDL" CHECKED type="radio"
											name="optTargetDepository" runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSL" onclick="optNSDL_OnChange('CDSL');" value="CDSL" type="radio" name="optTargetDepository"
											runat="server"> CDSL</td>
									<td></td>
									<td></td>
								</tr>
								<tr id="trNSDLDP" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDPId" class="InputText" onchange="txtDpId_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchDPId" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtNSDLDPName" runat="server"></td>
								</tr>
								<TR id="trNSDLClient" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientId" class="InputText" onchange="txtTargetClientId_OnChange();"
											maxLength="8" width="137" height="20" name="txtTargetClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchTargetClient" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtNSDLClientName" runat="server"></TD>
								</TR>
								<tr id="trCDSLClient" runat="server">
									<td>CDSL Client Id</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtToClientId" class="InputText" maxLength="16"
											size="16" name="txtToClientId" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdnLastPage" size="1" type="hidden"
											name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdnCurrentPage" size="1" type="hidden"
											name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdnTotalPage" size="1" type="hidden"
											name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdntotpage" size="1" type="hidden"
											name="hdnUserId" runat="server"></td>
									<td></td>
									<td></td>
								</tr>
								<tr id="TransferReasonCode" runat="server">
									<td>Transfer Reason Code</td>
									<td style="HEIGHT: 21px"><SELECT id="ddlTransferReasonCode" name="ddlTransferReasonCode" runat="server">
											<option selected value="0">--Select--</option>
										</SELECT>
									</td>
									<td><input id="hdnTransferMode" type="hidden" runat="server"></td>
									<td></td>
								</tr>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT style="WIDTH: 507px; HEIGHT: 20px" id="txtRemarks" class="InputText" maxLength="20"
											width="202" size="77" height="20" name="txtRemarks" runat="server"></TD>
								</TR>
								<tr>
									<td style="HEIGHT: 27px">Reason &amp; Consideration</td>
									<td style="HEIGHT: 27px" colSpan="3"><INPUT style="WIDTH: 264px; HEIGHT: 20px" id="txtInstPurpose" class="InputText" maxLength="255"
											width="202" size="38" height="20" name="txtInstPurpose" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdInstPurposeHelp" class="InputButton" onclick="cmdSearchInstPurpose_Onclick();"
											name="cmd" runat="server" value="...">...</BUTTON>&nbsp;<INPUT style="WIDTH: 215px; HEIGHT: 20px" id="txtInstConsideration" class="InputText" maxLength="255"
											width="202" size="28" height="20" name="txtInstConsideration" runat="server"></td>
								</tr>
								<TR>
									<TD>Billable Flag</TD>
									<TD colSpan="3">
										<P><INPUT id="chkDPBillable" onclick="chkDPBillable_OnClick();" type="checkbox" runat="server">&nbsp;DP 
											Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkNSDLBillable" onclick="chkNSDLBillable_OnClick();" type="checkbox" name="Checkbox1"
												runat="server">&nbsp;Applicable For NSDL Bill 
											Waiver&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										</P>
									</TD>
								</TR>
								<tr vAlign="top">
									<td>Document Checklist</td>
									<td colSpan="3"><asp:checkboxlist id=ChklstDocumentRecieved runat="server" Height="32px" Width="488px" DataTextField="DOCUMENT_DESCRIPTION" DataValueField="DOCUMENT_ID" RepeatColumns="2" RepeatDirection="Horizontal" DataSource="<%# oDVRequiredDocuments %>">
										</asp:checkboxlist></td>
								</tr>
								<tr>
									<td colSpan="4" align="right"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdSetRejectionReason" class="inputButton"
											onclick="return cmdSetRejectionReason_onclick();" value="Set Reason" type="button" name="cmdSetRejectionReason"
											runat="server">&nbsp; <INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdCancel" class="inputButton" onclick="return CheckSelection('CANCEL');"
											value="Cancel" type="submit" name="cmdCancel" runat="server">&nbsp; <INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdReject" class="inputButton" onclick="return CheckSelection('REJECT');"
											value="Reject" type="submit" name="cmdReject" runat="server">&nbsp; <INPUT accessKey="L" style="WIDTH: 80px; HEIGHT: 20px" id="cmdRelease" class="inputbutton"
											onclick="return cmdRelease_OnClick();" value="Release" type="submit" name="cmdRelease" runat="server">&nbsp;
										<INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSave" class="InputButton"
											onclick="return ValidateInputForm();" value="Save" type="submit" name="cmdOnlySave"
											runat="server">&nbsp;<INPUT accessKey="F" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
											onclick="return ValidateInputForm();" value="Confirm" type="submit" name="cmdConfirm" runat="server">&nbsp;<BUTTON accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
											onclick="ClearDetails()" runat="server">Clear</BUTTON>&nbsp;<BUTTON accessKey="B" style="WIDTH: 80px; HEIGHT: 20px" id="cmdBack" class="InputButton"
											runat="server">Back</BUTTON></td>
								</tr>
							</table>
					<TR>
						<TD>
							<asp:button accessKey="{" style="DISPLAY: none" id="cmdFirst" designtimesp="32050" runat="server"
								CssClass="InputButton" Width="24px" Height="18px" Text="<<"></asp:button><asp:button accessKey="<" style="DISPLAY: none" id="CmdPrev" runat="server" Height="18px" Width="24px"
								CssClass="Inputbutton" Text="<" CausesValidation="False"></asp:button><asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>&nbsp;&nbsp;
							<asp:button accessKey=">" style="DISPLAY: none" id="cmdNext" runat="server" Height="18px" Width="26px"
								CssClass="Inputbutton" Text=">" CausesValidation="False"></asp:button>
							<asp:button accessKey="}" style="DISPLAY: none" id="cmdLast" designtimesp="32054" runat="server"
								CssClass="InputButton" Width="23px" Height="18px" Text=">>"></asp:button><asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
					</TR>
					<tr id="trXmlTransmissionSecurityDetails" runat="server">
						<td colSpan="4">
							<div style="WIDTH: 100%; HEIGHT: 200px; OVERFLOW: auto" id="divXmlTransmissionSecurityDtls"><asp:xml id="xmlTransmissionSecurityDetails" runat="server" TransformSource="css/TransmissionSecurityDetails.xslt"></asp:xml></div>
						</td>
					</tr>
					<TR id="trReleaseAllInstXML">
						<TD colSpan="4">
							<div style="WIDTH: 100%; HEIGHT: 132px; OVERFLOW: auto" id="divResultForReleaseAllInst"><asp:xml id="XmlReleaseAllInst" runat="server" TransformSource="css/ReleaseAllInstruction.xslt"></asp:xml></div>
						</TD>
					</TR>
				</TABLE>
				<table style="WIDTH: 928px; HEIGHT: 237px" width="928">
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
				</table>
				</TD></TR></TABLE></form>
		</DIV>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Messages</u></span>
		</div>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			id="divErrors" runat="server"></SPAN></div>
	</body>
</HTML>
