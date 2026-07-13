<%@ Page language="c#" Codebehind="BulkUploadHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BulkUploadHelpList" %>
<!DOCTYPE html>
<HTML>
	<HEAD>
		<title>Bulk Upload Helplist</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../NSDL/scripts/util.js"></SCRIPT>
		<link href="css/menu.css" rel="stylesheet">
		<link href="css/eDPBOSS.CSS" rel="stylesheet">
		<link href="css/tabsheet.css" rel="stylesheet">
		<style type="text/css">
        .auto-style1 { HEIGHT: 26px }
		</style>
		<script language="javascript">
        var bServerError=false;					
        function body_onload() {              
         
            if (bServerError) {
                var errDlg = document.getElementById('errorDialog');
                errDlg.style.visibility = "visible";
                cmd_DisplayErrDialog_onclick();
            }
        }
        function cmd_DisplayErrDialog_onclick() {
            var errDlg = parent.frames("main").Tblerror;
            if (errDlg.style.display == "none")
                errDlg.style.display = "inline";
            else
                errDlg.style.display = "none";
        }

		</script>
	</HEAD>
	<body>
		<form id="BulkUploadHelplist" method="post" runat="server">
			<table id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 95%; BORDER-BOTTOM: lightsteelblue 1px solid"
				cellSpacing="1" cellPadding="1" border="0">
				<tr>
					<td colSpan="4"><asp:label id="lbltitle" runat="server" Width="500px" CssClass="PageTitle"><h4>Bulk 
								File Upload</h4>
						</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" Width="99%" Font-Bold="True" ForeColor="#0000ff" Runat="server"></asp:label>
                        <asp:label id="InvalidEntries" runat="server" Visible="false">To view Invalid Records </asp:label><%--<asp:LinkButton ID="lnkinventries" text="Click Here" runat="server" OnClick="lnkinventries_Click" Visible="false" ></asp:LinkButton>--%>
                        <asp:Button ID="lnkinventries" runat="server" Text="Click Here" Visible="false" OnClick="lnkinventries_Click1" />
                          
					</td>

				</tr>
				<tr>
					<td class="auto-style1">
						<input id="MyFile" size="35" type="file" runat="server" NAME="MyFile">&nbsp;<input type="button" runat="server" id="cmdBulkUpload" name="cmdBulkUpload" value="Upload">
					</td>
					<td class="auto-style1">
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<asp:label id="lblStatus" runat="server" Width="500px"></asp:label>&nbsp;<input id="hdnFileName" type="hidden" runat="server" NAME="hdnFileName">&nbsp;<input id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
							runat="server">
					</td>
				</tr>
				<tr>
					<td>
						<table style="DISPLAY: none" id="Tblerror" runat="server">
						</table>
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
