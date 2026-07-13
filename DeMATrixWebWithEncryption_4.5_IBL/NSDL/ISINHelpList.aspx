<%@ Page language="c#" Codebehind="ISINHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.ISINHelpList" %>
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
			if(oArgrequest.AcctType == "ACTIVE")			{

				document.all("optActiveISIN").checked=true;
				//document.all("optAllISIN").disabled="disabled";
				//document.all("chkActiveISIN").disabled="disabled";
			}
		}
	}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD width="25%">Company Name</TD>
					<TD><asp:textbox id="txtSearchCompanyName" runat="server" Width="176px" CssClass="InputText" Height="20px"></asp:textbox></TD>
					<TD>ISIN Short Name</TD>
					<TD><asp:textbox id="txtSearchIsinShortName" runat="server" Width="147px" CssClass="InputText" Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Company Code</TD>
					<TD><asp:textbox id="txtSearchCompanyCode" runat="server" Width="176px" CssClass="InputText" Height="20px"></asp:textbox></TD>
					<TD>ISIN No.</TD>
					<TD><asp:textbox id="txtSearchIsinNo" runat="server" Width="144px" CssClass="InputText" Height="20px"
							MaxLength="12"></asp:textbox></TD>
				</TR>
				<TR>
					<TD>Security TypeCode</TD>
					<TD><SELECT id="lstSecurityTypeCode" style="WIDTH: 184px" name="lstSecurityTypeCode" runat="server">
							<OPTION selected>ALL</OPTION>
						</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
					<TD></TD>
					<TD>
						
						<DIV style="DISPLAY: inline; WIDTH: 17px; HEIGHT: 15px" ms_positioning="FlowLayout">All</DIV>
						&nbsp;<INPUT id="optAllIsin" type="radio" CHECKED value="optAllIsin" name="RadioGroup" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 37px; HEIGHT: 15px" ms_positioning="FlowLayout">Active</DIV>
						&nbsp;<INPUT id="optActiveIsin" type="radio" value="optActiveIsin" name="RadioGroup" runat="server">
						</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 7px">Old Company Name</TD>
					<TD style="HEIGHT: 7px"><input type="text" name="txtOldCompanyName" id="txtOldCompanyName" runat="server" class="InputText"
							style="WIDTH: 176px; HEIGHT: 20px" size="24" maxLength="100"></TD>
					<TD style="HEIGHT: 7px" colspan="2"><input type="checkbox" name="chkPendingISIN" id="chkPendingISIN" runat="server">
						Most Pending ISIN For Demat
					</TD>
				</TR>
				<TR>
					<TD colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:button id="CmdSeachISIN" accessKey="E" runat="server" Width="80px" CssClass="InputButton"
							Height="20px" Text="Search" Font-Size="X-Small"></asp:button></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD></TD>
				</TR>
				<TR>
					<TD>
						<asp:button id="cmdFirst" accessKey="{" designtimesp="16853" runat="server" Height="20px" CssClass="InputButton"
							Width="20px" Text="<<" Visible="False"></asp:button><asp:button id="cmdPrev" accessKey="<" runat="server" Width="20px" CssClass="InputButton" Height="20px"
							Text="<" Visible="False"></asp:button>&nbsp;Page
						<asp:label id="currentpg" runat="server" Width="32px"></asp:label>&nbsp;of&nbsp;
						<asp:label id="TotalPg" runat="server" Width="32px"></asp:label>&nbsp;&nbsp;
						<asp:button id="cmdNext" accessKey=">" runat="server" Width="20px" CssClass="InputButton" Height="20px"
							Text=">" Visible="False"></asp:button>
						<asp:button id="cmdLast" accessKey="}" designtimesp="16858" runat="server" Height="20px" CssClass="InputButton"
							Width="20px" Text=">>" Visible="False"></asp:button>&nbsp;&nbsp; Total 
						Records&nbsp; :&nbsp;
						<asp:label id="lblTotalRecs" runat="server" Width="72px"></asp:label></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlISINLookup" runat="server" TransformSource="css/ISINHelpList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
