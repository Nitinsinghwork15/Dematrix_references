<%@ Page language="c#" Codebehind="ReleaseAccountTransfer.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ReleaseAccountTransfer" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>AccountTransferInstruction</title>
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
		<form id="AccountTransferInstruction" method="post" runat="server">
			<TABLE id="Table3" style="WIDTH: 452px; HEIGHT: 21px" cellSpacing="1" cellPadding="1" width="452" border="0">
				<TR>
					<TD><asp:label id="lblMessage" runat="server" Width="445px"></asp:label></TD>
				</TR>
			</TABLE>
			<TABLE id="Table4" style="WIDTH: 450px; HEIGHT: 28px" cellSpacing="1" cellPadding="1" width="450" border="0">
				<TR>
					<TD style="WIDTH: 93px">
						<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 111px; HEIGHT: 20px" type="button" value="Search" runat="server"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
			</TABLE>
			<TABLE id="pnlresult" style="HEIGHT: 100px" cellSpacing="1" cellPadding="1" width="90%" border="0" runat="server">
				<TR>
					<TD>
						<INPUT class="InputButton" id="cmdPrev" style="WIDTH: 30px; HEIGHT: 18px" type="button" value="<" runat="server">&nbsp;
						<INPUT class="inputbutton" id="Button1" style="WIDTH: 27px; HEIGHT: 18px" type="button" value=">" name="Button1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp; 
						Page No:
						<asp:Label id="currentpg" runat="server" Width="61px">Label</asp:Label></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="xmlReleaseACTransfer" runat="server" TransformSource="css/ReleaseAccountTransfer.xslt"></asp:Xml></TD>
				</TR>
				<TR>
					<TD align="right">
						<INPUT class="inputbutton" id="cmdReleaseAcTransfer" style="WIDTH: 111px; HEIGHT: 20px" type="button" value="Release" name="Button2" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
