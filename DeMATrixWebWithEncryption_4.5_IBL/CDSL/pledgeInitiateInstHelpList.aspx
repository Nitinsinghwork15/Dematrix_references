<%@ Page language="c#" Codebehind="pledgeInitiateInstHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.pledgeInitiateInstHelpList" %>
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
	<body onload="body_onload()">
			
			<form id="pledgeInitiateInstHelpList" method="post" runat="server">
				&nbsp;
				
				
				<TABLE id="pnlDisplay" style="Z-INDEX: 101; LEFT: 22px; WIDTH: 100%; POSITION: absolute; TOP: 9px"
					cellSpacing="1" cellPadding="1" width="300" border="1">
					<tr>
					<td colspan="2"><asp:label id="lblMessage" Width="563px" runat="server" ForeColor="#C00000"></asp:label></td>
					</tr>
					<TR>
						<TD style="WIDTH: 136px">Pledge Inst number</TD>
						<TD><INPUT id="txtPldgInstNum" type="text" name="Text1" runat="server" class="inputText">&nbsp;&nbsp;
							<input type="hidden" id="hdnFrmSubmitted" name="hdnFrmSubmitted" value="0" runat="server"
								style="WIDTH: 24px; HEIGHT: 19px" size="1"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 136px">&nbsp;</TD>
						<TD id="txtPldgInstNumber"><INPUT id="cmdSearch" type="button" value="Search" name="cmdSearch" runat="server" class="InputButton"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 136px"><INPUT id="cmdPrev" type="button" value="<" name="cmdPrev" runat="server" class="InputButton">
							<INPUT id="cmdNxt" type="button" value=">" name="cmdNxt" runat="server" class="InputButton"></TD>
						<TD><INPUT id="currentpg" style="WIDTH: 43px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
								runat="server"></TD>
					</TR>
					<TR>
						<TD colSpan="3"><asp:xml id="XmlPledgeInstLookup" runat="server" TransformSource="css/PledgeInitiateInstLookup.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
		
	</body>
</HTML>
