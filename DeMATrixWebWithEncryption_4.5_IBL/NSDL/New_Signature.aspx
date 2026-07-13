<%@ Page language="c#" Codebehind="New_Signature.aspx.cs" AutoEventWireup="false" Inherits="scanner1.New_Signature" %>

<HTML>
  <HEAD>
		<title>New Page 1</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<!--<SCRIPT language="Javascript" src="../NSDL/scripts/Singature.js"></SCRIPT>-->
		<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
		<meta content="Microsoft FrontPage 4.0" name="GENERATOR">
		<meta content="FrontPage.Editor.Document" name="ProgId">
		<script>
		function btnRotate_onclick()
		{
			sho
		}
		</script>
</HEAD>
	<body>
		<form runat="server">
			<table>
				<tr>
					<td colSpan="5">
						<!-- <input type="text" id="txtAcctId" name="txtAcctId" maxLength="14">
				--><asp:label id="lblMessage" runat="server" ForeColor="Blue" Font-Bold="True" Font-Size="X-Small"
							CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title" Width="413px"></asp:label></td>
				</tr>
			</table>
			<TABLE id="Table1" style="WIDTH: 440px; HEIGHT: 21px" cellSpacing="0" cellPadding="0" border="0">
				<TR style="DISPLAY: none">
					<TD style="WIDTH: 198px"><asp:button id="cmdPrev" runat="server" Width="20px" Text="<" Height="20px" DESIGNTIMEDRAGDROP="579"></asp:button>&nbsp;Page
						<asp:label id="currentpg" runat="server" Width="21px">0</asp:label>Of &nbsp;
						<asp:label id="TotalPg" runat="server" Width="23px">0</asp:label>&nbsp;&nbsp;
						<asp:button id="CmdNext" runat="server" Width="20px" Text=">" Height="20px"></asp:button></TD>
					<TD><INPUT id="hdnFilePath" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnFilePath"
							runat="server"> <INPUT class="inputlabel" id="txtAcctId" style="WIDTH: 86px; COLOR: black; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 20px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
							readOnly type="text" size="9" name="Text2" runat="server">
					</TD>
				</TR>
			</TABLE>
			<div id="DivSignatures" runat="server">
			</div>
		</form>
	</body>
</HTML>
