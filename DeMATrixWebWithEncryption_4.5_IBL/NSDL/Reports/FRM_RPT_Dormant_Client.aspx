<%@ Page language="c#" Codebehind="FRM_RPT_Dormant_Client.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_Dormant_Client" %>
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
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		function cmdClearOnclick()
		{
			document.all("txtBranch").value =  "";
			document.all("txtFromClientId").value =  "";
			document.all("txtToClientId").value =  "";
			document.all("txtFromDate").value =  "dd/mm/yyyy";
			document.all("txtToDate").value =  "dd/mm/yyyy";		
		}
		
		function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{			 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;	
				oArg.DisplayType= document.all("DisplayType").value;								
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
		}

		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
				{				
					document.all("txtBranch").value =retVal.BranchCode;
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
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
            if (e.name == "txtFromDate" ||  
				e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtFromClientId" ||
				e.name == "txtToClientId"
				|| e.name == "txtBranch")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	

		</script>
</HEAD>
	<body onload="addhandlers(document.all)">
		<form id="Form1" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" style="LEFT: 8px" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle">Dormant Clients</asp:label></TD>
				</TR>
				<TR>
					<TD align="left">&nbsp;
						<asp:label id="lblMessage" runat="server" Width="261px" CssClass="LabelError"></asp:label>
						<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId" runat="server"></TD>
				</TR>
			</TABLE>
			<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 406px; BORDER-BOTTOM: 1px solid; HEIGHT: 138px" cellPadding="1">
				<tr>
					<td>Branch</td>
					<td>
						<INPUT class="inputtext" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="6" size="8" name="txtBranch" runat="server">&nbsp;
						<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick()" type="button" value="..." name="cmdSearchLocations" runat="server"></td>
				</tr>
				<tr>
					<td>Client Id From</td>
					<td>
						<INPUT class="InputText" id="txtFromClientId" onchange="CopyTo(this.value,'txtToClientId');" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtFromDate" runat="server">&nbsp;&nbsp; 
						To&nbsp; <INPUT class="InputText" id="txtToClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtFromDate" runat="server"></td>
				</tr>
				<tr>
					<td>Date&nbsp;From</td>
					<td>
						<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;&nbsp; 
						To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></td>
				</tr>
				<TR>
					<TD>Holding Details</TD>
					<TD><SELECT id="cmdHoldingDet" style="WIDTH: 128px" runat="server">
							<OPTION selected>With Holding</OPTION>
							<OPTION>Without Holding</OPTION>
							<OPTION>Both</OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD colSpan="2" align="right">
						<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnLeftMargin" runat="server">
						<INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="75" name="hdnLinesPerPage" runat="server">
						<INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="N" name="hdnPrintedStny" runat="server">
						<INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="80" name="hdnCharsPerRow" runat="server">
						<INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnTopMargin" runat="server">
						<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnBottomMargin" runat="server">
						<INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnRightMargin" runat="server">
						<INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="Y" name="hdnFormFeed" runat="server">
						<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"	name="DisplayType" runat="server" value="VIEW">&nbsp;
						<INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:checkbox>
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Text="View Report" Height="20px"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">
						<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C" onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</table>
		</form>
	</body>
</HTML>
