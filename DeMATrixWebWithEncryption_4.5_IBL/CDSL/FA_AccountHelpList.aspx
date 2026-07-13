<%@ Page language="c#" Codebehind="FA_AccountHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FA_AccOrGrpHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Account Help List</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	</HEAD>
	<body>
		<form id="AccountOrGroupHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD colSpan="2"><asp:label id="lbltitle" runat="server" Width="323px" CssClass="pagetitle">Account Help List</asp:label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 204px">Account&nbsp;Description
					</TD>
					<TD><asp:textbox id="txtAccountDesc" runat="server" CssClass="inputText" Height="20px" MaxLength="35"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 204px">Account Code</TD>
					<TD><asp:textbox id="txtAccountCode" runat="server" CssClass="inputText" Height="20px" MaxLength="6"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 204px">&nbsp;&nbsp;&nbsp;</TD>
					<TD><asp:button id="cmdSearch" runat="server" Width="88px" CssClass="inputButton" Height="20px"
							Text="Search"></asp:button></TD>
				</TR>
			</TABLE>
			<P>
				<TABLE id="Table2" border="0">
					<TR>
						<TD width="100%">&nbsp;
							<asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<"
								Visible="False"></asp:button>&nbsp;
							<asp:button id="cmdPrev" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<"
								Visible="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;<asp:button id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">"
								Visible="False"></asp:button>&nbsp;
							<asp:button id="cmdLast" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">>"
								Visible="False"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; <INPUT id="hdnLastPage" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2" name="currentpg"
								runat="server"></TD>
					</TR>
					<TR>
						<TD width="100%"><asp:xml id="XmlAccOrGrpLookup" runat="server" TransformSource="css/AccountHelpList.xslt"></asp:xml></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="399px" CssClass="clsMsg" EnableViewState="False"
								ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<BR>
			</P>
		</form>
	</body>
</HTML>
