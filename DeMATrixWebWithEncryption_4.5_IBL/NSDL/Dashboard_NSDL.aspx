<%@ Page language="c#" Codebehind="Dashboard_NSDL.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Dashboard_NSDL" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DPInfo</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script>
					
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();" MS_POSITIONING="GridLayout">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px">
			<form id="frmScanViewDoc" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD><INPUT id="hdnDocId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDocId"
								runat="server">
							<asp:label id="lblMessage" runat="server" CssClass="clsMsg" Width="464px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="RowHelpList" width="100%" runat="server">
						<TD><asp:xml id="XmlDashboard" runat="server" TransformSource="css/NSDLDashboard.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>
