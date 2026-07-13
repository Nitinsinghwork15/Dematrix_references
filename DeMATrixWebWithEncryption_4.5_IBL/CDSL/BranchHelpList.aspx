<%@ Page language="c#" Codebehind="BranchHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BranchHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BranchHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<script language="javascript" src="Script/tabsheet.js"></script>
		<SCRIPT language="Javascript" src="script/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="script/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script>
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtBranchCode" ) 
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
			}
			return true;
		}
		</script>
	</HEAD>
	<body>
		<form id="BranchHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD>Branch Name
					</TD>
					<TD>
						<asp:TextBox id="txtBranchName" runat="server" CssClass="inputText" Height="20px"></asp:TextBox></TD>
				</TR>
				<TR>
					<TD>Branch Code</TD>
					<TD>
						<asp:TextBox id="txtBranchCode" runat="server" CssClass="inputText" Height="20px" MaxLength="6"></asp:TextBox></TD>
				</TR>
				<TR>
					<TD>&nbsp;&nbsp;&nbsp;</TD>
					<TD>
						<asp:Button id="cmdSearch" runat="server" Text="Search" CssClass="inputButton" Width="90px"
							Height="20px"></asp:Button></TD>
				</TR>
			</TABLE>
			<P>
				<TABLE id="Table2" border="0">
					<TR>
						<TD width="100%">&nbsp;
							<asp:Button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<" Visible="False" Width="20px"
								Height="20px" accessKey="["></asp:Button>&nbsp;
							<asp:Button id="cmdPrev" runat="server" Text="<" CssClass="InputButton" Visible="False" Width="20px"
								Height="20px" accessKey=","></asp:Button>&nbsp;
							<asp:label id="lblPageDetails" runat="server" Width="136px"></asp:label>&nbsp;
							<asp:Button id="cmdNext" runat="server" Text=">" CssClass="InputButton" Visible="False" Width="20px"
								Height="20px" accessKey="."></asp:Button>&nbsp;
							<asp:Button id="cmdLast" runat="server" CssClass="InputButton" Text=">>" Visible="False" Width="20px"
								Height="20px" accessKey="]"></asp:Button>
							<asp:label id="lblTotRecs" runat="server" Width="136px"></asp:label>&nbsp; <INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 19px" type="hidden" size="5" name="currentpg"
								runat="server"> <INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
					</TR>
					<TR>
						<TD width="100%">
							<asp:Xml id="XmlBranchLookup" runat="server" TransformSource="css/BranchHelpList.xslt"></asp:Xml></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:Label></TD>
					</TR>
				</TABLE>
				<BR>
			</P>
		</form>
	</body>
</HTML>
