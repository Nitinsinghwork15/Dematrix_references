<%@ Page language="c#" Codebehind="View_all_entries_voucherHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_all_entries_voucherHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_all_entries_voucherHelpList</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../CDSL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function GetVoucherNo()
		{
			var oArgrequest = window.dialogArguments;
			if(oArgrequest.VoucherNo!="")
				{
					var VoucherNo = oArgrequest.VoucherNo;
					if(document.all("hdnVoucherNo").value=="")
					{
						document.all("hdnVoucherNo").value=VoucherNo;
						
						document.forms("View_all_entries_voucherHelpList").submit();
					}
				}
		}
		</script>
	</HEAD>
	<body onload="GetVoucherNo()" MS_POSITIONING="GridLayout">
		<form id="View_all_entries_voucherHelpList" method="post" runat="server">
			<INPUT style="Z-INDEX: 100; POSITION: absolute; WIDTH: 8px; HEIGHT: 20px; TOP: 112px; LEFT: 8px"
				id="hdnLastPage" size="1" type="hidden" name="hdnUserId" runat="server"> <INPUT style="Z-INDEX: 103; POSITION: absolute; WIDTH: 8px; HEIGHT: 20px; TOP: 115px; LEFT: 39px"
				id="hdnVoucherNo" size="1" type="hidden" name="hdnVoucherNo" runat="server"><INPUT style="Z-INDEX: 104; POSITION: absolute; WIDTH: 8px; HEIGHT: 20px; TOP: 113px; LEFT: 33px"
				id="Hidden3" size="1" type="hidden" name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 105; POSITION: absolute; WIDTH: 8px; HEIGHT: 20px; TOP: 113px; LEFT: 25px"
				id="hdnTotalPage" size="1" type="hidden" name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 106; POSITION: absolute; WIDTH: 8px; HEIGHT: 20px; TOP: 112px; LEFT: 15px"
				id="hdnCurrentPage" size="1" type="hidden" name="hdnUserId" runat="server">
			<table style="WIDTH: 100%">
				<TR>
					<TD colSpan="4" style="HEIGHT: 37px">
						<asp:Label id="lblTitle" runat="server" Width="302px" CssClass="pageTitle">Voucher Details</asp:Label></TD>
				</TR>
				<TR>
					<TD>
						<asp:button accessKey="{" style="DISPLAY: none" id="cmdFirst" designtimesp="20684" runat="server"
							Text="<<" Height="18px" CssClass="InputButton" Width="24px"></asp:button><asp:button accessKey="<" style="DISPLAY: none" id="CmdPrev" runat="server" Width="24px" CssClass="Inputbutton"
							Height="18px" Text="<" CausesValidation="False"></asp:button><asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>&nbsp;&nbsp;<asp:button accessKey=">" style="DISPLAY: none" id="cmdNext" runat="server" Width="26px" CssClass="Inputbutton"
							Height="18px" Text=">" CausesValidation="False"></asp:button>
						<asp:button accessKey="}" style="DISPLAY: none" id="cmdLast" designtimesp="20689" runat="server"
							Text=">>" Height="18px" CssClass="InputButton" Width="23px"></asp:button><asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label>
					</TD>
				</TR>
				<tr>
					<td>
						<asp:xml id="XmlViewAllEntriesVoucher" runat="server" TransformSource="css/View_all_entries_voucherHelpList.xslt"></asp:xml>
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>
