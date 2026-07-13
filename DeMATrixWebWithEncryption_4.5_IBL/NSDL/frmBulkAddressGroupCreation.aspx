<%@ Page language="c#" Codebehind="frmBulkAddressGroupCreation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmBulkAddressGroupCreation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<TITLE>Bulk Address Groups</TITLE>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<script language="javascript"></script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<form id="Form1" method="post" runat="server">
			<table>
				<TR>
					<TD>Activation Date From</TD>
					<TD>
						<INPUT class="inputtext" id="txtActivationDateFrom" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtActivationDateFrom" runat="server">
					</TD>
					<td>
						To
					</td>
					<td>
						<INPUT class="inputtext" id="txtActivationDateTo" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtActivationDateTo" runat="server">
					</td>
				</TR>
				<TR>
					<TD>Status</TD>
					<TD colspan="3"><SELECT id="lstStatus" style="WIDTH: 167px" name="lstStatus" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
			</table>
		</form>
	</body>
</HTML>
