<%@ Page language="c#" Codebehind="DPMasterHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.DPMasterHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>DP Master Help List</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../CDSL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
  </HEAD>
	<body>
		<form id="DPMasterHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD style="WIDTH: 82px">
						&nbsp;DP&nbsp;Code
					</TD>
					<TD>
<asp:TextBox id=txtDPCode runat="server" MaxLength="10" Height="20px" Width="139px" CssClass="inputText"></asp:TextBox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 82px; HEIGHT: 15px">&nbsp;DP&nbsp;Name</TD>
					<TD style="HEIGHT: 15px">
<asp:TextBox id=txtDPName runat="server" MaxLength="100" Height="20px" Width="139px" CssClass="inputText"></asp:TextBox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 82px">&nbsp;&nbsp;&nbsp;</TD>
					<TD>
						<asp:Button id="cmdSearch" runat="server" Text="Search" CssClass="inputButton" Height="20px"
							Width="80px"></asp:Button></TD>
				</TR>
			</TABLE>
			<P>
				<TABLE id="Table2" border="0">
					<TR id="pnlSearch" runat="server" style="DISPLAY:none">
						<TD width="100%">
							<INPUT class="InputButton" id="cmdFirst" title="Move to First Page" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value="<<" name="cmdFirst" runat="server">
							<asp:Button id="cmdPrev" runat="server" Text="<" CssClass="InputButton" Visible="False" Height="20px"
								Width="20px"></asp:Button>&nbsp;Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>
							<asp:Button id="cmdNext" runat="server" Text=">" CssClass="InputButton" Visible="False" Height="20px"
								Width="20px"></asp:Button>
							<INPUT class="InputButton" id="cmdLast" title="Move to Last Page" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
								disabled type="button" value=">>" name="cmdLast" runat="server"> <INPUT id="currentpg1" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" size="1" name="currentpg"
								runat="server">
							<asp:label id="lblPageDetails" runat="server" Width="149px"></asp:label></TD>
					</TR>
					<TR>
						<TD width="100%">
							<asp:Xml id="XmlDPLookup" runat="server" TransformSource="css/DPMasterHelpList.xslt"></asp:Xml></TD>
					</TR>
					<TR>
						<TD>
							<asp:Label id="lblMsg" runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:Label></TD>
					</TR>
				</TABLE>
				<BR>
			</P>
		</form>
	</body>
</HTML>
