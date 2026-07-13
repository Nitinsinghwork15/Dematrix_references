<%@ Page language="c#" Codebehind="BillSchemeHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BillSchemeHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Bill Schemes</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
	</HEAD>
	<body>
		<form id="BranchHelpList" method="post" runat="server">
			<P>
				<asp:Label id="lblTitle" runat="server" CssClass="pagetitle" Width="198px" DESIGNTIMEDRAGDROP="12">Bill Schemes</asp:Label>
				<TABLE id="Table2" cellSpacing="1" cellPadding="1" border="0" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 432px; BORDER-BOTTOM: black 1px solid">
					<TR>
						<TD style="WIDTH: 231px">Scheme code <INPUT class="inputText" style="HEIGHT: 20px" type="text" id="txtSchemeCode" name="txtSchemeCode" runat="server" maxLength="2"></TD>
						<TD>Scheme <INPUT class="inputText" style="HEIGHT: 20px" type="text" id="txtScheme" name="txtScheme" runat="server" maxLength="35">
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 231px">Date From&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="inputtext" id="txtFromDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD>To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; <INPUT class="inputtext" id="txtToDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 231px">
							<INPUT id="hdnLastPage" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2" name="currentpg" runat="server">
							<INPUT id="currentpg" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="currentpg" runat="server"></TD>
						<TD align="right">
							<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" type="button" value="Search" runat="server">&nbsp;
						</TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="432" border="1">
					<TR>
						<TD>&nbsp;
							<asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Text="<<" Visible="False" Height="20px"></asp:button>&nbsp;
							<asp:button id="cmdPrev" runat="server" Width="20px" CssClass="InputButton" Text="<" Visible="False" Height="20px"></asp:button>&nbsp;&nbsp;
							<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>&nbsp;
							<asp:button id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Text=">" Visible="False" Height="20px"></asp:button>&nbsp;
							<asp:button id="cmdLast" runat="server" Width="20px" CssClass="InputButton" Text=">>" Visible="False" Height="20px"></asp:button>
							<asp:label id="lblTotRecs" runat="server" Width="120px"></asp:label></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMsg" runat="server" Width="400px"></asp:Label></TD>
					</TR>
					<TR>
						<TD>
							<asp:Xml id="XmlBillSchemes" runat="server" TransformSource="css/BillSchemeHelpList.xslt"></asp:Xml></TD>
					</TR>
				</TABLE>
				<BR>
			</P>
		</form>
	</body>
</HTML>
