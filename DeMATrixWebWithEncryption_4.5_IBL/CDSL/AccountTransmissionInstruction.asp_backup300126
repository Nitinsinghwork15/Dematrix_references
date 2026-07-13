<%@ Page language="c#" Codebehind="AccountTransmissionInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AccountTransmissionInstruction" %>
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
		String.prototype.left = function(n) {
		   return this.substring(0, n);
		}
		String.prototype.right = function(n) {
			return this.substring(this.length-n, this.length);
		}
		String.prototype.padLeft = function(n,chr) {
			var str=new Array(n+1).join(chr);
			return str+this;
		}
		String.prototype.padRight = function(n,chr) {
			var str=new Array(n+1).join(chr);
			return this+str;
		}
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
		}
		function getSignatureClientId()
		{
			return document.all("txtSourceClientId").value;
		}
		
		function addhandlers(f)
		{
			var genericMask  = ",.[]!@#$%^&*_\\'{}<>?+=|-/\()"; 
		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			
				if (e.name == "txtSourceClientId" || e.name == "txtTargetClientId" ||
					e.name == "txtToClientId" || e.name == "txtSlipNo")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}				
				if (e.name == "txtSourceClientName" || e.name == "txtSecondHolderName" || 
                    e.name == "txtThirdHolderName" || e.name == "txtFourthHolderName" ||   // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
                    e.name == "txtFifthHolderName" ||
                    e.name == "txtSixthHolderName" ||
                    e.name == "txtSeventhHolderName" ||
                    e.name == "txtEighthHolderName" ||
                    e.name == "txtNinthHolderName" ||
                    e.name == "txtTenthHolderName" || e.name == "txtSlipSeries" )
				{
					e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"')") ;	
				}
				if(e.name == "txtDPId")
				{
					e.onkeypress = new Function ("eventHandler('CMBPID')");	
				}
				if ( e.name =="txtBusinessDate" || e.name =="txtExecutionDate")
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
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            document.all("txtFourthHolderName").value = "";
            document.all("txtFifthHolderName").value = "";
            document.all("txtSixthHolderName").value = "";
            document.all("txtSeventhHolderName").value = "";
            document.all("txtEighthHolderName").value = "";
            document.all("txtNinthHolderName").value = "";
            document.all("txtTenthHolderName").value = "";
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
			document.all("txtCDSLClientName").value = "";
			document.all("txtCDSLDPName").value = "";
			document.all("txtSlipSeries").value = "";
			document.all("txtSlipNo").value = "";
			document.all("txtTargetClientId").value = "";
			document.all("txtDPId").value = "IN";
			document.all("txtToClientId").value = "";					
			document.all("txtRemarks").value = "";
			document.all("ddlInstPurpose").value = "0"; 
			//document.all("txtInstConsideration").value = "";  					
			document.all("lstType").value	=	"0";
			document.all("chkAccountClosure").checked = false;
		/*	document.all("chkDemiseFlagHolder1").checked = false;
			document.all("chkDemiseFlagHolder2").checked = false;
            document.all("chkDemiseFlagHolder3").checked = false;
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            document.all("chkDemiseFlagHolder4").checked = false;
            document.all("chkDemiseFlagHolder5").checked = false;
            document.all("chkDemiseFlagHolder6").checked = false;
            document.all("chkDemiseFlagHolder7").checked = false;
            document.all("chkDemiseFlagHolder8").checked = false;
            document.all("chkDemiseFlagHolder9").checked = false;
            document.all("chkDemiseFlagHolder10").checked = false;  */
           // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("divErrors").innerHTML="";
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("trXmlTransmissionSecurityDetails").style.display="none";
			
			document.getElementById("chkDPBillable").checked = false;
			document.getElementById("chkCDSLBillable").checked = false;	
			document.getElementById("cmdFirst").style.display="none";	
			document.getElementById("CmdPrev").style.display="none";
			document.getElementById("cmdNext").style.display="none";
            document.getElementById("cmdLast").style.display = "none";
            document.getElementById("cmdSave").disabled = false;

            /*SiddheshG| 11Sept2025|CDSL Circular 552-543*/
            document.all("txtReceiptDateAct").value = "";
            document.all("txtDelayReasonAct").value = "";
           
            if (document.getElementById("cmdConfirm")!=null)
            document.getElementById("cmdConfirm").style.display = "none";
			//document.all("lblPageDetails").innerText = "";
			//document.all("lblTotalRecords").innerText = "";	
			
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
				document.all("chkCDSLBillable").checked = false;
			}			
		}
		
		function chkCDSLBillable_OnClick()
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
			document.all("txtSourceClientId").value		= retVal.ClientId.right(8);
			document.all("txtSourceClientName").value	= retVal.FirstHolderName;
		}
		// Search Target Client.
		function cmdSearchTargetClient_Onclick()
		{
			var HouseDPID = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;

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
				document.all("txtCDSLClientName").value=retVal.FirstHolderName;				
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
				document.all("txtCDSLDPName").value=retVal.DPName;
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
				document.all("txtCDSLClientName").value="";
				document.all("trCDSLClient").style.display = "none";
			}
			if(DPType == "CDSL")
			{
				document.all("trNSDLClient").style.display = "none";
				document.all("trNSDLDP").style.display = "none";
				document.all("trCDSLClient").style.display = "inline";
				document.all("txtDPId").value="";
				document.all("txtCDSLClientName").value="";
				document.all("txtCDSLDPName").value="";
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
		var DpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
	
		if(document.all("lstType").value == "0")
		{
			sErrors = sErrors +"<LI>" + "Select Transmission Type";
		}
		
		if(document.all("txtSlipNo").value.length==0)
			sErrors = sErrors +"<LI>" + "Invalid SlipNo";
					
		if(document.all("txtSourceClientId").value.length != 8 )
			sErrors = sErrors +"<LI>" + "Invalid Source Client Id";

        //SiddheshG|07102025|CDSL 543,552
            if (document.all("txtReceiptDateAct").value == "" || document.all("txtReceiptDateAct").value == "dd/mm/yyyy" || document.all("txtReceiptDateAct").value == "mm/dd/yyyy") {
            sErrors = sErrors + "<LI>" + "Receipt Date not specified";
            }

		if(document.all("optNSDL").checked == true)
		{
			TargetClientLen = document.all("txtTargetClientId").value.length;
			var sDpId=document.all("txtDPId").value;
			
			if(document.all("txtDPId").value.length != 8)
			{
				sErrors = sErrors +"<LI>" + "Invalid DP ID";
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
					
							
		
		var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS','CDSL') ;
		if(sMANDATORY_FIU_FIELDS == 'Y')
		{
			if(document.all("ddlInstPurpose").value ==0)
				sErrors = sErrors + "<LI>" + "Invalid Instruction Reason.";
				
			//var sReason = document.all("txtInstPurpose").value.trim().toUpperCase();
			
			/*if(IsConsiderationRequired(sReason))
			{
				if(document.all("txtInstConsideration").value.trim().length ==0)
					sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
			}*/			
		}			
		/*if(document.all("txtInstPurpose").value.length >255)
			sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Reason.";
		
		if(document.all("txtInstConsideration").value.length >255)
			sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Consideration.";*/
			
		var SourceClient = document.all("txtSourceClientId").value.trim();
		var SourceDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		
		var TargetClient = document.all("txtToClientId").value.trim().right(8);
		var TargetDpId = document.all("txtToClientId").value.trim().left(8);
				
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
					BusinessDate= window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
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

		//SetDemiseDetails();
		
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
				
					getClientSignature('',document.all("txtSourceDpId").value+document.all("txtSourceClientId").value);
			}
		}
		else
		{
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
		}
		
		EnableDisableControls();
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
              /*SiddheshG| 11Sept2025|CDSL Circular 552-543*/
            document.all("txtReceiptDateAct").readOnly = true;
            document.all("txtDelayReasonAct").readOnly = true;
		}
		else if(document.all("hdnRequestMode").value == "VIEW")
		{
			document.getElementById("lstType").disabled = true;
			document.getElementById("txtSlipSeries").readOnly = true;
			document.getElementById("txtSlipNo").readOnly = true;
			document.getElementById("txtExecutionDate").readOnly = true;
			document.getElementById("txtSourceClientId").readOnly = true;
            document.getElementById("txtDPId").readOnly = true;
             /*SiddheshG| 11Sept2025|CDSL Circular 552-543*/
            document.all("txtReceiptDateAct").disabled = true;
            document.all("txtDelayReasonAct").disabled = true;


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
			instCode="D";
		else
			instCode="M";
		
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
		var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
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
				
				if(document.all("hdnEntryBy").value.toUpperCase() == document.all("hdnSessionUserId").value.toUpperCase() )
				{
					alert("Maker checker can not be same.");
					return false;
				}
				return true;
			
			if(chkFlag == 0)
			{
				//alert("Select Instruction to Release");
				//return false;					
			}
		}			
		if(strMode == "CANCEL")
		{	
			if(document.all("hdnTransMode").value == "CDSL")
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
				//alert("Select Instruction to be Cancel");
				//return false;				
			}
			
				if(document.all("hdnRejectionCode").value == "")
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
			
		}	
		if(strMode == "REJECT")
		{	
			if(document.all("hdnTransMode").value == "CDSL")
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
				//alert("Select Instruction to be Reject");
				//return false;
			}
			
				if(document.all("hdnRejectionCode").value == "" || document.all("hdnRejectionCode").value==0)
				{
					alert("Set Instruction Rejection Reason.");
					return false;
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
		document.all("txtCDSLDPName").value="";
		GET_DECRIPTION_FOR_CODE('ACCTTRAN','DPNAME',document.all("txtDpId").value,'txtCDSLDPName,');
	}
	function txtTargetClientId_OnChange()
	{
		/*var HouseDPID = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
		
			if(document.all("txtDPId").value!= HouseDPID)
			{
				alert("Client Search is Allowed  only for House Dp ID");
				return;
			}*/
			
		document.all("txtCDSLClientName").value="";
		//GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',document.all("txtTargetClientId").value,'txtCDSLClientName,null,null');
		
	}

	function lstType_OnChanged()
    {
        /*
		if (document.getElementById("lstType").value == "AC")
			document.getElementById("chkAccountClosure").checked = true;
			
		if(document.getElementById("lstType").value == "TS")
		{
			document.getElementById("chkDemiseFlagHolder1").disabled = false;
			document.getElementById("chkDemiseFlagHolder2").disabled = false;
			document.getElementById("chkDemiseFlagHolder3").disabled = false;				
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            document.getElementById("chkDemiseFlagHolder4").disabled = false;
            document.getElementById("chkDemiseFlagHolder5").disabled = false;
            document.getElementById("chkDemiseFlagHolder6").disabled = false;
            document.getElementById("chkDemiseFlagHolder7").disabled = false;
            document.getElementById("chkDemiseFlagHolder8").disabled = false;
            document.getElementById("chkDemiseFlagHolder9").disabled = false;
            document.getElementById("chkDemiseFlagHolder10").disabled = false;
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
			SetDemiseDetails();
		}
		else
		{
			document.getElementById("chkDemiseFlagHolder1").disabled = true;
			document.getElementById("chkDemiseFlagHolder2").disabled = true;
			document.getElementById("chkDemiseFlagHolder3").disabled = true;
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            document.getElementById("chkDemiseFlagHolder4").disabled = true;
            document.getElementById("chkDemiseFlagHolder5").disabled = true;
            document.getElementById("chkDemiseFlagHolder6").disabled = true;
            document.getElementById("chkDemiseFlagHolder7").disabled = true;
            document.getElementById("chkDemiseFlagHolder8").disabled = true;
            document.getElementById("chkDemiseFlagHolder9").disabled = true;
            document.getElementById("chkDemiseFlagHolder10").disabled = true;
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
			
			document.getElementById("chkDemiseFlagHolder1").checked = false;
			document.getElementById("chkDemiseFlagHolder2").checked = false;
			document.getElementById("chkDemiseFlagHolder3").checked = false;
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            document.getElementById("chkDemiseFlagHolder4").disabled = false;
            document.getElementById("chkDemiseFlagHolder5").disabled = false;
            document.getElementById("chkDemiseFlagHolder6").disabled = false;
            document.getElementById("chkDemiseFlagHolder7").disabled = false;
            document.getElementById("chkDemiseFlagHolder8").disabled = false;
            document.getElementById("chkDemiseFlagHolder9").disabled = false;
            document.getElementById("chkDemiseFlagHolder10").disabled = false;
           // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
		}*/

        // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
        /*
            if (document.getElementById("lstType").value == "TS")          
                document.all("ddlInstPurpose").value = "8";

            if (document.getElementById("lstType").value == "TN")
                document.all("ddlInstPurpose").value = "9";

            if (document.getElementById("lstType").value == "TC")
                document.all("ddlInstPurpose").value = "10";
        */
         // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End

	}
	
	function ValidateDemiseDetails()
	{
		if(document.getElementById("lstType").value != "TS")
		{  /*
			if
			(
				document.getElementById("chkDemiseFlagHolder1").checked ||
				document.getElementById("chkDemiseFlagHolder2").checked || 
                document.getElementById("chkDemiseFlagHolder3").checked ||

                // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
                document.getElementById("chkDemiseFlagHolder4").checked ||
                document.getElementById("chkDemiseFlagHolder5").checked ||
                document.getElementById("chkDemiseFlagHolder6").checked ||
                document.getElementById("chkDemiseFlagHolder7").checked ||
                document.getElementById("chkDemiseFlagHolder8").checked ||
                document.getElementById("chkDemiseFlagHolder9").checked ||
                document.getElementById("chkDemiseFlagHolder10").checked 
                // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
			)
			return "Demise indicators are allowed only for option Transmission – To Survivor(s)(TS)"; */
		}
		else
		{
			if(document.getElementById("txtSlipNo").value.trim() == "")
				return "Enter slip no";
			
			if(document.getElementById("txtSourceClientId").value.trim() == "")
				return "Enter source client id";
			
			if(document.getElementById("txtExecutionDate").value.trim() == "")
				return "Enter execution date";

            /*
            if (document.getElementById("chkDemiseFlagHolder2").disabled && document.getElementById("chkDemiseFlagHolder3").disabled && document.getElementById("chkDemiseFlagHolder4").disabled && document.getElementById("chkDemiseFlagHolder5").disabled && document.getElementById("chkDemiseFlagHolder6").disabled && document.getElementById("chkDemiseFlagHolder7").disabled && document.getElementById("chkDemiseFlagHolder8").disabled && document.getElementById("chkDemiseFlagHolder9").disabled && document.getElementById("chkDemiseFlagHolder10").disabled)
				return "Second holder must be present to use option Transmission – To Survivor(s)(TS)";
			
            if (!document.getElementById("chkDemiseFlagHolder1").checked && !document.getElementById("chkDemiseFlagHolder2").checked && !document.getElementById("chkDemiseFlagHolder3").checked && !document.getElementById("chkDemiseFlagHolder4").checked && !document.getElementById("chkDemiseFlagHolder5").checked && !document.getElementById("chkDemiseFlagHolder6").checked && !document.getElementById("chkDemiseFlagHolder7").checked && !document.getElementById("chkDemiseFlagHolder8").checked && !document.getElementById("chkDemiseFlagHolder9").checked && !document.getElementById("chkDemiseFlagHolder10").checked)
				return "At least one demise indicator should be selected to use option Transmission – To Survivor(s)(TS)";

			if(
			((!document.getElementById("chkDemiseFlagHolder1").disabled && document.getElementById("chkDemiseFlagHolder1").checked) || document.getElementById("chkDemiseFlagHolder1").disabled) &&
			((!document.getElementById("chkDemiseFlagHolder2").disabled && document.getElementById("chkDemiseFlagHolder2").checked) || document.getElementById("chkDemiseFlagHolder2").disabled) &&
			((!document.getElementById("chkDemiseFlagHolder3").disabled && document.getElementById("chkDemiseFlagHolder3").checked) || document.getElementById("chkDemiseFlagHolder3").disabled) &&

             // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            ((!document.getElementById("chkDemiseFlagHolder4").disabled && document.getElementById("chkDemiseFlagHolder4").checked) || document.getElementById("chkDemiseFlagHolder4").disabled)&&
            ((!document.getElementById("chkDemiseFlagHolder5").disabled && document.getElementById("chkDemiseFlagHolder5").checked) || document.getElementById("chkDemiseFlagHolder5").disabled)&&
            ((!document.getElementById("chkDemiseFlagHolder6").disabled && document.getElementById("chkDemiseFlagHolder6").checked) || document.getElementById("chkDemiseFlagHolder6").disabled)&&
            ((!document.getElementById("chkDemiseFlagHolder7").disabled && document.getElementById("chkDemiseFlagHolder7").checked) || document.getElementById("chkDemiseFlagHolder7").disabled)&&
            ((!document.getElementById("chkDemiseFlagHolder8").disabled && document.getElementById("chkDemiseFlagHolder8").checked) || document.getElementById("chkDemiseFlagHolder8").disabled)&&
                ((!document.getElementById("chkDemiseFlagHolder9").disabled && document.getElementById("chkDemiseFlagHolder9").checked) || document.getElementById("chkDemiseFlagHolder9").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder10").disabled && document.getElementById("chkDemiseFlagHolder10").checked) || document.getElementById("chkDemiseFlagHolder10").disabled)
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
            )
				return "If all account holders are demised then use Transmission - To Nominee(TN) option";  */
		}
				
		return "Success";
	}

            /*
	function SetDemiseDetails()
	{
		if(document.getElementById("lstType").value == "TS")
		{
			document.getElementById("chkDemiseFlagHolder1").Checked = false;
			document.getElementById("chkDemiseFlagHolder2").Checked = false;
            document.getElementById("chkDemiseFlagHolder3").Checked = false;

            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            document.getElementById("chkDemiseFlagHolder4").Checked = false;
            document.getElementById("chkDemiseFlagHolder5").Checked = false;
            document.getElementById("chkDemiseFlagHolder6").Checked = false;
            document.getElementById("chkDemiseFlagHolder7").Checked = false;
            document.getElementById("chkDemiseFlagHolder8").Checked = false;
            document.getElementById("chkDemiseFlagHolder9").Checked = false;
            document.getElementById("chkDemiseFlagHolder10").Checked = false;
           // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End

			
			if(document.getElementById("hdnRequestMode").value.trim() == "VIEW")
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = true;
				document.getElementById("chkDemiseFlagHolder2").disabled = true;
                document.getElementById("chkDemiseFlagHolder3").disabled = true;

                // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
                document.getElementById("chkDemiseFlagHolder4").disabled = true;
                document.getElementById("chkDemiseFlagHolder5").disabled = true;
                document.getElementById("chkDemiseFlagHolder6").disabled = true;
                document.getElementById("chkDemiseFlagHolder7").disabled = true;
                document.getElementById("chkDemiseFlagHolder8").disabled = true;
                document.getElementById("chkDemiseFlagHolder9").disabled = true;
                document.getElementById("chkDemiseFlagHolder10").disabled = true;
                // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
			}
			else
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = (document.getElementById("txtSourceClientName").value.trim() == "");
				document.getElementById("chkDemiseFlagHolder2").disabled = (document.getElementById("txtSecondHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder3").disabled = (document.getElementById("txtThirdHolderName").value.trim() == "");

                // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
                document.getElementById("chkDemiseFlagHolder4").disabled = (document.getElementById("txtFourthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder5").disabled = (document.getElementById("txtFifthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder6").disabled = (document.getElementById("txtSixthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder7").disabled = (document.getElementById("txtSeventhHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder8").disabled = (document.getElementById("txtEighthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder9").disabled = (document.getElementById("txtNinthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder10").disabled = (document.getElementById("txtTenthHolderName").value.trim() == "");
                // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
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

            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            if (document.getElementById("chkDemiseFlagHolder4").disabled)
                document.getElementById("hdnDemiseFlagHolder4").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder4").checked)
                document.getElementById("hdnDemiseFlagHolder4").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder4").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder5").disabled)
                document.getElementById("hdnDemiseFlagHolder5").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder5").checked)
                document.getElementById("hdnDemiseFlagHolder5").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder5").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder6").disabled)
                document.getElementById("hdnDemiseFlagHolder6").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder6").checked)
                document.getElementById("hdnDemiseFlagHolder6").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder6").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder7").disabled)
                document.getElementById("hdnDemiseFlagHolder7").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder7").checked)
                document.getElementById("hdnDemiseFlagHolder7").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder7").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder8").disabled)
                document.getElementById("hdnDemiseFlagHolder8").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder8").checked)
                document.getElementById("hdnDemiseFlagHolder8").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder8").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder9").disabled)
                document.getElementById("hdnDemiseFlagHolder9").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder9").checked)
                document.getElementById("hdnDemiseFlagHolder9").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder9").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder10").disabled)
                document.getElementById("hdnDemiseFlagHolder10").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder10").checked)
                document.getElementById("hdnDemiseFlagHolder10").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder10").value = 'N';
          // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
		}
		else
		{
			document.getElementById("hdnDemiseFlagHolder1").value = ' ';
			document.getElementById("hdnDemiseFlagHolder2").value = ' ';
            document.getElementById("hdnDemiseFlagHolder3").value = ' ';

            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start
            document.getElementById("hdnDemiseFlagHolder4").value = ' ';
            document.getElementById("hdnDemiseFlagHolder5").value = ' ';
            document.getElementById("hdnDemiseFlagHolder6").value = ' ';
            document.getElementById("hdnDemiseFlagHolder7").value = ' ';
            document.getElementById("hdnDemiseFlagHolder8").value = ' ';
            document.getElementById("hdnDemiseFlagHolder9").value = ' ';
            document.getElementById("hdnDemiseFlagHolder10").value = ' ';
            // Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End
		}
	}
	*/
	function txtSourceClientId_OnChange()
	{
		if(document.getElementById("txtSourceClientId").value!="" && document.getElementById("txtSourceClientId").value.length<8)
		document.getElementById("txtSourceClientId").value=document.getElementById("txtSourceClientId").value.padLeft(8-document.getElementById("txtSourceClientId").value.length,'0');
		else if(document.getElementById("txtSourceClientId").value.length==16)
		{
			document.getElementById("txtSourceDpId").value=document.getElementById("txtSourceClientId").value.left(8);
			document.getElementById("txtSourceClientId").value=document.getElementById("txtSourceClientId").value.right(8);
		}
		
		
		ClearDescription('txtSourceClientName');
            GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'HOLDER', document.getElementById('txtSourceClientId').value,'txtSourceClientName,txtSecondHolderName,txtThirdHolderName,txtFourthHolderName,txtFifthHolderName,txtSixthHolderName,txtSeventhHolderName,txtEighthHolderName,txtNinthHolderName,txtTenthHolderName');
		//SetDemiseDetails();
	}

	function BodyOnLoad()
	{		
		InitializeMenuArea();
		addhandlers(document.all);
		txtSourceClientId_OnChange();	
		BodyOnLaod();		
		lstType_OnChanged();
		document.getElementById("txtSourceDPId").value=window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
	}
		</script>
</HEAD>
	<body onload="BodyOnLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 40px">
			<form id="AccountTransmissionInstruction" method="post" runat="server">
				<TABLE id="MainPanel" border="0" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px">Account Transfer Cum Transmission</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Height="8px" ForeColor="Red" WIDTH="392px"></asp:label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 760px">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="90%">
								<TR>
									<TD>Type</TD>
									<TD width="30%"><SELECT style="WIDTH: 213px" id="lstType" onchange="lstType_OnChanged()" name="lstType"
											runat="server">
											<OPTION value="0">--Select Type---</OPTION>
											<OPTION value="AC">Transmission– Account Transfer(AC)</OPTION>
											<OPTION value="TS">Transmission– To Survivor(s)(TS)</OPTION>
											<OPTION value="TN">Transmission– To Nominee(TN)</OPTION>
											<OPTION value="TC">Transmission– Court Order/Legal Heir(s)TC)</OPTION>
										</SELECT></TD>
									<TD width="15%">Business Date</TD>
									<TD align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtBusinessDate" class="InputText" tabIndex="-1"
											readOnly maxLength="10" size="8" name="txtBusinessDate" runat="server"></TD>
								</TR>
								<tr>
									<td>Slip No</td>
									<td><INPUT style="WIDTH: 46px; HEIGHT: 20px" id="txtSlipSeries" class="InputText" maxLength="8"
											size="4" name="txtSlipNo" runat="server"><INPUT style="WIDTH: 91px; HEIGHT: 20px" id="txtSlipNo" class="InputText" onchange="GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',document.all('txtSourceClientId').value,'txtSourceClientName,txtSecondHolderName,txtThirdHolderName,txtFourthHolderName,txtFifthHolderName,txtSixthHolderName,txtSeventhHolderName,txtEighthHolderName,txtNinthHolderName,txtTenthHolderName');"
											maxLength="16" size="11" name="Text1" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSlipSearch" class="InputButton" onclick="cmdSearchInwardSlips_onclick();"
											runat="server" value="Save">...</BUTTON></td>
									<td>Execution Date</td>
									<td align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtExecutionDate" class="InputText" value="dd/mm/yyyy"
											maxLength="10" width="96" size="8" height="20" name="txtExecutionDate" runat="server"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 28px">Client Id</td>
									<td style="HEIGHT: 28px"><INPUT style="WIDTH: 60px; HEIGHT: 20px" id="txtSourceDpId" class="InputText" maxLength="8"
											width="137" height="20" name="txtSourceDpId" runat="server" readonly><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtSourceClientId" class="InputText" onchange="txtSourceClientId_OnChange();"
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
											name="hdnDemiseFlagHolder3" runat="server">
                                            <!-- Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start -->
                                             <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder4" value=" " size="1" type="hidden"
                                                     name="hdnDemiseFlagHolder4" runat="server">
                                             <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder5" value=" " size="1" type="hidden"
                                                     name="hdnDemiseFlagHolder5" runat="server">
                                             <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder6" value=" " size="1" type="hidden"
                                                     name="hdnDemiseFlagHolder6" runat="server">
                                             <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder7" value=" " size="1" type="hidden"
                                                     name="hdnDemiseFlagHolder7" runat="server">
                                             <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder8" value=" " size="1" type="hidden"
                                                     name="hdnDemiseFlagHolder8" runat="server">
                                             <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder9" value=" " size="1" type="hidden"
                                                     name="hdnDemiseFlagHolder9" runat="server">
                                             <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder10" value=" " size="1" type="hidden"
                                                     name="hdnDemiseFlagHolder10" runat="server">
                                             <!-- Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End -->

									</td>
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
                                    <!-- Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR Start -->
                                   <tr>
                                       <td></td>
                                       <td></td>
                                       <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtFourthHolderName" class="InputText" tabIndex="-1"
                                                               readOnly width="271" size="44" height="20" name="txtFourthHolderName" runat="server"></td>
                                   </tr>
                                   
                                   <tr>
                                       <td></td>
                                       <td></td>
                                       <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtFifthHolderName" class="InputText" tabIndex="-1"
                                                               readOnly width="271" size="44" height="20" name="txtFifthHolderName" runat="server"></td>
                                   </tr>
                                   
                                   <tr>
                                       <td></td>
                                       <td></td>
                                       <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSixthHolderName" class="InputText" tabIndex="-1"
                                                               readOnly width="271" size="44" height="20" name="txtSixthHolderName" runat="server"></td>
                                   </tr>
                                   
                                   <tr>
                                       <td></td>
                                       <td></td>
                                       <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSeventhHolderName" class="InputText" tabIndex="-1"
                                                               readOnly width="271" size="44" height="20" name="txtSeventhHolderName" runat="server"></td>
                                   </tr>
                                   
                                   <tr>
                                       <td></td>
                                       <td></td>
                                       <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtEighthHolderName" class="InputText" tabIndex="-1"
                                                               readOnly width="271" size="44" height="20" name="txtEighthHolderName" runat="server"></td>
                                   </tr>
                                   
                                   <tr>
                                       <td></td>
                                       <td></td>
                                       <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNinthHolderName" class="InputText" tabIndex="-1"
                                                               readOnly width="271" size="44" height="20" name="txtNinthHolderName" runat="server"></td>
                                   </tr>
                                   
                                   <tr>
                                       <td></td>
                                       <td></td>
                                       <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtTenthHolderName" class="InputText" tabIndex="-1"
                                                               readOnly width="271" size="44" height="20" name="txtTenthHolderName" runat="server"></td>
                                   </tr>
                                   <!-- Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End -->
								</tr>
								<TR id="trAccountClosuer">
									<TD style="HEIGHT: 6px">Initiate Account Closure</TD>
									<TD style="HEIGHT: 6px" colSpan="3"><INPUT id="chkAccountClosure" onclick="chkAccountClosure_Ojnclick ()" type="checkbox" name="chkAccountClosure"
											runat="server"> &nbsp;
									</TD>
								</TR>
							<!--	<TR id="trDemiseFlags">
									<TD style="HEIGHT: 6px">Demise Indicator</TD>
									<TD style="HEIGHT: 6px" colSpan="3"><INPUT id="chkDemiseFlagHolder1" type="checkbox" runat="server">&nbsp;First 
										Holder <INPUT id="chkDemiseFlagHolder2" type="checkbox" runat="server">&nbsp;Second 
										Holder <INPUT id="chkDemiseFlagHolder3" type="checkbox" runat="server">&nbsp;Third 
										Holder <INPUT id="chkDemiseFlagHolder4" type="checkbox" runat="server">&nbsp;Fourth 
                                        Holder <INPUT id="chkDemiseFlagHolder5" type="checkbox" runat="server">&nbsp;Fifth 
                                        Holder <INPUT id="chkDemiseFlagHolder6" type="checkbox" runat="server">&nbsp;Sixth 
                                        Holder <INPUT id="chkDemiseFlagHolder7" type="checkbox" runat="server">&nbsp;Seventh 
                                        Holder <INPUT id="chkDemiseFlagHolder8" type="checkbox" runat="server">&nbsp;Eighth 
                                        Holder <INPUT id="chkDemiseFlagHolder9" type="checkbox" runat="server">&nbsp;Ninth 
                                        Holder <INPUT id="chkDemiseFlagHolder10" type="checkbox" runat="server">&nbsp;Tenth 
                                        Holder
									</TD>
								</TR> -->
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
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDPId" class="InputText" onchange=""
											value="IN" maxLength="8" width="137" height="20" name="txtDPId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px;display:none;" id="cmdSearchDPId" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px;display:none;" id="txtCDSLDPName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtCDSLDPName" runat="server"></td>
								</tr>
								<TR id="trNSDLClient" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientId" class="InputText" onchange="txtTargetClientId_OnChange();"
											maxLength="8" width="137" height="20" name="txtTargetClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px" id="cmdSearchTargetClient" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px;display:none;" id="txtCDSLClientName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtCDSLClientName" runat="server"></TD>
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
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT style="WIDTH: 507px; HEIGHT: 20px" id="txtRemarks" class="InputText" maxLength="20"
											width="202" size="77" height="20" name="txtRemarks" runat="server"></TD>
								</TR>
								<tr>
									<td style="HEIGHT: 27px">Transfer Reason</td>
									<td style="HEIGHT: 27px" colSpan="3"><select style="WIDTH: 300px; HEIGHT: 20px" id="ddlInstPurpose" class="InputText" 
											 name="ddlInstPurpose" runat="server"></select>
										<!--&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdInstPurposeHelp" class="InputButton" onclick="cmdSearchInstPurpose_Onclick();"
											name="cmd" runat="server" value="...">...</BUTTON>&nbsp;<INPUT style="WIDTH: 215px; HEIGHT: 20px" id="txtInstConsideration" class="InputText" maxLength="255"
											width="202" size="28" height="20" name="txtInstConsideration" runat="server">-->
									</td>
								</tr>
								<TR>
									<TD>Billable Flag</TD>
									<TD colSpan="3">
										<P><INPUT id="chkDPBillable" onclick="chkDPBillable_OnClick();" type="checkbox" runat="server">&nbsp;DP 
											Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkCDSLBillable" onclick="chkCDSLBillable_OnClick();" type="checkbox" name="Checkbox1"
												runat="server"> &nbsp;Applicable For&nbsp;CDSL Bill 
											Waiver&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										</P>
									</TD>
								</TR>
								<tr vAlign="top">
									<td>Document Checklist</td>
									<td colSpan="3"><asp:checkboxlist id=ChklstDocumentRecieved runat="server" Width="488px" Height="32px" DataSource="<%# oDVRequiredDocuments %>" RepeatDirection="Horizontal" RepeatColumns="2" DataValueField="DOCUMENT_ID" DataTextField="DOCUMENT_DESCRIPTION">
										</asp:checkboxlist></td>
								</tr>

                                
                                                                  <!-- SiddheshG. | 09092025 | CDSL Nominee Circular start-->
                                <tr>
																<td >Receipt Date</td>
																	<td colspan=3><input class="InputText" id="txtReceiptDateAct" style="WIDTH: 99px; HEIGHT: 19px" onkeydown="date_onkeydown()" 
																		maxLength="10" size="8" name="txtReceiptDateAct" runat="server" Value="dd/mm/yyyy"><FONT color="red">*</FONT></td>
																</tr>

                                                                <tr>
																	<td width="15%">
																		Reason For Delay
																	</td>
																	<td colspan="3">
																		<input class="InputText" id="txtDelayReasonAct" style="WIDTH: 408px; HEIGHT: 20px" maxlength="100"
																			size="62" name="txtDelayReasonAct" runat="server">
																	</td>
																</tr>


                                                              <!-- SiddheshG. | 09092025 | CDSL Nominee Circular End-->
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
											runat="server">Back</BUTTON>
									</td>
								</tr>
							</table>
					<TR>
						<TD>
<asp:button accessKey={ style="DISPLAY: none" id=cmdFirst designtimesp="32050" runat="server" Height="18px" Width="24px" CssClass="InputButton" Text="<<"></asp:button><asp:button accessKey="<" style="DISPLAY: none" id="CmdPrev" runat="server" CssClass="Inputbutton"
								Width="24px" Height="18px" Text="<" CausesValidation="False"></asp:button><asp:label id="lblPageDetails" Visible=false runat="server" Width="144px"></asp:label>&nbsp;&nbsp;
							<asp:button accessKey=">" style="DISPLAY: none" id="cmdNext" runat="server" CssClass="Inputbutton"
								Width="26px" Height="18px" Text=">" CausesValidation="False"></asp:button>
<asp:button accessKey=} style="DISPLAY: none" id=cmdLast designtimesp="32054" runat="server" Height="18px" Width="23px" CssClass="InputButton" Text=">>"></asp:button><asp:label id="lblTotalRecords" Visible=false runat="server" Width="144px"></asp:label></TD>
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
				</table></TD></TR></TABLE></form>
		</DIV>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Messages</u></span>
		</div>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			id="divErrors" runat="server"></SPAN></div>
	</body>
</HTML>
