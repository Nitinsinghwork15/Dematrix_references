<%@ Page language="c#" Codebehind="LocationHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.LocationHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LocationHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
	</HEAD>
	<body>
		<form id="LocationHelpList" method="post" runat="server">
			<P>
				<TABLE id="Table1" style="HEIGHT: 45px" cellSpacing="1" cellPadding="1" width="100%" border="1">
					<TR>
						<TD colSpan="4">
							<asp:Label id="Label1" runat="server" Width="275px" CssClass="PageTitle">Location Help List</asp:Label></TD>
					</TR>
					<TR>
						<TD colSpan="4">
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD>Location Id</TD>
									<TD>
										<INPUT class="InputText" id="txtSearchLocationId" style="HEIGHT: 20px" type="text" maxLength="20" name="txtSearchLocationId" runat="server"></TD>
									<TD>Location Name</TD>
									<TD>
										<INPUT class="InputText" id="txtSearchLocationName" style="WIDTH: 147px; HEIGHT: 20px" type="text" maxLength="40" size="19" name="txtSearchLocationId" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD></TD>
									<TD align="right">
										<INPUT class="InputButton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD colSpan="4">
							<asp:button id="cmdFirst" accessKey="{" designtimesp="5953" runat="server" Width="20px" Height="20px" CssClass="InputButton" Text="<<"></asp:button>
							<asp:button id="CmdPrev" runat="server" Text="<" CssClass="Inputbutton" Height="20px" Width="20px" CausesValidation="False" accessKey="<"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>
							<asp:button id="cmdNext" runat="server" Text=">" CssClass="Inputbutton" Height="20px" Width="20px" CausesValidation="False" accessKey=">"></asp:button>
							<asp:button id="cmdLast" accessKey="}" designtimesp="5958" runat="server" Width="20px" Height="20px" CssClass="InputButton" Text=">>"></asp:button></TD>
					</TR>
					<TR>
						<TD colSpan="4">
							<asp:Xml id="xmluserlocations" runat="server" TransformSource="css/UserLocationsHelpList.xslt"></asp:Xml></TD>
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
