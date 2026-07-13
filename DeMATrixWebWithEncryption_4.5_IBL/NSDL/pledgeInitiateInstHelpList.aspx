<%@ Page language="c#" Codebehind="pledgeInitiateInstHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.pledgeInitiateInstHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>pledgeInitiateInstHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<script>
	function body_onload()
	{
		if(document.all("hdnFrmSubmitted").value == "0")
		{
			document.forms("pledgeInitiateInstHelpList").submit();
		}		
	}		
		</script>
	</HEAD>
	<body MS_POSITIONING="GridLayout" onload="body_onload()">
		<form id="pledgeInitiateInstHelpList" method="post" runat="server">
			<input type="hidden" id="hdnFrmSubmitted" name="hdnFrmSubmitted" value="0" runat="server">
			<TABLE id="pnlDisplay" style="Z-INDEX: 101; LEFT: 22px; WIDTH: 100%; POSITION: absolute; TOP: 9px"
				cellSpacing="1" cellPadding="1" width="300" border="1">
				<tr>
					<td colspan="2"><asp:label id="lblMessage" ForeColor="#C00000" runat="server" Width="563px"></asp:label></td>
				</tr>
				<TR>
					<TD style="WIDTH: 136px">Client ID</TD>
					<TD><INPUT class="InputText" id="txtClientId" style="WIDTH: 100px; HEIGHT: 20px" type="text"
							maxLength="8" size="9" name="txtClientId" runat="server" Width="113px" Height="18px"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Pledge Inst number</TD>
					<TD><INPUT id="txtPldgInstNum" type="text" name="Text1" runat="server" class="inputText" maxLength="20"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">&nbsp;<INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
							runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
							runat="server"></TD>
					<TD id="txtPldgInstNumber"><INPUT id="cmdSearch" type="button" value="Search" name="cmdSearch" runat="server" class="InputButton"><INPUT id="currentpg" style="WIDTH: 43px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"><INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
							runat="server"></TD>
				</TR>
				<TR>
					<TD colspan="2">
						<asp:button id="cmdFirst" runat="server" Width="20px" Height="20px" Visible="False" Text="<<"
							CssClass="InputButton"></asp:button>
						<asp:button id="cmdPrev" runat="server" Width="20px" Height="20px" Visible="False" Text="<"
							CssClass="InputButton"></asp:button>&nbsp;
						<asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>&nbsp;&nbsp;
						<asp:button id="cmdNext" runat="server" Width="20px" Height="20px" Visible="False" Text=">"
							CssClass="InputButton"></asp:button>
						<asp:button id="cmdLast" runat="server" Width="20px" Height="20px" Visible="False" Text=">>"
							CssClass="InputButton"></asp:button>
						<asp:label id="lblTotRecs" runat="server" Width="136px"></asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="3"><asp:xml id="XmlPledgeInstLookup" runat="server" TransformSource="css/PledgeInitiateInstLookup.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
