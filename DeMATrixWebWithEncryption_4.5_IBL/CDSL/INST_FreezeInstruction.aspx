<%@ Page language="c#" Codebehind="INST_FreezeInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_FreezeInstruction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_FreezeInstruction</title>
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
		
	function getScannedSlipInputs()
		{
			var instCode;
			instCode="S";
			
			var retStr = instCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
			return retStr ;
			
		}
	function clearDetails()
	{
		document.all("txtInstNo").value = "" ;
		document.all("txtClientId").value = "" ;
		document.all("lstFrzLevel").selectedIndex  = 0 ;
		document.all("txtISIN").value = "" ;
		document.all("txtQty").value = "" ;
		document.all("txtExecutionDate").value = "dd/mm/yyyy" ;
		document.all("lstFrzReason").selectedIndex  = 0 ;
		document.all("lblInstNo").style.display = "none";
		document.all("txtInstNo").style.display = "none";
		
		document.all("txtFrzDesc").value = "" ;
		document.all("txtRemark").value = "" ;
		document.all("txtStatus").value = "" ;
		//document.all("txtBusinessdate").value = "dd/mm/yyyy" ;
		document.all("txtExpiryDate").value = "dd/mm/yyyy" ;
		document.all("optFreeze").checked=true;
		document.all("rdopartial").checked=true;
		document.all("lstFreezeInitiatedBy").selectedIndex  = 0 ;
		document.all("lstFrzSubOpt").selectedIndex  = 0 ;
	}  
	function clearSearchDetails()
	{
		document.all("lstSrFrzLevel").selectedIndex  = 0 ;
		document.all("lstSrFrzReason").selectedIndex  = 0 ;
		document.all("txtFromClientId").value = "" ;
		document.all("txtToClientId").value = "" ;
		document.all("txtSrISIN").value = "" ;
		//document.all("txtSearchStatus").value = "" ;
		//document.all("txtUnfreezeDesc").value = "" ;
		//document.all("txtUserRemarkUnFrz").value = "" ;
		document.all("lstInstType").selectedIndex  = 0 ;
		document.all("lstSrFrzReason").selectedIndex  = 0 ;
		document.all("txtEntryOnFrm").value = "dd/mm/yyyy" ;
		document.all("txtEntryOnTo").value = "dd/mm/yyyy" ;
		document.all("txtInstIdFrom").value = "" ;
		document.all("txtInstIdTo").value = "" ;
		document.all("txtInstructionNoFrom").value = "" ;
		document.all("txtInstructionNoTo").value = "" ;
		document.all("lstStatus").selectedIndex  = 0 ;
	}
	function cmdSearchISIN_onclick()
	{
		var oArg = new Object();	
		oArg.AcctType = 'ACTIVE';
		var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
		if (retVal != null)
		{								
			document.getElementById("txtISIN").value = retVal.Isin;	
		//	document.getElementById("txtISINShortName").value 
		//		= retVal.CompanyName + retVal.IsinShortName;					
	
		} 			
	}	
	
	function cmdSearchISIN1_onclick()
	{
		var oArg = new Object();	
		oArg.AcctType = 'ACTIVE';
		var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
		if (retVal != null)
		{								
			document.getElementById("txtSrISIN").value = retVal.Isin;	
			//	document.getElementById("txtISINShortName").value 
			//		= retVal.CompanyName + retVal.IsinShortName;					
		
		} 			
	}	
	function cmdSearchClient_onClick()
	{
	
		var retVal; 
		var oArg = new Object();
		//oArg.AcctType="CM";

		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			document.all("txtDpId").value=retVal.ClientId.substring(1,8);
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);
			
		}
	}
	
	/*
	function cmdSearchClient1_OnClick()
	{
	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="CM";

		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			
			document.all("txtSrCId").value=retVal.ClientId;
		}
	}
	
	*/
	function optFreeze_onClick()
{
	document.all("optFreeze").checked=true;
	document.all("lblStatus").style.display="none";
	document.all("txtStatus").style.display="none";
	
	document.all("lblFreezeLEvel").style.display="inline";
	document.all("lblFreezeReason").style.display="inline";
	
	document.all("cmdUnfreeze").style.display="none";
	document.all("cmdReject").style.display="none";
	document.all("cmdCancel").style.display="none";
	document.all("cmdRelease").style.display="none";
	document.all("cmdSetRejectionReason").style.display="none";
	document.all("cmdSave").style.display="inline";
	document.all("cmdClear").style.display="inline";
	document.all("cmdNew").style.display="none";
	document.all("lstFrzLevel").style.display="inline";
	document.all("lstFrzReason").style.display="inline";

}
function optUnfreeze_onClick()
{
	document.all("optUnfreeze").checked=true;
	document.all("lblFreezeLEvel").style.display="none";
	document.all("lblFreezeReason").style.display="none";
	document.all("lblStatus").style.display="none";
	document.all("txtStatus").style.display="none";
	
	document.all("cmdUnfreeze").style.display="none";
	document.all("cmdReject").style.display="none";
	document.all("cmdCancel").style.display="none";
	document.all("cmdRelease").style.display="none";
	document.all("cmdSetRejectionReason").style.display="none";
	document.all("cmdSave").style.display="inline";
	document.all("cmdClear").style.display="inline";
	document.all("cmdNew").style.display="none";
	document.all("lstFrzLevel").style.display="none";
	document.all("lstFrzReason").style.display="none";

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
	function bodyonload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		document.all("txtExecutionDate").value = businessdate ;
		document.all("txtExpiryDate").value = businessdate ;
		document.all("txtBusinessDate").value = businessdate ;
		document.all("hdnBusinessDate").value = businessdate ;
		addhandlers(document.all);  
		InitializeMenuArea();
	
	}


function addhandlers(f)
{
	for(var i = 0; i < f.length; i++)
	{	
		var e = f[i];             
	 
	 	if (e.name == "txtExecutionDate" || e.name == "txtExpiryDate" || e.name =="txtBusinessdate")
		{        
			//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
			e.onkeydown = new Function("date_onkeydown();");
			continue;				
		}        
		// numbers         
		else if (e.name == "txtClientId")
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}   
		else if ( (e.name == "txtFromClientId")||
				  (e.name == "txtToClientId") ||
				  (e.name == "txtStatus") )
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}  
		else if (e.name == "txtQty")
		{        
			e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
			continue;
		}        
		else if (e.name == "txtISIN")
		{    
			e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
			continue;
		}     	
		else if (e.name == "txtSrISIN")
		{        
			e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
			continue;
		}     
		else if (e.name == "txtRemark" || e.name == "txtFrzDesc")
		{
			e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			continue;
		}
	}

}

function cmdValuation_onclick()
{
	var IsinNo = document.all("txtISIN").value;
	var Quantity = document.all("txtQty").value;
	
	var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		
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
		//alert(sErr);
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
	
	return;
}
	
function cmdHoldings_Click()
{
	var sClient;
	var sISIN;
	var sDate;
	if(document.all("txtClientId").value.length==0)
	{
		alert("Please enter Source Client ID");
		return;
	}
	else
	{
		sClient = document.all("txtClientId").value;	
	}
	
	if( document.all("txtISIN").value.length==0)
		sISIN = 'IN';
	else
		sISIN = document.all("txtISIN").value;
			
	//sDate = document.all("txtBusinessDate").value;
	var retVal;
	var oArg = new Object();
	oArg.clientid=sClient;
	oArg.isin=sISIN;
	oArg.date=sDate;
	retVal = window.showModalDialog("../CDSL/FrameClientHolding.htm",oArg); 
	if(retVal != null)
	{
		document.all("txtISIN").value=retVal.Isin;
		//document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
	}
	return;
		
}
	function validateSearchFilter()
		{
			
			var sErrors="";
			
			if(((document.all("txtEntryOnFrm").value=="dd/mm/yyyy") || (document.all("txtEntryOnFrm").value=="")))
			{
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
			}
			
			else
			{
				if((document.all("txtEntryOnTo").value=="dd/mm/yyyy") || (document.all("txtEntryOnTo").value==""))
				{
					
					sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				            
				}
			}
			if((document.all("txtExecDtFrom").value=="dd/mm/yyyy") || (document.all("txtExecDtFrom").value==""))
			{
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				
			}
			else
			{
				if((document.all("txtExecDtTo").value=="dd/mm/yyyy") || (document.all("txtExecDtTo").value==""))
				{
					
					sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				            
				}
			}
			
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
function validateForm()
	{
		var sErrors="";
		//if(document.all("txtInstNo").value.length==0)
		//sErrors = sErrors +"<LI>"+ "Required : Instruction Id";
	
		if(document.all("txtClientId").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : Client Id";
 
		if(document.all("txtISIN").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : ISIN";

		if(document.all("txtQty").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Required : Quantity";
		}
		else
		{
			if(!ValidateQuantity(document.all("txtQuantity").value))
				{
					return false;
				}
		}
		if(document.all("txtQty").value=="0")
		{
			sErrors = sErrors +"<LI>" + "Quantity can not be zero(0).";
		}
		
	//	if(document.all("txtStatus").value.length==0)
	//	sErrors = sErrors +"<LI>" + "Required : Status";
	
		
		var expdate =  document.all("txtExpiryDate").value;
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		if(expdate.length==0)
		sErrors = sErrors +"<LI>" + "Required : Expiry Date";	
		else if (isDate(expdate)==0)
		sErrors = sErrors +"<LI>" + "Expiry date Invalid ";
		else if((isDate(expdate,'dd/mm/yyyy')) < isDate(businessdate,'dd/mm/yyyy'))
		{
				sErrors = sErrors +"<LI>" + "Expiry Date Can Not Be Less Than Businessdate.";	
		}
		
		
		var sdate =  document.all("txtExecutionDate").value
		if(sdate.length==0)
		sErrors = sErrors +"<LI>" + "Required : Execution Date";	
		else if (isDate(sdate)==0)
		sErrors = sErrors +"<LI>" + "Execution date Invalid ";
		else if((isDate(expdate,'dd/mm/yyyy')) < isDate(businessdate,'dd/mm/yyyy'))
		{
				sErrors = sErrors +"<LI>" + "Activation Date Can Not Be Less Than Businessdate.";	
		}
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
			document.all("divErrors").innerHTML = sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("DivToggleErros").style.display="block";
			document.all("DivToggleErros").style.visibility="visible";		
			return false;			
		}	
}	
		</script>
	</HEAD>
	<body onload="bodyonload()">
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 101; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<FORM id="INST_FreezeInstruction" method="post" runat="server">
				<TABLE id="mainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px"
								CssClass="pageTitle" Height="20px">Freeze ISIN</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="TblInputFld" borderColor="#ffffff" width="100%" border="1">
					<TR>
						<TD vAlign="top" width="50%">
							<TABLE width="50%">
								<TR>
									<TD width="12%">Instruction Type</TD>
									<TD><INPUT id="optFreeze" onclick="optFreeze_onClick();" type="radio" value="freeze" name="RadioGroup"
											runat="server">&nbsp;Freeze <INPUT id="optUnfreeze" onclick="optUnfreeze_onClick();" type="radio" value="unfreeze"
											name="RadioGroup" runat="server">&nbsp;Unfreeze</TD>
								</TR>
								<TR>
									<TD width="12%">Business Date</TD>
									<TD><INPUT class="inputtext" id="txtBusinessDate" style="WIDTH: 88px; HEIGHT: 20px" readOnly
											type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtBusinessDate" runat="server"></TD>
								</TR>
								<TR>
									<TD><asp:label id="lblInstNo" runat="server" Width="96px">Instruction Id</asp:label></TD>
									<TD><INPUT class="inputtext" id="txtInstNo" style="WIDTH: 105px; HEIGHT: 20px" readOnly size="9"
											name="txtInstNo" runat="server">&nbsp;
									</TD>
								</TR>
								<TR>
									<TD>Client Id</TD>
									<TD><INPUT class="InputText" id="txtDpId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="0" maxLength="8"
											size="6" name="txtDpId" runat="server" Width="137" Height="20px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" onchange="addZerosToLeft(this);" size="9" name="txtClientId" runat="server" Width="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_onClick();"
											tabIndex="0" type="button" runat="server" value="Save">...</BUTTON>
									</TD>
								</TR>
								<TR>
									<TD>Freeze Initiated By</TD>
									<TD><select id="lstFreezeInitiatedBy" name="lstFreezeInitiatedBy" runat="server">
											<option value="1" selected>DP</option>
											<option value="2">BO</option>
										</select>&nbsp; Sub Option &nbsp;
										<select id="lstFrzSubOpt" name="lstFrzSubOpt" runat="server">
											<OPTION value="1" selected>Lien</OPTION>
											<OPTION value="2">Statutory Bodies</OPTION>
										</select></TD>
								</TR>
								<TR>
									<TD><asp:label id="lblFreezeLevel" runat="server" Width="104px">Frozen For</asp:label></TD>
									<TD><SELECT id="lstFrzLevel" style="WIDTH: 96px" name="lstFrzenFor" runat="server"></SELECT>&nbsp;</TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="inputtext" id="txtISIN" style="WIDTH: 91px; HEIGHT: 20px" maxLength="12"
											size="6" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
											tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
								</TR>
								<TR>
									<TD>Quantity</TD>
									<TD><input id="rdopartial" type="radio" CHECKED value="Partial" name="rdoQuantity">&nbsp;Partial&nbsp;&nbsp;&nbsp;<input id="rdoFull" type="radio" value="Full" name="rdoQuantity">&nbsp;Full&nbsp;
										<INPUT class="inputtext" id="txtQty" style="WIDTH: 91px; HEIGHT: 20px" maxLength="16" size="6"
											name="txtQty" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdValuation" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
											accessKey="v" onclick="cmdValuation_onclick();" name="cmd" type="button" runat="server" value="...">V</BUTTON>&nbsp;<BUTTON class="InputButton" id="cmdHolding" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
											accessKey="h" onclick="cmdHoldings_Click();" name="cmd" type="button" runat="server" value="...">H</BUTTON></TD>
								</TR>
								<TR>
									<TD>Activation Date</TD>
									<TD style="HEIGHT: 16px"><INPUT class="inputtext" id="txtExecutionDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
											size="9" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
								</TR>
								<TR>
									<TD>Freeze Expiry Date</TD>
									<TD><input class="inputtext" id="txtExpiryDate" style="WIDTH: 91px; HEIGHT: 20px" type="text"
											maxLength="10" size="9" value="dd/mm/yyyy" name="txtExpiryDate" runat="server">
									</TD>
									<TD>&nbsp;
									</TD>
								</TR>
								<TR>
									<TD><asp:label id="lblFreezeReason" runat="server" Width="104px">Freeze Reason</asp:label></TD>
									<TD><SELECT id="lstFrzReason" style="WIDTH: 208px" name="lstFrzLevel" runat="server"></SELECT>
									</TD>
								</TR>
								<TR>
									<TD>User Remark</TD>
									<TD><INPUT class="inputtext" id="txtRemark" style="WIDTH: 208px; HEIGHT: 20px" maxLength="50"
											size="29" name="txtRemark" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>Description</TD>
									<TD><INPUT class="inputtext" id="txtFrzDesc" style="WIDTH: 208px; HEIGHT: 20px" maxLength="50"
											size="29" name="txtFrzDesc" runat="server">
									</TD>
								</TR>
								<TR>
									<TD><asp:label id="lblStatus" runat="server" Width="64px">Status</asp:label></TD>
									<TD style="HEIGHT: 19px"><INPUT class="inputtext" id="txtStatus" style="WIDTH: 208px; HEIGHT: 20px" readOnly size="29"
											name="txtStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
											runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnInstId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
											runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
											name="hdnInstCode" runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
											runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 81px; HEIGHT: 20px" accessKey="N"
											onclick="clearDetails();" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 81px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save" name="cmdSave" runat="server"><INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 81px; HEIGHT: 20px" type="submit"
											value="Update" runat="server"><INPUT class="InputButton" id="cmdUnfreeze" style="WIDTH: 81px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Unfreeze" name="cmdUnfreeze" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClearDetails" style="WIDTH: 81px; HEIGHT: 20px" accessKey="C"
											onclick="clearDetails();" type="button" value="Clear" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 81px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server">&nbsp;<INPUT class="inputButton" id="cmdReject" style="WIDTH: 81px; HEIGHT: 20px" onclick=" return RejectInst();"
											type="submit" value="Reject" name="cmdReject" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 81px; HEIGHT: 20px" accessKey="x"
											type="submit" value="Release" name="cmdRelease" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCancel" style="WIDTH: 81px; HEIGHT: 20px" onclick="return CancelInst();"
											type="submit" value="Cancel" name="cmdCancel" runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" width="20%" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" width="50%">
							<TABLE>
								<TR>
									<TD>Freeze Level</TD>
									<TD><SELECT id="lstSrFrzLevel" style="WIDTH: 204px" name="lstSrFrzLevel" runat="server">
											<OPTION selected>ALL</OPTION>
										</SELECT>
									</TD>
								</TR>
								<TR>
									<TD>Freeze Reason</TD>
									<TD><SELECT id="lstSrFrzReason" style="WIDTH: 204px" name="lstSrFrzReason" runat="server">
											<OPTION selected>ALL</OPTION>
										</SELECT>
										</SELECT></TD>
								</TR>
								<TR>
									<TD>Client Id&nbsp;&nbsp;&nbsp; From</TD>
									<TD><INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											onchange="CopyTo(this.value,'txtToClientId')" size="8" name="txtClientId" runat="server">&nbsp;To&nbsp;
										<INPUT class="inputtext" id="txtToClientId" style="WIDTH: 100px; HEIGHT: 20px" maxLength="16"
											size="8" name="txtClientId" runat="server"></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="inputtext" id="txtSrISIN" style="WIDTH: 91px; HEIGHT: 20px" maxLength="12"
											size="8" name="txtSrISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN1_onclick()"
											tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON>
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 13px">BO Status</TD>
									<TD style="HEIGHT: 13px"><asp:dropdownlist id=lstStatus runat="server" Width="226px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
										</asp:dropdownlist></TD>
								</TR>
								<TR>
									<TD>Freeze Status</TD>
									<TD><SELECT id="lstInstType" style="WIDTH: 156px" name="lstInstType" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="F">Freeze</OPTION>
											<OPTION value="U">Unfreeze</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD>Entry On</TD>
									<TD><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
											name="txtEntryOnFrm" runat="server">&nbsp;To <INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Exec Date</TD>
									<TD><INPUT class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtExecDtFrom" runat="server">&nbsp;To
										<INPUT class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Inst Id</TD>
									<TD><INPUT class="inputtext" id="txtInstIdFrom" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											onchange="CopyTo(this.value,'txtInstIdTo')" size="8" name="txtInstIdFrom" runat="server">&nbsp;To
										<INPUT class="inputtext" id="txtInstIdTo" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											size="8" name="txtInstIdTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Instruction No</TD>
									<TD><INPUT class="inputtext" id="txtInstructionNoFrom" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											onchange="CopyTo(this.value,'txtInstructionNoTo')" size="8" name="txtInstructionNoFrom"
											runat="server">&nbsp;To <INPUT class="inputtext" id="txtInstructionNoTo" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											size="8" name="txtInstructionNoTo" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD align="right"><INPUT class="inputButton" id="cmdClear" style="WIDTH: 81px; HEIGHT: 20px" accessKey="L"
											onclick="clearSearchDetails();" type="button" value="Clear" name="cmdClear" Width="90px" Height="20px">&nbsp;<INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 81px; HEIGHT: 20px" accessKey="e"
											onclick="return validateSearchFilter();" type="submit" value="Search" name="cmdSearchClient" runat="server"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">
										<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label><INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
										<asp:label id="lblTotalRecords" runat="server" Width="106px"></asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="2"><asp:xml id="XmlFreezeInst" runat="server" TransformSource="css/FreezeInstruction.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
		<div id="Div1" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="Span1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
