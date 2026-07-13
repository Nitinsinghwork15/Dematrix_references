<%@ Page language="c#" Codebehind="frmBSDA_BulkModification.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmBSDA_BulkModification1" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" > 

<html>
<HEAD>
		<title>BSDA Bulk Modification</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
        function bodyOnLoad() {
            InitializeMenuArea();
        }
		</script>
	</HEAD>
	<body onload="bodyOnLoad()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px; HEIGHT: 408px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="360px" Font-Size="Small"
				Font-Bold="True">BSDA Bulk Modification</asp:label>
			<form id="form1" runat="server">
				<div>
					<table>
						<tr>
							<td class="auto-style1">
								<input id="MyFile" size="35" type="file" runat="server" NAME="MyFile">&nbsp;<input type="button" runat="server" id="cmdBulkUpload" name="cmdBulkUpload" value="Upload">
							</td>
							<td class="auto-style1">
							</td>
							<asp:label id="lblMessage" Width="99%" Font-Bold="True" ForeColor="#0000ff" Runat="server"></asp:label>
							<td><asp:label id="lblStatus" runat="server" Width="500px"></asp:label>&nbsp;<input id="hdnFileName" type="hidden" runat="server" NAME="hdnFileName">&nbsp;<input id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
							runat="server"></td>
						</tr>
					</table>
				</div>
			</form>
		</DIV>
	</body>

</html>
