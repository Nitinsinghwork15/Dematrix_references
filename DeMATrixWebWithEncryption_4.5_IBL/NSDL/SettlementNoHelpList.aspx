<%@ Page language="c#" Codebehind="SettlementNoHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.SettlementNoHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Settlement No Help List</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	</HEAD>
	<body>
		<form id="SettlementNo" method="post" runat="server">
			<TABLE id="Table1" style="WIDTH: 370px; HEIGHT: 45px" cellSpacing="1" cellPadding="1" width="370" border="1">
				<TR>
					<TD colSpan="4">
						<INPUT id="hdnCCId" style="WIDTH: 19px; HEIGHT: 22px" type="hidden" size="1" name="Hidden2" runat="server">
						<INPUT id="hdnMarketType" style="WIDTH: 18px; HEIGHT: 22px" type="hidden" size="1" name="Hidden1" runat="server">
						<INPUT id="hdnSettlementType" style="WIDTH: 18px; HEIGHT: 22px" type="hidden" size="1" name="Hidden1" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="4">
						<asp:Xml id="xmlSettlementNo" runat="server" TransformSource="css/SettlementNoHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
