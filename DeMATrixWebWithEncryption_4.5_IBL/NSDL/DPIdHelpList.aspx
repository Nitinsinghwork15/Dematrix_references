<%@ Page language="c#" Codebehind="DPIdHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DPHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DP ID Help List</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
	</HEAD>
	<body>
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" style="WIDTH: 466px; HEIGHT: 76px" cellSpacing="1" cellPadding="1" width="466"
				border="1">
				<TR>
					<TD style="WIDTH: 76px" colSpan="4">
						<asp:Label id="Label1" runat="server" Width="268px" CssClass="pageTitle">Depository Participant Details</asp:Label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 76px">DP ID:</TD>
					<TD style="WIDTH: 129px"><asp:textbox id="txtSearchDPId" runat="server" CssClass="InputText" Width="138px" Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 82px">DP&nbsp;Name:</TD>
					<TD><asp:textbox id="txtSearchDPName" runat="server" CssClass="InputText" Width="177px" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD colSpan="4" align="right">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:button id="cmdSearchBoClient" runat="server" CssClass="InputButton" Width="88px" Text="Search"
							Height="22px" Font-Size="X-Small"></asp:button>
					</TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" style="WIDTH: 469px; HEIGHT: 48px" cellSpacing="1" cellPadding="1" width="469"
				border="0">
				<TR>
					<TD><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Text="<" Visible="False"></asp:button><asp:button id="cmdNext" runat="server" CssClass="InputButton" Text=">" Visible="False"></asp:button><INPUT id="currentpg" style="WIDTH: 14px; HEIGHT: 10px" type="hidden" size="1" runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlDPLookup" runat="server" TransformSource="css/DPHelpList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
