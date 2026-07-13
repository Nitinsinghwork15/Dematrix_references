<%@ Register TagPrefix="iewc" Namespace="Microsoft.Web.UI.WebControls" Assembly="Microsoft.Web.UI.WebControls" %>
<%@ Page language="c#" Codebehind="BulkUserCreation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.BulkUserCreation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BulkUserCreation</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
	</HEAD>
	<body topMargin="0" onload="InitializeMenuArea();addhandlers(document.all)">
	<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px">
		<form id="Form1" method="post" runat="server">
			<asp:TextBox id="txtUserIds" style="Z-INDEX: 100; LEFT: 8px; POSITION: absolute; TOP: 64px" runat="server"
				Width="603px" Height="24px"></asp:TextBox>
			<asp:Label id="lblData" style="Z-INDEX: 114; LEFT: 424px; POSITION: absolute; TOP: 136px" runat="server"
				Width="288px" Height="56px"></asp:Label><INPUT id="hdnSessionId" style="Z-INDEX: 109; LEFT: 192px; WIDTH: 16px; POSITION: absolute; TOP: 40px; HEIGHT: 19px"
				type="hidden" size="1" name="Hidden1" runat="server">
			<asp:label id="lblMessage" style="Z-INDEX: 108; LEFT: 8px; POSITION: absolute; TOP: 0px" runat="server"
				Width="527px" EnableViewState="False" ForeColor="Red" CssClass="LabelError"></asp:label>&nbsp;
			<asp:Label id="Label1" style="Z-INDEX: 104; LEFT: 8px; POSITION: absolute; TOP: 40px" runat="server"
				Width="152px" Height="24px">User Ids</asp:Label>
			<asp:Button id="cmdCreateUsers" style="Z-INDEX: 107; LEFT: 8px; POSITION: absolute; TOP: 96px"
				runat="server" Width="120px" Text="Create Users"></asp:Button>
			<asp:Label id="Label4" style="Z-INDEX: 113; LEFT: 16px; POSITION: absolute; TOP: 144px" runat="server"
				Width="368px" Height="56px">Label</asp:Label>
		</form>
		</div>
	</body>
</HTML>
