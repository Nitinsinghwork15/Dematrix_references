<%@ Page language="c#" Codebehind="frmCliNatureOfBusiness.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmCliNatureOfBusiness" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Nature Of Business</title>
		<script>
		</script>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../core/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
	</HEAD>
	<BODY onunload="Row_ondblclick();">
		<form id="form1" MS_POSITIONING="GridLayout" runat="server" method="post" style="POSITION: relative">
			<table align="center" border="1" width="480">
				<tr>
					<td align="center"><asp:label id="Label1" runat="server" Width="344px" Font-Bold="True" Font-Size="X-Small" CssClass="pageTitle">Nature Of Business</asp:label></td>
				</tr>
				<tr>
					<td><asp:xml id="XmlNatureOfBusiness" runat="server" DocumentSource="" TransformSource="css/BusinessNatureMasterHelpList.xslt"></asp:xml></td>
				</tr>
				<TR>
					<td><INPUT id="hdnInstConsideration" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
							name="Hidden1" runat="server"><INPUT id="hdnInstReason" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server"></td>
				</TR>
			</table>
			<br>
			<br>
		</form>
	</BODY>
</HTML>
