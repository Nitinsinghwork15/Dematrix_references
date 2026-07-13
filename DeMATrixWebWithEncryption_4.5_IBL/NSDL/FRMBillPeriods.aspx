<%@ Page language="c#" Codebehind="FRMBillPeriods.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BillPeriodDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Bill Generation Period Help List</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script>
			
			function body_onload()
			{
						
			}
			
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="BillPeriodDetails" method="post" runat="server">
			<TABLE id="Table1" style="WIDTH: 100%" cellSpacing="1" cellPadding="1" width="100%" border="1">
				<TR>
					<TD colSpan="4">
						<asp:label id="lblTitle" runat="server" Font-Size="X-Small" CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"
							Width="304px" ForeColor="Blue" Font-Bold="True">Bill Generation Period Details</asp:label><INPUT id="hdnBillType" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnBillType"
							runat="server" width="0px"></TD>
				</TR>
				<TR>
					<td colspan="1" style="WIDTH: 67px; HEIGHT: 12px"></td>
					<td colspan="3" style="HEIGHT: 12px"></td>
				</TR>
				<TR>
					<TD colSpan="4">
						<asp:Xml id="xmlBillPeriodHelpList" runat="server" TransformSource="css/BillPeriodDetailsHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
