<%@ Page language="c#" Codebehind="AuditLog.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.AuditLog" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>AudiLog</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script>
function addhandlers(f)
{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        if (e.name == "txtDateOccuredBefore" ||
					e.name == "txtDateCoccuredAfter")
		{   
		
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
 return true ;
}
function cmdToggleFilter_Onclick(flag)
{
	document.all("hdnFilterFlag").value = flag
	
		if(flag == "-")
		{
			document.all("Table1").style.display="none"
			document.all("cmdToggleFilter").value = "+";
			document.all("xmldiv").style.height="340"
		}
		else
		{
			document.all("Table1").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
			document.all("xmldiv").style.height="250"
		}
	}

	function cmdSearchUsers_onclick()
	{
		var sUserId;
		sUserId = "";//document.all("hdnUserId").value;
		var retVal;
		retVal = window.showModalDialog("../Core/frameUserList.htm"); 
		
		if(retVal == null)
			return;
		
		document.all("txtSearchUserName").value=retVal.UserId;
	}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="AudiLog" method="post" runat="server">
				<table width="100%">
					<tr>
						<td>
							<asp:Label id="lblTitle" runat="server" CssClass="pagetitle">Audit Log View</asp:Label>
						</td>
					</tr>
					<tr>
						<td>
							<asp:label id="lblMessage" runat="server" Width="107px"></asp:label><INPUT id="hdnLastPage" style="WIDTH: 76px; HEIGHT: 19px" type="hidden" size="7" name="hdnLastPage"
								runat="server">
						</td>
					</tr>
				</table>
				<table width="100%" border="1">
					<tr>
						<td>Table</td>
						<td><asp:dropdownlist id="lstTable" runat="server" Width="200px" Height="20px" AutoPostBack="True">
								<asp:ListItem Value="All">All</asp:ListItem>
							</asp:dropdownlist></td>
						<td>Work Station</td>
						<td><SELECT id="lstWorkstation" style="WIDTH: 151px; HEIGHT: 20px" name="Select1" runat="server">
						<option  value ="All">All</option>
						</SELECT></td>
						<td>&nbsp;Log After</td>
						<td>
							<INPUT class="InputText" id="txtDateCoccuredAfter" onkeydown="date_onkeydown();" style="WIDTH: 96px; HEIGHT: 20px"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server"></td>
					</tr>
					<tr>
						<td>Column</td>
						<td><asp:dropdownlist id="lstColumn" runat="server" Width="200px" Height="20px">
								<asp:ListItem Value="All">All</asp:ListItem>
							</asp:dropdownlist></td>
						<td>Applications</td>
						<td><SELECT id="lstApplication" style="WIDTH: 151px; HEIGHT: 20px" name="Select1" runat="server"><OPTION selected>All</OPTION>
							</SELECT></td>
						<td>&nbsp;Log Upto</td>
						<td>
							<INPUT class="InputText" id="txtDateOccuredBefore" onkeydown="date_onkeydown();" style="WIDTH: 96px; HEIGHT: 20px"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server"></td>
					</tr>
					<tr>
						<td style="HEIGHT: 16px">User Name</td>
						<td style="HEIGHT: 16px"><INPUT class="inputText" id="txtSearchUserName" style="WIDTH: 86px; HEIGHT: 20px" type="text"
								maxLength="20" size="9" name="txtAddGroupName" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="cmdSaveBtn" type="button" runat="server">...</BUTTON></td>
						<td style="HEIGHT: 16px">Events</td>
						<td style="HEIGHT: 16px" colSpan="2"><INPUT id="optInsert" type="checkbox" CHECKED value="I" runat="server">&nbsp;Insert
							<INPUT id="optUpdate" type="checkbox" CHECKED value="U" runat="server">&nbsp;Update
							<INPUT id="optDelete" type="checkbox" CHECKED value="D" runat="server">&nbsp;Delete</td>
						<td style="HEIGHT: 16px" align="right">
							<INPUT class="InputButton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" type="submit"
								align="right" value="Search" name="cmdSearch" runat="server"></td>
					</tr>
				</table>
				<table width="100%">
					<tr>
						<td>
							&nbsp;
							<asp:button id="cmdFirst" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text="<<"></asp:button>
							<asp:button id="cmdPrev" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text="<"></asp:button>&nbsp;Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button id="cmdNext" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text=">"></asp:button>
							<asp:button id="cmdLast" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text=">>"></asp:button><INPUT id="hdnCurrentpg" style="WIDTH: 41px; HEIGHT: 19px" type="hidden" size="1" value="1"
								name="Hidden1" runat="server">
							<asp:label id="lblTotalRecords" runat="server"></asp:label><asp:label id="lblPage" runat="server"></asp:label>
						</td>
					</tr>
					<tr>
						<td>
							<div id="xmldiv" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 200px" align="left"><asp:xml id="XmlAuditLogs" runat="server" TransformSource="css/AuditLog.xslt"></asp:xml></div>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
