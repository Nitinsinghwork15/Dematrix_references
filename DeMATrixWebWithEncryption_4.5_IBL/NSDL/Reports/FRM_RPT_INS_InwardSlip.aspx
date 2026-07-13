<%@ Page language="c#" Codebehind="FRM_RPT_INS_InwardSlip.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_InwardSlip" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InwardSlip</title>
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
		function addhandlers(f)
		{  
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}  
			}
			return true;
		}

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
        
 		function submitMe()
			{
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;

				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter From Date")
					retVal=false;
				}
				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter To Date")
					retVal=false;
				}
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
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
	<body onload="addhandlers(document.all);">
		<form id="FRM_RPT_INS_InwardSlip" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: 8px; POSITION: absolute; TOP: 8px" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD></TD>
					<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="264px" CssClass="pagetitle">Inward Slips Report</asp:label></TD>
					<TD><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId" runat="server"></TD>
					<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
				</TR>
				<TR>
					<TD>
						<P>&nbsp;</P>
					</TD>
					<TD width="20%">Location :&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="inputtext" id="txtLocation" style="WIDTH: 128px; HEIGHT: 20px" type="text" maxLength="15" size="16" name="txtLocation" runat="server">&nbsp;
						<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()" type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
					<TD width="20%">Date&nbsp;From <INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD>To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>Instruction :&nbsp;
						<SELECT id="lstInstructionType" style="WIDTH: 173px; HEIGHT: 20px" name="lstInstructionType" runat="server">
						</SELECT></TD>
					<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox></TD>
					<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<asp:button id="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"></asp:button></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
