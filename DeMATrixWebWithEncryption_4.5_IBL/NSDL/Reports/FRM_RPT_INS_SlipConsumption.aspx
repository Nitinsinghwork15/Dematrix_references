<%@ Page language="c#" Codebehind="FRM_RPT_INS_SlipConsumption.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_SlipConsumption" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_SlipConsumption</title>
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
	
	}
	
			
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}

		function ValidateInputs()
		{
		var Errors ="";
		var FromDate = document.all("txtFromDate").value; 
		var ToDate = document.all("txtToDate").value;
				
			if((FromDate == 'dd/mm/yyyy') || (ToDate == 'dd/mm/yyyy'))
			Errors = Errors + "\n Missing Search Filter  Date";

			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
					
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
		
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
			else
			{
			return true;
			}
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
					|| e.name == "txtToDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtLocationID" )
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)">
		<form id="FRM_RPT_INS_SlipConsumption" method="post" target="RptFrame" runat="server">
			&nbsp;
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="90%" border="0">
				<TR>
					<TD colSpan="3">
						<asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle">Slip Consumption Report</asp:label><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
				<TR>
					<TD>Instruction Type</TD>
					<TD colspan="2">
						<asp:dropdownlist id="ddlInstCodeSearch" runat="server" Width="188px" Height="20px"></asp:dropdownlist></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 13px">Client Id From</TD>
					<TD style="HEIGHT: 13px">
						<INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 71px; HEIGHT: 20px" type="text" maxLength="8" size="6" name="txtFromClientId" runat="server">&nbsp;To
						<INPUT class="inputtext" id="txtToClientId" style="WIDTH: 71px; HEIGHT: 20px" type="text" maxLength="8" size="6" name="txtToClientId" runat="server">
					</TD>
					<TD style="HEIGHT: 13px">Date From <INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To
						<INPUT class="InputText" id="txtToDate" style="HEIGHT: 20px" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>
						<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1" runat="server"></TD>
					<TD align="right">&nbsp;
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Checked="True" Enabled="False" Text="Text File"></asp:checkbox>&nbsp;&nbsp;&nbsp;
						<INPUT id="cmdView" onclick="return ValidateInputs();" type="submit" value="View Report" class="inputbutton" runat="server" style="WIDTH: 80px; HEIGHT: 20px">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
