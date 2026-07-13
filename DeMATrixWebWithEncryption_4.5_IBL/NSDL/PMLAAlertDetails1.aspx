<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PMLAAlertDetails1.aspx.cs" Inherits="eDPBOS.Core.PMLAAlertDetails1" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>UserHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
	</HEAD>
	<body>
		<form id="UserHelpList" method="post" runat="server">
			<P>
				<TABLE id="Table1" style="HEIGHT: 45px" cellSpacing="1" cellPadding="1" width="100%" border="1">
					<TR>
						<TD colSpan="4">
							<asp:Label id="lblPageTitle1" runat="server" CssClass="PageTitle" Width="227px">Alert Details</asp:Label></TD>
					</TR>
					<TR>
						<TD colSpan="4"><asp:xml id="XmlUserList1" runat="server" TransformSource="css/AlertDetails.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</P>
			<P>&nbsp;</P>
			<P>&nbsp;</P>
			<P>&nbsp;</P>
			<P>&nbsp;</P>
			<P>&nbsp;</P>
		</form>
	</body>
</HTML>

