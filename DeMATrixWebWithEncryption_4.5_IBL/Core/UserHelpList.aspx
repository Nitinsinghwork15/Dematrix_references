<%@ Page language="c#" Codebehind="UserHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.UserHelpList" %>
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
							<asp:Label id="lblPageTitle" runat="server" CssClass="PageTitle" Width="227px">User Help List</asp:Label></TD>
					</TR>
					<TR>
						<TD colSpan="4">Location : <INPUT class="InputText" id="txtLocationId" style="WIDTH: 115px; HEIGHT: 20px" type="text" maxLength="50" size="13" runat="server">&nbsp;&nbsp;&nbsp;
							<INPUT class="InputButton" id="cmdSearch" type="submit" value="Search" runat="server" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"></TD>
					</TR>
					<TR>
						<TD colSpan="4">
							<asp:button id="cmdFirst" accessKey="{" designtimesp="18786" runat="server" Text="<<" CssClass="InputButton" Width="20px" Height="20px"></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Text="<" Width="20px" accessKey="<" Height="20px"></asp:button>&nbsp;page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
							<asp:button id="cmdNext" runat="server" CssClass="InputButton" Text=">" Width="20px" accessKey=">" Height="20px"></asp:button>
							<asp:button id="cmdLast" accessKey="}" designtimesp="18791" runat="server" Text=">>" CssClass="InputButton" Width="20px" Height="20px"></asp:button></TD>
					</TR>
					<TR>
						<TD colSpan="4"><asp:xml id="XmlUserList" runat="server" TransformSource="css/UserHelpList.xslt"></asp:xml></TD>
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
