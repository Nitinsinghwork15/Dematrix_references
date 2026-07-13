<%@ Page language="c#" Codebehind="frmSlipReconciliation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmSlipReconciliation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Slip Reconciliation</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		var DateChangeFlag=0;
		var bLoadDefaults;
		var OriginalHight=400;
		var OriginalWidth=400;
		var nW,nH,oH,oW;
		var ZoomInFcatorHight=0;
		var ZoomInFcatorWidth=0;
		var ZoomOutFcatorHight=0;
		var ZoomOutFcatorWidth=0;
		var RotationFactor=-1;
		var SelectedSigIndex=0;

		if(!Array.prototype.indexOf) {
			Array.prototype.indexOf = function(needle) {
				for(var i = 0; i < this.length; i++) {
					if(this[i] === needle) {
						return i;
					}
				}
				return -1;
			};
		}
		function getScannedSlipInputs()
		{
			var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNoScannedSlip").value;
			return document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value  + '~' + document.all("hdnSlipNoScannedSlip").value+ '~~' + "NSDL";
		}
		function getSignatureClientId()
		{
			return document.all("txtClientId").value;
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
					document.all("frmClientSignature").src="../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
			}catch(ex){}
		}
		
		function getPOASignature(AcctId,ClientId)
		{
		if(AcctId=='' && ClientId=='')
		{
		alert('Either account id or client id is missing');
		return ;
		}
			document.all("frmPOASignature").src="../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
		}
		function optClient_Click()
		{
			document.all("txtClientId").maxLength=8;
			document.all("txtClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
		}
		function optPOA_Click()
		{
			document.all("txtClientId").maxLength=16;
			document.all("txtClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
		}
		function optClient_Click()
		{
			document.all("txtClientId").maxLength=8;
			document.all("txtClientId").onkeypress = new Function ("eventHandler('NUMBER')") ;	
		}
	
		function ExecutionDate_onchange()
		{
			DateChangeFlag = 1;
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
				var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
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
				
				var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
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
			if(document.getElementById("lblMessage").innerText == "Session expired.")
				window.close();
			else
				document.getElementById("ddlInstCodeSearch").focus();

			if(isLocationHeadOffice())
			{
				document.getElementById("cmdRcvdAtHo").style.display = "inline";
			}
			else
			{
				document.getElementById("cmdRcvdAtHo").style.display = "none";
			}
		}
	
		function cmdSearchInwardSlips_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm"); 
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
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		var ExecDate = getInstMinDeadLineDate(instcode);
		if(instcode == "A" || instcode =="B" || instcode =="W")
		{
			document.all("txtInstCount").value = "01";		
			document.all("txtExecutionDate").value='dd/mm/yyyy';
			document.all("txtInstCount").readOnly =true;
			document.all("txtExecutionDate").readOnly =true;
		}
		else
		{			
			document.all("txtInstCount").readOnly =false;
			var bSetBizDateAsDefExecDate = "";
			bSetBizDateAsDefExecDate = getKeyValueSetting('SETBIZDATEASDEFUALTEXECDATE','NSDL') ;
			if(bSetBizDateAsDefExecDate == "TRUE")
			{
				if(document.all("txtExecutionDate").value=="dd/mm/yyyy")
					document.all("txtExecutionDate").value=ExecDate;
			}
			else
			{
				try
				{
					if(document.all("txtClientId").value == "")   
						document.all("txtExecutionDate").value ="dd/mm/yyyy";
				}
				catch(e)
				{
					document.all("txtExecutionDate").value ="dd/mm/yyyy";
				}
				
			}
			document.all("txtExecutionDate").readOnly =false;
		}
		if(instcode == "A")
		{
			document.all("lstInstRcptMode").disabled =true;
		}
		else
		{
			document.all("lstInstRcptMode").disabled =false;
		}	
		
		if(instcode == "A" || instcode == "B" || instcode == "W"
			|| instcode == "K" || instcode == "O" || instcode == "F" 
			|| instcode == "L" || instcode == "N" || instcode == "M"  )
		{
			document.all("txtTargetClientId").disabled = true;
			document.all("txtSettlementNo").disabled = true;
			document.all("cmdSearchSettlementNo").disabled = true;
			document.all("cmdSearchTargetClient").disabled = true;
			
		}
		else
		{
			document.all("txtTargetClientId").disabled = false;
			document.all("txtSettlementNo").disabled = false;
			document.all("cmdSearchSettlementNo").disabled = false;
			document.all("cmdSearchTargetClient").disabled = false;
			
			if(instcode == 'D' || instcode == "I" || instcode == "Q"  )
			{
				document.all("txtSettlementNo").maxLength = 13;
			}
			else
			{
				document.all("txtSettlementNo").maxLength = 7;
			}
		}
	}
	
	function cmdSearchTargetClient_Onclick()
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtTargetClientId").value=retVal.ClientId;
	}
		
	function validateEntry(cmdFlag) 
	{	
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		var futureRecdOnErrFlag =0;
		var ExecDtErrFlag =0;
		var sErrors="";
		if(trim(document.all("txtSlipNo").value)=="")
	 		 sErrors =  sErrors + "Missing Slip No";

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
 		
		var InstCode = document.all("ddlInstCode").value;
		var SlipCount = document.all("txtInstCount").value;
		if(SlipCount * 1 <= 0)
		{
				sErrors = sErrors + "\n"  + "Invalid Inst Count,Should Be Greater Than Zero";
		}
		
		if(InstCode != 'A' && InstCode != 'B' && InstCode != 'W')
		{
			var ExecutionDate = document.all("txtExecutionDate").value;
			if(!isDate(ExecutionDate,"dd/MM/yyyy"))
			{
				sErrors = sErrors + "\n"  + "Invalid Execution Date";
				ExecDtErrFlag =1;
			}
			else
			{		
				var ExecutionDate = document.all("txtExecutionDate").value;
				if(!compareDates(BusinessDate,ExecutionDate))
 				{
 					sErrors = sErrors + "\n"  + "Invalid Execution Date, Previous date not allowed";
 				}
				var MinExecDate = getInstMinDeadLineDate(InstCode);
				var MaxExecDate = getInstMaxDeadLineDate(InstCode);
				var retValCompare1 = compareDates(MinExecDate,ExecutionDate);
				if(MaxExecDate !=0)					
				{
					var retValCompare2 = compareDates(ExecutionDate,MaxExecDate);
				}
				if(MaxExecDate !=0)					
				{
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
			
		
		if(InstCount * 1 < ActaulInst * 1)
		{	return("Inst Count must be greater than or equal to Actual Inst. Punched");
			//return(false);
		}
		else
			return("");
		}
	function cmdNew_Click()
	{
	var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	
	document.all("txtSeries").value='';
	document.all("txtSlipNo").value='';
	document.all("txtClientId").value='';
	document.all("txtSlipNo").disabled=false;
	document.all("txtInstCount").value='01';
	document.all("txtInstType").style.display="none";
	document.all("txtInstType").style.visibility="hidden";
	document.all("ddlInstCode").style.visibility="visible";
	document.all("ddlInstCode").style.display="block";
	document.all("ddlInstCode").value="E";
	document.all("txtInstType").value='';

	document.all("lstInstRcptMode").selectedIndex=0;
	document.all("chkLate").checked = false;

	document.all("hdnActualInst").value=0;
	document.all("txtReceivedOn").value='';
	document.all("txtExecutionDate").value=businessdate;
	document.all("cmdSave").disabled=false;
	try{
	document.all("cmdDelete").disabled="disabled";
	document.all("cmdUpdate").disabled="disabled";
	document.all("cmdConfirm").style.display="none"
	}
	catch(e){}
	}
	
	////
	function addhandlers(f)
 {
      for(var i = 0; i < f.length; i++)
      {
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
        
        else if (e.name == "txtInstCount" || e.name == "txtSlipNo")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
        else if (e.name == "txtSeries")
		{        
			e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		} 
		else if (e.name == "txtSearchSlipSeries")
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
        else if (e.name == "txtSearchSlipNo")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
        }
        else if(e.name == "txtLocation" || e.name == "txtSearchClientId" )
		{
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
		}  
			     
	}		      
		 return true ;
}
	/////
	function lstInstRcptMode_onchange()
	{		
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
		var oArg = window.dialogArguments;
		var sHeadOfficeLocationId = "000000";
		var CurrLocationId = oArg.LocationId;
		if(CurrLocationId == sHeadOfficeLocationId)
			return true;
		else
			return false;
	}
	
	function GetClient_ID()
	{
		//if(document.all('txtSeries').value=="" || document.all('txtSlipNo').value=="")
		//	return;
		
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
			var DateDiff;
			DateDiff = getDateDiff(FromDate, ToDate);
			if (DateDiff > 7)
			{
			    sError = sError +"Date difference can not be greater than 7 days"+"\n";
			    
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
	
	function btnZoom_onclick()
	{
		var i=0;
		var mCtrlImgSign=document.getElementsByName("imgSlip");
			
		ZoomInFcatorWidth=mCtrlImgSign[SelectedSigIndex].width+40;
		ZoomInFcatorHight=mCtrlImgSign[SelectedSigIndex].height+40;

		for (i=0;i<mCtrlImgSign.length;i++)
		{	
			mCtrlImgSign[i].width=ZoomInFcatorWidth;
			mCtrlImgSign[i].height=ZoomInFcatorHight;
		}						
	}
	
	function btnZoomIn_onclick()
	{
		var mCtrlImgSign=document.getElementsByName("imgSlip");
		
		ZoomInFcatorWidth=mCtrlImgSign[SelectedSigIndex].width-40;
		ZoomInFcatorHight=mCtrlImgSign[SelectedSigIndex].height-40;
		
		var i=0;
		for (i=0;i<mCtrlImgSign.length;i++)
		{	
			mCtrlImgSign[i].width=ZoomInFcatorWidth;
			mCtrlImgSign[i].height=ZoomInFcatorHight;					
		}										
	}
	
	function btnRotate_onclick()
	{
		var mCtrlImgSign=document.getElementsByName("imgSlip");
		if(RotationFactor>3)
			RotationFactor=0;
			
		if(RotationFactor==-1)
			RotationFactor=1;
			
		var i=0;
		for (i=0;i<mCtrlImgSign.length;i++)
		{						
			document.all("divImg").style.width = mCtrlImgSign[i].width;
			document.all("divImg").style.height = mCtrlImgSign[i].height;
			divImg.style.filter="progid:DXImageTransform.Microsoft.BasicImage(rotation="+RotationFactor+")";
		}
		RotationFactor++;	
	}
	function btnResize_onclick()
	{	
		var mCtrlImgSign=document.getElementsByName("imgSlip");
		
		var i=0;
		
		for (i=0;i<mCtrlImgSign.length;i++)
		{
				
			mCtrlImgSign[i].width=OriginalWidth;
			mCtrlImgSign[i].height=OriginalHight;		
			
		}			
	}
	function Clear()
	{
		document.getElementById("ddlInstCodeSearch").selectedIndex = 0;
		document.getElementById("lstRcvdAtHo").selectedIndex = 0;
		document.getElementById("lstReceiptMode").selectedIndex = 0;
		document.getElementById("lstScanStatus").selectedIndex = 0;
		
		document.getElementById("txtSearchSlipSeries").value = "";
		document.getElementById("txtSearchSlipNo").value = "";
		document.getElementById("txtSearchClientId").value = "";
		document.getElementById("txtLocation").value = "";
		document.getElementById("txtLocationName").value = "";
		document.getElementById("txtRecievedOnFrom").value = "dd/mm/yyyy";
		document.getElementById("txtRecievedOnTo").value = "dd/mm/yyyy";
		
		document.getElementById("chkavailable").checked = false;
	}
	function btnToggle_onclick()
	{
		if (document.getElementById("btnToggle").value == "View Data")
		{
			document.getElementById("btnToggle").value = "View Sign";
			document.getElementById("btnToggle").accessKey = "S";
			document.getElementById("fr_inst_search").style.display = "inline";
			document.getElementById("tbl_signature").style.display = "none";
		}
		else
		{
			document.getElementById("btnToggle").value = "View Data";
			document.getElementById("btnToggle").accessKey = "D";
			document.getElementById("fr_inst_search").style.display = "none";
			document.getElementById("tbl_signature").style.display = "inline";
		}
	}
	function btnToggleSearchPanel_onclick()
	{
		if (document.getElementById("btnToggleSearchPanel").value == "Hide Search Panel")
		{
			document.getElementById("btnToggleSearchPanel").value = "Show Search Panel";
			document.getElementById("btnToggleSearchPanel").accessKey = "P";
			document.getElementById("pnlSearch").style.display = "none";
			document.getElementById("pnlSearchResult").style.display = "none";
		}
		else
		{
			document.getElementById("btnToggleSearchPanel").value = "Hide Search Panel";
			document.getElementById("btnToggleSearchPanel").accessKey = "P";
			document.getElementById("pnlSearch").style.display = "inline";
			document.getElementById("pnlSearchResult").style.display = "inline";
		}
	}
	function btnToggleInstPanel_onclick()
	{
		if (document.getElementById("btnToggleInstPanel").value == "Hide Instruction Panel")
		{
			document.getElementById("btnToggleInstPanel").value = "Show Instruction Panel";
			document.getElementById("btnToggleInstPanel").accessKey = "I";
			document.getElementById("divInstDetails").style.display = "none";
			//document.getElementById("tbl_signature").style.display = "none";
			document.getElementById("btnToggle").style.display = "none";
			document.getElementById("fr_inst_Images").height =375+200;
		}
		else
		{
			document.getElementById("btnToggleInstPanel").value = "Hide Instruction Panel";
			document.getElementById("btnToggleInstPanel").accessKey = "I";
			document.getElementById("divInstDetails").style.display = "";
			//document.getElementById("tbl_signature").style.display = "inline";
			document.getElementById("btnToggle").style.display = "inline";
			document.getElementById("fr_inst_Images").height = 375;
		}
	}
	function trimStr(str) {
	  return str.replace(/^\s+|\s+$/g, '');
	}
		</script>
</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);btnToggle_onclick();">
		<form id="Form1" method="post" runat="server">
			<asp:label id="lblMessage" runat="server" ForeColor="Red" Width="330px">Label</asp:label>
			<table>
				<tr>
					<td>
						<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
							borderColor="black" id="pnlSearch">
							<TR>
								<TD>
									<TABLE id="Table3" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
										cellSpacing="0" cellPadding="0" border="1">
										<tr>
											<td style="WIDTH: 93px">Instruction&nbsp;Type</td>
											<td><asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="100%"></asp:dropdownlist></td>
										</tr>
										<tr>
											<td style="WIDTH: 93px">Slip No</td>
											<td><INPUT class="InputText" id="txtSearchSlipSeries" style="WIDTH: 59px; HEIGHT: 20px" maxLength="8" size="4" name="txtSlipNo" runat="server"><INPUT class="inputText" id="txtSearchSlipNo" style="HEIGHT: 20px" maxLength="18"
													size="12" name="Text1" runat="server"> Client Id <INPUT class="InputText" id="txtSearchClientId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8" size="8" name="txtSearchClientId" runat="server">
											</td>
										</tr>
										<tr>
											<TD style="WIDTH: 93px">Location</TD>
											<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" maxLength="15" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation"
													runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
													type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp;<INPUT class="inputtext" id="txtLocationName" style="WIDTH: 124px; HEIGHT: 20px" maxLength="15" size="15" name="txtLocationName" runat="server"></TD>
										</tr>
										<TR>
											<TD style="WIDTH: 93px">Recvd.&nbsp;Date</TD>
											<TD><INPUT class="InputText" id="txtRecievedOnFrom" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;To
												<INPUT class="InputText" id="txtRecievedOnTo" style="WIDTH: 82px; HEIGHT: 20px" maxLength="10" size="8" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
										</TR>
										<TR>
											<TD style="WIDTH: 93px">Received At Ho</TD>
											<TD><SELECT id="lstRcvdAtHo" style="WIDTH: 156px" name="lstRcvdAtHo" runat="server">
													<OPTION value="All" selected>All</OPTION>
													<OPTION value="Y">Received At Ho</OPTION>
													<OPTION value="N">Not Received At Ho</OPTION>
												</SELECT>
												<INPUT id="chkavailable" type="checkbox" name="chkavailable" runat="server">&nbsp;View 
												Available Slips Only
											</TD>
										</TR>
										<tr>
											<TD style="WIDTH: 93px">Recpt Mode</TD>
											<TD><SELECT id="lstReceiptMode" name="lstInstRcptMode" runat="server">
													<OPTION value="ALL" selected>All</OPTION>
													<OPTION value="0">By Hand</OPTION>
													<OPTION value="1">By Fax</OPTION>
													<OPTION value="2">By Branch Fax</OPTION>
												</SELECT>
												Scan Status
												<SELECT id="lstScanStatus" style="WIDTH: 130px" name="lstScanStatus" runat="server">
													<OPTION value="ALL" selected>ALL</OPTION>
													<OPTION value="NS">Not Scanned</OPTION>
													<OPTION value="SB">Scanned &amp; Not Authorised</OPTION>
													<OPTION value="SN">Scanned &amp; Not Exported</OPTION>
													<OPTION value="SA">Scanned &amp; Exported</OPTION>
													<OPTION value="R">Rejected at DIVS</OPTION>
												</SELECT>
											</TD>
										</tr>
										<tr>
											<TD style="WIDTH: 93px"><INPUT id="hdnSlipSeries" type="hidden" size="1" name="hdnSlipSeries">
												<INPUT id="hdnSlipNo" type="hidden" size="1" name="hdnSlipNo"><INPUT id="hdnFileName" type="hidden" size="1" name="hdnFileName"><INPUT id="hdnSlipUrlPath" type="hidden" size="1" name="hdnSlipUrlPath" runat="server"></TD>
											<TD align="right"><asp:button id="cmdSearch" accessKey="E" runat="server" Width="80px" CssClass="InputButton"
													Text="Search" Height="20px"></asp:button>&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
													onclick="Clear();" type="button" value="Clear" name="cmdClear"></TD>
										</tr>
									</TABLE>
								</TD>
							</TR>
						</TABLE>
					</td>
					<td vAlign="top">
						<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
							borderColor="black" width="100%" id="pnlSearchResult">
							<TR>
								<TD><asp:button accessKey={ id=cmdFirst runat="server" Width="24px" Height="18px" Text="<<" CssClass="InputButton"></asp:button><asp:button id="CmdPrev" accessKey="<" runat="server" Width="24px" CssClass="Inputbutton" Text="<"
										Height="18px" CausesValidation="False"></asp:button>Page
									<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
									<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
									<asp:button id="cmdNext" accessKey=">" runat="server" Width="26px" CssClass="Inputbutton" Text=">"
										Height="18px" CausesValidation="False"></asp:button><asp:button accessKey=} id=cmdLast runat="server" Width="23px" Height="18px" Text=">>" CssClass="InputButton"></asp:button></TD>
								<td align="right"><INPUT class="inputbutton" id="cmdRcvdAtHo" style="WIDTH: 100px; HEIGHT: 20px; align: right"
										disabled type="submit" value="Received At Ho" name="cmdRcvdAtHo" runat="server"></td>
							</TR>
							<TR>
								<TD colSpan="2"><asp:xml id="xmlInwardSlips" runat="server" TransformSource="css/InwardSlipReconciliation.xslt"></asp:xml></TD>
							</TR>
						</TABLE>
					</td>
				</tr>
			</table>
			<div id="divInstDetails">
			<iframe id="fr_inst_search" width="100%" height="250" runat="server"></iframe>
			<table id="tbl_signature" width="100%" height="250">
				<TR id="SignatureHead">
					<TD align="left" width="50%" colSpan="2"><b>Client Signature</b></TD>
					<TD align="left" width="50%" colSpan="2"><b>POA Signature</b></TD>
				</TR>
				<TR id="SignatureFrame">
					<TD align="left" width="50%" colSpan="2"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%" height="200"></IFRAME>
					</TD>
					<TD align="left" width="50%" colSpan="2"><IFRAME id="frmPOASignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%" height="200"></IFRAME>
					</TD>
				</TR>
			</table>
			</div>
			<table style="BORDER-BOTTOM: white 1px; BORDER-LEFT: white 1px; WIDTH: 100%; BORDER-TOP: white 1px; BORDER-RIGHT: white 1px">
				<TR>
					<TD>
						Scanned Image for slip <span id="divSlipNo"></span>
					</TD>
					<TD align="right">
					<INPUT class="inputbutton" id="btnToggleSearchPanel" style="WIDTH: 112px; HEIGHT: 20px"
							onclick="btnToggleSearchPanel_onclick()" type="button" value="Hide Search Panel" name="btnToggleSearchPanel">&nbsp;
					<INPUT class="inputbutton" id="btnToggleInstPanel" style="WIDTH: 140px; HEIGHT: 20px"
							onclick="btnToggleInstPanel_onclick()" type="button" value="Hide Instruction Panel" name="btnToggleInstPanel">&nbsp;	
							<INPUT class="inputbutton" id="btnToggle" style="WIDTH: 80px; HEIGHT: 20px" onclick="btnToggle_onclick()"
							type="button" value="View Data" name="btnToggle">&nbsp;
							<INPUT class="inputbutton" id="btnRotate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="R"
							onclick="btnRotate_onclick();" type="button" value="Rotate" name="btnRotate">
						<INPUT class="inputbutton" id="btnZoom" style="WIDTH: 80px; HEIGHT: 20px" accessKey="I"
							onclick="btnZoom_onclick();" type="button" value="Zoom In" name="btnZoom"> <INPUT class="inputbutton" id="btnZoomin" style="WIDTH: 80px; HEIGHT: 20px" accessKey="O"
							onclick="btnZoomIn_onclick();" type="button" value="Zoom Out" name="btnZoomin">
						<INPUT class="inputbutton" id="btnResize" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
							onclick="btnResize_onclick();" type="button" value="Resize" name="btnResize">
					</TD>
				</TR>
				<TR>
					<TD colspan="2">
						<DIV id="divImg"><IMG id="imgSlip"></DIV>
					</TD>
				</TR> 
			</table>
			<iframe id="fr_inst_Images" width="100%" height="375" runat="server"></iframe>
		</form>
	</body>
</HTML>
