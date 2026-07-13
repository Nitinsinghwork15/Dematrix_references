<%@ Page language="c#" Codebehind="FRM_RPT_INS_PendingFax.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_PendingFax" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_PendingFax</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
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
function addhandlers(f)
{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
         
        // Dates       
           
        if (e.name == "txtFromDate" || e.name == "txtToDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
		}  
		 return true ;
}

		</script>
	</HEAD>
	<body onload="addhandlers(document.all);">
		<form id="FRM_RPT_INS_LateInstructions" method="post" runat="server" target="RptFrame">
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: 8px; POSITION: absolute; TOP: 8px" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px" BackColor="PapayaWhip">Pending Fax Report</asp:label></TD>
					<TD align="right" colSpan="3"><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId" runat="server">
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
				<TR>
					<TD>
						<P>&nbsp;</P>
					</TD>
					<TD>
						&nbsp; Location : <INPUT class="inputtext" id="txtLocation" style="WIDTH: 128px; HEIGHT: 20px" type="text" maxLength="50" size="16" runat="server" NAME="txtLocation">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()" type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
					<TD>
						Date&nbsp;From <INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" runat="server"></TD>
					<TD>
						To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" runat="server"></TD>
					<TD align="right">&nbsp;
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Enabled="False" Checked="True" Text="Text File"></asp:checkbox>&nbsp;<asp:button id="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"></asp:button></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>
