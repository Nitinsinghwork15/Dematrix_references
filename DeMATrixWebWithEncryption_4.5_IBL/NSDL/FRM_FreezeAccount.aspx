<%@ Page language="c#" Codebehind="FRM_FreezeAccount.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_FreezeAccount" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_FreezeAccount</title>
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
		
	
	function clearDetails()
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		document.all("txtExecDate").value = businessdate ;
		
		document.all("txtInstNo").value = "" ;
		document.all("txtClientId").value = "" ;
		document.all("txtClientName").value = "" ;
		document.all("optFreeze").checked=true;
		if(document.all("optFreeze").checked==true)
		{
			document.all("lstFrzLevel").selectedIndex  = 0 ;
			document.all("lstFrzReason").selectedIndex  = 0 ;	
		}
		
		document.all("txtQty").value = "" ;
		
		//document.all("txtUnfreezeDesc").value = "" ;
		//document.all("txtUserRemarkUnFrz").value = "" ;
		document.all("txtFrzDesc").value = "" ;
		document.all("txtRemark").value = "" ;
		document.all("txtStatus").value = "" ;
		
		document.all("divErrors").style.display="none";
		clearSearchDetails();
		
	}
	function CancelInst()
	{
	  try
	  {
		//var InstId =  document.all("txtInstId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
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
		//var InstId =  document.all("txtInstId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}
			
	  }
	  catch(e)
	  {
			return false;
	  }			
 	 }
 	
	 function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
	//	var currInstId =  document.all("txtInstId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode="S";
		
	//	if(document.all("optFreeze").checked==true)
	//		instCode="S";
	//	else
	//		instCode="T";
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
	function clearSearchDetails()
	{
		
		document.all("lstSrFrzLevel").selectedIndex  = 0 ;
		document.all("lstSrFrzReason").selectedIndex  = 0 ;
		document.all("txtFromClientId").value = "" ;
		document.all("txtToClientId").value = "" ;
	//	document.all("txtSrISIN").value = "" ;
		document.all("txtEntryOnFrm").value = "dd/mm/yyyy" ;
		document.all("txtEntryOnTo").value = "dd/mm/yyyy" ;
		document.all("txtExecDtFrom").value = "dd/mm/yyyy" ;
		document.all("txtExecDtTo").value = "dd/mm/yyyy" ;
	//	document.all("ResultSpan").style.display="block";

	}
	function cmdSearch_onClick()
	{
		if ((document.all("txtEntryOnFrm").value !="dd/mm/yyyy") && (document.all("txtEntryOnTo").value=="dd/mm/yyyy"))
		{
			alert("Please Enter Valid Date Range");
		}
		if ((document.all("txtExecDtFrom").Value !="dd/mm/yyyy") && (document.all("txtExecDtTo").Value=="dd/mm/yyyy"))
		{
			alert("Please Enter Valid Date Range");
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
				
		} 			
	}	
	function DisplayOperationResult()
	{
	}
	function searchClient()
	{
		var retVal; 
		var oArg = null;
		//oArg.AcctType="CM";

		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			document.all("txtClientId").value=retVal.ClientId;
			document.all("txtClientName").value=retVal.FirstHolderName;;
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
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		document.all("txtExecDate").value = businessdate ;
		document.all("hdnBusinessDate").value = businessdate ;
		
		addhandlers(document.all);
		InitializeMenuArea();
		
	
	}


function addhandlers(f)
{
	for(var i = 0; i < f.length; i++)
	{	
		var e = f[i];             
	 
	 	if (e.name == "txtExecDate")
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
		     
	}

}

function cmdValuation_onclick()
{
	
	var Quantity = document.all("txtQty").value;
	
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
	
			
	//sDate = document.all("txtBusinessDate").value;
	var retVal;
	var oArg = new Object();
	oArg.clientid=sClient;
	oArg.isin=sISIN;
	oArg.date=sDate;
	retVal = window.showModalDialog("../NSDL/FrameClientHolding.htm",oArg); 
	if(retVal != null)
	{
		
		//document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
	}
	return;
		
}
	
function validateForm()
	{
		var sErrors="";
//		if(document.all("txtInstNo").value.length==0)
	//	sErrors = sErrors +"<LI>"+ "Required : Instruction Id";
	
		if(document.all("txtClientId").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : Client Id";
 
		if(document.all("txtQty").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Required : Quantity";
		}
	//	if(document.all("txtStatus").value.length==0)
	//	sErrors = sErrors +"<LI>" + "Required : Status";
		
		var sdate =  document.all("txtExecDate").value
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		if(sdate < businessdate )
		{
			sErrors = sErrors +"<LI>" + "Execution Date Can Not Be Less Than Businessdate.";	
		}
		if(sdate.length==0)
		sErrors = sErrors +"<LI>" + "Required : Execution Date";	
		else if (isDate(sdate)==0)
		sErrors = sErrors +"<LI>" + "Execution date Invalid ";
 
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
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="INST_FreezeInstruction" method="post" runat="server">
				<table id="mainPanel" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" CssClass="pageTitle" Width="328px" Font-Size="X-Small"
								Font-Bold="True">Freeze Account</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</table>
				<table id="TblInputFld" width="100%">
					<tr>
						<td vAlign="top" width="50%">
							<table>
								<TR>
									<TD width="12%">Instruction Type</TD>
									<TD width="30%">&nbsp;<INPUT id="optFreeze" onclick="optFreeze_onClick();" type="radio" value="freeze" name="RadioGroup"
											runat="server">&nbsp;Freeze <INPUT id="optUnfreeze" onclick="optUnfreeze_onClick();" type="radio" value="unfreeze"
											name="RadioGroup" runat="server">&nbsp;Unfreeze</TD>
								</TR>
								<tr>
									<td width="12%"><asp:label id="lblInstNo" runat="server" Width="104px">Instruction Id</asp:label></td>
									<td width="30%"><input class="inputtext" id="txtInstNo" style="WIDTH: 104px; HEIGHT: 20px" size="12" name="txtInstNo"
											runat="server">
									</td>
								</tr>
								<tr>
									<td style="HEIGHT: 22px">Client Id</td>
									<td style="HEIGHT: 22px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" size="9" name="txtClientId" runat="server" Height="20px" Width="137">
										&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="searchClient();"
											type="button" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtClientName" style="WIDTH: 175px; HEIGHT: 20px" readOnly
											type="text" size="24" name="txtClientName" runat="server" Height="20px" WIDTH="271px">
									</td>
								</tr>
								<tr>
									<td><asp:label id="lblFreezeLevel" runat="server" Width="104px">Freeze Level</asp:label></td>
									<td><SELECT id="lstFrzLevel" style="WIDTH: 248px" name="lstFrzLevel" runat="server"></SELECT>
									</td>
								</tr>
								<tr>
									<td style="HEIGHT: 20px"></td>
									<td style="HEIGHT: 20px">&nbsp;&nbsp; <INPUT class="inputtext" id="txtQty" style="WIDTH: 91px; HEIGHT: 20px" size="6" name="txtQty"
											runat="server">
									</td>
								</tr>
								<tr>
									<td>Execution Date</td>
									<td><input class="inputtext" id="txtExecDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
											size="9" name="txtExecDate" runat="server">
									</td>
								</tr>
								<tr>
									<td><asp:label id="lblFreezeReason" runat="server" Width="104px">Freeze Reason</asp:label></td>
									<td><SELECT id="lstFrzReason" style="WIDTH: 208px" name="lstFrzLevel" runat="server"></SELECT>
									</td>
								</tr>
								<tr>
									<td>Description</td>
									<td><input class="inputtext" id="txtFrzDesc" style="WIDTH: 296px; HEIGHT: 20px" size="44" name="txtFrzDesc"
											runat="server">
									</td>
								</tr>
								<tr>
									<td>User Remark</td>
									<td><input class="inputtext" id="txtRemark" style="WIDTH: 296px; HEIGHT: 20px" size="44" name="txtRemark"
											runat="server">
									</td>
								</tr>
								<tr>
									<td><asp:label id="lblStatus" runat="server" Width="72px">Status</asp:label></td>
									<td><input class="inputtext" id="txtStatus" style="WIDTH: 296px; HEIGHT: 20px" size="44" name="txtStatus"
											runat="server">
									</td>
								</tr>
								<TR>
									<TD></TD>
									<TD><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
											name="hdnInstCode" runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnInstId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
											runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
											runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"></TD>
								</TR>
								<tr>
									<td align="right" width="25%" colSpan="2"><INPUT class="InputButton" id="cmdUnfreeze" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Unfreeze" name="cmdUnfreeze" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="clearDetails();" type="button" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save" name="cmdSave" runat="server"><BUTTON class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" type="button"
											runat="server">Update</BUTTON><BUTTON class="InputButton" id="cmdClearDetails" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearDetails();" type="button" runat="server">Clear</BUTTON> <INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
											type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="return CancelInst();"
											type="submit" value="Cancel" name="cmdCancel" runat="server"></td>
								</tr>
							</table>
						</td>
						<td vAlign="top" width="50%">
							<table>
								<tr>
									<td style="WIDTH: 50px; HEIGHT: 21px" width="50">Freeze Level</td>
									<td style="HEIGHT: 21px" width="25%"><SELECT id="lstSrFrzLevel" style="WIDTH: 258px" name="lstFrzLevel" runat="server">
											<OPTION selected>ALL</OPTION>
										</SELECT>
									</td>
								</tr>
								<tr>
									<td style="WIDTH: 50px">Freeze Reason</td>
									<td><SELECT id="lstSrFrzReason" style="WIDTH: 258px" name="lstFrzLevel" runat="server">
											<OPTION selected>ALL</OPTION>
										</SELECT>
										</SELECT></td>
								</tr>
								<tr>
									<td style="WIDTH: 50px; HEIGHT: 24px">Client Id&nbsp;&nbsp;&nbsp;</td>
									<td style="HEIGHT: 24px"><input class="inputtext" id="txtFromClientId" style="WIDTH: 91px; HEIGHT: 20px" maxLength="8"
											size="8" name="txtClientId" runat="server">&nbsp;To <INPUT class="inputtext" id="txtToClientId" style="WIDTH: 91px; HEIGHT: 20px" maxLength="8"
											size="8" name="txtClientId" runat="server"></td>
								</tr>
								<tr>
									<td style="WIDTH: 50px"></td>
									<td>&nbsp;&nbsp;
									</td>
								</tr>
								<tr>
									<td style="WIDTH: 50px">BO Status</td>
									<td><asp:dropdownlist id=lstStatus runat="server" Height="20px" Width="226px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
										</asp:dropdownlist></td>
								</tr>
								<TR>
									<TD style="WIDTH: 50px">Freeze Status</TD>
									<TD><SELECT id="lstInstType" style="WIDTH: 156px" name="lstInstType" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="F">Freeze</OPTION>
											<OPTION value="U">Unfreeze</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 50px; HEIGHT: 15px">Entry On From</TD>
									<TD style="HEIGHT: 15px"><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm"
											runat="server">&nbsp;To <INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 50px">Exec Date</TD>
									<TD><INPUT class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtExecDtFrom" runat="server">&nbsp;To
										<INPUT class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 50px">Inst Id
									</TD>
									<TD><INPUT class="inputtext" id="txtInstIdFrom" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											size="8" name="txtInstIdFrom" runat="server">&nbsp;To <INPUT class="inputtext" id="txtInstIdTo" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											size="8" name="txtInstIdTo" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 50px">Instruction No</TD>
									<TD><INPUT class="inputtext" id="txtInstructionNoFrom" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											size="8" name="txtInstructionNoFrom" runat="server">&nbsp;To <INPUT class="inputtext" id="txtInstructionNoTo" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
											size="8" name="txtInstructionNoTo" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 50px"></TD>
									<TD></TD>
								</TR>
							</table>
							<table>
								<TR>
									<TD align="right" colSpan="3"><INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdSearch_onClick();" type="submit" value="Search" name="cmdSearchClient" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="c"
											onclick="clearSearchDetails();" type="button" value="Clear" name="cmdClear" Height="20px"
											Width="90px"></TD>
									<!--	<TD align="right" colSpan="3"><INPUT class="inputbutton" id="Submit1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											type="submit" value="Search" name="cmdSearchClient" runat="server">&nbsp; <INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="c"
											onclick="clearSearchDetails();" type="button" value="Clear" name="cmdClear" Height="20px" CssClass="inputButton" Width="90px"></TD>
								--></TR>
								<TR>
									<TD style="HEIGHT: 21px" width="100%" colSpan="4"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">
										<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
										<asp:label id="lblTotalRecords" runat="server" Width="106px"></asp:label></TD>
								</TR>
								<tr>
									<td width="100%"><asp:xml id="XmlFreezeAcct" runat="server" TransformSource="css/FreezeAccount.xslt"></asp:xml></td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>
