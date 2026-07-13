<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_InstructionDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;
			
			if (sFromDate.length == 0)
			{
				alert("Enter valid From Date")
				return retVal;
			}
			if (sToDate.length == 0)
			{
				alert("Enter valid To Date")
				return retVal;
			}
			retVal = isDate(sFromDate,"dd-MM-yyyy") 
				&& isDate(sToDate,"dd-MM-yyyy");
			
			if((sFromDate.length == 0) && (sToDate.length == 0))
			{
				return true;
			}
			if(!retVal) 
			{
				alert("Enter valid date range")
			}
			if(retVal) 
			{
			var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("Error, From Date is greater than To Date.");
				return(retValCompare);
				}
			}
			
			return(retVal);
			
		}
		</script>
	</HEAD>
	<body leftMargin="30" topMargin="2" onload="addhandlers(document.all)">
		<form id="FRM_RPT_INS_InstructionDetails" method="post" target="RptFrame" runat="server">
			<TABLE id="pnlFilter" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 648px; BORDER-BOTTOM: black 1px solid; HEIGHT: 107px" cellSpacing="1" cellPadding="1" border="0" runat="server"> <!-- Table Tunning row --> <!--Tunning row ends  -->
				<TR>
					<TD colSpan="8"><asp:label id="Label3" runat="server" Width="264px" CssClass="pagetitle"> Instruction Detailed Report</asp:label><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
				</TR>
				<TR>
					<TD>
						<P>Instr Code</P>
					</TD>
					<TD><SELECT id="lstInstructionCode" style="WIDTH: 153px" name="lstInstructionCode" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD colSpan="4">Business DateFrom&nbsp; <INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px" type="text" value="dd/mm/yyyy" runat="server">&nbsp;To 
						&nbsp; <INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px" type="text" value="dd/mm/yyyy" runat="server"></TD>
					<TD colSpan="2"></TD>
				</TR>
				<TR>
					<TD>&nbsp;Status</TD>
					<TD><asp:dropdownlist id=lstStatus runat="server" Width="153px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
						</asp:dropdownlist><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1" runat="server"></TD>
					<TD colSpan="4">Execution DateFrom <INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px" type="text" value="dd/mm/yyyy" runat="server">&nbsp;To 
						&nbsp; <INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 90px; HEIGHT: 20px" type="text" value="dd/mm/yyyy" runat="server"></TD>
					<TD colSpan="2"></TD>
				</TR>
				<TR>
					<TD>
						<P>Location
						</P>
					</TD>
					<TD><asp:textbox id="txtLocation" tabIndex="1" runat="server" Width="79px" CssClass="inputtext" Height="20px" MaxLength="6"></asp:textbox>&nbsp;
						<INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation" onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<TD colSpan="3"></TD>
					<TD align="right">&nbsp;&nbsp;&nbsp; <INPUT class="InputButton" id="cmdSearchUser" style="DISPLAY: none" onclick="cmdSearchUsers_onclick();" type="button" size="50" value="..." name="cmdSearchUser">
						<INPUT class="inputText" id="txtEntryBy" style="DISPLAY: none; WIDTH: 45px; HEIGHT: 17px" type="text" size="2" name="txtEntryBy" runat="server">
						<asp:button id="cmdView" runat="server" CssClass="inputbutton" Height="20px" Text="View Report"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD colSpan="2">&nbsp;
					</TD>
				</TR>
			</TABLE>
			&nbsp;
		</form>
	</body>
</HTML>
