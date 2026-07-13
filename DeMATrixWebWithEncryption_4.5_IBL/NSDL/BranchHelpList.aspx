<%@ Page language="c#" Codebehind="BranchHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BranchHelpList"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BranchHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
	</HEAD>
	<body>
		<form id="BranchHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD colSpan="4">
						<asp:label id="lbltitle" runat="server" CssClass="pagetitle" Width="323px">Branch Help List</asp:label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 95px">Branch Code&nbsp;
					</TD>
					<TD style="WIDTH: 108px"><asp:textbox id="txtBranchCode" runat="server" CssClass="inputText" Height="20px" MaxLength="6"></asp:textbox></TD>
					<TD style="WIDTH: 96px">Branch Name</TD>
					<TD>
						<asp:textbox id="txtBranchName" runat="server" CssClass="inputText" MaxLength="35" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 95px"></TD>
					<TD style="WIDTH: 108px"></TD>
					<TD style="WIDTH: 96px"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 95px; HEIGHT: 13px"></TD>
					<TD style="WIDTH: 108px; HEIGHT: 13px"></TD>
					<TD style="WIDTH: 96px; HEIGHT: 13px"></TD>
					<TD style="HEIGHT: 13px" align="right">
						<asp:button id="cmdSearch" runat="server" CssClass="inputButton" Width="90px" Height="20px"
							Text="Search"></asp:button></TD>
				</TR>
			</TABLE>
				<TABLE id="Table2" border="0">
					<TR>
						<TD width="100%">&nbsp;
							<asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Text="<<" Visible="False"
								Height="20px"></asp:button>&nbsp;
							<asp:button id="cmdPrev" runat="server" Width="20px" CssClass="InputButton" Text="<" Visible="False"
								Height="20px"></asp:button>&nbsp;
							<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label><asp:button id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Text=">" Visible="False"
								Height="20px"></asp:button>&nbsp;
							<asp:button id="cmdLast" runat="server" Width="20px" CssClass="InputButton" Text=">>" Visible="False"
								Height="20px"></asp:button>&nbsp;
							<asp:label id="lblTotRecs" runat="server" Width="120px"></asp:label>&nbsp;&nbsp;
							<INPUT id="currentpg" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="currentpg"
								runat="server">&nbsp; <INPUT id="hdnLastPage" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2" name="currentpg"
								runat="server"></TD>
					</TR>
					<TR>
						<TD width="100%">
							<asp:Xml id="XmlBranchLookup" runat="server" TransformSource="css/BranchHelpList.xslt"></asp:Xml></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"
								CssClass="clsMsg"></asp:Label></TD>
					</TR>
				</TABLE>
				<BR>
		</form>
	</body>
</HTML>
