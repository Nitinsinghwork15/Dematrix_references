<%@ Page language="c#" Codebehind="BranchMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BranchMaster" %>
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
		
var status= "";
var reason ="";		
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
		document.all("txtState").value="";
		document.all("txtCountry").value="";
		document.all("txtZoneId").value="";
		document.all("optActive").checked=true;
		document.all("optDropdown").checked=false;

		document.all("txtPIN").value="";
		document.all("txtBankBranchCode").value="";
		document.all("txtDefaultBranchName").value="";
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
	retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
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
	//ClearAll();
	///document.all("cmdNew").style.display ="inline";
	///document.all("cmdModify").style.display="inline";
	///document.all("cmdSave").style.display="none";		
	///document.all("cmdCancel").style.display="none";		 
	
	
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
document.all("cmdNew").style.display="none";
document.all("cmdCancel").style.display="inline";
document.all("cmdSearchBranchCode").disabled ="disabled";
document.all("cmdSave").style.display ="inline";
document.all("txtBranchCode").disabled =false;
document.all("txtName").disabled =false;
document.all("cmdSave").disabled =false;
document.all("cmdSave").value="Save";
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
document.all("cmdBank").disabled=false; 
document.all("txtDefaultBranchName").disabled = false ; 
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
		if (status != document.all("cmbStatus").value )
		if (reason ==document.all("txtStatusChangeReason").value)
		return (confirm("Update with same 'status change Reason'"))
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
	addhandlers(document.all);
	InitializeMenuArea();	
	orgStatusIndex = document.all("cmbStatus").selectedIndex;
	document.all("txtStatusChangeReason").readOnly = false;	
	status= document.all("cmbStatus").value  ;	
	reason =document.all("txtStatusChangeReason").value;		
	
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

	// numbers         
	else if (	e.name == "txtSTDCode" ||							
				e.name == "txtPIN" || e.name == "txtBankBranchCode" 
				)
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   	
	else if (e.name == "txtPhone" ||
			e.name == "txtFax" )
	{        
		e.onkeypress = new Function ("eventHandler('STRING2','QWERTYUIOP[]LKJHGFDSAZXCVBNMqwertyuiopasdfghjklmnbvcxz-')") ;	
		continue;
	}   		
	
	else if (
		  e.name == "txtName" || e.name == "txtAddress1" || 		  
		  e.name == "txtAddress2" ||  e.name == "txtAddress3" || 
		  e.name == "txtAddress4"  )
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
document.all("txtBranchCode").disabled =true;
document.all("txtName").disabled =false;

//document.all("cmdSave").disabled =false;
document.all("txtName").disabled  = false ; 
document.all("txtAddress1").disabled = false ; 
document.all("txtAddress2").disabled = false ; 
document.all("txtAddress3").disabled = false ; 
document.all("txtAddress4").disabled = false ; 
document.all("txtPIN").disabled = false ; 
document.all("txtManager").disabled = false ; 
document.all("txtOpInCharge").disabled = false ; 
document.all("txtSysInCharge").disabled = false ; 
document.all("cmdSave").disabled = false ; 
document.all("txtPhone").disabled = false ; 
document.all("txtSTDCode").disabled = false ; 
document.all("txtBankBranchCode").disabled=false; 
document.all("cmdBank").disabled=false; 
document.all("txtDefaultBranchName").disabled=false; 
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
//document.all("txtStatusChangeReason").readOnly = true	;	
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
function cmdBank_onClick()
{
				var oArg = null;
			var retVal = window.showModalDialog("../core/frameBankSearch.htm",oArg);			
			if (retVal != null)
			{
			document.getElementById("txtDefaultBranchName").value = retVal.BranchName;
			document.getElementById("txtBankBranchCode").value = retVal.BranchCode;
				//	document.getElementById("txtCBankCode").value = retVal.BranchCode;
				//	document.getElementById("txtCBankName").value = retVal.BankName ;
				//	document.getElementById("txtCBranchName").value = retVal.BranchName;
				//document.getElementById("txtCMICR").value = retVal.MICR;					
			}			
		

}

function txtBankBranchCode_onchange()
{
	document.all("txtDefaultBranchName").value = "";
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
			//../NSDL/FrameBranchHelpList.htm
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
		<DIV style="Z-INDEX: 1; LEFT: 33px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="BranchMaster" method="post" runat="server">
				<TABLE id="Table1" width="85%" align="left">
					<TBODY>
						<TR>
							<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="340px">Branch Master</asp:label></TD>
							<TD vAlign="top" width="300" rowSpan="2">
								<TABLE id="Table4" cellSpacing="0" cellPadding="0" width="100%" border="0">
									<TR>
										<TD>Name&nbsp;<asp:textbox id="txtBranchName" tabIndex="32" runat="server" CssClass="inputText" MaxLength="35"
												Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD>Code&nbsp;&nbsp;<asp:textbox id="txtSearchBranchCode" tabIndex="33" runat="server" CssClass="inputText" MaxLength="6"
												Height="20px"></asp:textbox></TD>
									</TR>
									<TR>
										<TD align="right"><asp:button id="cmdSearch" tabIndex="34" runat="server" CssClass="inputButton" Width="90px"
												Height="20px" Text="Search"></asp:button></TD>
									</TR>
								</TABLE>
								<TABLE id="Table3" border="0">
									<TR>
										<TD><asp:button id="cmdFirst" tabIndex="35" runat="server" CssClass="InputButton" Width="20px" Height="20px"
												Text="<<" Visible="False"></asp:button><asp:button id="cmdPrev" tabIndex="36" runat="server" CssClass="InputButton" Width="20px" Height="20px"
												Text="<" Visible="False"></asp:button><asp:label id="lblPageDetails" runat="server" Width="61px"></asp:label><asp:button id="cmdNext" tabIndex="37" runat="server" CssClass="InputButton" Width="20px" Height="20px"
												Text=">" Visible="False"></asp:button><asp:button id="cmdLast" tabIndex="38" runat="server" CssClass="InputButton" Width="20px" Height="20px"
												Text=">>" Visible="False"></asp:button>&nbsp;
											<asp:label id="lblTotRecs" runat="server" Width="120px" Visible="False"></asp:label>&nbsp;&nbsp;
											<INPUT id="currentpg" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="currentpg"
												runat="server">&nbsp; <INPUT id="hdnLastPage" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2" name="currentpg"
												runat="server"></TD>
									</TR>
									<TR>
										<TD><asp:xml id="XmlBranchLookup" runat="server" TransformSource="css/BranchList.xslt"></asp:xml></TD>
									</TR>
									<TR>
										<TD><asp:label id="lblMsg" runat="server" CssClass="clsMsg" Width="100px" EnableViewState="False"
												ForeColor="Red"></asp:label></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
						<TR>
							<TD vAlign="top">
								<DIV id="lblPageTitle" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lblMessage" runat="server" CssClass="clsMsg" Width="563px" ForeColor="#C00000"></asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</STRONG></FONT></DIV>
								<TABLE id="Table2" cellSpacing="0" align="center" border="0">
									<TR>
										<TD colSpan="5"><INPUT class="inputButton" id="cmdLocationMap" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="1"
												type="button" value="Location Map" name="cmdLocationMap" runat="server">&nbsp;
											<INPUT class="inputButton" id="cmdOtherDetails" style="WIDTH: 80px; HEIGHT: 20px" disabled
												tabIndex="2" type="button" value="Other Details" name="cmdOtherDetails" runat="server"></TD>
									</TR>
									<TR>
										<TD width="98">Branch Code</TD>
										<TD align="left" colSpan="4"><INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" tabIndex="3" type="text"
												maxLength="6" size="6" name="txtBranchCode" runat="server">&nbsp; Name <INPUT class="inputText" id="txtName" style="WIDTH: 193px; HEIGHT: 20px" tabIndex="4" type="text"
												maxLength="45" size="26" name="txtName" runat="server"> <INPUT class="inputbutton" id="cmdSearchBranchCode" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
												onclick="cmdSearchBranchCode_Onclick();" tabIndex="5" type="button" value="..." name="cmdSearchBranchCode" runat="server">
										</TD>
									</TR>
									<TR>
										<TD colSpan="5">
											<TABLE id="pnlLocationMap" style="DISPLAY: none; WIDTH: 100%" cellSpacing="1" cellPadding="1"
												border="0" runat="server">
												<TR>
													<TD><INPUT id="chkSelectAllLoc" onclick="chkSelectAllLoc_onclick()" tabIndex="6" type="checkbox">&nbsp;Select 
														all &nbsp; <INPUT id="chkDeselectAllLoc" onclick="chkDeselectAllLoc_onclick()" tabIndex="7" type="checkbox">Deselect 
														all</TD>
													<TD></TD>
													<TD></TD>
												</TR>
												<TR>
													<TD colSpan="3">
														<div style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 210px"><asp:checkboxlist id=chkLstLocations runat="server" Width="100%" RepeatColumns="3" RepeatDirection="Horizontal" DataSource="<%# oDVLocations %>">
															</asp:checkboxlist></div>
													</TD>
												</TR>
												<TR>
													<TD></TD>
													<TD></TD>
													<TD align="right"><INPUT class="inputButton" id="cmdSaveLocations" style="WIDTH: 90px" tabIndex="8" type="button"
															value="Save " name="cmdSaveLocations" runat="server"></TD>
												</TR>
											</TABLE>
											<TABLE id="pnlOtherDetails" cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
												<TR>
													<TD>Manager</TD>
													<TD><INPUT class="inputText" id="txtManager" style="HEIGHT: 20px" tabIndex="9" type="text"
															size="15" name="txtManager" runat="server"></TD>
													<TD>Status</TD>
													<TD colSpan="3"><SELECT id="cmbStatus" style="WIDTH: 136px" tabIndex="10" onchange="cmbStatus_onChange();"
															name="cmbStatus" runat="server"></SELECT></TD>
												</TR>
												<TR>
													<TD>Operation In-charge</TD>
													<TD><INPUT class="inputText" id="txtOpInCharge" style="HEIGHT: 20px" tabIndex="11" type="text"
															size="15" name="txtOpInCharge" runat="server"></TD>
													<TD>Status change Reason
													</TD>
													<TD colSpan="3"><INPUT class="inputtext" id="txtStatusChangeReason" style="WIDTH: 152px; HEIGHT: 20px"
															tabIndex="12" type="text" size="20" name="txtStatusChangeReason" runat="server"></TD>
												</TR>
												<TR>
													<TD>System In-charge</TD>
													<TD><INPUT class="inputText" id="txtSysInCharge" style="HEIGHT: 20px" tabIndex="13" type="text"
															size="15" name="txtSysInCharge" runat="server"></TD>
													<TD>Zone</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtZoneId" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="14"
															type="text" maxLength="20" size="13" name="txtZoneId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdZoneIdSearch" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdZoneIdSearch"
															onclick="cmdSearchZone_OnClick();" type="button" value="..." name="cmdZoneIdSearch" tabIndex="15"></TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 17px">Branch Type</TD>
													<TD style="HEIGHT: 17px"><INPUT id="optActive" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="" tabIndex="15"
															type="radio" CHECKED value="optActive" name="optBranch" runat="server">&nbsp;Active</TD>
													<TD style="HEIGHT: 17px"><INPUT id="optDropdown" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="" tabIndex="16"
															type="radio" value="optDropdown" name="optBranch" runat="server">&nbsp;Dropdown 
														Box</TD>
													<TD style="HEIGHT: 17px" colSpan="3"></TD>
												</TR>
												<TR>
													<TD><STRONG>Address/Contact</STRONG></TD>
													<TD></TD>
													<TD></TD>
													<TD colSpan="3"></TD>
												</TR>
												<TR>
													<TD>Address1</TD>
													<TD><INPUT class="inputText" id="txtAddress1" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="17"
															type="text" size="19" name="txtAddress1" runat="server"></TD>
													<TD>Email 1</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtEmail1" style="WIDTH: 155px; HEIGHT: 20px" tabIndex="23"
															type="text" size="20" name="txtEmail1" runat="server"></TD>
												</TR>
												<TR>
													<TD>Address2</TD>
													<TD><INPUT class="inputText" id="txtAddress2" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="18"
															type="text" size="19" name="txtAddress2" runat="server"></TD>
													<TD>Email 2</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtEmail2" style="WIDTH: 155px; HEIGHT: 20px" tabIndex="24"
															type="text" size="20" name="txtEmail2" runat="server"></TD>
												</TR>
												<TR>
													<TD>Address3
													</TD>
													<TD><INPUT class="inputText" id="txtAddress3" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="19"
															type="text" size="19" name="txtAddress3" runat="server"></TD>
													<TD>Email 3</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtEmail3" style="WIDTH: 155px; HEIGHT: 20px" tabIndex="25"
															type="text" size="20" name="txtEmail3" runat="server"></TD>
												</TR>
												<TR>
													<TD>City</TD>
													<TD><INPUT class="inputText" id="txtAddress4" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="20"
															type="text" size="19" name="txtAddress4" runat="server"></TD>
													<TD>Fax</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtFax" style="WIDTH: 153px; HEIGHT: 20px" tabIndex="26" type="text"
															maxLength="24" size="20" name="txtFax" runat="server"></TD>
												</TR>
												<TR>
													<TD>State</TD>
													<TD><INPUT class="inputText" id="txtState" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="21"
															type="text" maxLength="50" size="19" name="txtState" runat="server"></TD>
													<TD>Country</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtCountry" style="WIDTH: 148px; HEIGHT: 20px" tabIndex="27"
															type="text" maxLength="50" size="19" name="txtCountry" runat="server"></TD>
												</TR>
												<TR>
													<TD>Pin Code
													</TD>
													<TD><INPUT class="inputText" id="txtPIN" style="HEIGHT: 20px" tabIndex="22" type="text" maxLength="6"
															size="8" name="txtPIN" runat="server"></TD>
													<TD>STD Code/Phone No.</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtSTDCode" style="HEIGHT: 20px" tabIndex="28" type="text"
															size="5" name="txtSTDCode" runat="server">&nbsp; <INPUT class="inputText" id="txtPhone" style="WIDTH: 101px; HEIGHT: 20px" tabIndex="29"
															type="text" maxLength="24" size="11" name="txtPhone" runat="server"></TD>
												</TR>
												<TR>
													<TD>Default Bank Branch
													</TD>
													<TD colSpan="3"><INPUT class="inputtext" id="txtBankBranchCode" style="WIDTH: 50px; HEIGHT: 20px" tabIndex="30"
															type="text" maxLength="6" onchange="txtBankBranchCode_onchange();" size="3" name="txtBankBranchCode"
															runat="server"> <INPUT class="InputButton" id="cmdBank" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBank_onClick();"
															tabIndex="31" type="button" value="..." name="cmdBank" runat="server"> <INPUT class="inputtext" id="txtDefaultBranchName" style="WIDTH: 223px; HEIGHT: 20px" tabIndex="32"
															readOnly type="text" size="31" name="txtDefaultBranchName" runat="server">&nbsp;
													</TD>
													<TD colSpan="2"></TD>
												</TR>
												<TR>
													<TD><INPUT id="hdnLastModifiedOn" style="WIDTH: 128px; HEIGHT: 19px" type="hidden" size="16"
															name="hdnLastModifiedOn" runat="server"></TD>
													<TD align="right" colSpan="5"><INPUT class="inputbutton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdModify_onClick();"
															tabIndex="33" type="button" value="Modify" name="cmdModify" runat="server"> <INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNew_onClick();"
															tabIndex="34" type="button" value="New" name="cmdNew" runat="server"> <INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateInputForm();"
															tabIndex="35" type="submit" value="Save" name="cmdSave" runat="server"> <INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdCancel_onClick();"
															tabIndex="36" type="button" value="Reset" name="cmdCancel" runat="server"></TD>
												</TR>
											</TABLE>
											<P></P>
											<P><INPUT id="hdnBrchName" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnBrchName"
													runat="server"><INPUT id="hdnBrchCode" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnBrchCode"
													runat="server"></P>
											<P>&nbsp;</P>
										</TD>
									</TR>
									<TR>
										<TD align="right" colSpan="5">&nbsp;&nbsp;&nbsp;&nbsp;
										</TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 100; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 101; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
	</BODY>
</HTML>
