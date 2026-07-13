<%@ Page language="c#" Codebehind="frmConfigNSDL.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmConfigNSDL" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmConfigNSDL</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/maskcontrols.js"></SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="frmConfigNSDL" method="post" runat="server">
				<table>
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">NSDL Process Configurations</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</table>
				<table width="80%">
					<tr>
						<td>
							<asp:Xml id="XmlNsdlconfig" runat="server" TransformSource="css/ProcessConfigNSDL.xslt" DocumentSource="css/NSDLConfig.xml"></asp:Xml></td>
					</tr>
					<tr>
						<td>2</td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
