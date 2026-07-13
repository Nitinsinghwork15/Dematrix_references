<%@ Page language="c#" Codebehind="InwordSlipHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.InwordSlipHelpList.cs" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlip HelpList</title>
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
		<form id="InwordSlipHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="1">
				<TR>
					<TD>Slip NO</TD>
					<TD style="WIDTH: 164px">
						<INPUT type="text" class="inputText" id="txtSlipNo"></TD>
					<TD>Instruction
					</TD>
					<TD><SELECT id="ddlInstType" style="WIDTH: 83px" runat="server" NAME="ddlInstType">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD>Client Id.</TD>
					<TD style="WIDTH: 164px">
						<INPUT style="WIDTH: 107px; HEIGHT: 22px" type="text" size="12" class="inputText" id="txtClientId">
						<INPUT style="WIDTH: 23px; HEIGHT: 21px" type="button" value="..." class="inputbutton" id="txtSearchClient"></TD>
					<TD></TD>
					<TD>
						<INPUT type="button" value="Search" class="inputbutton" id="txtSearch" style="WIDTH: 55px; HEIGHT: 21px" runat="server" NAME="txtSearch"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="1" cellPadding="1" width="100%" border="1">
				<TR>
					<TD>
						<asp:button id="cmdPrev" runat="server" Visible="False" Text="<" CssClass="InputButton"></asp:button>
						<asp:button id="cmdNext" runat="server" Visible="False" Text=">" CssClass="InputButton"></asp:button>&nbsp;
						<asp:label id="currentpg" runat="server" Width="37px"></asp:label></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlInwardSlipDetails" runat="server"></asp:Xml></TD>
				</TR>
				<TR>
					<TD></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
