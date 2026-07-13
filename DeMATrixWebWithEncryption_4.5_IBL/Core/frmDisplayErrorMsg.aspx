<%@ Page language="c#" Codebehind="frmDisplayErrorMsg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmDisplayErrorMsg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Error</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script>
		function OnBackToSSO_Click()
		{			
			var SSOUrl = document.all("hdnSSOUrl").value;
			if(SSOUrl != "")
				window.parent.location  = SSOUrl;						
			else
				alert("Unable to redirect to SSO Application, SSO Application URL is not configured.");
		}
		</script>
	</HEAD>
	<BODY>
		<DIV style="Z-INDEX: 1; LEFT: 17px; VISIBILITY: visible; WIDTH: 95.81%; POSITION: absolute; TOP: 10px; HEIGHT: 171px"><br>
			<br>
			<br>
			<FORM id="Login" method="post" runat="server">
				<TABLE id="Table1" WIDTH="40%" borderColorDark="black" bgColor="gainsboro" style="HEIGHT: 100px"
					cellSpacing="5" border="0" cellPadding="0" align="center">
					<tr>
						<TD style="HEIGHT: 16px" align="left" colSpan="1" rowSpan="1">
							<asp:label id="lblHeading" runat="server" Width="312px" Height="16px">Login Failed...</asp:label></TD>
					</tr>
					<TR>
						<TD style="HEIGHT: 20px" vAlign="middle" align="left" colSpan="1" rowSpan="1">
							<asp:label id="lblErrorMsg" runat="server" Width="100%" Height="62px"></asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 27px" align="center">
							<INPUT type="button" value="Back To SSO" onclick="OnBackToSSO_Click();" runat="server" ID="cmdBackToSSO"
								NAME="cmdBackToSSO" class="InputLabel" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"><INPUT id="hdnSSOUrl" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="hdnSSOUrl"
								runat="server"></TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
	</BODY>
</HTML>
