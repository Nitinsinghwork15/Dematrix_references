<%@ Page language="c#" Codebehind="FRM_FinancialYearHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.FRM_FinancialYearHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FinancialYearHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../NSDL/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
			var retVal = new Object();
			
			function ReturnYearValues()
			{				
				retVal.sYearDescription = document.getElementById("ddlDbYearList").value;
				retVal.sNsdlDpId = document.getElementById("ddlDbNSDLDpId").value;
				retVal.sCdslDpId = document.getElementById("ddlDbCDSLDpId").value;
				//return(document.getElementById("ddlDbYearList").value +"@"+ document.getElementById("ddlDbNSDLDpId").value +"@"+ document.getElementById("ddlDbCDSLDpId").value );
				window.returnValue = retVal;
			}
			
			
		</script>
	</HEAD>
	<body onunload="ReturnYearValues();">
		<form id="YearHelpList" method="post" runat="server">
			<TABLE id="Table1" borderColor="#ffffff" cellSpacing="0" cellPadding="0" border="1">
				<TR>
					<TD style="WIDTH: 166px; HEIGHT: 18px" colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="176px">Financial Year Details</asp:label></TD>
					<td style="HEIGHT: 17px"></td>
				</TR>
				<TR>
					<TD style="WIDTH: 105px" colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="InputLabel" EnableViewState="False" Width="160px"
							ForeColor="Red"></asp:label></TD>
					<TD></TD>
				<TR>
					<TD style="WIDTH: 105px">&nbsp;&nbsp;&nbsp;<asp:label id="Label1" runat="server" CssClass="InputLabel" EnableViewState="False">Year</asp:label></TD>
					<TD><asp:dropdownlist id="ddlDbYearList" runat="server" Width="152px" AutoPostBack="True" Height="24px"></asp:dropdownlist></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 105px">&nbsp;&nbsp;&nbsp;<asp:label id="Label4" runat="server" CssClass="InputLabel" EnableViewState="False">NSDL DPID</asp:label></TD>
					<TD><asp:dropdownlist id="ddlDbNSDLDpId" runat="server" Width="152px" Height="24px"></asp:dropdownlist></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 105px">&nbsp;&nbsp;&nbsp;<asp:label id="Label5" runat="server" CssClass="InputLabel" EnableViewState="False">CDSL DPID</asp:label></TD>
					<TD><asp:dropdownlist id="ddlDbCDSLDpId" runat="server" Width="152px" Height="24px"></asp:dropdownlist></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 166px; HEIGHT: 18px" colSpan="2"></TD>
					<td style="HEIGHT: 17px"></td>
				</TR>
				<TR>
				<tr>
					<td align="right" colspan="2"><input type="button" runat="server" class="InputButton" id="cmdSub" onclick="ReturnYearValues();window.close();"
							value="Submit" Width="64px" Height="20px" style="WIDTH: 71px; HEIGHT: 20px">
					</td>
				</tr>
			</TABLE>
		</form>
		</SCRIPT>
	</body>
</HTML>
