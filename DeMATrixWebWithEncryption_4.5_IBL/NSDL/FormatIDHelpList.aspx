<%@ Page language="c#" Codebehind="FormatIdHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FormatIdHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FormatIdHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
	</HEAD>
	<body>
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" style="WIDTH: 370px; HEIGHT: 45px" cellSpacing="1" cellPadding="1" width="370" border="1">
				<TR>
					<TD style="WIDTH: 136px">Instruction Type :</TD>
					<TD style="WIDTH: 116px">
						<asp:Label id="lblInstType" runat="server" Width="84px"></asp:Label></TD>
				</TR>
				<TR>
					<TD colSpan="2">
						<asp:Xml id="xmlFormatIDs" runat="server" TransformSource="css/SlipNoFormatIdHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
