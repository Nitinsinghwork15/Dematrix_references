<%@ Page language="c#" Codebehind="FRM_RPT_INS_StockInventory.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_StockInventory" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>RPT_CLI_INS_StockInventory</title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		

function cmdSearchLocation_onclick()
{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
	if(retVal == null)
		return;
	document.all("txtLocationId").value=retVal.LocationId;
	//document.all("txtLocationName").value=retVal.LocationName;
}
		</script>
	</HEAD>
	<body>
		<form id="RPT_CLI_INS_StockInventory" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: 8px; POSITION: absolute; TOP: 8px" cellSpacing="0" cellPadding="0" width="90%" border="0">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="213px">Stock Inventory Report</asp:label>
						<asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 24px">
						<P>Location :</P>
					</TD>
					<TD style="HEIGHT: 24px">
						<INPUT class="inputtext" id="txtLocationID" style="WIDTH: 160px; HEIGHT: 20px" type="text" maxLength="15" size="21" runat="server">&nbsp;<INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation" onclick="cmdSearchLocation_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<TD style="HEIGHT: 24px">Instruction Type :<asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="188px" Height="20px"></asp:dropdownlist>&nbsp;
						<INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserId" runat="server"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD></TD>
					<TD>&nbsp;<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT class="inputButton" id="cmdView" type="button" value="View Report" name="cmdView" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
