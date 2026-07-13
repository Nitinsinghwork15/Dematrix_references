<%@ Page language="c#" Codebehind="ExchangeHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ExchangeHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ExchangeHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../CDSL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function body_onload()
		{
			
		}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="ExchangeHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD>Exchange ID</TD>
					<TD>
						<INPUT class="InputText" id="txtSearchExchangeId" style="WIDTH: 71px; HEIGHT: 20px" type="text" maxLength="4" size="6" name="txtSearchExchangeId" runat="server"></TD>
					<TD>
						Exchange Name</TD>
					<TD>
						<INPUT class="InputText" id="txtSearchExchangeName" style="WIDTH: 193px; HEIGHT: 20px" type="text" maxLength="40" size="26" name="txtSearchExchangeName" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="4">
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:Button id="CmdSearchExchange" runat="server" Width="72px" Text="Search" CssClass="InputButton" Height="21px" Font-Size="X-Small"></asp:Button></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD>
						<asp:Button id="cmdPrev" runat="server" Text="<" CssClass="InputButton" Visible="False"></asp:Button>
						<asp:Button id="cmdNext" runat="server" Text=">" CssClass="InputButton" Visible="False"></asp:Button>
						<INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 14px" type="hidden" size="5" runat="server" NAME="currentpg"></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlExchangeLookup" runat="server" TransformSource="css/ExchangeHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
			<asp:Label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:Label>
		</form>
	</body>
</HTML>
