<%@ Page language="c#" Codebehind="AudiLog.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AuditLog" %>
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
		<script>
function addhandlers(f)
{
cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);     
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
			document.all("xmldiv").style.height="300"
		}
		else
		{
			document.all("Table1").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
			document.all("xmldiv").style.height="150"
		}
	}

		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="AudiLog" method="post" runat="server">
				<INPUT class="inputbutton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value);" type="button" value="-">&nbsp;
				<INPUT class="inputtext" id="hdnFilterFlag" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" type="text" maxLength="2" runat="server">&nbsp;
				<asp:Label id="Label1" runat="server" CssClass="pagetitle">Audit Log View</asp:Label>
				<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 96%; BORDER-BOTTOM: black 1px solid; HEIGHT: 132px" borderColor="#003366" cellSpacing="0" cellPadding="0" width="733" border="0">
					<TR>
						<TD width="10%"></TD>
						<TD width="25%"></TD>
						<TD width="12%"></TD>
						<TD width="20%"></TD>
						<TD width="10%"></TD>
						<TD width="20%"></TD>
					</TR>
					<TR>
						<TD><strong>&nbsp;Filters</strong></TD>
						<TD></TD>
						<TD><strong>&nbsp;</strong></TD>
						<TD></TD>
						<TD></TD>
						<TD><strong></strong></TD>
					</TR>
					<TR>
						<TD>
							<P>&nbsp;Table</P>
						</TD>
						<TD><asp:dropdownlist id="lstTable" runat="server" AutoPostBack="True" Width="145px" Height="20px">
								<asp:ListItem Value="All">All</asp:ListItem>
							</asp:dropdownlist>&nbsp;</TD>
						<TD>WorkStation</TD>
						<TD>&nbsp;<SELECT id="lstWorkstation" style="WIDTH: 151px; HEIGHT: 20px" name="Select1" runat="server"></SELECT></TD>
						<TD>&nbsp;Log After</TD>
						<TD>&nbsp; <INPUT class="InputText" id="txtDateCoccuredAfter" onkeydown="date_onkeydown();" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD>&nbsp;Column</TD>
						<TD><asp:dropdownlist id="lstColumn" runat="server" Width="151px" Height="20px">
								<asp:ListItem Value="All">All</asp:ListItem>
							</asp:dropdownlist></TD>
						<TD>Applications</TD>
						<TD>&nbsp;<SELECT id="lstApplication" style="WIDTH: 151px; HEIGHT: 20px" name="Select1" runat="server"><OPTION selected>All</OPTION>
							</SELECT></TD>
						<TD>&nbsp;Log Upto
						</TD>
						<TD>&nbsp; <INPUT class="InputText" id="txtDateOccuredBefore" onkeydown="date_onkeydown();" style="WIDTH: 96px; HEIGHT: 20px" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server">&nbsp;</TD>
					</TR>
					<TR>
						<TD>&nbsp;UserName</TD>
						<TD><INPUT class="inputText" id="txtSearchUserName" style="WIDTH: 151px; HEIGHT: 20px" type="text" maxLength="20" size="19" name="txtAddGroupName" runat="server"></TD>
						<TD colSpan="3">Events&nbsp;&nbsp;&nbsp; <INPUT id="optInsert" type="checkbox" CHECKED value="I" runat="server">&nbsp;Insert
							<INPUT id="optUpdate" type="checkbox" CHECKED value="U" runat="server">&nbsp;Update
							<INPUT id="optDelete" type="checkbox" CHECKED value="D" runat="server">&nbsp;Delete</TD>
						<TD>&nbsp; <INPUT class="InputButton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" type="submit" align="right" value="Search" name="cmdSearch" runat="server"></TD>
					</TR>
				</TABLE>
				&nbsp;
				<asp:button id="cmdFirst" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text="<<"></asp:button>&nbsp;
				<asp:button id="cmdPrev" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text="<"></asp:button>page&nbsp;
				<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
				of&nbsp;
				<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button id="cmdNext" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text=">"></asp:button>&nbsp;&nbsp;
				<asp:button id="cmdLast" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text=">>"></asp:button><INPUT id="hdnCurrentpg" style="WIDTH: 41px; HEIGHT: 19px" type="hidden" size="1" value="1" name="Hidden1" runat="server">
				<asp:label id="lblMessage" runat="server" Width="107px"></asp:label><INPUT id="hdnLastPage" style="WIDTH: 76px; HEIGHT: 19px" type="hidden" size="7" name="hdnLastPage" runat="server">
				<asp:label id="lblTotalRecords" runat="server"></asp:label><asp:label id="lblPage" runat="server"></asp:label>
				<div id="xmldiv" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 200px" align="left"><asp:xml id="XmlAuditLogs" runat="server" TransformSource="css/AuditLog.xslt"></asp:xml></div>
			</form>
		</DIV>
	</body>
</HTML>
