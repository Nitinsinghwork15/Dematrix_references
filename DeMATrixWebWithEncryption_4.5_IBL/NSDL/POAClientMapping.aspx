<%@ Page language="c#" Codebehind="POAClientMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.POAClientMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>POAMaster</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea()">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="POAClientMapping" method="post" runat="server">
				<TABLE id="pnlLable" cellSpacing="0" cellPadding="0" width="100%" border="0" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" Width="328px"
								Height="20px" CssClass="pageTitle">POA Client Mapping</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red" CssClass="clsMsg"></asp:label></TD>
					</TR>
				</TABLE>
				<table>
					<tr>
						<td>1</td>
						<td>2</td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
