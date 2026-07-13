<%@ Page language="c#" Codebehind="POA_Mapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.POA_Mapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>POA Client Mapping</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
	
function ClearAll()
{

}
function cmdSearchBranchCode_Onclick()
{
	var retVal; 
	retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm"); 
	if (retVal 	!= null) 
	{ 
		document.all("txtBranchCode").value=retVal.BranchCode; 
		document.all("txtName").value=retVal.BranchName; 
	} 
	return;
}

 function chkUnAssigned_onclick(chkflag)
 {
	if(chkflag == true)
	{
	document.all("txtPOACode").value="";
	document.all("txtSourcePOADesc").value="";
	document.all("txtPOACode").readOnly=true;
	document.all("cmdSchemeSearch").disabled="disabled";
	}
	else
	{
	document.all("txtPOACode").readOnly=false;
	document.all("cmdSchemeSearch").disabled=false;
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

function HideSaveErrors()
{ 
	if(document.all("DivPreConfirm").style.display=="block")
	{
		document.all("DivPreConfirm").style.display="none";
		document.all("DivPreConfirm").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";

	}
	else
	{
		document.all("DivPreConfirm").style.display="block";
		document.all("DivPreConfirm").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
	}
}		

function ValidateInputForm()
{

	var sErrors="";

	var FromScheme = trim(document.all("txtPOACode").value);
	var ToScheme =trim(document.all("txtAssignPOACode").value);

	var FromClientId = trim(document.all("txtFromClientId").value);
	var ToClientId = trim(document.all("txtToClientId").value);

	if((FromClientId.length != 0) && (ToClientId.length == 0))
		sErrors = sErrors + "<LI> Missing to clientId";

	if((FromClientId.length == 0) && (ToClientId.length != 0))
		sErrors = sErrors + "<LI> Missing from clientId";

		
	var ApplyDate = document.all("txtFromDate").value;
	if(!ValidateDate(ApplyDate))
		sErrors = sErrors + "<LI> Invalid from date";

	var ApplyToDate = document.all("txtToDate").value;
	if(!ValidateDate(ApplyToDate))
		sErrors = sErrors + "<LI> Invalid To date";

	if(document.all("ChkSelectiveClient").checked)
	{
		if(document.all("hdnClientList").value.trim().length < 8)
			sErrors = sErrors + "<LI> Select/Enter ClientIds";

	}

	 
	var chkflag = document.all("chkUnAssigned").checked ;


	/*if((FromScheme == "")&&(chkflag == false))
	{
		sErrors = sErrors + "<LI> either select unassigned client option or from scheme code";
	}*/

	if((FromScheme != "") && (FromScheme == ToScheme))
	{
		sErrors = sErrors + "<LI> From and To POA code can not be same";
	}   


	if((document.all("chkFromAcOpenDate").checked == false) && (document.all("txtFromDate").value=="dd/mm/yyyy"))
	{
		sErrors = sErrors + "<LI> Please Enter From Date";
	}
	if(document.all("txtAssignPOACode").value.length == 0)
		sErrors = sErrors + "<LI> Enter Target POA";
	
	//Date validation
	if(document.all("txtToDate").value=="dd/mm/yyyy")
		sErrors = sErrors + "<LI> Please Enter To Date";

	sErrPOA = ValidateFromDate();
	if(sErrPOA != "")
		sErrors = sErrors + "<LI> " + sErrPOA;

	if(ValidateToDate())
		sErrors = sErrors + "<LI> To Date cannot be less than From date";
	
	var fromDate = document.all("txtFromDate").value ;

	if (fromDate.toString()!= "dd/mm/yyyy" )
	{	
		if (isDate(fromDate)!=1 )		
		{
		alert("Incorrect Entry from date ");
		return (false);
		}
	}
	var toDate = document.all("txtToDate").value ;

	if (toDate.toString()!= "dd/mm/yyyy" )
	{	

		if (isDate(toDate)!=1 )		
		{
		alert("Incorrect Entry from date ");
		return (false);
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
function getBillSchemesSource()
{
	var retVal; 
	
	retVal = window.showModalDialog("FramePOAHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
	document.all("txtPOACode").value=retVal.SchemeCode;
	document.all("txtSourcePOADesc").value=retVal.SchemeDesc;
}
function getBillSchemesTarget()
{
	var retVal; 
	
	retVal = window.showModalDialog("FramePOAHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
		  
	document.all("txtAssignPOACode").value=retVal.SchemeCode;
	document.all("txtTargetPOADesc").value=retVal.SchemeDesc;
}
function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      

        // Dates      
               if (e.name == "txtFromDate") 

			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			if (e.name == "txtToDate") 

			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtAssignPOACode" || e.name == "txtPOACode" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}     
			else if (e.name == "txtFromClientId" ||
					 e.name == "txtToClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}	

	function ChkSelectiveClient_onclick(chkFlag)
	{
		if(chkFlag == true)
		{
		document.all("txtSelClientId").disabled=false;
		}
		else
		{
		document.all("txtSelClientId").value="";
		document.all("txtSelClientId").disabled=true;
		}
	}
	function AddClientToList()
	{
		if(document.all("ChkSelectiveClient").checked == true)
		{
			var SelClientId = document.all("txtDpId1").value+  document.all("txtSelClientId").value;
			if (SelClientId.length != 16)
			{ 
			alert("Enter Valid Client Id");
			if(document.all("ChkSelectiveClient").checked == true)
				document.all("txtSelClientId").focus();
			return;
			}
			document.all("hdnClientList").value = document.all("hdnClientList").value + SelClientId + ',';
			var divHtml = document.all("divClientList").innerHTML ;
			divHtml = divHtml+ "<input type='checkbox' onclick='RemoveClientFromList("+SelClientId+",this.checked)' checked>" +SelClientId;
			document.all("divClientList").innerHTML =divHtml;
			document.all("txtSelClientId").value="";
			document.all("txtSelClientId").focus();
		}
	}
	function RemoveClientFromList(ClientId,chkFlag)
	{
		var SelectionList =  document.all("txtDpId1").value + document.all("hdnClientList").value;
			if(chkFlag == true)
				SelectionList = SelectionList + ClientId + ',';
			else
				SelectionList = SelectionList.replace(ClientId + ',','');
			document.all("hdnClientList").value = SelectionList; 
	}
	
	function chkFromAcOpenDate_onClick(chkctrl)
	{
		if(chkctrl.checked == true) 
		{
		 	if(trim(document.all("txtPOACode").value) !="" )
			{
				if(confirm("For the current selection source POA Id is not allowed \npress OK to remove source POA Id"))
				{
					document.all("txtPOACode").value="";
					document.all("txtSourcePOADesc").value="";
				}
				else
				{
				chkctrl.checked = false;
				}
			}
		document.all("txtFromDate").value = "dd/mm/yyyy";
		}
		
		document.all("txtFromDate").readOnly = (chkctrl.checked) ;
	}

function body_onload()
{
  if (document.all["hdnShowPanel"].value == "PreConfirm")
  {
	document.all["pnlCriteria"].style.display="none"; 
	document.all["cmdSave"].value = "Confirm" ;
	document.all["cmdNext"].style.display = "none";
	document.all["cmdBack"].style.display = "inline";
	document.all["cmdSave"].style.display = "inline";
  }
  if (document.all["hdnShowPanel"].value == "Confirm")
  {
	document.all["pnlCriteria"].style.display="none"; 
	document.all["pnlTarget"].style.display="none";
	document.all["cmdSave"].value = "Confirm" ;
	document.all["cmdNext"].style.display = "none";
	document.all["cmdBack"].style.display = "inline";
  }
if (document.all["hdnShowPanel"].value == "Criteria")
  {
	document.all["pnlCriteria"].style.display="inline"; 
	document.all["pnlTarget"].style.display="inline";
	document.all["cmdNext"].value = "Next" ;
	document.all["cmdSave"].style.display="none";
	document.all["cmdSave"].value = "Save" ;
	document.all["cmdNext"].style.display = "inline";
	document.all["cmdBack"].style.display = "none";
	document.all("pnlPreConfirm").style.display="none";
  }	
	chkUnAssigned_onclick(document.all("chkUnAssigned").checked);
	document.all("spanChkFromAcOpenDate").style.display = "none";   
	chkFromAcOpenDate_onClick(document.all("chkFromAcOpenDate"));
	ChkSelectiveClient_onclick(document.all("ChkSelectiveClient").checked)  ;
	if(document.all("ChkSelectiveClient").checked)
	{
		ClientList = document.all("hdnClientList").value;
		var selClientIds = ClientList.split(",");
		for(var i=0;i<selClientIds.length -1 ;i++)
		{ 
			var SelClientId = selClientIds[i];
			var divHtml = document.all("divClientList").innerHTML ;
			divHtml = divHtml+ "<input type='checkbox' onclick='RemoveClientFromList("+SelClientId+",this.checked)' checked>" +SelClientId;
			document.all("divClientList").innerHTML =divHtml;
		}	

		
	}
	
}
function cmdBack_onClick()
{
	document.all("hdnShowPanel").value = "Criteria";
}
function cmdSave_onclick()
{
	if(!ValidateInputForm())
		return false;
	
	if(document.all("hdnSuccessCnt").value=="0")
	{
	alert("No record(s) available for confirmation");
	return false;
	}
	
	return true;
	

}
function clearSourcePOADesc()
{
	if(document.all("txtPOACode").value == "")
		document.all("txtSourcePOADesc").value = "";
}
function cmdFromClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
		}
		
	}
	function cmdToClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
		}
		
	}
	function ValidateFromDate()
	{	
		var sErrMsg = "";
		var CreationDate = document.all("txtFromDate").value;
		if(CreationDate != "dd/mm/yyyy")
		{
			if (isDate(CreationDate)==0)
			{
				sErrMsg =  "POA Details : Invalid Effective From Date for Row No : " + (i + 1);
			}
			var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var retValComparePOA = compareDates(POABusinessDate,CreationDate);
			if(!retValComparePOA)
			{
				sErrMsg =  "POA Details : Effective From date should be equal to or greater than business date";
			}
		}
		return sErrMsg;
	}
	function ValidateToDate()
	{	
		
		var sTxtFromdate = document.all("txtFromDate").value;
		var sTxtToDate = document.all("txtToDate").value;
		if(sTxtFromdate != "dd/mm/yyyy" && sTxtToDate != "dd/mm/yyyy")
		{
			var DateDiff;
			DateDiff=getDateDiff(sTxtToDate, sTxtFromdate); 
			
			if(DateDiff <= 0)
			{
				return false;
			}
		}
		else
			return false;
			
		return true;
		
		
	}
	
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="Bill_SchemeAssign" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TBODY>
						<TR>
							<TD>
								<DIV class="PageTitle" id="lblPageTitle" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="357px">POA Client Mapping </asp:label><INPUT id="hdnLastModifiedOn" type="hidden" size="1" name="hdnLastModifiedOn" runat="server">&nbsp;
											<INPUT id="txtTabNo" style="DISPLAY: none; WIDTH: 14px; HEIGHT: 19px" type="text" size="1"
												value="1" name="txtTabNo" runat="server"> <INPUT id="hdnSuccessCnt" style="WIDTH: 13px; HEIGHT: 22px" type="hidden" size="1" name="hdnLastModifiedOn"
												runat="server"><INPUT id="hdnFromdate" style="WIDTH: 13px; HEIGHT: 22px" type="hidden" size="1" name="hdnFromDate"
												runat="server"></STRONG></FONT></DIV>
								<div><asp:label id="lblMessage" runat="server" CssClass="clsErrMsg" Width="454px" EnableViewState="False"></asp:label></div>
								<TABLE id="pnlMain" style="BORDER-RIGHT: dimgray 1px solid; BORDER-TOP: dimgray 1px solid; BORDER-LEFT: dimgray 1px solid; WIDTH: 100%; BORDER-BOTTOM: dimgray 1px solid"
									cellSpacing="0" align="center" border="1">
									<TR id="pnlCriteria" vAlign="top" height="290" runat="server">
										<TD colSpan="5">
											<TABLE cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
												<TR>
													<TD colSpan="5"><b>Enter the details for which new POA to be assigned</b></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 128px"></TD>
													<TD colSpan="4"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 128px" height="10">Branch Code</TD>
													<TD style="WIDTH: 404px" height="10"><INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" type="text" maxLength="6"
															size="6" name="txtBranchCode" runat="server">&nbsp; <INPUT class="inputText" id="txtName" style="WIDTH: 193px; HEIGHT: 20px" readOnly type="text"
															maxLength="45" size="26" name="txtName" runat="server"> <INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
															type="button" value="..." name="cmdSearchBranchCode" runat="server">&nbsp;&nbsp;&nbsp;<INPUT id="hdnShowPanel" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="hdnShowPanel"
															name="hdnShowPanel" runat="server">&nbsp; <INPUT class="inputButton" id="cmdSchemeDetails" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
															disabled type="button" value="Show Details" name="cmdSchemeDetails" runat="server"></TD>
													<TD vAlign="baseline" align="right" colSpan="3" height="10"><INPUT id="ChkSelectiveClient" onclick="ChkSelectiveClient_onclick(this.checked)" type="checkbox"
															name="ChkSelectiveClient" runat="server">Selective Clients <INPUT id="hdnClientList" style="DISPLAY: none" type="text" size="10" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 85px; HEIGHT: 35px" height="35">Client ID</TD>
													<TD style="WIDTH: 429px; HEIGHT: 35px" height="35"><INPUT class="InputText" id="txtDpId1" style="WIDTH: 61px; HEIGHT: 20px" readOnly type="text"
															maxLength="8" size="4" name="txtDpId1" runat="server"> <INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 61px; HEIGHT: 20px" type="text"
															maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');CopyTo(this.value,'txtSelClientId');" size="10" name="txtFromClientId"
															runat="server">&nbsp;<BUTTON class="InputButton" id="cmdFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFromClient_Click();"
															tabIndex="5" name="cmdFromClient" type="button" value="Save">...</BUTTON>&nbsp; 
														To <INPUT class="InputText" id="txtDpId2" style="WIDTH: 61px; HEIGHT: 20px" readOnly type="text"
															maxLength="8" size="4" name="txtDpId2" runat="server"> <INPUT class="inputtext" id="txtToClientId" style="WIDTH: 61px; HEIGHT: 20px" type="text"
															maxLength="8" size="5" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToClient_Click();"
															tabIndex="5" name="cmdToClient" type="button" value="Save">...</BUTTON>&nbsp;
														<INPUT id="chkUnAssigned" onclick="chkUnAssigned_onclick(this.checked)" type="checkbox"
															name="chkUnAssigned" runat="server">Unassigned</TD>
													<TD style="HEIGHT: 35px" vAlign="baseline" align="right" colSpan="3"><INPUT class="InputText" id="txtSelDpId" style="WIDTH: 58px; HEIGHT: 20px" readOnly type="text"
															maxLength="8" size="3" name="txtSelDpId" runat="server"><INPUT class="inputtext" id="txtSelClientId" style="WIDTH: 58px; HEIGHT: 20px" disabled
															type="text" maxLength="8" size="3" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdAddClientList" style="HEIGHT: 20px" accessKey="a" onclick="AddClientToList()"
															type="button" value="Add" name="cmdAddClientList"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 128px" height="10">From POA</TD>
													<TD style="WIDTH: 404px" height="10"><INPUT class="InputText" id="txtPOACode" style="WIDTH: 128px; HEIGHT: 20px" type="text"
															maxLength="6" onchange="clearSourcePOADesc();" size="16" name="txtPOACode" runat="server">
														<INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="getBillSchemesSource()"
															type="button" value="..." name="cmdSchemeSearch">&nbsp; <INPUT class="inputtext" id="txtSourcePOADesc" style="WIDTH: 209px; HEIGHT: 20px" readOnly
															type="text" maxLength="30" size="13" name="txtSourcePOADesc" runat="server"></TD>
													<TD vAlign="baseline" align="right" colSpan="3" height="10" rowSpan="5">
														<DIV id="divClientList" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 111px; BORDER-BOTTOM: 1px solid; HEIGHT: 100px"
															align="left"></DIV>
													</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 128px">Select client types</TD>
													<TD style="WIDTH: 404px"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 128px">Individual</TD>
													<TD style="WIDTH: 404px"><asp:checkboxlist id="chkListSimple" runat="server" RepeatColumns="5" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 128px">Corporate</TD>
													<TD style="WIDTH: 404px"><asp:checkboxlist id="chkListCorp" runat="server" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 128px">Clearing Member</TD>
													<TD style="WIDTH: 404px"><asp:checkboxlist id="chkListCm" runat="server" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
												</TR>
											</TABLE>
											<TABLE id="pnlTarget" cellPadding="0" width="100%" runat="server">
												<tr height="10">
													<td colSpan="3"></td>
												</tr>
												<tr>
													<td colSpan="3"><b>Enter POA to be assigned</b></td>
												</tr>
												<TR>
													<TD height="10"></TD>
													<TD height="10"></TD>
													<TD align="right" height="10"></TD>
												</TR>
												<TR>
													<TD>To POA
													</TD>
													<TD><INPUT class="InputText" id="txtAssignPOACode" style="WIDTH: 120px; HEIGHT: 20px" type="text"
															maxLength="6" size="14" name="txtAssignPOACode" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchSchemeAssign" style="HEIGHT: 20px" onclick="getBillSchemesTarget()"
															type="button" value="..." name="cmdSearchSchemeAssign">&nbsp; <INPUT class="inputtext" id="txtTargetPOADesc" style="WIDTH: 209px; HEIGHT: 20px" readOnly
															type="text" maxLength="30" size="29" name="txtTargetPOADesc" runat="server">
													</TD>
													<TD align="right"><INPUT class="inputButton" id="cmdAssignSchemeDetails" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
															disabled type="button" value="Show Details" name="cmdAssignSchemeDetails" runat="server">
													</TD>
												</TR>
												<TR>
													<TD width="130">From Date</TD>
													<TD colSpan="3">
														<P><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">
															&nbsp;&nbsp; To Date&nbsp;&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
																size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"> <span id="spanChkFromAcOpenDate" runat="server">
																<INPUT id="chkFromAcOpenDate" onclick="chkFromAcOpenDate_onClick(this);" type="checkbox"
																	name="chkFromAcOpenDate" runat="server">&nbsp;From A/c Open Date</span></P>
													</TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR id="pnlPreConfirm" height="290" runat="server">
										<TD vAlign="top" align="left" colSpan="5">
											<table width="100%">
												<tr id="rowNavigateErrors" style="DISPLAY: none">
													<td><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<"></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="21px" Text="<"></asp:button>&nbsp; 
														page &nbsp;
														<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
														<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
														<asp:button id="cmdNext1" runat="server" CssClass="InputButton" Width="21px" Text=">"></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>"></asp:button>&nbsp;</td>
												</tr>
												<tr id="rowNavigateSuccess" style="DISPLAY: none">
													<TD id="hdnTabNo"><asp:button id="cmdFirst2" runat="server" CssClass="InputButton" Text="<<"></asp:button><asp:button id="cmdPrev2" runat="server" CssClass="InputButton" Width="21px" Text="<"></asp:button>&nbsp; 
														page &nbsp;
														<asp:label id="currentpg2" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
														<asp:label id="TotalPg2" runat="server" Width="19px">1</asp:label>&nbsp;
														<asp:button id="cmdNext2" runat="server" CssClass="InputButton" Width="21px" Text=">"></asp:button><asp:button id="cmdLast2" runat="server" CssClass="InputButton" Text=">>"></asp:button>&nbsp;</TD>
												</tr>
												<tr>
													<td>
														<DIV id="DivPreConfirm" style="DISPLAY: inline; COLOR: #ff0033; BACKGROUND-COLOR: gainsboro"
															align="left" runat="server"><asp:xml id="xmlPreConfirm" runat="server" TransformSource="css/POAClientMappingErrors.xslt"></asp:xml></DIV>
													</td>
												</tr>
											</table>
										</TD>
									</TR>
									<TR bgColor="darkgray">
										<TD style="HEIGHT: 23px" align="right" colSpan="5"><INPUT class="inputButton" id="cmdBack" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdBack_onClick();"
												type="submit" value="Back" name="cmdBack" runat="server"><INPUT class="inputButton" id="cmdNext" style="WIDTH: 90px; HEIGHT: 20px" onclick="return ValidateInputForm();"
												type="submit" value="Next" name="cmdNext" runat="server"> <INPUT class="inputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdSave_onclick()"
												type="submit" value="Save" name="cmdSave" runat="server">
										</TD>
									</TR>
									<TR>
										<TD align="left" colSpan="5"></TD>
									</TR>
								</TABLE>
			</form>
			<DIV></DIV>
			<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 100; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
				runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
						Errors</U></SPAN>
			</DIV>
			<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 101; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
				runat="server"></SPAN></DIV>
			<DIV></DIV>
			</TD></TR></TBODY></TABLE></DIV>
	</BODY>
</HTML>
