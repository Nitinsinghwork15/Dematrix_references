<%@ Page language="c#" Codebehind="UserSessionManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.UserSessionManagement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>UserSessionManagement</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
function cmdToggleFilter_Onclick(flag)
{
	document.all("hdnFilterFlag").value = flag
	
		if(flag == "-")
		{
			document.all("Table1").style.display="none"
			document.all("cmdToggleFilter").value = "+";
			document.all("xmldiv").style.height="280"
		}
		else
		{
			document.all("Table1").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
			document.all("xmldiv").style.height="200"
		}
}		
function SelectAll()
{
	var chkmain = document.getElementById("chkSelectAll")
	for (var i=0;i<document.all.length;i++)
	{
	var e=document.all(i);
		if (e.name == 'chkStatus')
		{
			if(chkmain.checked)
			{
			e.checked=document.all("chkStatus").value = true;
			}
			else
			{
			e.checked=document.all("chkStatus").value = false;
			}
			 
		}
	}
 }		
		
function cmdSearchUsers_onclick()
{
	var retVal;
	retVal = window.showModalDialog("frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtUserid").value=retVal.UserId;
}		
function cmdSearchLocations_onclick()
{
	var sUserId;
	var retVal;
	retVal = window.showModalDialog("frameLocationHelpList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtLocation").value=retVal.LocationId;
}
function ValidateCheckBox()
{
var chkbox = document.getElementsByName("chkStatus"); 
if(chkbox.length==0)
{
return false;
}
var i;
var cnt=0;
for(i=0;i<chkbox.length;i++)
{
 if(chkbox(i).checked)
 {
	cnt=cnt+1;
 }
}
if(cnt==0)
{
alert("No Record Selected");
return false;
}

return true;
}		
		
function addhandlers(f)
{
     
//document.all("ddlInstType").focus();
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        if (e.name == "txtdatefrom" ||
					e.name == "txtdateto")
		{   
		
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
 return true ;
}
function ClearFilters()
{
var fuser = document.getElementById("txtUserid");
var floc = document.getElementById("txtLocation");
var fdt1 = document.getElementById("txtDatefrom");
var fdt2 = document.getElementById("txtDateto");

fuser.value="";
floc.value="";
fdt1.value="dd/mm/yyyy";
fdt2.value="dd/mm/yyyy";

}

function ValidateDates()
{
	
	var dt1 = document.all("txtDatefrom").value;
	
	var dt2 = document.all("txtDateto").value;
	
	
	if((dt1 != 'dd/mm/yyyy') && (dt2 == 'dd/mm/yyyy'))
	{
	alert("Invalid To Date");
	return false;
	}
	
	if((dt1 == 'dd/mm/yyyy') && (dt2 != 'dd/mm/yyyy'))
	{
	alert("Invalid From Date");
	return false;
	}
	
	if(!ValidateDate(dt1))
	{
	alert("Invalid To Date");
	return false;
	}
	
	if(!ValidateDate(dt2))
	{
	alert("Invalid From Date");
	return false;
	}
	
	if((dt1 != 'dd/mm/yyyy') && (dt2 != 'dd/mm/yyyy'))
	{
	if(!compareDates(dt1,dt2))
	{
	alert("To Date must be greater than From Date");
	return false;
	}
	}
}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px">
			<form id="UserSessionManagement" method="post" runat="server">
				<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 24px"><INPUT class="inputbutton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value);"
								type="button" value="-" name="cmdToggleFilter">&nbsp; <INPUT class="inputtext" id="hdnFilterFlag" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								type="text" maxLength="2" name="hdnFilterFlag" runat="server"><asp:label id="lblTitle" runat="server" CssClass="pagetitle">User Session Manager</asp:label></TD>
						<TD style="HEIGHT: 24px"></TD>
						<TD style="HEIGHT: 24px"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="80%">Label</asp:label></TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 100%; BORDER-BOTTOM: black 1px solid; HEIGHT: 62px"
								cellSpacing="1" cellPadding="1" width="597" border="0">
								<TR>
									<TD style="WIDTH: 100px">User ID</TD>
									<TD><INPUT class="inputtext" id="txtUserid" style="WIDTH: 98px; HEIGHT: 20px" type="text" maxLength="8"
											size="11" name="Text1" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
											name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
									<TD>Location</TD>
									<TD><INPUT class="inputtext" id="txtLocation" style="HEIGHT: 20px" type="text" maxLength="20"
											name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 22px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
											name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;</TD>
									<TD>Status</TD>
									<TD><SELECT id="cmbStatus" style="WIDTH: 92px" name="cmbStatus" runat="server">
											<OPTION value="All">All</OPTION>
											<OPTION value="Y" selected>Active</OPTION>
											<OPTION value="N">InActive</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD>Login Date From
									</TD>
									<TD><INPUT class="inputtext" id="txtDatefrom" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtDatefrom" runat="server"></TD>
									<TD>To</TD>
									<TD><INPUT class="inputtext" id="txtDateto" onkeydown="date_onkeydown();" style="WIDTH: 78px; HEIGHT: 20px"
											type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtDateto" runat="server">&nbsp;
										<INPUT class="inputText" id="hdnCurrentpg" style="WIDTH: 43px; HEIGHT: 17px" type="hidden"
											size="1" name="hdnCurrentpg" runat="server" value="1"><INPUT id="hdnLastPage" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnLastPage"
											runat="server"></TD>
									<TD align="right" colSpan="2">
										<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
											onclick="return ValidateDates();" type="submit" value="View" name="cmdView" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearFilters();"
											type="button" value="Clear" name="cmdClear" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 707px">
							<TABLE id="Table3" style="WIDTH: 680px; HEIGHT: 85px" cellSpacing="0" cellPadding="0" width="680"
								border="0">
							</TABLE>
							<asp:button id="cmdFirst" runat="server" CssClass="inputbutton" Width="20px" Text="<<" Height="20px"></asp:button>
							<asp:button id="cmdPrev" runat="server" CssClass="inputbutton" Width="20px" Text="<" Height="20px"></asp:button>&nbsp;&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp;of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" runat="server" CssClass="inputbutton" Width="20px" Text=">" Height="20px"></asp:button>
							<asp:button id="cmdLast" runat="server" CssClass="inputbutton" Width="20px" Text=">>" Height="20px"></asp:button>&nbsp;
							<asp:label id="lblTotalRecords" runat="server" Width="139px"></asp:label></TD>
						<TD style="WIDTH: 531px"></TD>
						<TD style="WIDTH: 531px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 707px; HEIGHT: 6px"></TD>
						<TD style="WIDTH: 531px; HEIGHT: 6px"></TD>
						<TD style="WIDTH: 531px; HEIGHT: 6px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 707px" align="right" width="707">
							<div id="xmldiv" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 200px" align="left"><asp:xml id="xmlUserLogs" runat="server" TransformSource="css/UserSessionManagement.xslt"></asp:xml></div>
							<INPUT class="inputbutton" id="cmcmdProcess" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
								onclick=" return ValidateCheckBox();" type="submit" value="Process" runat="server">
						</TD>
						<TD align="right" width="100%"></TD>
						<TD align="right" width="100%"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
