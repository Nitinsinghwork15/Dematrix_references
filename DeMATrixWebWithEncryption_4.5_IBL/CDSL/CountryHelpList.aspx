<%@ Page language="c#" Codebehind="CountryHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.CountryHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>CountryHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<script>
            function cmdCreateGroupOnclick() {
                document.all("cmdAddGroup").style.display = "inline";
                document.all("txtNewGroup").style.display = "inline";
                document.all("cmdCreateGroup").style.display = "none";
            }
		</script>
	</HEAD>
	<body MS_POSITIONING="GridLayout">
		<form id="GroupHelpList" method="post" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 101; LEFT: 16px; BORDER-LEFT: #000000 1px solid; WIDTH: 392px; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 32px; HEIGHT: 44px" cellSpacing="1" cellPadding="1" width="392" border="0">
				<TR>
					<TD style="WIDTH: 85px" colSpan="3">Country Name</TD>
					<TD><asp:textbox id="txtCountryName" runat="server" Height="20px" Width="151px" CssClass="InputText"></asp:textbox>&nbsp;
						<asp:button id="cmdSearchBoClient" runat="server" Height="20px" Width="72px" CssClass="InputButton" Text="Search"></asp:button>&nbsp;</TD>
				</TR>
				<TR>
					<TD colSpan="4">
					</TD>
				</TR>
			</TABLE>
			<asp:label id="lbltitle" style="Z-INDEX: 103; LEFT: 8px; POSITION: absolute; TOP: 8px" runat="server" CssClass="pagetitle" Width="323px" Font-Size="X-Small">Country Help List</asp:label>
			<TABLE id="Table2" style="Z-INDEX: 102; LEFT: 8px; WIDTH: 456px; POSITION: absolute; TOP: 79px; HEIGHT: 100px" cellSpacing="0" cellPadding="0" width="456" border="0">
				<TR>
					<TD style="HEIGHT: 14px">
						<asp:label id="lblMsg" runat="server" Width="432px"></asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 14px">&nbsp;&nbsp;&nbsp;
						<asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<" Visible="False" accessKey="["></asp:button>
						<asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<" Visible="False" accessKey=","></asp:button>&nbsp;&nbsp;
						<asp:Label id="lblPageDetails" runat="server" Width="96px"></asp:Label>&nbsp;
						<asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">" Visible="False" accessKey="."></asp:button>
						<asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>" Visible="False" accessKey="]"></asp:button>
						<asp:Label id="lblTotRecs" runat="server" Width="168px"></asp:Label>
						<INPUT id="currentpg" style="WIDTH: 32px; HEIGHT: 16px" type="hidden" size="1" name="currentpg" runat="server">
						<INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="currentpg" runat="server"></TD>
				</TR>
				<TR>
					<TD>
						<asp:xml id="XmlGroupLookup" runat="server" TransformSource=
                            "css/CountryHelpList.xslt"></asp:xml></TD>
				</TR>
				<TR>
					<TD>
						<INPUT class="inputButton" id="cmdCreateGroup" style="DISPLAY: none; WIDTH: 131px; HEIGHT: 18px" onclick="cmdCreateGroupOnclick()" type="button" value="Create new Group" name="cmdCreateGroup" runat="server">&nbsp;
						<INPUT id="txtNewGroup" style="DISPLAY: none; WIDTH: 121px; HEIGHT: 19px" type="text" size="14" name="txtNewGroup" runat="server">
						<INPUT class="inputButton" id="cmdAddGroup" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px" type="button" value="Add" name="cmdAddGroup" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
