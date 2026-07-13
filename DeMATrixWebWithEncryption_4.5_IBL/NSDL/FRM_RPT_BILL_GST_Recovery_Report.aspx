<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FRM_RPT_BILL_GST_Recovery_Report.aspx.cs" Inherits="eDPBOS.NSDL.FRM_RPT_BILL_GST_Recovery_Report" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_GST_Recovery_Report</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
        function cmdClear_onClick() {
            document.all("txtFromDate").value = "dd/mm/yyyy";
            document.all("txtToDate").value = "dd/mm/yyyy";
        }
        function addhandlers(f) {
            for (var i = 0; i < f.length; i++) {
                var e = f[i];
                if (e.name == "txtFromDate"
                    || e.name == "txtToDate"
                ) {
                    e.onkeydown = new Function("date_onkeydown();");
                }
            }
            return true;
        }

        function cmdSearch_onClick() {
            var bDateFilter = true;

            var fromDate = document.all("txtFromDate").value;
            var toDate = document.all("txtToDate").value;

            if (fromDate.toString() != "dd/mm/yyyy") {
                if (isDate(fromDate) != 1) {
                    alert("Incorrect From date ");
                    return (false);
                }
            }
            else {
                bDateFilter = false;
            }

            if (toDate.toString() != "dd/mm/yyyy") {
                if (isDate(toDate) != 1) {
                    alert("Incorrect To date");
                    return (false);
                }
            }
            else {
                bDateFilter = false;
            }

            if (bDateFilter) {
                if (!compareDates(fromDate, toDate)) {
                    alert("To date must be greater than From date");
                    return (false);
                }
                else {

                    return true;
                }
            }
        }

		</script>
		<style type="text/css">
        .auto-style1 { WIDTH: 132px }
        .auto-style2 { WIDTH: 80px; HEIGHT: 10px }
		</style>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="POSITION: absolute; BORDER-BOTTOM-COLOR: white; BORDER-RIGHT-WIDTH: 1px; BORDER-TOP-COLOR: white; WIDTH: 70%; BORDER-TOP-WIDTH: 1px; BORDER-BOTTOM-WIDTH: 1px; VISIBILITY: visible; BORDER-RIGHT-COLOR: white; BORDER-LEFT-COLOR: white; BORDER-LEFT-WIDTH: 1px; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_BILL_GST_Recovery_Report" method="post" runat="server">
				<table>
					<tr>
						<td>
							<asp:Label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle" BackColor="Transparent">GST Recovery Report</asp:Label>
						</td>
					</tr>
					<tr>
						<td>
							<asp:Label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:Label></td>
					</tr>
				</table>
				<table id="Table1" style="Z-INDEX: 101; BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid; LEFT: 8px"
					cellspacing="0" cellpadding="1" width="60%" border="0">
					<tr>
						<td class="auto-style2">Date From</td>
						<td class="auto-style1">
							<input class="inputtext" id="txtFromDate" style="WIDTH: 87px; HEIGHT: 20px" maxlength="10"
								size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server"> <font color="red">
								*</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</td>
						<td>To&nbsp; <input class="inputtext" id="txtToDate" style="WIDTH: 87px; HEIGHT: 20px" maxlength="10"
								size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<font color="red">&nbsp;*</font>&nbsp;</td>
					</tr>
					<tr>
						<td style="WIDTH: 113px; HEIGHT: 10px" colspan="3"></td>
					</tr>
					<tr>
						<td colspan="5" align="right">
							<input id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxlength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"> <input id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxlength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"> <input id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxlength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"> <input id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxlength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"> <input id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxlength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"> <input id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxlength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <input id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxlength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><input id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxlength="2" size="1"
								value="PDF" name="ExportType" runat="server"> <input id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxlength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp;
								<INPUT class="inputbutton" id="cmdView" type="submit" onclick="return cmdSearch_onClick();" style="WIDTH: 90px; HEIGHT: 20px"  value="View Report" name="cmdView" runat="server" accessKey="E">							
							<%--<asp:Button ID="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px" OnClientClick="return cmdSearch_onClick();"
                                Width="80px" AccessKey="V"></asp:Button>--%>&nbsp;
							<input class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accesskey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"> <input id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
							<input id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxlength="2" size="1"
								name="DisplayType" runat="server" value="VIEW"></td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>
