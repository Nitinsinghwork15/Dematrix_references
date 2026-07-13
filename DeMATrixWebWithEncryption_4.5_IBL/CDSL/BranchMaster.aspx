<%@ Page language="c#" Codebehind="BranchMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BranchMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BranchMaster</title>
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
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		
function chkFranchise_onChange()
{
	if (document.all("chkFranchise").checked == false)
		document.all("txtRatio").readOnly = false;
	else
		document.all("txtRatio").readOnly = false;
}
function ClearAll()
{
//			if (iNew == 1) 
//			{ 
		
		document.all("lblMessage").innerHTML="";
		document.all("txtBranchCode").value="";
		document.all("txtName").value="";
		document.all("txtAddress1").value="";
		document.all("txtAddress2").value="";
	
		document.all("txtAddress3").value="";
		document.all("txtAddress4").value="";
		document.all("lblPageTitle").value="";
		document.all("txtManager").value="";
		document.all("txtOpInCharge").value="";
		document.all("txtSysInCharge").value="";
		document.all("txtPhone").value="";
			
		document.all("txtSTDCode").value="";
		document.all("txtFax").value="";
		document.all("txtEmail1").value="";
		document.all("txtEmail2").value="";
		document.all("txtEmail3").value="";
		
		//document.all("cmbStatus").value="";
		
		document.all("txtPIN").value="";
		document.all("txtBankBranchCode").value="";
		
		document.all("txtState").value="";
		document.all("txtCountry").value="";
		document.all("txtZoneId").value="";
		document.all("optActive").checked=true;
		document.all("optDropdown").checked=false;
		document.all("chkViewOnly").checked=false;
		
		
		document.all("cmbStatus").value="ACTIVE"
		document.all("txtStatusChangeReason").value="";
		document.all("divErrors").innerHTML =  "";
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";			
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";

//				document.all("cmdNew").disabled="disabled";
		//document.all("cmdSearchBranchCode").disabled="disabled";
		

//			}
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
function cmdSearchBranchCode_Onclick()
{
	var retVal; 
	retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm"); 
	if (retVal 	!= null) 
	{ 
		document.all("txtBranchCode").value=retVal.BranchCode; 
		document.all("txtName").value=retVal.BranchName; 
		var sQuery="";
		sQuery = "BranchMaster.aspx?OP_ID=VIEW&BRANCH_CODE=" + retVal.BranchCode;
		window.location = sQuery;		
	} 
	return;
}

function getBranchDetails(retVal)
{
	if (retVal 	!= null) 
	{ 
		document.all("txtBranchCode").value=retVal.BranchCode; 
		document.all("txtName").value=retVal.BranchName; 
		var sQuery="";
		sQuery = "BranchMaster.aspx?OP_ID=VIEW&BRANCH_CODE=" + retVal.BranchCode;
		window.location = sQuery;		
	} 
	return;
}

function cmdCancel_onClick()
{
	/*ClearAll();
	document.all("cmdNew").style.display ="inline";
	document.all("cmdModify").style.display="inline";
	document.all("cmdSave").style.display="none";		
	document.all("cmdCancel").style.display="none";		 
	//document.all("cmdSave").value="Save";	*/		
	document.all("cmdSearchBranchCode").disabled=false;
	return;
}

var orgStatusIndex;
function cmbStatus_onChange()
{	
	if(document.all("cmbStatus").selectedIndex=="0")
	{
		document.all("txtStatusChangeReason").value = "";			
		document.all("txtStatusChangeReason").readOnly = true;
	}
	else 
	{
		document.all("txtStatusChangeReason").readOnly = false;	
	}	
	if(orgStatusIndex != document.all("cmbStatus").selectedIndex)
	{
		document.all("txtStatusChangeReason").readOnly = false;
	}
	else
	{		
			
		document.all("txtStatusChangeReason").readOnly = true;
	}				
}

function cmdNew_onClick()
{	
ClearAll();
document.all("cmdNew").style.display="none"
//document.all("cmdModify").style.display="none"
//document.all("cmdCancel").style.display="inline"
//document.all("cmdSearchBranchCode").disabled ="disabled"
document.all("cmdSave").style.display ="inline";
document.all("cmdSave").value="Save";
document.all("txtBranchCode").disabled =false;
document.all("txtName").disabled =false;
document.all("cmdSave").disabled =false;
document.all("txtName").disabled  = false ; 
document.all("txtAddress1").disabled = false ; 
document.all("txtAddress2").disabled = false ; 
document.all("txtAddress3").disabled = false ; 
document.all("txtAddress4").disabled = false ; 
document.all("txtPIN").disabled = false ; 
document.all("txtManager").disabled = false ; 
document.all("txtOpInCharge").disabled = false ; 
document.all("txtSysInCharge").disabled = false ; 
document.all("txtPhone").disabled = false ; 
document.all("txtSTDCode").disabled = false ; 
document.all("txtBankBranchCode").disabled=false; 
document.all("txtFax").disabled = false ; 
document.all("txtEmail1").disabled = false ; 
document.all("txtEmail2").disabled = false ; 
document.all("txtEmail3").disabled = false ; 
document.all("cmbStatus").disabled=false;

document.all("txtState").disabled=false;
document.all("txtCountry").disabled=false;
document.all("txtZoneId").disabled=false;
document.all("optActive").disabled=false;
document.all("optDropdown").disabled=false;
document.all("chkViewOnly").disabled=false;
document.all("chkViewOnly").ReadOnly=false;
document.all("txtStatusChangeReason").readOnly = true	;

try{
document.all("cmdModify").style.display="none";
}catch(e){}
}	

function ValidateInputForm()
{
var sErrors="";
if(document.all("txtBranchCode").value.length==0)
	sErrors = sErrors + "Enter Branch Code";
	
if(document.all("txtName").value.length==0)
	sErrors = sErrors + "<BR>" + "Enter Branch Name";
	
if(document.all("txtAddress1").value.length==0)
	sErrors = sErrors +"<BR>" + "Enter Address1";
if ((document.all("cmdSave").value == "Save")&& (document.all("cmbStatus").value == "CLOSED"))
	sErrors = sErrors +"<BR>" + "New Branch should not marked as Closed";		

 if ((document.all("cmbStatus").value.trim().toUpperCase() != "ACTIVE") && (document.all("txtStatusChangeReason").value.trim()==""))
	sErrors = sErrors +"<BR>" + "Enter Status Reason";	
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
function body_onload()
{
	addhandlers(document.all("pnlOtherDetails").all);
	InitializeMenuArea();	
	orgStatusIndex = document.all("cmbStatus").selectedIndex;
	document.all("txtStatusChangeReason").readOnly = false;
//			document.all("cmdCancel").disabled="disabled";
}
function addhandlers(f)
{		
	var allC=document.all;

	for(var i = 0; i <allC.length; i++)
	{
		var e = allC[i];   
		  
		if (e.name == "txtName")
		{  
			var genericMask  = "^\\'<>?\"";         
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');");	
				
		}        
		
	}
	for(var i = 0; i < f.length; i++)
	{	
    var e = f[i];             
    // check for input control 
    if(e.tagName.toUpperCase() != "INPUT")
    {
	continue;
    }     
    

	// numbers         
	else if (e.name == "txtPhone" ||				
				e.name == "txtSTDCode" ||			
				e.name == "txtFax" ||
				e.name == "txtPIN" || e.name == "txtBankBranchCode" 
				)
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   		
	else if (e.name == "txtAddress1" || 		  
		  e.name == "txtAddress2" || 
		  e.name == "txtAddress3" || 
		  e.name == "txtAddress4"
		  )
	   {
			var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');") ;
			continue;
	  }     
	else if (e.name == "txtEmail1" || 		  
		  e.name == "txtEmail2" || 
		  e.name == "txtEmail3"  		  
		  )
	   {
			var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
			if(e.name == "txtEmail1")
				e.onblur = new Function ("ValidateEmailId(document.all('txtEmail1'),document.all('txtEmail1').value)");
			if(e.name == "txtEmail2")
				e.onblur = new Function ("ValidateEmailId(document.all('txtEmail2'),document.all('txtEmail2').value)");
			if(e.name == "txtEmail3")
				e.onblur = new Function ("ValidateEmailId(document.all('txtEmail3'),document.all('txtEmail3').value)");
			continue;
	  }     
	else if (e.name == "txtSearchBranchCode" || 		  
		  e.name == "txtBranchName"  )        
		  {
		 // e.onkeypress = new Function ("eventHandler('FILTER','"+genericMask +"');") ;
		  }        
	else
	{
	var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
	e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
	continue;
	} 
 
 }
}

function ValidateEmailId(Ctrl,sEmailId)
{
	//ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
	//ErrorHandlerFunctionName = "ValidateEmailId";

	if(sEmailId.length ==0)
		return;
	
	if(	(sEmailId.indexOf("@") == 0)||
		(sEmailId.indexOf("@") < 0)||
		(sEmailId.indexOf(".") < 0)||
		(sEmailId.indexOf("@@") >= 0)||
		(sEmailId.indexOf("@.") >= 0)||
		(sEmailId.indexOf(".@") >= 0)||
		(sEmailId.indexOf("..") >= 0)||
		(sEmailId.indexOf("_@") >= 0)||
		(sEmailId.indexOf("@_") >= 0)||
		(sEmailId.indexOf("_.") >= 0)||
		(sEmailId.indexOf("._") >= 0)||
		(sEmailId.indexOf("__") >= 0) ||
		(sEmailId.indexOf("#") > 0) || (sEmailId.indexOf("~") > 0)|| (sEmailId.indexOf("`") > 0) ||
		(sEmailId.indexOf("!") > 0) || (sEmailId.indexOf("$") > 0)|| (sEmailId.indexOf("%") > 0) ||
		(sEmailId.indexOf("^") > 0) || (sEmailId.indexOf("&") > 0)|| (sEmailId.indexOf("*") > 0) ||
		(sEmailId.indexOf("(") > 0) || (sEmailId.indexOf(")") > 0)|| (sEmailId.indexOf("[") > 0) ||
		(sEmailId.indexOf("{") > 0) || (sEmailId.indexOf("}") > 0)|| (sEmailId.indexOf("]") > 0) ||
		(sEmailId.indexOf(",") > 0) || (sEmailId.indexOf(";") > 0)|| (sEmailId.indexOf(":") > 0) ||
		(sEmailId.indexOf("'") > 0) || (sEmailId.indexOf("?") > 0)|| (sEmailId.indexOf("/") > 0) ||
		(sEmailId.indexOf("+") > 0) || (sEmailId.indexOf("=") > 0)|| (sEmailId.indexOf("|") > 0) ||
		(sEmailId.indexOf("\\") > 0) || (sEmailId.indexOf("<") > 0)|| (sEmailId.indexOf(">") > 0) 
		)
	{
		alert("Invalid Email Id");
		Ctrl.focus();
		return;
	}
	
	var FirstOccur = sEmailId.indexOf("@");
	var LastOccur = sEmailId.lastIndexOf("@");

	if(FirstOccur != LastOccur)
		{
		alert("Invalide Email Id");
		Ctrl.focus();
		return;
	}
	
	var LastDOTOccur = sEmailId.lastIndexOf(".");
	var LastATOccur = sEmailId.lastIndexOf("@");
	
	if (((LastDOTOccur + 1)== sEmailId.length) ||
		((LastATOccur + 1) == sEmailId.length))
	{
		alert("Invalid Email Id");
		Ctrl.focus();
	}
	if(sEmailId.indexOf(".") == 0)
	{
		alert("Invalid Email Id, Email id should not start with dot.");			
		Ctrl.focus();
	}
	else if(sEmailId.indexOf(" ", 0) > 0)
	{
		alert("Invalid Email Id, Space(s) are not allowed");			
		Ctrl.focus();
	}
	return;
}

function cmdModify_onClick()
{
	document.all("cmdModify").style.display = "none";	
	document.all("cmdNew").style.display="none";
	document.all("cmdSave").style.display="inline";
	document.all("cmdCancel").style.display="inline";	
	//document.all("txtName").disabled =false;	
}
function chkDeselectAllLoc_onclick()
{
	document.all("chkSelectAllLoc").checked = false ;
	if (document.all("chkDeselectAllLoc").checked)
	{
		var oTable = document.getElementById('chkLstLocations');
		var i = 0 ;
		while( i !=  oTable.all.length)		
			{		
				if (oTable.all.item(i).type == 'checkbox')							
				oTable.all.item(i).checked = false ;
				i++;					
			}	
	 }	
}
function chkSelectAllLoc_onclick()
{
	document.all("chkDeselectAllLoc").checked = false ;
	if (document.all("chkSelectAllLoc").checked)
	{
		var oTable = document.getElementById('chkLstLocations');
		var i = 0 ;
		while( i !=  oTable.all.length)		
			{		
				if (oTable.all.item(i).type == 'checkbox')							
				oTable.all.item(i).checked = true ;
				i++;					
			}	
	}
}

function cmdSearchZone_OnClick()
		{
			var oArg = null;
			//var retVal = window.showModalDialog("./FrameZoneHelpList.htm",oArg);	
			var retVal = window.showModalDialog("../CORE/FrameZoneHelpList.htm",oArg);				
			if (retVal != null)
			{				
				document.all("txtZoneId").value = retVal.ZoneId;					
				
			}
		}
		
		</script>
	</HEAD>
	<BODY onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 32px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<DIV id="lblPageTitle" style="DISPLAY: inline" runat="server"></DIV>
			<form id="BranchMaster" method="post" runat="server">
				<tr>
					<td><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="274px">Branch Master</asp:label><INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
							name="hdnLastModifiedOn" runat="server"></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" Width="396px" ForeColor="#C00000"></asp:label></td>
				</tr>
				<TABLE id="Table1" width="100%" align="left">
					<TBODY>
						<TR>
							<TD vAlign="top" align="left" width="80%">
								<TABLE id="Table2" cellSpacing="0" width="100%" align="left" border="0">
									<TR>
										<TD colSpan="5"><INPUT class="inputButton" id="cmdLocationMap" style="WIDTH: 80px; HEIGHT: 20px" type="button"
												value="Location Map" name="cmdLocationMap" runat="server"> <INPUT class="inputButton" id="cmdOtherDetails" style="WIDTH: 80px; HEIGHT: 20px" disabled
												type="button" value="Other Details" name="cmdOtherDetails" runat="server"></TD>
									</TR>
									<TR>
										<TD width="110" style="HEIGHT: 24px">Branch Code</TD>
										<TD colSpan="4" style="HEIGHT: 24px"><INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" maxLength="6" size="6"
												name="txtBranchCode" runat="server" tabIndex="1">
											<asp:label id="Label2" runat="server" ForeColor="#FF8000">*</asp:label>&nbsp;Name 
											&nbsp;<INPUT class="inputText" id="txtName" style="HEIGHT: 20px" maxLength="45" size="35" name="txtName"
												runat="server" tabIndex="2">
											<asp:label id="Label3" runat="server" ForeColor="#FF8000">*</asp:label><INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
												type="button" value="..." name="cmdSearchBranchCode" runat="server" tabIndex="3"></TD>
									</TR>
									<TR>
										<TD colSpan="5">
											<P>
												<TABLE id="pnlLocationMap" style="DISPLAY: none; WIDTH: 100%" cellSpacing="1" cellPadding="1"
													border="0" runat="server">
													<TR>
														<TD><INPUT id="chkSelectAllLoc" onclick="chkSelectAllLoc_onclick()" type="checkbox" tabIndex="4">&nbsp;Select 
															all &nbsp; <INPUT id="chkDeselectAllLoc" onclick="chkDeselectAllLoc_onclick()" type="checkbox" tabIndex="5">Deselect 
															all</TD>
													</TR>
													<TR>
														<TD>
															<div style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 215px"><asp:checkboxlist id=chkLstLocations runat="server" Width="100%" DataSource="<%# oDVLocations %>" RepeatDirection="Horizontal" RepeatColumns="2"></asp:checkboxlist></div>
														</TD>
													</TR>
													<TR>
														<TD align="right"><INPUT class="inputButton" id="cmdSaveLocations" style="WIDTH: 80px" type="button" value="Save "
																name="cmdSaveLocations" runat="server" accessKey="s" tabIndex="6"></TD>
													</TR>
												</TABLE>
											</P>
											<P>
												<TABLE id="pnlOtherDetails" cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
													<TR>
														<TD style="WIDTH: 118px">Manager</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtManager" style="HEIGHT: 20px" size="15" name="txtManager"
																runat="server" tabIndex="7"></TD>
														<TD style="WIDTH: 154px">Status</TD>
														<TD colSpan="3"><SELECT id="cmbStatus" style="WIDTH: 136px" onchange="cmbStatus_onChange();" name="cmbStatus"
																runat="server" tabIndex="8"></SELECT></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">
															Operation In-charge</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtOpInCharge" style="HEIGHT: 20px" size="15" name="txtOpInCharge"
																runat="server" tabIndex="9"></TD>
														<TD style="WIDTH: 154px">Status change Reason
														</TD>
														<TD colSpan="3"><INPUT class="inputtext" id="txtStatusChangeReason" style="WIDTH: 154px; HEIGHT: 20px"
																maxLength="35" name="txtStatusChangeReason" runat="server" tabIndex="10"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">System In-charge</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtSysInCharge" style="HEIGHT: 20px" size="15" name="txtSysInCharge"
																runat="server" tabIndex="11"></TD>
														<TD style="WIDTH: 154px">Zone</TD>
														<TD colSpan="3"><INPUT class="inputText" id="txtZoneId" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="12"
																maxLength="20" size="13" name="txtZoneId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdZoneIdSearch" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdZoneIdSearch"
																onclick="cmdSearchZone_OnClick();" tabIndex="13" type="button" value="..." name="cmdZoneIdSearch"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px; HEIGHT: 17px">Branch Type</TD>
														<TD style="WIDTH: 180px; HEIGHT: 17px"><INPUT id="optActive" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="" tabIndex="14"
																type="radio" CHECKED value="optActive" name="optBranch" runat="server">Active</TD>
														<TD style="WIDTH: 154px; HEIGHT: 17px"><INPUT id="optDropdown" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="" tabIndex="15"
																type="radio" value="optDropdown" name="optBranch" runat="server">Drop Box</TD>
														<TD colSpan="3" style="HEIGHT: 17px"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px"><STRONG>Address/Contact</STRONG></TD>
														<TD style="WIDTH: 180px"></TD>
														<TD style="WIDTH: 154px"></TD>
														<TD colSpan="3"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">Address1</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtAddress1" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="16"
																maxLength="45" size="19" name="txtAddress1" runat="server">
															<asp:label id="Label4" runat="server" ForeColor="#FF8000">*</asp:label></TD>
														<TD style="WIDTH: 154px">Email 1</TD>
														<TD colSpan="3"><INPUT class="inputText" id="txtEmail1" style="WIDTH: 155px; HEIGHT: 20px" tabIndex="22"
																maxLength="35" name="txtEmail1" runat="server"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">Address2</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtAddress2" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="17"
																maxLength="45" size="19" name="txtAddress2" runat="server"></TD>
														<TD style="WIDTH: 154px">Email 2</TD>
														<TD colSpan="3"><INPUT class="inputText" id="txtEmail2" style="WIDTH: 155px; HEIGHT: 20px" tabIndex="23"
																maxLength="35" name="txtEmail2" runat="server"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">Address3
														</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtAddress3" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="18"
																maxLength="45" size="19" name="txtAddress3" runat="server"></TD>
														<TD style="WIDTH: 154px">Email 3</TD>
														<TD colSpan="3"><INPUT class="inputText" id="txtEmail3" style="WIDTH: 155px; HEIGHT: 20px" tabIndex="24"
																maxLength="35" name="txtEmail3" runat="server"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">City</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtAddress4" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="19"
																maxLength="45" size="19" name="txtAddress4" runat="server"></TD>
														<TD style="WIDTH: 154px">Fax</TD>
														<TD colSpan="3"><INPUT class="inputText" id="txtFax" style="WIDTH: 153px; HEIGHT: 20px" tabIndex="25" maxLength="35"
																name="txtFax" runat="server"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px; HEIGHT: 21px">State</TD>
														<TD style="WIDTH: 180px; HEIGHT: 21px"><INPUT class="inputText" id="txtState" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="20"
																maxLength="50" size="19" name="txtState" runat="server"></TD>
														<TD style="WIDTH: 154px; HEIGHT: 21px">Country</TD>
														<TD colSpan="3" style="HEIGHT: 21px"><INPUT class="inputText" id="txtCountry" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="26"
																maxLength="50" size="19" name="txtCountry" runat="server"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">Pin Code
														</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputText" id="txtPIN" style="HEIGHT: 20px" tabIndex="21" maxLength="6" size="8"
																name="txtPIN" runat="server"></TD>
														<TD style="WIDTH: 154px">STD Code/Phone No</TD>
														<TD colSpan="3"><INPUT class="inputText" id="txtSTDCode" style="HEIGHT: 20px" tabIndex="27" maxLength="5"
																size="5" name="txtSTDCode" runat="server">&nbsp; <INPUT class="inputText" id="txtPhone" style="WIDTH: 101px; HEIGHT: 20px" tabIndex="28"
																maxLength="15" size="11" name="txtPhone" runat="server"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px">Default Bank Branch
														</TD>
														<TD style="WIDTH: 180px"><INPUT class="inputtext" id="txtBankBranchCode" style="HEIGHT: 20px" tabIndex="29" name="txtBankBranchCode"
																runat="server"></TD>
														<TD>View Only</TD>
														<TD colSpan="3">
															<INPUT style="HEIGHT: 20px" tabIndex="29" type="checkbox" id="chkViewOnly" name="chkViewOnly"
																runat="server"> <input id="hdnIsViewOnly" runat="server" type="hidden">
														</TD>
													</TR>
													<TR>
														<TD style="WIDTH: 118px"></TD>
														<TD align="right" colSpan="5"><INPUT class="inputbutton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdModify_onClick();"
																tabIndex="30" type="button" value="Modify" name="cmdModify" runat="server" accessKey="m">
															<INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNew_onClick();"
																tabIndex="31" type="button" value="New" name="cmdNew" runat="server" accessKey="n">
															<INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateInputForm();"
																tabIndex="32" type="submit" value="Save" name="cmdSave" runat="server" accessKey="s">
															<INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdCancel_onClick();"
																tabIndex="33" type="button" value="Cancel" name="cmdCancel" runat="server"></TD>
													</TR>
												</TABLE>
											</P>
											<P>&nbsp;</P>
											<P>&nbsp;</P>
										</TD>
									</TR>
									<TR>
										<TD align="right" colSpan="5">&nbsp;&nbsp;&nbsp;&nbsp;
										</TD>
									</TR>
								</TABLE>
							</TD>
							<TD vAlign="top" width="30%">
								<TABLE id="Table3" cellSpacing="0" cellPadding="0" width="100%" border="0">
									<TR>
										<TD>Name
										</TD>
										<TD><asp:textbox id="txtBranchName" runat="server" CssClass="inputText" Height="20px" tabIndex="34"></asp:textbox></TD>
									</TR>
									<TR>
										<TD>Code</TD>
										<TD><asp:textbox id="txtSearchBranchCode" runat="server" CssClass="inputText" Height="20px" MaxLength="6"
												tabIndex="35"></asp:textbox></TD>
									</TR>
									<TR>
										<TD>&nbsp;&nbsp;&nbsp;</TD>
										<TD align="right"><asp:button id="cmdSearch" runat="server" CssClass="inputButton" Width="80px" Height="20px"
												Text="Search" accessKey="e" tabIndex="36"></asp:button></TD>
									</TR>
								</TABLE>
								<TABLE id="Table4" border="0">
									<TR>
										<TD><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<"
												Visible="False" tabIndex="37"></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<"
												Visible="False" tabIndex="38"></asp:button><asp:label id="lblPageDetails" runat="server" Width="67px" Height="14px"></asp:label><asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">"
												Visible="False" tabIndex="39"></asp:button>&nbsp;<asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>"
												Visible="False" tabIndex="40"></asp:button><asp:label id="lblTotRecs" runat="server" Width="136px" Visible="False"></asp:label>&nbsp;
											<INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 19px" type="hidden" size="5" name="currentpg"
												runat="server"> <INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
												runat="server"></TD>
									</TR>
									<TR>
										<TD><asp:xml id="XmlBranchLookup" runat="server" TransformSource="css/BranchList.xslt"></asp:xml></TD>
									</TR>
									<TR>
										<TD><asp:label id="lblMsg" runat="server" ForeColor="Red" EnableViewState="False"></asp:label></TD>
									</TR>
								</TABLE>
								&nbsp;</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 100; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 101; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
	</BODY>
</HTML>
