<%@ Page language="c#" Codebehind="InwardSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.InwardSlips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlips</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var DateChangeFlag=0;
		var bLoadDefaults;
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
					document.all("frmClientSignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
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
		function optDDPI_Click()
		{
			document.all("txtClientId").maxLength=16;
			document.all("txtClientId").onkeypress = new Function ("eventHandler('SLIP')") ;	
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
			//alert(Err);		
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
			document.all("trClientSettlementDtl").style.display = "none";
			document.all("DispatchSrNo").style.display="None";
			//if (bLoadDefaults)
			//{	
			//	loadDefaultValues();	
			//}	

			
		
			var bReceiveAtHo = getKeyValueSetting('DEFAULT_SLIP_RECEIVED_AT_HO','NSDL') ;
			if(isLocationHeadOffice())
			{
				//changes done to set received at HO check box as default unchecked for delivery instructions
				if(window.parent.frames("Header").document.all("lblNSDLDpId").innerText=='IN300159')
				{
					document.all("chkRcvdAtHo").checked = false;
					document.all("lstInstRcptMode").selectedIndex=2;
					lstInstRcptMode_onchange();
				}
				else
				{
					document.all("cmdRcvdAtHo").style.display = "inline";
					document.all("lblRcvdAtHo").style.display = "inline";
					if(bReceiveAtHo == "TRUE")
					{
						document.all("chkRcvdAtHo").checked = true;
					}
					if(bReceiveAtHo == "FALSE")
					{
						document.all("chkRcvdAtHo").checked = false;
					}
				}	
			}
			else
			{
				document.all("cmdRcvdAtHo").style.display = "none";
				document.all("chkRcvdAtHo").visible= false;
				document.all("chkRcvdAtHo").checked = false;
				document.all("chkRcvdAtHo").style.display = "none";
				document.all("lblRcvdAtHo").style.display = "none";
			}
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("txtReceivedOn").value =  businessdate  + ' ' + document.all("txtReceivedOn").value;
			SetInstCount();
			var txtSeries = document.all("txtSeries");
			var txtRecievedOnFrom = document.all("txtRecievedOnFrom");
			var txtRecievedOnTo = document.all("txtRecievedOnTo");
			try
			{
				if(document.all("cmdUpdate").disabled == false)
				{
					document.all("txtSeries").readOnly=true;
					document.all("txtSlipNo").readOnly=true;
				}
				else
				{
					txtSeries.focus();  
				}
			}
			catch(e){}
			
			optClient_Click();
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
		 //document.all("txtInstCount").value = "01";	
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
		// document.all("txtInstCount").value = "01";		
		 document.all("txtExecutionDate").value='dd/mm/yyyy';
		 //document.all("txtInstCount").readOnly =true;
		 document.all("txtExecutionDate").disabled =true;
		 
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
			document.all("txtExecutionDate").disabled =false;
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
		// 28-08
		//alert(instcode );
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
			//alert(document.all("txtSettlementNo").maxLength);
			
		}
		//Code Changes to set received at HO box as default checked.
			if(window.parent.frames("Header").document.all("lblNSDLDpId").innerText=='IN300159')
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
/*
function cmdSearchSettlementNo_Onclick()
	{
	var CCId;
	var MarketType;
	var DeadLineDate;
	var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		CCId = document.all("lstCcInfo").value;
		MarketType= document.all("lstMarketType").value;

			if(document.all("optDelivery").checked==true)
			{
				if(document.all("txtCMBPId").value.length!=0)
				{
				DeadLineDate="GE"+BusinessDate; //non pay in
				//alert('non pay in');
				}
			}
			else
			{
			if(document.all("txtCMBPId").value.length==0)
				{
				DeadLineDate="GE"+BusinessDate; //non pay in
				//alert('non pay in');
				}
			}
		
		if(MarketType=="")
		{
		alert("Please Select Market Type ");
		}
		else
		{
		var retVal;	
		retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate); 
		if(retVal == null)
			return;
		document.all("txtSettlementNo").value=retVal.SettlementNo;	
		document.all("lblDeadLineDate").innerHTML = "[" + retVal.DeadLineDate + "]";
		
		}
	}*/
		
	function validateEntry(cmdFlag) 
	{	
	var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	var futureRecdOnErrFlag =0;
	var ExecDtErrFlag =0;
	 var sErrors="";
	 if(document.all("lstInstRcptMode").value=="3")
		{
			sErrors =  sErrors + "Receipt Mode(By Electronic) is not allowed.";
		}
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
		// sErrors = sErrors + "\n"  + "Invalid Received on Date";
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
					
				//if(DateChangeFlag == 1)
				//{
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
				//}	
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
	document.all("txtNoOfAnnexture").value="";
	try{document.all("ddlInstCode").value="E";}
	catch(e)
	{
		try{document.all("ddlInstCode").value="A";}
		catch(e){}
	}
	
	
	document.all("txtInstType").value='';


	if(window.parent.frames("Header").document.all("lblNSDLDpId").innerText=='IN300159')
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
	document.all("chkHardCopy").checked = false;
	document.all("hdnActualInst").value=0;
	/*var d= new Date();
	document.all("txtReceivedOn").value=[d.getDate(),
                    (d.getMonth()),
                    d.getFullYear()].join('/')+
                    ' ' +
                  [ d.getHours(),
                    d.getMinutes(),
                    d.getSeconds()].join(':');*/
    document.all("txtReceivedOn").value='';                
	document.all("txtExecutionDate").value=businessdate;
	document.all("cmdSave").disabled=false;
	try
	{
		document.all("cmdDelete").disabled="disabled";
		document.all("cmdUpdate").disabled="disabled";
		document.all("cmdConfirm").style.display="none";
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
        
        else if (e.name == "txtInstCount" || e.name == "txtSlipNo" || e.name == "txtNoOfAnnexture")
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
		var sHeadOfficeLocationId = "000000";
		var CurrLocationId = window.parent.frames("Header").document.all("lblBranch").innerText;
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
		GET_DECRIPTION_FOR_CODE('GETNWARDSLIPSCLIENT','GETINWARDCLIENT',ValueCSV,'txtClientId,optClient,optPOA,optDDPI');//CHANGE BYP
		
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
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE id="Table2" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD align="left"><asp:label id="lblTitle" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small"
								CssClass="pageTitle"> Inward Slip Entry</asp:label></TD>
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
										<TABLE id="Table4" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="1" width="100%" border="1">
											<TR>
												<TD style="HEIGHT: 23px">Slip No</TD>
												<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtSeries" style="WIDTH: 55px; HEIGHT: 20px" maxLength="8"
														size="3" name="Text1" runat="server"><INPUT class="InputText" id="txtSlipNo" onblur="GetClient_ID();" style="WIDTH: 80px; HEIGHT: 20px"
														maxLength="10" size="8" name="txtSlipNo" runat="server"></TD>
												<TD style="HEIGHT: 23px">Instruction&nbsp;</TD>
												<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtInstType" style="WIDTH: 182px; DISPLAY: none; HEIGHT: 20px; VISIBILITY: hidden"
														readOnly size="25" name="Text1" runat="server"><SELECT id="ddlInstCode" onchange="SetInstCount();GetClient_ID();" name="ddlInstCode" runat="server"></SELECT></TD>
												<TD style="HEIGHT: 23px">Inst Count</TD>
												<TD style="HEIGHT: 23px"><INPUT class="InputText" onkeypress="chkInstCount()" id="txtInstCount" style="WIDTH: 62px; HEIGHT: 20px"
														maxLength="4" size="5" value="01" name="txtInstCount" runat="server" Width="72"></TD>
												<TD style="HEIGHT: 23px"></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px">Issue Type</TD>
												<TD style="HEIGHT: 20px"><INPUT id="optClient" type="radio" CHECKED value="optClient" name="optIssueType" runat="server">&nbsp;Client&nbsp;
													<INPUT id="optPOA" onclick="optPOA_Click()" type="radio" value="optPOA" name="optIssueType"
														runat="server">POA&nbsp;&nbsp;

                                                  <%--  //byp--%>

                                                    <INPUT id="optDDPI"  type="radio" value="optDDPI" name="optIssueType"
														runat="server">DDPI&nbsp;&nbsp;


                                                     <%--<INPUT id="optDDPI" onclick="optDDPI_Click()" type="radio" value="optPOA" name="optIssueType"
														runat="server">DDPI&nbsp;&nbsp;
--%>



                                                   <%-- //end--%>
												</TD>
												<TD style="HEIGHT: 20px">Client/POA Id/DDPI</TD>  <%--//CHANGE BYP--%>
												<TD style="HEIGHT: 20px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 65px; HEIGHT: 20px" onclick="optClient_Click()"
														maxLength="8" size="13" name="txtClientId" runat="server"></TD>
												<TD style="HEIGHT: 20px">Execution Date</TD>
												<TD style="HEIGHT: 20px"><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 84px; HEIGHT: 20px" maxLength="10"
														onchange="ExecutionDate_onchange()" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server" Width="70"></TD>
												<TD style="HEIGHT: 20px"></TD>
											</TR>
											<TR>
												<TD>Received On</TD>
												<TD><INPUT class="InputText" id="txtReceivedOn" style="WIDTH: 136px; HEIGHT: 20px" maxLength="19"
														size="17" name="txtReceivedOn" runat="server" Width="70"></TD>
												<TD>Receipt Mode</TD>
												<TD colSpan="3"><SELECT id="lstInstRcptMode" onchange="lstInstRcptMode_onchange()" name="lstInstRcptMode"
														runat="server">
														<OPTION value="0" selected>By Hand</OPTION>
														<OPTION value="1">By Fax</OPTION>
														<OPTION value="2">By Branch Fax</OPTION>
														<OPTION value="3">By Electronic</OPTION>
													</SELECT>&nbsp;&nbsp;&nbsp;
													<asp:checkbox id="chkLate" runat="server" Text="Is Late" Height="20px"></asp:checkbox>&nbsp;&nbsp;&nbsp;
													<asp:checkbox id="chkHardCopy" runat="server" Text="Hard Copy" Height="20px" Checked="True"></asp:checkbox></TD>
												<TD></TD>
											</TR>
											<TR id="trClientSettlementDtl">
												<TD>Target Client/ CM Id</TD>
												<TD><INPUT class="InputText" id="txtTargetClientId" style="WIDTH: 137px; HEIGHT: 20px" maxLength="8"
														name="txtTargetClientId" runat="server" Height="20" WIDTH="137">&nbsp;<BUTTON class="InputButton" id="cmdSearchTargetClient" style="WIDTH: 20px; HEIGHT: 20px"
														onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
												<TD>Settlement No</TD>
												<TD colSpan="3"><INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 147px; HEIGHT: 20px" size="19"
														name="txtSettlementNo" runat="server" Height="20" WIDTH="133">&nbsp;<BUTTON class="InputButton" id="cmdSearchSettlementNo" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														onclick="cmdSearchSettlementNo_Onclick();" runat="server">...</BUTTON></TD>
												<TD></TD>
											</TR>
											<tr>
												<td colSpan="2"><asp:label style="Z-INDEX: 0" id="lblRcvdAtHo" runat="server">Received At HO</asp:label><asp:checkbox style="Z-INDEX: 0" id="chkRcvdAtHo" runat="server" Width="10px" Height="20px" Text=" "></asp:checkbox></td>
												<td>No Of Annexure</td>
												<TD colSpan="3"><INPUT style="Z-INDEX: 0; WIDTH: 62px; HEIGHT: 20px" id="txtNoOfAnnexture" class="InputText"
														onkeypress="chkInstCount()" maxLength="3" width="72" size="5" name="txtInstCount" runat="server"></TD>
												<td></td>
											</tr>
											<TR>
												<TD colSpan="2"></TD>
												<TD align="right" colSpan="5"><INPUT id="hdnWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnWarnings"
														runat="server"><INPUT id="hdnSuppressWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnSuppressWarnings" runat="server"><INPUT id="hdnSeries" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
														runat="server"><INPUT id="hdnSlipNo" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
														runat="server"><INPUT id="hdnActualInst" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnActualInst">
													<INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="cmdNew_Click();" type="button" value="New" name="cmdNew" runat="server">&nbsp;<asp:button id="cmdReloadValues" accessKey="R" runat="server" Width="80px" CssClass="inputButton"
														Text="Reset" Height="20px" Visible="False" BorderStyle="Groove"></asp:button>&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return validateEntry('SAVE');" type="submit" value="Save" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="U"
														onclick="return validateEntry('UPDATE')" type="submit" value="Update" name="Submit1" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfirm" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
														onclick="return validateEntry('SAVE')" type="submit" value="Confirm" name="cmdConfirm" runat="server"><INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues" runat="server">
													<INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="D"
														type="submit" value="Delete" name="cmdDelete" runat="server"><INPUT id="hdnDefaultValuesXml" style="WIDTH: 18px; HEIGHT: 15px" type="hidden" size="1"
														name="hdnDefaultValues" runat="server">
												<TD><INPUT id="hdnTimeStamp" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnTimeStamp"
														runat="server" width="0px"></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
							</table>
							<asp:label id="Label1" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle">View  Inward Entries</asp:label>
							<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								borderColor="black">
								<TR>
									<TD>
										<TABLE id="Table3" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" border="1">
											<tr>
												<td>Instruction&nbsp;Type&nbsp;
												</td>
												<td><asp:dropdownlist id="ddlInstCodeSearch" runat="server"></asp:dropdownlist></td>
												<td>&nbsp;Slip No</td>
												<td><INPUT class="InputText" id="txtSearchSlipSeries" style="WIDTH: 59px; HEIGHT: 20px" tabIndex="0"
														maxLength="8" size="4" name="txtSlipNo" runat="server"><INPUT class="inputText" id="txtSearchSlipNo" style="HEIGHT: 20px" maxLength="18" size="12"
														name="Text1" runat="server">
												</td>
											</tr>
											<TR>
												<TD>Client Id&nbsp;</TD>
												<TD><INPUT class="InputText" id="txtSearchClientId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
														size="8" name="txtSearchClientId" runat="server"></TD>
												<TD>Location</TD>
												<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" maxLength="15"
														onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
														type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp;<INPUT class="inputtext" id="txtLocationName" style="WIDTH: 124px; HEIGHT: 20px" readOnly
														maxLength="15" size="15" name="txtLocationName" runat="server"></TD>
											</TR>
											<TR>
												<TD>Entry&nbsp;Date From&nbsp;&nbsp;</TD>
												<TD><INPUT class="InputText" id="txtRecievedOnFrom" style="WIDTH: 81px; HEIGHT: 20px" maxLength="10"
														size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;To <INPUT class="InputText" id="txtRecievedOnTo" style="WIDTH: 82px; HEIGHT: 20px" maxLength="10"
														size="8" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
												<TD colSpan="2"><INPUT id="chkavailable" type="checkbox" name="chkavailable" runat="server">&nbsp;View 
													Available Slips Only</TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 26px">Received At Ho
												</TD>
												<TD style="HEIGHT: 26px"><SELECT id="lstRcvdAtHo" style="WIDTH: 156px" name="lstRcvdAtHo" runat="server">
														<OPTION value="All" selected>All</OPTION>
														<OPTION value="Y">Received At Ho</OPTION>
														<OPTION value="N">Not Received At Ho</OPTION>
													</SELECT></TD>
												<TD style="HEIGHT: 26px">Recpt Mode</TD>
												<TD style="HEIGHT: 26px" align="left"><SELECT id="lstReceiptMode" name="lstInstRcptMode" runat="server">
														<OPTION value="ALL" selected>All</OPTION>
														<OPTION value="0">By Hand</OPTION>
														<OPTION value="1">By Fax</OPTION>
														<OPTION value="2">By Branch Fax</OPTION>
													</SELECT></TD>
											</TR>
											<TR id="DispatchSrNo">
												<TD style="HEIGHT: 26px">Dispatch Sr. No From</TD>
												<TD style="HEIGHT: 26px"><INPUT class="inputText" id="txtFromDispatchSrNo" style="WIDTH: 85px; HEIGHT: 20px" maxLength="8"
														onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromDispatchSrNo" runat="server">&nbsp;To
													<INPUT class="inputText" id="txtToDispatchSrNo" style="WIDTH: 85px; HEIGHT: 20px" maxLength="8"
														size="8" name="txtToDispatchSrNo" runat="server"></TD>
												<TD style="HEIGHT: 26px"></TD>
												<TD style="HEIGHT: 26px" align="right"></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 26px"></TD>
												<TD style="HEIGHT: 26px"><INPUT id="hdnInstructionCode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnInstructionCode"><INPUT id="hdnSlipSeries" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnSlipSeries"><INPUT id="hdnSlipNoScannedSlip" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnSlipNoScannedSlip"></TD>
												<TD style="HEIGHT: 26px"></TD>
												<TD style="HEIGHT: 26px" align="right"><asp:button id="cmdSearch" accessKey="E" runat="server" Width="80px" CssClass="InputButton"
														Text="Search" Height="20px"></asp:button></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 26px" colSpan="4"><asp:button runat="server" CssClass="InputButton" Width="24px" Height="18px" Text="<<" id="cmdFirst"></asp:button><asp:button id="CmdPrev" accessKey="<" runat="server" Width="24px" CssClass="Inputbutton" Text="<"
														Height="18px" CausesValidation="False"></asp:button>Page
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
													<asp:button id="cmdNext" accessKey=">" runat="server" Width="26px" CssClass="Inputbutton" Text=">"
														Height="18px" CausesValidation="False"></asp:button><asp:button runat="server" CssClass="InputButton" Width="23px" Height="18px" Text=">>" ID="cmdLast"></asp:button></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 26px" colSpan="4"><asp:xml id="xmlInwardSlips" runat="server" TransformSource="css/InwardSlips.xslt"></asp:xml></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 26px"></TD>
												<TD style="HEIGHT: 26px"></TD>
												<TD style="HEIGHT: 26px"></TD>
												<TD style="HEIGHT: 26px" align="right"><INPUT class="inputbutton" id="cmdSetHardCopyRcvd" style="WIDTH: 100px; HEIGHT: 20px" disabled
														type="submit" value="Hard Copy Rcvd" name="cmdSetHardCopyRcvd" runat="server">
													<INPUT class="inputbutton" id="cmdRcvdAtHo" style="WIDTH: 100px; HEIGHT: 20px" disabled
														type="submit" value="Received At Ho" name="cmdRcvdAtHo" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
