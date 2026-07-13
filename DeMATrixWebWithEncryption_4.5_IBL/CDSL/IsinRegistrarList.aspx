<%@ Page language="c#" Codebehind="IsinRegistrarList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.IsinRegistrarList" %>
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
		var oArg = window.dialogArguments;					
		if (oArg != null && typeof(oArg) != "undefined" && typeof(oArg) != "unknown")	
		{
			if(document.all("txtRegistrarList").value == '' )
			{
			  document.all("txtRegistrarList").value = oArg.IsinRegistrarList;
			}
			if(document.all("txtRegistrarList").value == "null" )
			{
			  document.all("txtRegistrarList").value = "";
			}
		}
	}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD colSpan="4"><asp:label id="lblMessage" runat="server" Width="214px" CssClass="PageTitle">Registrar Help List</asp:label></TD>
				</TR>
				<TR>
					<TD>Isin</TD>
					<TD><INPUT class="inputtext" id="txtSearchIsinNo" style="WIDTH: 140px; HEIGHT: 20px" type="text"
							maxLength="12" size="18" name="txtSearchIsinNo" runat="server"></TD>
					<TD>Company Name</TD>
					<TD><INPUT class="inputtext" id="txtSearchCompanyName" style="WIDTH: 140px; HEIGHT: 20px" type="text"
							maxLength="8" size="18" name="Text1" runat="server"></TD>
				</TR>
				<TR>
					<TD>Registrar&nbsp; Code</TD>
					<TD><INPUT class="inputtext" id="txtSearchRegCode" style="WIDTH: 140px; HEIGHT: 20px" type="text"
							maxLength="8" size="18" runat="server" NAME="txtSearchRegCode"></TD>
					<TD>Registrar&nbsp;Name</TD>
					<TD><INPUT class="inputtext" id="txtSearchRegName" style="WIDTH: 140px; HEIGHT: 20px" type="text"
							maxLength="8" size="18" name="Text1" runat="server"></TD>
				</TR>
				<TR>
					<TD>Pin Code</TD>
					<TD><INPUT class="inputtext" id="txtSearchPinCode" style="WIDTH: 140px; HEIGHT: 20px" type="text"
							maxLength="8" size="18" name="Text1" runat="server"></TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="txtRegistrarList" style="DISPLAY: none; WIDTH: 104px; HEIGHT: 19px" type="text"
							size="12" name="txtRegistrarList" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:checkbox id="chkViewSelections" runat="server" Text="View Selections" Visible="False"></asp:checkbox>&nbsp;&nbsp;&nbsp;
						<INPUT class="inputbutton" id="cmdSearchRegistrar" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
							value="Search" name="cmdSearchRegistrar" runat="server">
					</TD>
				</TR>
				<TR>
					<TD colSpan="4"></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD>&nbsp;<asp:button id="cmdPrev" runat="server" CssClass="InputButton" Text="<" Visible="False" Width="24px"
							Height="16px"></asp:button><asp:button id="cmdNext" runat="server" CssClass="InputButton" Text=">" Visible="False" Width="24px"
							Height="16px"></asp:button><INPUT id="currentpg" style="WIDTH: 67px; HEIGHT: 14px" type="hidden" size="5" runat="server"
							NAME="currentpg">&nbsp;&nbsp;&nbsp;
					</TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlIsinRegistrarLookup" runat="server" TransformSource="css/IsinRegistrarList.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
