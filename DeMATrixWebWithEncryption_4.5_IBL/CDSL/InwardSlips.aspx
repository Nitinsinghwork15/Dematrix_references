<%@ Page language="c#" Codebehind="InwardSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.InwardSlips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlips</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function getScannedSlipInputs()
		{
			var instCode;
			instCode = document.all("ddlInstCode").value;
			var retStr = instCode + '~' + document.all("txtSeries").value  + '~' + document.all("txtSlipNo").value + '~~'  + "CDSL";
			return retStr;
		}

		function optSrchPOA_Click()
		{
			if(document.all("optSrchPOA").checked==true)
			{
				document.all("txtClientDPID").style.display="None";
				document.all("txtSearchClientId").maxLength=6;
				document.all("txtSearchClientId").value="";
				//document.all("txtSearchClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
			}
		}
		
		function ensbleRejReason()
		{
		 var isCounterRejection=document.all("isCounterRejection");
		 if (isCounterRejection.checked)
		 {
			document.all("lblRejReason").disabled=false;
			document.all("TxtRejCode").disabled=false;
		    document.all("cmdSetRejectionReason").disabled=false;

		 }
		 else
		 {
		    document.all("lblRejReason").disabled=true;
			document.all("TxtRejCode").disabled=true;
			document.all("TxtRejCode").value="";
		    document.all("cmdSetRejectionReason").disabled=true;

		 }
		}
		function cmdSetRejectionReason_onclick()
		{
			var instCode ;			
			instCode= document.all("ddlInstCode").value.trim(); 					
			if (instCode!=null && instCode!="")
				document.all("hdnInstCode").value=instCode;	
			else
				instCode= document.all("hdnInstCode").value; 			
			var oArg = new Object();
			var rejReasonCode=document.all("TxtRejCode").value;
			if (instCode!=null && instCode!="")
				oArg.rejReasonCode  = rejReasonCode ;
			else
				oArg.rejReasonCode  = null;				
			oArg.InstructionCode  = instCode;
			var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
			if(retVal == null)
			{
				if(document.all("hdnInstCode").length!=0)
					document.all("hdnInstCode").value ="0";
				return;
			}
			else 
			{	
				document.all("TxtRejCode").value = retVal;												
				return ;
			}
			
			
			
					
			
			
		} 
		
		function optSrchClient_Click()
		{
			
			if(document.all("optSrchClient").checked==true)
			{
				document.all("txtClientDPID").style.display="inline";
				document.all("txtSearchClientId").maxLength=8;
				document.all("txtSearchClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
				//document.all("txtSearchClientId").value="";
			}
			
			/*document.all("txtClientId").maxLength=8;
			document.all("txtClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
			*/
		}
		
		function optPOA_Click()
		{
			if(document.all("optPOA").checked==true)
			{
				document.all("txtDpId").style.display="None";
				document.all("txtClientId").maxLength=6;
				document.all("txtClientId").value="";
				//document.all("txtClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
			}
		}
		
		function getSignatureClientId()
		{
			if(document.all("txtClientId").value=="")
			{
				return "";	
			}
			return document.all("txtClientDpId").value + document.all("txtClientId").value;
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
			}catch(ex){}
		}
		
		function getPOASignature(AcctId,ClientId)
		{
		if(AcctId=='' && ClientId=='')
		{
		alert('Either account id or client id is missing');
		return ;
		}
			document.all("frmPOASignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
		}
		
		function optClient_Click()
		{
			
			if(document.all("optClient").checked==true)
			{
				document.all("txtDpId").style.display="inline";
				document.all("txtClientId").maxLength=8;
				//document.all("txtClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
				
				//document.all("txtClientId").value="";
				
			}
			
			/*document.all("txtClientId").maxLength=8;
			document.all("txtClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
			*/
		}
		function getInstMinDeadLineDate(mInstCode)
		{
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XmlDeadLines.xml))
			{		
			var Err = "XML string incorrect";
			alert(Err);		
			}
			else
			{
				var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
				var nodes = objTypesXMLDOM.getElementsByTagName("DEADLINE");						
				for(var i=0 ; i < nodes.length ; i++)
				{	
				var instCode = nodes.item(i).attributes.item(0).text ;
				var DeadLineDays = nodes.item(i).attributes.item(1).text;
				var DeadLineDate = nodes.item(i).attributes.item(2).text;
				if(instCode == mInstCode)
					{ 
						if(DeadLineDate == "")
							return businessdate;
						else
							return(DeadLineDate);
					}
				}
				return businessdate;
			}
		}
		function cmdSearchClientz_OnClick()
		{ 
			var retVal; 
			if(document.all("optClient").checked==true)
			{
				
				var oArg = new Object();
				//oArg.AcctType="ALL";
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if (retVal != null)
				{
					document.all("txtClientId").value=retVal.ClientId.substring(8,16);
					//document.all("txtClientName").value=retVal.FirstHolderName;
					
				}
			}
			if(document.all("optPOA").checked==true)
			{
				/*var URL="../cdsl/POAHelpList.aspx?MODE=Show";
				var retVal =window.showModalDialog(URL);
				if (retVal != null)
				{				
					document.getElementById("txtClientId").value =retVal.SchemeCode;
				}
				*/
				
				var retVal; 
				retVal = window.showModalDialog("FramePOAHelpList.htm"); 
				if(retVal == null)
					{
						return;
					}	 
				document.all("txtClientId").value=retVal.SchemeCode;
			}
		 return;
		}
		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			if(document.all("optSrchClient").checked==true)
			{
				var oArg = new Object();
				//oArg.AcctType="ALL";
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if (retVal != null)
				{
					document.all("txtSearchClientId").value=retVal.ClientId.substring(8,16);
					//document.all("txtClientName").value=retVal.FirstHolderName;
					
				}
			}
			if(document.all("optSrchPOA").checked==true)
			{
				/*var URL="../cdsl/POAHelpList.aspx?MODE=Show";
				var retVal =window.showModalDialog(URL);
				if (retVal != null)
				{				
					document.getElementById("txtSearchClientId").value =retVal.SchemeCode;
				}
				*/
				var retVal; 
				retVal = window.showModalDialog("FramePOAHelpList.htm"); 
				if(retVal == null)
					{
						return;
					}	 
				document.all("txtSearchClientId").value=retVal.SchemeCode;
			}
			return;
		}
		function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			document.all("txtLocationName").value=retVal.LocationName; 
			}
			
			
 
        }
        
		function getInstMaxDeadLineDate(mInstCode)
		{
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XmlDeadLines.xml))
			{		
			var Err = "XML string incorrect";
			alert(Err);		
			}
			else
			{
				var businessdate = window.parent.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
				
				
				var nodes = objTypesXMLDOM.getElementsByTagName("DEADLINE");
				
				for(var i=0 ; i < nodes.length ; i++)
				{	
				var instCode = nodes.item(i).attributes.item(0).text ;
				var DeadLineDays = nodes.item(i).attributes.item(1).text;
				var DeadLineDate = nodes.item(i).attributes.item(3).text;
					if(instCode == mInstCode)
					{ 
						if(DeadLineDate == "")
							return 0;
						else
							return(DeadLineDate);
					}
				}
				
				return businessdate;
			}
		}
		function SetControlFocus(ctrl)
		{
		if(trim(document.all(ctrl.id).value).length==0)
			document.all(ctrl.id).value="";
		}
		
		function SetBlankValue(ctrl) 
		{
		var txt =document.all(ctrl.id).value;
		
		if(trim(txt).length==0)
			document.all(ctrl.id).value="         ";
		}
		
		function body_onload()
		{
			ensbleRejReason();
			//var flag = true;
			//flag = isLocationHeadOffice();
			
			
			if(isLocationHeadOffice())
			{
			
				//changes done to set received at HO check box as default unchecked for delivery instructions
				if(window.parent.frames("Header").document.all("lblCDSLDpId").innerText=='13029500')
				{
					document.all("chkRcvdAtHo").checked = false;
					document.all("lstInstRcptMode").selectedIndex=2;
					lstInstRcptMode_onchange();
				}
				else
				{
					document.all("cmdRcvdAtHo").style.display = "inline";
					document.all("chkRcvdAtHo").checked = "checked";
					document.all("cmdRcvdAtHo").style.display = "inline";
					document.all("lblRcvdAtHo").style.display = "inline";
				}
				
			}
			else
			{
				document.all("cmdRcvdAtHo").style.display = "none";
				document.all("chkRcvdAtHo").disabled= true;
				document.all("lblRcvdAtHo").disabled= true;
				document.all("chkRcvdAtHo").checked = false;
				//document.all("lblRcvdAtHo").style.display = "none";
				
			}
		
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			if(document.all("hdnBusinessDate").value != "")
			{
				document.all("hdnBusinessDate").value =businessdate
			}
			
			
			
			document.all("txtReceivedOn").value =  businessdate  + ' ' + document.all("txtReceivedOn").value;
			
			if(document.all("hdnBusinessDate").value != "")
			{
				document.all("txtExecutionDate").value =  document.all("hdnBusinessDate").value ; 
			}
			//alert(document.all("hdnBusinessDate").value);
			// alert("in body_load txtReceivedOn :"+document.all("txtReceivedOn").value);
			SetInstCount();
			var txtSeries = document.all("txtSeries");
			var txtRecievedOnFrom = document.all("txtRecievedOnFrom");
			var txtRecievedOnTo = document.all("txtRecievedOnTo");
			txtSeries.focus();  
			optClient_Click();
			optPOA_Click();
			optSrchClient_Click();
			optSrchPOA_Click(); 
		}
	
	function cmdSearchInwardSlips_onclick() 
	{
	 var retVal;
	retVal = window.showModalDialog("../CDSL/FrameInwardSlipsHelpList.htm"); 
	if(retVal != null)
	{
	
	}
	
	}

	function chkInstCount()
	{
		var instcode = document.all("ddlInstCode").value;
		
		if(instcode == "A" || instcode =="B" || instcode =="W")
		{
		 document.all("txtInstCount").value = "01";	
		 event.keyCode = 0;
		}
	}
	
	function SetInstCount()
	{
		var instcode = document.all("ddlInstCode").value;
		document.all("hdnInstCode").value = instcode;
		var ExecDate = getInstMinDeadLineDate(instcode);
		if(instcode =="W")
		{
		 document.all("txtInstCount").value = "01";		
		 document.all("txtExecutionDate").value='dd/mm/yyyy';
		 document.all("txtInstCount").readOnly =true;
		 document.all("txtExecutionDate").disabled = true;
		}
		else
		{			
			document.all("txtInstCount").readOnly =false;
			var bSetBizDateAsDefExecDate= "";
			bSetBizDateAsDefExecDate = getKeyValueSetting('SETBIZDATEASDEFUALTEXECDATE','CDSL') ;
			if(bSetBizDateAsDefExecDate == "TRUE")
			{
				if(document.all("txtExecutionDate").value=="dd/mm/yyyy")
					document.all("txtExecutionDate").value=ExecDate ;
			}
			else
			{
				document.all("txtExecutionDate").value ="dd/mm/yyyy";
			}
			document.all("txtExecutionDate").disabled = false;
		}
		if(instcode == "N" || instcode == "P" || instcode == "A" || instcode == "B")
		{
			document.all("txtExecutionDate").value='dd/mm/yyyy';
			document.all("txtExecutionDate").disabled = true;
		}
		if(instcode == "A")
		{
			//document.all("lstInstRcptMode").readOnly =true;
			document.all("lstInstRcptMode").disabled =true;
		}
		else
		{
			document.all("lstInstRcptMode").disabled =false;
		}	
		
		//Code Changes to set received at HO box as default checked.
			if(window.parent.frames("Header").document.all("lblCDSLDpId").innerText=='13029500')
			{
				if(instcode == "A" || instcode =="B" || instcode =="W")
				{
					if(isLocationHeadOffice())
					{
						document.all("chkRcvdAtHo").checked = true;
					}
				}
				else
				{
					document.all("chkRcvdAtHo").checked = false;
				}
			}
	}
	function validateEntry(cmdFlag) 
	{	
	var sErrors="";
	if(document.all("lstInstRcptMode").value=="5")
	{
		sErrors =  sErrors + "Receipt Mode(By Electronic) is not allowed.";
	}
	if (document.all("isCounterRejection").checked==true && document.all("TxtRejCode").value=="")
	{
		sErrors =  sErrors + "Please select reason to reject.";
	}
	var BusinessDate = window.parent.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
	var futureRecdOnErrFlag =0;
	var ExecDtErrFlag =0;
	
	
	if(trim(document.all("txtSlipNo").value) == "" && document.all("txtInstType").value.toUpperCase() != "GENERAL")
	 		sErrors =  sErrors + "Missing Slip No";
	
	if(document.all("ddlInstCode").value == "" && document.all("txtInstType").value.toUpperCase() == "GENERAL")
	 		sErrors =  sErrors + "Missing Inst Type";
	 
	 if(
		document.all("txtSlipNo").value == "" &&
		document.all("txtInstType").value.toUpperCase() == "GENERAL" &&
		document.all("ddlInstCode").value != "A" && document.all("ddlInstCode").value != "B"
		)
	 		sErrors =  sErrors + "Missing Slip No. Only Demat and Remat instruction types are allowed to update for General slip when slip number is not present.";
	
	 if(document.all("optClient").checked)
		{	 		 
			if(trim(document.all("txtClientId").value)=="")
	 			 sErrors =  sErrors + "\nMissing Client Id";
	 	}
		if(document.all("optPOA").checked)
		{	 		 
			if(trim(document.all("txtClientId").value)=="")
	 			 sErrors =  sErrors + "\nMissing POA Id";
	 	}
	 	
	var InstCount =  document.all("txtInstCount").value;		
		if(InstCount=='')
			 sErrors =  sErrors + "\n" + "Missing Instruction Count";
			 
	 
	 var RecdDate = document.all("txtReceivedOn").value.substring(0,10);			 
	 	if(document.all("txtReceivedOn").value == "")
	 	{
	 		 sErrors = sErrors + "\n"  + "Invalid Received on Date";
	 		 futureRecdOnErrFlag =1;
	 	}
	 	else if(!isDate(RecdDate,"dd/MM/yyyy"))
		{
			 sErrors = sErrors + "\n"  + "Invalid Received on Date";
			 futureRecdOnErrFlag =1;
		}
	 	else
	 	{
 			if(!compareDates(RecdDate,BusinessDate))
 			{
 			sErrors = sErrors + "\n"  + "Invalid Received on Date, future date not allowed";
 			futureRecdOnErrFlag =1;
 			}
 		}		
		// sErrors = sErrors + "\n"  + "Invalid Received on Date";
		
		var InstCode = document.all("ddlInstCode").value;
		if(InstCode != 'A' && InstCode != 'B' && InstCode != 'W' && InstCode != 'N' && InstCode != 'P')
		{
			var ExecutionDate = document.all("txtExecutionDate").value;
			
			if(!isDate(ExecutionDate,"dd/MM/yyyy"))
			{
				sErrors = sErrors + "\n"  + "Invalid Execution Date";
			}
			else
			{	
				var ExecutionDate = document.all("txtExecutionDate").value;
				var MinExecDate = getInstMinDeadLineDate(InstCode);
				var MaxExecDate = getInstMaxDeadLineDate(InstCode);
				
				var retValCompare1 = compareDates(MinExecDate,ExecutionDate);
				
				if(MaxExecDate !=0)					
				{
					var retValCompare2 = compareDates(ExecutionDate,MaxExecDate);
					if(!retValCompare1 || !retValCompare2)
					{
						sErrors = sErrors + "\n" + "Error, Execution Date must be between minimum execution date["+MinExecDate+"] and maximum execution date["+MaxExecDate+"].";
						ExecDtErrFlag =1;
					}
				}
				else
				{
					if(!retValCompare1)
						sErrors = sErrors + "\n" + "Error, Execution Date must be greater than minimum execution date["+MinExecDate+"].";
					ExecDtErrFlag =1;
				}
			}
		}
		var ErrInstCount = ValidateInstCount();
		if(ErrInstCount!="")
		{
			sErrors = sErrors + "\n"  + ErrInstCount;
		}
		
		if(sErrors == "")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			if(ExecDtErrFlag ==1 && cmdFlag=="SAVE")
			{
			document.all("txtExecutionDate").value="dd/mm/yyyy";
			SetInstCount();
			}
			if(futureRecdOnErrFlag == 1 && cmdFlag=="SAVE")
			{
			RecdOnDateTime = document.all("txtReceivedOn").value;
			RecdOnDateTime = RecdOnDateTime.replace(RecdOnDateTime.substring(0,11),'');
			document.all("txtReceivedOn").value =  BusinessDate  + ' ' + RecdOnDateTime;
			}
			return false;
		}
	}
		function ValidateInstCount()
		{
		
		var ActaulInst =  document.all("hdnActualInst").value;
		var InstCount =  document.all("txtInstCount").value;		
		if(ActaulInst == '') ActaulInst=0;
		if(InstCount=='')
		{
		return("Invalid Inst Count ");
		//return false;
		}
			
		if(InstCount * 1 <= 0)
		{
			return("Inst Count must be greater than zero");
		}
		if(InstCount * 1 < ActaulInst * 1)
		{	return("Inst Count must be greater than or equal to Actual Inst. Punched");
			//return(false);
		}
		else
			return("");
		}
	function cmdNew_Click()
	{
	
	var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
	document.all("txtExecutionDate").value =  businessdate ; 
			
	document.all("TxtRejCode").value='';	
	document.all("isCounterRejection").checked=false;
	document.all("txtClientId").value='';	
	document.all("txtSeries").value='';
	document.all("txtSlipNo").value='';
	document.all("txtSlipNo").disabled=false;
	document.all("txtInstCount").value='01';
	document.all("txtInstType").style.display="none";
	document.all("txtInstType").style.visibility="hidden";
	document.all("ddlInstCode").style.visibility="visible";
	document.all("ddlInstCode").style.display="block";
	document.all("txtInstType").value='';
	document.all("txtNoOfAnnexture").value='';


	if(window.parent.frames("Header").document.all("lblCDSLDpId").innerText=='13029500')
	{
		if(isLocationHeadOffice())
		{
			document.all("lstInstRcptMode").selectedIndex=2;
			lstInstRcptMode_onchange();
		}
	}
	else
	{
		document.all("lstInstRcptMode").selectedIndex=0;
	}
	document.all("chkLate").checked = false;

	document.all("hdnActualInst").value=0;

	//document.all("txtExecutionDate").value='dd/mm/yyyy';
	document.all("cmdSave").disabled=false;
	
	try{
	document.all("cmdDelete").disabled="disabled";
	document.all("cmdUpdate").disabled="disabled";
	}
	catch(e){}
	}
	
	////
	function addhandlers(f)
 {
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         if(e.type=="text")
         {
         //SetBlankValue(e);
       //  e.onfocus = new Function ("SetControlFocus(this)") ;	
       //  e.onblur = new Function ("SetBlankValue(this)") ;	
         }
         
        // Dates        
        if (e.name == "txtRecievedOnFrom" ||
			e.name == "txtExecutionDate" ||
			e.name == "txtRecievedOnTo" )
			{   
			
				e.onkeydown = new Function("date_onkeydown();");			
			}        
        // numbers  
        
        else if (e.name == "txtInstCount" || e.name == "txtSlipNo"
				|| e.name == "txtDpId" ||
				e.name == "txtClientId" ||
				e.name == "txtSearchClientId" || e.name == "txtNoOfAnnexture")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        else if (e.name == "txtSeries")
		{        
			e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		}
		else if(e.name == "txtLocation")
		{
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
		}  
		else if (e.name == "txtSearchSlipSeries")
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
        else if (e.name == "txtSearchSlipNo")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
        }
			     
		}		      
		 return true ;
}
	/////
	function lstInstRcptMode_onchange()
	{
	//alert(' lstInstRcptMode_onchange')
		if(document.all("lstInstRcptMode").value == '0')
			document.all("chkHardCopy").checked="checked";
		else
			document.all("chkHardCopy").checked=false;
			
		if(document.all("lstInstRcptMode").value == '2')
		{
			document.getElementById("chkRcvdAtHo").checked  = false;
			document.getElementById("chkHardCopy").checked  = false;
			document.getElementById("chkRcvdAtHo").disabled = true;
			document.getElementById("chkHardCopy").disabled  = true;
		}
		else
		{
			document.getElementById("chkRcvdAtHo").disabled = false;
			document.getElementById("chkRcvdAtHo").checked  = true;
			document.getElementById("chkHardCopy").disabled  = false;						
		}
	}
	
document.onkeydown = function(){

if(window.event && window.event.keyCode == 116) 
        { // Capture and remap F5
	window.event.keyCode = 505;
  	}

if(window.event && window.event.keyCode == 505) 
        { // New action for F5
	//alert('F5 key was pressed');
	return false; 
        // Must return false or the browser will refresh anyway
	}
}

function isLocationHeadOffice()
{
	var sHeadOfficeLocationId = "000000";
	var CurrLocationId = window.parent.frames("Header").document.all("lblBranch").innerText;
	if(CurrLocationId == sHeadOfficeLocationId)
		return true;
	else
		return false;
}

function GetClient_ID()
{
	if(document.all('txtSlipNo').value=="")
		return;
		
	var ValueCSV=document.all('ddlInstCode').value+','+document.all('txtSeries').value+','+ document.all('txtSlipNo').value;
	GET_DECRIPTION_FOR_CODE('GETNWARDSLIPSCLIENT','GETINWARDCLIENT',ValueCSV,'txtClientId,optClient,optPOA');
	
}

	function submitMe()
	{
		
		var FromDate = document.all("txtRecievedOnFrom").value;
		var ToDate = document.all("txtRecievedOnTo").value;
		var sError="";
		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date"+"\n";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date"+"\n";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range"+"\n";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
				sError = sError +"To Date Must be Greater than From Date"+"\n";
			}
		}
		
		if(sError!="")
		{	
			alert(sError);
			return false;
		}
		else
		{
			return true;
		}
		
	}
	
		</script>
		<script id="clientEventHandlersJS" language="javascript">
//<!--

function cmdRcvdAtHo_onclick() {

}

//-->
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE style="WIDTH: 100%" id="Table2" border="0" cellSpacing="0" cellPadding="0" align="center">
					<TR>
						<TD align="left"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
								Width="413px"> Inward Slip Entry</asp:label></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD>
					</TR>
					<TR>
						<td>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								borderColor="black">
								<tr>
									<td>
										<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											id="Table4" border="1" cellSpacing="0" cellPadding="1" width="100%">
											<TR>
												<TD>Slip No</TD>
												<TD><INPUT style="WIDTH: 55px; HEIGHT: 20px" id="txtSeries" class="InputText" tabIndex="1"
														maxLength="8" size="3" name="Text1" runat="server"> <INPUT onblur="GetClient_ID();" style="WIDTH: 115px; HEIGHT: 20px" id="txtSlipNo" class="InputText"
														tabIndex="2" maxLength="16" size="13" name="txtSlipNo" runat="server"></TD>
												<TD style="WIDTH: 101px">&nbsp;Inst Type</TD>
												<TD><INPUT style="WIDTH: 182px; DISPLAY: none; HEIGHT: 20px; VISIBILITY: hidden" id="txtInstType"
														class="InputText" tabIndex="3" readOnly size="25" name="Text1" runat="server"><SELECT id="ddlInstCode" tabIndex="3" onchange="SetInstCount();GetClient_ID();" name="ddlInstCode"
														runat="server"></SELECT></TD>
												<TD>Inst Count</TD>
												<TD><INPUT style="WIDTH: 62px; HEIGHT: 20px" id="txtInstCount" class="InputText" tabIndex="4"
														onkeypress="chkInstCount()" value="01" readOnly maxLength="4" width="72" size="5" name="txtInstCount"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Issue Type</TD>
												<TD>&nbsp;<INPUT id="optClient" tabIndex="5" onclick="optClient_Click()" value="optClient" CHECKED
														type="radio" name="optIssueType" runat="server">&nbsp;Client&nbsp; <INPUT id="optPOA" tabIndex="5" onclick="optPOA_Click()" value="optPOA" type="radio" name="optIssueType"
														runat="server">POA</TD>
												<TD style="WIDTH: 101px">&nbsp;Client/POA Id</TD>
												<TD><INPUT style="WIDTH: 62px; HEIGHT: 20px" id="txtDpId" class="InputText" tabIndex="6" onchange="txtClientId_onChange()"
														readOnly maxLength="8" width="137" size="5" height="20" name="txtDpId" runat="server"><INPUT onblur="addZerosToLeft(this)" style="WIDTH: 75px; HEIGHT: 20px" id="txtClientId"
														class="InputText" tabIndex="7" maxLength="8" width="137" size="7" height="20" name="txtClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchClientId" class="InputButton" tabIndex="8"
														onclick="cmdSearchClientz_OnClick();" runat="server" value="Save">...</BUTTON></TD>
												<TD>Execution Date</TD>
												<TD><INPUT style="WIDTH: 84px; HEIGHT: 20px" id="txtExecutionDate" class="InputText" tabIndex="9"
														value="dd/mm/yyyy" maxLength="10" width="70" size="8" name="txtReceivedOn" runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Received On</TD>
												<TD><INPUT style="HEIGHT: 20px" id="txtReceivedOn" class="InputText" tabIndex="10" maxLength="19"
														width="70" size="19" name="txtReceivedOn" runat="server" readOnly></TD>
												<TD style="WIDTH: 101px">&nbsp;Receipt Mode</TD>
												<TD colSpan="4" align="left"><SELECT id="lstInstRcptMode" tabIndex="11" onchange="lstInstRcptMode_onchange()" name="lstInstRcptMode"
														runat="server">
														<OPTION selected value="0">By Hand</OPTION>
														<OPTION value="1">By Fax</OPTION>
														<OPTION value="2">By Branch Fax</OPTION>
														<OPTION value="3">By Courier</OPTION>
														<OPTION value="4">By Scan</OPTION>
														<OPTION value="5">By Electronic</OPTION>
													</SELECT>
													&nbsp;&nbsp;&nbsp;&nbsp;
													<asp:checkbox id="chkLate" tabIndex="12" runat="server" Text="Is Late" Height="20px"></asp:checkbox><asp:checkbox id="chkHardCopy" tabIndex="13" runat="server" Text="Hard Copy" Height="20px" Checked="True"></asp:checkbox><asp:checkbox id="chkRcvdAtHo" tabIndex="14" runat="server" Text="" Height="20px" Checked="False"></asp:checkbox><asp:label id="lblRcvdAtHo" runat="server">Received At HO</asp:label><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnSeries" size="1" type="hidden" name="Hidden1"
														runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnSlipNo" size="1" type="hidden" name="Hidden1"
														runat="server"> <INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnActualInst" size="1" type="hidden" name="hdnActualInst">&nbsp;<INPUT style="WIDTH: 10px; HEIGHT: 19px" id="hdnClientDpId" size="1" type="hidden" name="hdnClientDpId">
													<INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnBusinessDate" size="1" type="hidden" name="hdnBusinessDate"
														runat="server"> <INPUT style="WIDTH: 17px; HEIGHT: 19px" id="hdnTimeStamp" width="0px" size="1" type="hidden"
														name="hdnTimeStamp" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnSuppressWarnings" size="1" type="hidden"
														name="hdnSuppressWarnings" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnWarnings" size="1" type="hidden" name="hdnWarnings"
														runat="server"> <input style="WIDTH: 13px; HEIGHT: 19px" id="hdnInstCode" size="1" type="hidden" name="hdnInstCode"
														runat="server">
												</TD>
											</TR>
											<TR>
												<TD width="100"><asp:checkbox id="isCounterRejection" onclick="ensbleRejReason()" Text="Counter Rej" Runat="server"></asp:checkbox></TD>
												<TD align="left"><label id="lblRejReason" disabled>Rejection Reason</label> <INPUT style="WIDTH: 100px; HEIGHT: 20px" id="TxtRejCode" class="InputText" disabled tabIndex="0"
														readOnly maxLength="8" size="8" name="TxtRejCode" runat="server">&nbsp;<INPUT style="WIDTH: 102px; HEIGHT: 20px" id="cmdSetRejectionReason" class="inputButton"
														disabled onclick="return cmdSetRejectionReason_onclick();" value="Set/View Reason" type="button" name="cmdSetRejectionReason" runat="server"></TD>
												<td>&nbsp;No Of Annexure</td>
												<TD colspan="3" align="left">
													<P style="Z-INDEX: 0">
														<INPUT style="Z-INDEX: 0; WIDTH: 62px; HEIGHT: 20px" id="txtNoOfAnnexture" class="InputText"
															onkeypress="chkInstCount()" maxLength="3" width="72" size="5" name="txtInstCount" runat="server"></P>
												</TD>
											</TR>
											<TR>
												<TD colSpan="3" align="left"></TD>
												<TD colSpan="4" align="right"><INPUT accessKey="N" style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px" id="cmdNew" class="inputbutton"
														tabIndex="15" onclick="cmdNew_Click();" value="New" type="button" name="cmdNew" runat="server">&nbsp;<INPUT accessKey="S" style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px" id="cmdSave" class="InputButton"
														tabIndex="16" onclick="return validateEntry('SAVE');" value="Save" type="submit" name="cmdSave" runat="server">&nbsp;<INPUT accessKey="S" style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px" id="cmdUpdate" class="InputButton"
														tabIndex="17" onclick="return validateEntry('SAVE');" value="Update" type="submit" name="cmdUpdate" runat="server">&nbsp;<INPUT accessKey="f" style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
														tabIndex="18" onclick="return validateEntry('SAVE')" value="Confirm" type="submit" name="cmdConfirm" runat="server">&nbsp;<INPUT accessKey="S" style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px" id="cmdDelete" class="InputButton"
														tabIndex="19" onclick="return validateEntry('SAVE');" value="Delete" type="submit" name="cmdDelete" runat="server"></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
							</table>
							<asp:label id="Label1" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
								Width="413px">View  Inward Entries</asp:label>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								borderColor="black">
								<tr>
									<td>
										<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											id="Table3" border="1" cellSpacing="0" cellPadding="0" width="604">
											<TR>
												<TD style="WIDTH: 173px; HEIGHT: 17px">Instruction&nbsp;Type :</TD>
												<TD style="WIDTH: 213px; HEIGHT: 17px" align="left"><asp:dropdownlist id="ddlInstCodeSearch" tabIndex="20" runat="server"></asp:dropdownlist></TD>
												<TD style="WIDTH: 58px; HEIGHT: 17px" align="left">Slip No</TD>
												<TD style="WIDTH: 342px; HEIGHT: 17px" colSpan="2" align="left"><INPUT style="WIDTH: 59px; HEIGHT: 20px" id="txtSearchSlipSeries" class="InputText" tabIndex="21"
														maxLength="8" size="4" name="txtSlipNo" runat="server"><INPUT style="WIDTH: 105px; HEIGHT: 20px" id="txtSearchSlipNo" class="inputText" tabIndex="22"
														maxLength="18" size="12" name="Text1" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 173px; HEIGHT: 14px">Issue Type</TD>
												<TD style="WIDTH: 213px; HEIGHT: 14px" align="left">&nbsp;<INPUT id="optSrchClient" tabIndex="23" onclick="optSrchClient_Click()" value="optClient"
														CHECKED type="radio" name="optSrchIssueType" runat="server">&nbsp;Client&nbsp;
													<INPUT id="optSrchPOA" tabIndex="24" onclick="optSrchPOA_Click()" value="optPOA" type="radio"
														name="optSrchIssueType" runat="server">POA</TD>
												<TD style="WIDTH: 58px; HEIGHT: 14px" align="left">Client Id/POA</TD>
												<TD style="WIDTH: 342px; HEIGHT: 14px" colSpan="2" align="left"><INPUT style="WIDTH: 72px; HEIGHT: 20px" id="txtClientDPID" class="InputText" tabIndex="25"
														readOnly maxLength="8" width="137" size="6" height="20" name="txtClientDPID" runat="server">&nbsp;<INPUT onblur="addZerosToLeft(this)" style="WIDTH: 80px; HEIGHT: 20px" id="txtSearchClientId"
														class="InputText" tabIndex="26" maxLength="8" size="8" name="txtSearchClientId" runat="server">&nbsp;<BUTTON accessKey="S" style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchClient" class="InputButton"
														tabIndex="27" onclick="cmdSearchClient_OnClick();" runat="server" value="Save">...</BUTTON></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 173px">Entry&nbsp;Date From</TD>
												<TD style="WIDTH: 213px" align="left"><INPUT style="WIDTH: 81px; HEIGHT: 20px" id="txtRecievedOnFrom" class="InputText" tabIndex="28"
														value="dd/mm/yyyy" maxLength="10" size="8" name="Text1" runat="server">&nbsp;To&nbsp;<INPUT style="WIDTH: 82px; HEIGHT: 20px" id="txtRecievedOnTo" class="InputText" tabIndex="29"
														value="dd/mm/yyyy" maxLength="10" size="8" name="Text2" runat="server"></TD>
												<TD style="WIDTH: 58px" align="right">Location</TD>
												<TD style="WIDTH: 342px" colSpan="2" align="left"><INPUT style="WIDTH: 110px; HEIGHT: 20px" id="txtLocation" class="inputtext" tabIndex="30"
														onchange="ClearDescription('txtLocationName');" maxLength="15" size="13" name="txtLocation" runat="server">&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchLocations" class="inputbutton" tabIndex="31"
														onclick="cmdSearchLocations_onclick()" value="..." type="button" name="cmdSearchLocations" runat="server">&nbsp;<INPUT style="WIDTH: 134px; HEIGHT: 20px" id="txtLocationName" class="inputtext" tabIndex="32"
														readOnly maxLength="15" size="17" name="txtLocationName" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 173px; HEIGHT: 21px">Received At HO&nbsp;</TD>
												<TD style="WIDTH: 213px; HEIGHT: 21px" align="left"><SELECT style="WIDTH: 110px" id="lstRcvdAtHo" tabIndex="33" name="lstRcvdAtHo" runat="server">
														<OPTION selected value="All">All</OPTION>
														<OPTION value="Y">Received At Ho</OPTION>
														<OPTION value="N">Not Received At Ho</OPTION>
													</SELECT></TD>
												<TD style="WIDTH: 58px; HEIGHT: 21px" align="right"><INPUT id="chkavailable" tabIndex="34" type="checkbox" name="chkavailable" runat="server"></TD>
												<TD style="WIDTH: 342px; HEIGHT: 21px" colSpan="2" align="left">View Available 
													Slips Only</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 173px; HEIGHT: 21px">Recpt Mode</TD>
												<TD style="WIDTH: 213px; HEIGHT: 21px" align="left"><SELECT id="lstReceiptMode" tabIndex="35" name="lstInstRcptMode" runat="server">
														<OPTION selected value="ALL">All</OPTION>
														<OPTION value="0">By Hand</OPTION>
														<OPTION value="1">By Fax</OPTION>
														<OPTION value="2">By Branch Fax</OPTION>
														<OPTION value="3">By Courier</OPTION>
														<OPTION value="4">By Scan</OPTION>
													</SELECT></TD>
												<TD style="WIDTH: 58px; HEIGHT: 21px" align="right"></TD>
												<TD style="WIDTH: 342px; HEIGHT: 21px" colSpan="2" align="right"><asp:button accessKey="E" id="cmdSearch1" tabIndex="36" runat="server" CssClass="InputButton"
														Width="80px" Text="Search" Height="20px"></asp:button></TD>
											</TR>
											<TR>
												<TD colSpan="5" align="left"><asp:button accessKey="[" id="cmdFirst" tabIndex="37" runat="server" CssClass="InputButton"
														Width="24px" Text="<<" Height="18px"></asp:button>&nbsp;<asp:button accessKey="," id="CmdPrev" tabIndex="38" runat="server" CssClass="Inputbutton" Width="24px"
														Text="<" Height="18px" CausesValidation="False"></asp:button>Page
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button accessKey="." id="cmdNext" tabIndex="39" runat="server" CssClass="Inputbutton" Width="26px"
														Text=">" Height="18px" CausesValidation="False"></asp:button><asp:button accessKey="]" id="cmdLast" tabIndex="40" runat="server" CssClass="InputButton" Width="23px"
														Text=">>" Height="18px"></asp:button></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 26px" colSpan="5"><asp:xml id="xmlInwardSlips" runat="server" TransformSource="css/InwardSlips.xslt"></asp:xml></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px; HEIGHT: 26px" colSpan="4"></TD>
												<TD style="WIDTH: 366px" align="right">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
													<INPUT style="WIDTH: 100px; HEIGHT: 20px" id="cmdRcvdAtHo" language="javascript" class="inputbutton"
														disabled tabIndex="41" onclick="return cmdRcvdAtHo_onclick()" value="Received At Ho"
														type="submit" name="cmdRcvdAtHo" runat="server"><INPUT style="WIDTH: 100px; HEIGHT: 20px" id="cmdSetHardCopyRcvd" class="inputbutton" disabled
														tabIndex="42" value="Hard Copy Rcvd" type="submit" name="cmdSetHardCopyRcvd" runat="server"></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
							</table>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          