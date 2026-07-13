<%@ Page language="c#" Codebehind="DiscountedIsinList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.DiscountedIsinList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FormatIdHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
	function body_onload()
	{
	var oArgrequest = window.dialogArguments;		
		if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
		{
		if(document.all("txtIsinList").value == '' )
		{
		document.all("txtIsinList").value = oArgrequest.IsinList;
		}
		if(document.all("txtIsinList").value == "null" )
		{
		document.all("txtIsinList").value = "";
		}

		}
	}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD colSpan="4">
						<asp:Label id="Label1" runat="server" Width="354px" CssClass="pageTitle">Discounted Isin Help List</asp:Label></TD>
				</TR>
				<TR>
					<TD>ISIN No.</TD>
					<TD><asp:textbox id="txtSearchIsinNo" runat="server" Height="20px" CssClass="InputText" Width="138px"></asp:textbox></TD>
					<TD>ISIN Short Name</TD>
					<TD><asp:textbox id="txtSearchIsinShortName" runat="server" Height="20px" CssClass="InputText" Width="147px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Company Code</TD>
					<TD><asp:textbox id="txtSearchCompanyCode" runat="server" Height="20px" CssClass="InputText" Width="141px"></asp:textbox></TD>
					<TD>Company Name</TD>
					<TD><asp:textbox id="txtSearchCompanyName" runat="server" Height="20px" CssClass="InputText" Width="151px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="txtIsinList" style="DISPLAY: none; WIDTH: 104px; HEIGHT: 19px" type="text" size="12" name="Text1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:checkbox id="chkViewSelections" runat="server" Text="View Selections"></asp:checkbox>&nbsp;&nbsp;
						<asp:button id="CmdSeachISIN" runat="server" Height="21px" CssClass="InputButton" Width="96px" Font-Size="X-Small" Text="Search"></asp:button></TD>
				</TR>
				<TR>
					<TD colSpan="4"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Text="<" Visible="False"></asp:button><asp:button id="cmdNext" runat="server" CssClass="InputButton" Text=">" Visible="False"></asp:button><INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 14px" type="hidden" size="5" runat="server">&nbsp;&nbsp;&nbsp;
					</TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlISINLookup" runat="server" TransformSource="css/DiscountedIsinList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
